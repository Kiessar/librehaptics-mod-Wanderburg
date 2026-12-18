# Wanderburg EventTap — fine-tuning state (0.2.0, updated 2026-12-18)

Everything needed to resume or hand off without redoing the exploration.

## Target

- Game: **Wanderburg** (Steam appid **3624140**, folder `Wanderburg Game`), Unity **IL2CPP**, BepInEx 6.
- Dump: `E:\dev\truegear-mods\dump\wanderburg\dump.cs` (Il2CppDumper; 19 398 types / 137 263 methods).
- Player type: **VM** (`currentHP` / `maxHP`, `transform`), hp max 60 on foot, 100 in some runs.
- Transport used for the 0.1.0 playtests: **LibreHaptics Player Desktop 0.5.6** (built from
  `E:\dev\librehaptics-phone\repo`, exe in `E:\dev\librehaptics-phone\desktop-build`), bHaptics
  emulator on `ws://127.0.0.1:15881/v2/feedbacks`, TrueGear vest over BLE.
- Transport since 0.2.0: **LH Native ABI** - 64-byte `LH_EventPacket` over UDP `127.0.0.1:19800`
  (Player `LocalUdpEventPort`) + Windows 128 KB SHM ring, via the vendored `sdk/csharp/LhClient.cs`
  (LibreHaptics-Docs). `SendSetActiveGame("pc-Wanderburg")` at startup; every packet carries the
  FNV-1a hash of its effect tag (`metadata.id`) for `.lhfxpack` overrides/mutes in `user_overrides/`
  or `packs/pc-Wanderburg/`; vibro layers send `SuppressEms`, bus from `metadata.target_bus`,
  attack sharpness `1 - attack_ms/120`, decay floored to 92 ms for torso one-shots (ERM).
  **The 0.2.0 native build is compile + manifest validity only, not yet run in the game**; the 0.1.0
  rules themselves are unchanged (only the tag ids were renamed to PascalCase).

## Artifacts (this folder)

    events.json            2 137 candidates (1 786 safe), full report in report.md
    mod/                   generated BepInEx project, 120 selected events (see mod/generation.json)
    mod/dist/LibreHaptics/WanderburgEventTap.dll   installed & tested
    mod/dist/TrueGear/WanderburgEventTap.dll       builds, not play-tested
    mapping.json           tuned LHFX mapping, SOURCE OF TRUTH for the feel (this folder)
    catalogue/             LibreHaptics catalogue package (librehaptics-mod.json + zip), validated
    samples/round3-capture.jsonl   93 s play, pre-fix (projectile rule still masked damage)
    samples/round4-session.jsonl   155 s play, 66 hits, 8 613 events, projectile rule removed
    samples/smoke-*.jsonl          short launch captures (pose / hp checks)

## Selection (mod/generation.json)

`--max 120 --min-score 0.5 --player-type VM`, game assemblies only, `safe` filter (no struct/value
type signatures) and `virtual` filter (no virtual/override/abstract) both on. 10 "unity_event"
fields are extracted but not hooked.

## Mapping (installed at `<game>/BepInEx/config/EventForge/WanderburgEventTap/mapping.json`)

9 rules, all LHFX v1.1 assets, validated by LibreHaptics' own `LhfxSerializer.Validate`
(`tools/lhfx-validate`, 9/9 OK):

| event                                | intensity                                              | notes |
|--------------------------------------|--------------------------------------------------------|-------|
| `VM.TakeDamage`                      | `clamp(0.32 + 0.085*damage + 0.20*(1-hp_frac), 0.32, 0.94)` | 2 layers: body 240 ms + front skin 70 ms, `sharpness = clamp(damage/4,0,1)` |
| `VM.OnCollisionEnter`                | `clamp(0.08 + 0.006*speed, 0.08, 0.26)`                | front only, 190 ms; capped below any hit |
| `ItemV2.OnCollect`                   | `0.14`                                                 | front, 90 ms |
| `ItemCollectorV2.PlayPickupSound`    | `0.20`                                                 | both, 110 ms |
| `VM.Heal`                            | `clamp(0.12 + 0.008*amount, 0.12, 0.30)`               | 380 ms, slow attack |
| `SimpleDamageZone.OnTriggerEnter`    | `0.35`                                                 | never fired in tests (no such zone visited) |
| `FlameZone.OnTriggerEnter`           | `0.38`                                                 | never fired in tests |
| `VM.ApplyShieldDamage`               | `clamp(0.14 + 0.045*damage, 0.14, 0.5)`                | never fired (no shield) |
| `VM.Death`                           | `0.95`                                                 | never fired; hp never dropped below 0.15 |

