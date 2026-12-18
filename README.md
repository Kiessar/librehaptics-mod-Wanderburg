# Wanderburg — LibreHaptics mod

Haptic feedback for **Wanderburg** (Steam 3624140, Unity IL2CPP, flat-screen) on the
**LibreHaptics Player** + a bHaptics-compatible vest/suit.

The mod is a BepInEx 6 (IL2CPP) plugin whose hooks are generated from the game's own method
definitions by [EventForge](https://github.com/Kiessar/eventforge): 120 candidate events are
hooked, 9 of them are mapped to LHFX effects. Effects are sent to the bHaptics SDK1 endpoint the
LibreHaptics Player hosts (`ws://127.0.0.1:15881/v2/feedbacks`), so the Player decides what the
hardware does.

## Effects

| # | game event | effect | peak intensity |
|---|------------|--------|----------------|
| 1 | `VM.TakeDamage` | body thump + sharp front skin hit, scales with damage and low health | `clamp(0.32 + 0.085*dmg + 0.20*(1-hp_frac), 0.32, 0.94)` |
| 2 | `ItemV2.OnCollect` | short pickup tick | `0.14` |
| 3 | `ItemCollectorV2.PlayPickupSound` | second pickup tick | `0.20` |
| 4 | `VM.OnCollisionEnter` | bump/crash, speed scaled | `clamp(0.08 + 0.006*speed, 0.08, 0.26)` |
| 5 | `SimpleDamageZone.OnTriggerEnter` | hazard sting | `0.35` |
| 6 | `FlameZone.OnTriggerEnter` | fire sting | `0.38` |
| 7 | `VM.Heal` | soft warm pulse | `clamp(0.12 + 0.008*amount, 0.12, 0.30)` |
| 8 | `VM.ApplyShieldDamage` | shield/armor hit, quieter than body hits | `clamp(0.14 + 0.045*dmg, 0.14, 0.5)` |
| 9 | `VM.Death` | long low rumble | `0.95` |

Chip damage in Wanderburg is 0.4–0.5 HP per tick, so rule 1 has a floor: without it, the most
frequent damage in the game is weaker than a pickup and disappears. `mutex` groups keep one
physical hit from stacking several rules. Rules and formulas: `mapping.json`; why they look like
this: `docs/TUNING.md`.

## Requirements

- Windows, Wanderburg installed through Steam (folder `Wanderburg Game`)
- **BepInEx 6 (IL2CPP, x64)** already installed in the game folder — this mod does not bundle it
- LibreHaptics Player (desktop) running, vest connected

## Install

**Through the Player (catalogue):** once this repo is listed in the
[LibreHaptics catalogue](https://github.com/LibreHaptics/LibreHaptics-Catalog) (`sources.json` →
catalog sync resolves the release asset of `librehaptics-mod.json`), the game card offers
INSTALL. The entry installs `WanderburgEventTap.dll` into `BepInEx/plugins`.

**Manual:**

    copy WanderburgEventTap.dll "<Wanderburg>\BepInEx\plugins\"

Optional: drop `mapping.json` next to the config to customise the feel —

    copy mapping.json "%USERPROFILE%\AppData\LocalLow\<...>"   # not needed, see below

The plugin embeds this repository's `mapping.json` as its built-in default and writes it to
`<game>/BepInEx/config/EventForge/WanderburgEventTap/mapping.json` on first start. Edit that file
to tune; it hot-reloads after ~2 s, no rebuild and no game restart.

## Config

`<game>/BepInEx/config/dev.chris.eventforge.wanderburg.cfg`

| key | default | meaning |
|-----|---------|---------|
| `Enabled` | `true` | master switch |
| `CaptureOnly` | `false` | log events, send nothing (tuning aid) |
| `Transport.Url` | `ws://127.0.0.1:15881/v2/feedbacks` | bHaptics SDK1 endpoint (TrueGear build: `ws://127.0.0.1:18233/v1/tact/`) |
| `MappingFile` | `BepInEx/config/EventForge/WanderburgEventTap/mapping.json` | empty = built-in mapping |
| `MinIntervalMs` / `MaxEventsPerSecond` | plugin defaults | rate limits per event id |
| `DebugLog` | `false` | per-event logging |

Captures for tuning: set `CaptureOnly = true`, play, then read
`BepInEx/LogOutput.log` / the plugin's JSONL capture and analyse with
`python -m eventforge analyze <capture.jsonl>`.

## Build

    cd src
    dotnet build WanderburgEventTap.csproj -c Release -p:Variant=LibreHaptics

`GameDir` defaults to `E:/SteamLibrary/steamapps/common/Wanderburg Game`; override with
`-p:GameDir=...` or the `WANDERBURG_DIR` environment variable. The build needs the game's
`BepInEx/core` (BepInEx, HarmonyX, Il2CppInterop) and `BepInEx/interop` (game-generated
assemblies) — that's why release builds are produced locally, not in CI: those references are
game files and are not redistributable.

Variant `TrueGear` targets the TrueGear emulator socket instead of the bHaptics one:

    dotnet build WanderburgEventTap.csproj -c Release -p:Variant=TrueGear

## Release

    ./scripts/build_release.sh 0.1.0      # builds both variants, zips, writes .sha256
    gh release create v0.1.0 dist/WanderburgEventTap-0.1.0.zip{,.sha256} --title "v0.1.0" --notes-file RELEASE-NOTES.md

`librehaptics-mod.json` in this repo is the catalogue entry (Schema v3, target `pc`). Version,
`fileName`, `downloadUrl` and `sha256` must match the release: the catalogue sync rewrites them
from the tag + release asset, `assetPattern` (`WanderburgEventTap-*.zip`) is how it finds the
asset. When the version changes, update the entry with

    cd ../eventforge && python -m eventforge package --mod-dir ../librehaptics-mod-Wanderburg/src \
        --out ../librehaptics-mod-Wanderburg --variant LibreHaptics --target pc --owner-repo Kiessar/librehaptics-mod-Wanderburg ...

## Layout

    librehaptics-mod.json   catalogue entry (Schema v3) read by LibreHaptics-Catalog
    mapping.json            LHFX v1.1 mapping, tuned source of truth (embedded into the DLL)
    src/                    BepInEx plugin project (generated hooks: Patches.g.cs, Defs.g.cs)
    docs/TUNING.md          selection, formulas, playtest numbers, open items
    dev/                    extraction output + captures used for tuning
    scripts/build_release.sh

## Notes / known limits

- Detected as installed by the presence of `BepInEx/plugins/WanderburgEventTap.dll`; there is no
  version file, so the Player shows the catalogue version.
- Menu/UI interactions are not mapped; the 111 remaining hooks are unbound until a rule targets them
  (`python -m eventforge analyze` on a capture shows what fires in practice).
- `VM.Death` is mapped but was never observed in a capture — see `docs/TUNING.md`.

## License

MIT (see `LICENSE`). Not affiliated with the game's developer; use at your own risk, single-player
only.
