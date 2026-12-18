#!/usr/bin/env bash
# Build the LhNative release variant (plus the legacy variants) and produce the asset + sha256 sidecar.
#   ./scripts/build_release.sh [version]     (default: version from librehaptics-mod.json)
# Requires the game's BepInEx references (see README "Build"); needs dotnet on PATH.
set -euo pipefail
cd "$(dirname "$0")/.."

VERSION="${1:-$(python -c "import json;print(json.load(open('librehaptics-mod.json'))['version'])")}"
ASSET="WanderburgEventTap-${VERSION}.zip"
mkdir -p dist

# relative stage dir on purpose: the native Windows python cannot read MSYS paths like /tmp/...
STAGE="build/stage"
rm -rf build
trap 'rm -rf build' EXIT

for VARIANT in LhNative LibreHaptics TrueGear; do
  dotnet build src/WanderburgEventTap.csproj -c Release -p:Variant="$VARIANT" -v:minimal
done

# release asset = LhNative build (LH Native ABI, install step targetPath is BepInEx/plugins)
mkdir -p "$STAGE/pkg"
cp src/dist/LhNative/WanderburgEventTap.dll "$STAGE/pkg/"
python - "$STAGE/pkg" "dist/$ASSET" <<'PY'
import os, sys, zipfile
src, dst = sys.argv[1], sys.argv[2]
if os.path.exists(dst):
    os.remove(dst)
with zipfile.ZipFile(dst, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as zf:
    for name in sorted(os.listdir(src)):
        info = zipfile.ZipInfo(name, date_time=(1980, 1, 1, 0, 0, 0))
        info.compress_type = zipfile.ZIP_DEFLATED
        info.external_attr = 0o644 << 16
        zf.writestr(info, open(os.path.join(src, name), "rb").read())
print("zipped", dst)
PY
cp src/dist/TrueGear/WanderburgEventTap.dll "dist/WanderburgEventTap-${VERSION}-truegear.dll"

( cd dist && sha256sum "$ASSET" > "$ASSET.sha256" )

# keep the catalogue entry in sync with the asset that was just produced
python - "$VERSION" "dist/$ASSET.sha256" <<'PY'
import json, sys, re, pathlib
version, sidecar = sys.argv[1], sys.argv[2]
sha = open(sidecar, encoding="utf-8").read().split()[0]
p = pathlib.Path("librehaptics-mod.json")
cat = json.loads(p.read_text(encoding="utf-8"))
cat["version"] = version
for t in cat["targets"].values():
    for st in (t.get("install") or {}).get("steps", []):
        st["version"] = version
        st["fileName"] = f"WanderburgEventTap-{version}.zip" if st["kind"] == "mod_zip" else st["fileName"]
        st["downloadUrl"] = re.sub(r"/download/v[^/]+/[^/]+$",
                                   f"/download/v{version}/{st['fileName']}", st.get("downloadUrl", ""))
        st["sha256"] = sha
p.write_text(json.dumps(cat, indent=2) + "\n", encoding="utf-8")
print(f"entry updated: {p} version={version} sha256={sha[:16]}...")
PY
echo
echo "asset : dist/$ASSET ($(stat -c %s "dist/$ASSET") bytes)"
echo "sha256: $(cut -d' ' -f1 "dist/$ASSET.sha256")"
echo "entry : librehaptics-mod.json  version=$VERSION  fileName=$ASSET"