Effect tags (0.2.0+, LHFX `metadata.id`, FNV-1a-hashed into `effect_hash`): `WanderburgPlayerDamage`,
`WanderburgItemCollect`, `WanderburgItemPickup`, `WanderburgPlayerCrash`, `WanderburgPlayerHazard`,
`WanderburgPlayerFire`, `WanderburgPlayerHeal`, `WanderburgPlayerShieldHit`, `WanderburgPlayerDeath`
(one tag per rule above, in table order).

Config (`<game>/BepInEx/config/dev.chris.eventforge.wanderburg.cfg`): `CaptureOnly=false`,
`DebugLog=false`, `MaxEventsPerSecond=200`, `MinIntervalMs=0`, `TestPulseOnLoad=false`,
`ForwardSourceCamera=true`, `Categories` = all ten.

## Lessons already applied (do not “fix” them back)

1. Chord damage dominates: 65 of 66 hits in play were 0.4/0.5 per tick (`damage` 0.4/0.5, one 8.5).
   Hence the 0.32 floor — a peak under ~0.25 is not felt at 80 % vest vibration.
2. `ProjectileV2.DealDamageToPlayer` fires ~1 frame BEFORE `VM.TakeDamage` (7/7) and, sharing
   mutex `player.hit`, its fixed 0.55 masked the damage-scaled rule. It is deliberately unmapped.
3. Pose (`px/py/pz/fwd_x/fwd_z/speed/hp/max_hp/hp_frac`) is attached to every event; hp comes from
   a field OR property of the interop proxy. Keep it that way — mappings depend on it.
4. Never `Stop-Process` LibreHaptics while the vest is connected: restart it cleanly instead
   (BLE phantom-connection → silent vest even though `PKT` climbs).

## Rebuild / redeploy

    cd E:\dev\eventforge
    python -m eventforge extract E:/dev/truegear-mods/dump/wanderburg/dump.cs --out ../eventforge-mods/wanderburg --game wanderburg
    # 0.2.0 project lives in the mod repo; regenerate it from the repo's dev/events.json:
    python -m eventforge gen "E:/dev/librehaptics-mod-Wanderburg/dev/events.json" --out "E:/dev/librehaptics-mod-Wanderburg/src" \
        --game-dir "E:/SteamLibrary/steamapps/common/Wanderburg Game" --name WanderburgEventTap \
        --guid dev.chris.eventforge.wanderburg --display "Wanderburg EventTap (EventForge)" \
        --variant LhNative --ids "<120 ids from src/generation.json>" --player-type VM --active-game pc-Wanderburg \
        --default-mapping "E:/dev/librehaptics-mod-Wanderburg/mapping.json"
    cd ../librehaptics-mod-Wanderburg && ./scripts/build_release.sh 0.2.0
    python -m eventforge install ../librehaptics-mod-Wanderburg/src --game-dir "E:/SteamLibrary/steamapps/common/Wanderburg Game" --variant LhNative --name WanderburgEventTap.dll
    cp ../mapping.json "<game>/BepInEx/config/EventForge/WanderburgEventTap/mapping.json"

Tuning only needs the mapping file (hot-reloaded, 2 s) — no rebuild.

## State of the game folder right now

- `BepInEx/plugins/WanderburgEventTap.dll` — 0.1.0 LibreHaptics-variant build (installed 2026-12-18; the
  0.2.0 LhNative build is not installed yet).
- `BepInEx/plugins/WanderburgTrueGear.dll.disabled` — the user's original hand-written mod, parked at
  `<this repo>/backup/WanderburgTrueGear.dll.disabled`; restore to re-enable.
- LibreHaptics Player Desktop running detached (bHaptics 15881 / TrueGear 18233), vest on BLE.

## Open items

- Verify the 0.2.0 native build in-game: install `dist/LhNative/WanderburgEventTap.dll`, run with
  `DebugLog=true`, expect `[LH Native] active game -> pc-Wanderburg`, `transport sending to
  udp://127.0.0.1:19800+shm`, `[fx] rule#N <event> -> N packet(s)` and the same feel as 0.1.0.
- Physical check of the new floor (a 0.4 hit should now read ~0.35 and be clearly above pickups).
- Death/cue: `VM.Death` never fires; find the real death entry point with a capture-only session
  (candidates in `events.json`, category `death`, type `VM*`) if a death effect is wanted.
- Zones (fire/damage/shield) untested — no such content was visited.
- `unity_event` fields (e.g. `VM.onDeath`) still unhooked.
