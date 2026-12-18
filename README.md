# Wanderburg — LibreHaptics mod

Haptic feedback for **Wanderburg** (Steam 3624140, Unity IL2CPP, flat-screen) on the
**LibreHaptics Player** + a bHaptics-compatible vest/suit.

The mod is a BepInEx 6 (IL2CPP) plugin whose hooks are generated from the game's own method
definitions by [EventForge](https://github.com/Kiessar/eventforge): 120 candidate events are
hooked, 9 of them are mapped to LHFX effects. Since **0.2.0** the plugin speaks the **LibreHaptics
LH Native ABI**: each effect is a 64-byte `LH_EventPacket` sent to UDP `127.0.0.1:19800` (plus the
Player's 128 KB Windows shared-memory ring when available) - the transport LibreHaptics documents
for Unity mods, no WebSocket. Every packet carries the FNV-1a hash of its effect tag, so a
`.lhfxpack` in the Player's `user_overrides/` or `packs/pc-Wanderburg/` with a matching tag
replaces or mutes the effect without touching the mod.

## Effects

| # | game event | effect tag (`.lhfxpack` override key) | effect | peak intensity |
|---|------------|----------------------------------------|--------|----------------|
| 1 | `VM.TakeDamage` | `WanderburgPlayerDamage` | body thump + sharp front skin hit, scales with damage and low health | `clamp(0.32 + 0.085*dmg + 0.20*(1-hp_frac), 0.32, 0.94)` |
| 2 | `ItemV2.OnCollect` | `WanderburgItemCollect` | short pickup tick | `0.14` |
| 3 | `ItemCollectorV2.PlayPickupSound` | `WanderburgItemPickup` | second pickup tick | `0.20` |
| 4 | `VM.OnCollisionEnter` | `WanderburgPlayerCrash` | bump/crash, speed scaled | `clamp(0.08 + 0.006*speed, 0.08, 0.26)` |
| 5 | `SimpleDamageZone.OnTriggerEnter` | `WanderburgPlayerHazard` | hazard sting | `0.35` |
| 6 | `FlameZone.OnTriggerEnter` | `WanderburgPlayerFire` | fire sting | `0.38` |
| 7 | `VM.Heal` | `WanderburgPlayerHeal` | soft warm pulse | `clamp(0.12 + 0.008*amount, 0.12, 0.30)` |
| 8 | `VM.ApplyShieldDamage` | `WanderburgPlayerShieldHit` | shield/armor hit, quieter than body hits | `clamp(0.14 + 0.045*dmg, 0.14, 0.5)` |
| 9 | `VM.Death` | `WanderburgPlayerDeath` | long low rumble | `0.95` |

The **effect tag** is the LHFX `metadata.id`; its FNV-1a hash is the packet's `effect_hash`. An
override pack is a zip with `manifest.json` (`target_game_id: "pc-Wanderburg"`) and
`effects/WanderburgPlayerDamage.lhfx`.

### Packet mapping (LH Native)

| metadata in `mapping.json` | packet field |
|----------------------------|--------------|
| `metadata.id` | FNV-1a `effect_hash` (override tag) |
| `metadata.target_bus` (`PLAYER_VITALS`/`ENVIRONMENT`/`UI_FEEDBACK`/`CRITICAL_IMPACT`) | `LhBusId` |
| layer `modality: vibro` | `LhFlags.SuppressEms` (golden rule: exactly one EMS flag per packet) |
| `envelope.attack_ms` | `attackSharpness = 1 - attack_ms/120` |
| `envelope.decay_ms` (floored to 92 ms for torso one-shots, ERM rule) | `decayMs` |
| `parameters.gain` (resolved from the rule formula = energy) | `energy` (0..2) |
| `parameters.fill` front/back/both | entry direction z = +1 / −1 / 0 |
| `spatial.spread_radius` | `spreadRadius` |
| — (defaults: sine, 120 Hz, no glide) | `waveShape`, `baseFreqHz`, `freqGlideHz` |

Optional native parameters (layer `parameters`, fall back to the defaults): `base_freq_hz`,
`freq_glide_hz`, `sharpness`, `wave_shape`, `spread_radius`, `position` (`"x,y,z"`).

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
| `Transport.Host` | `127.0.0.1` | LibreHaptics Player host (LH Native, UDP) |
| `Transport.Port` | `19800` | Player's LH Native UDP port (`LocalUdpEventPort` in the Player config) |
| `Transport.UseSharedMemory` | `true` | use the Player's 128 KB Windows SHM ring when exposed; `false` = UDP only |
| `Transport.ActiveGame` | `pc-Wanderburg` | game id sent once via `SendSetActiveGame` at startup (`packs/<id>` overrides, `GAME:` badge); empty = skip |
| `MappingFile` | `BepInEx/config/EventForge/WanderburgEventTap/mapping.json` | empty = built-in mapping |
| `MinIntervalMs` / `MaxEventsPerSecond` | plugin defaults | rate limits per event id |
| `DebugLog` | `false` | per-event logging (`[fx] rule#N … -> N packet(s)`) |
| `TestPulseOnLoad` | `false` | 4-packet F/R/B/L test pattern on first start |

Legacy builds (not the release asset) still take `Transport.Url`: `LibreHaptics` variant
`ws://127.0.0.1:15881/v2/feedbacks` (bHaptics SDK1 emulation), `TrueGear` variant
`ws://127.0.0.1:18233/v1/tact/`.

Captures for tuning: set `CaptureOnly = true`, play, then read
`BepInEx/LogOutput.log` / the plugin's JSONL capture and analyse with
`python -m eventforge analyze <capture.jsonl>`.

## Build

    cd src
    dotnet build WanderburgEventTap.csproj -c Release -p:Variant=LhNative

`GameDir` defaults to `E:/SteamLibrary/steamapps/common/Wanderburg Game`; override with
`-p:GameDir=...` or the `WANDERBURG_DIR` environment variable. The build needs the game's
`BepInEx/core` (BepInEx, HarmonyX, Il2CppInterop) and `BepInEx/interop` (game-generated
assemblies) — that's why release builds are produced locally, not in CI: those references are
game files and are not redistributable.

`LhNative` is the release variant (LH Native ABI). The legacy variants still build: `LibreHaptics`
(bHaptics SDK1 emulation WebSocket) and `TrueGear` (TrueGear emulator WebSocket):

    dotnet build WanderburgEventTap.csproj -c Release -p:Variant=LibreHaptics
    dotnet build WanderburgEventTap.csproj -c Release -p:Variant=TrueGear

## Release

    ./scripts/build_release.sh 0.2.0      # builds all variants (asset = LhNative), zips, writes .sha256
    gh release create v0.2.0 dist/WanderburgEventTap-0.2.0.zip{,.sha256} --title "v0.2.0" --notes-file RELEASE-NOTES.md

`librehaptics-mod.json` in this repo is the catalogue entry (Schema v3, target `pc`, id
`pc-Wanderburg`, protocol `LH Native`, `modLoader: bepinex`; validated by
`scripts/lh_validate_manifest.py`, the official LibreHaptics validator run in CI). Version,
`fileName`, `downloadUrl` and `sha256` must match the release: the catalogue sync rewrites them
from the tag + release asset, `assetPattern` (`WanderburgEventTap-*.zip`) is how it finds the
asset. When the version changes, update the entry with

    cd ../eventforge && python -m eventforge package --mod-dir ../librehaptics-mod-Wanderburg/src \
        --out ../librehaptics-mod-Wanderburg --variant LhNative --target pc --owner-repo Kiessar/librehaptics-mod-Wanderburg ...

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

## Changelog

- **0.2.0** — LH Native transport (`LH_EventPacket` UDP 19800 + SHM, `SendSetActiveGame("pc-Wanderburg")`,
  FNV-1a `effect_hash` per effect tag, `SuppressEms` on every vibro packet), PascalCase effect tags
  (`WanderburgPlayerDamage` …), manifest `protocols: ["LH Native"]` / id `pc-Wanderburg` / `modLoader: bepinex`,
  official validator in CI. Legacy bHaptics/TrueGear builds still compile.
- **0.1.0** — first release: 120 hooks, 9 LHFX rules on the bHaptics emulation path.

## License

MIT (see `LICENSE`). Not affiliated with the game's developer; use at your own risk, single-player
only.
