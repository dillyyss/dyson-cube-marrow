# Dyson Cube Project for Marrow

Unofficial local development port in Blood for Minecraft 26.4.1, Marrow 0.3.15 and Blood 0.0.23. Based on [Innovative Online Industries, Dyson Cube Project 1.0.5](https://github.com/InnovativeOnlineIndustries/Dyson-Cube-Project/tree/13c01e04e324ad08d430a280e045f1399b499e6b) for NeoForge 1.21.1. The original MIT notice is in LICENSE.

## Local implementation audit

Estimated standalone implementation is **68/100**. Each of the ten areas below has ten points. Scores reflect source coverage and remaining behavior, with partial credit judged per area. Tests, live verification, integrations requiring other mods and the intentionally excluded sun overlay are outside the denominator.

| Area | Points | Implemented | Remaining |
| --- | ---: | --- | --- |
| Content | 10 | Four components, two controller items, three blocks, creative tab, six recipes, tags, six languages and original machine assets | Verify data pack loading on 26.4.1 |
| Multiblocks | 8 | Clearance, UUID binding, claims, rollback, loaded footprints, owned child forwarding and two-way teardown | Wire clipped collision, break overlay and clone behavior. Replace 128-controller directory limit |
| Sphere and configuration | 9 | Versioned UUID records, shared pre-tick generation, seven server settings | Detached sphere scheduling, extreme integer values and custom dimension clocks |
| Ejector | 8 | Titanium work/reset order, cooldown, ramp, launch, plain cargo, bottom item/FE input and upper child FE | Stateful item components, extraction rules and exact break scatter |
| Receiver | 7 | Overworld daylight, verified transparent column, weather, persistent FE, simulated downward output and extractable bottom port | Dimension-specific daylight, neighbor fallback and interruption-safe accounting |
| Inventory and menu | 6 | Original 176×184 atlas, information panel, energy/progress, inventory display, Shift-click quick move and subscription buttons | Cursor clicks, drag/split, item tooltips, locale-specific separators and precise tint/hover details |
| Multiplayer | 7 | Session generation, sender identity, reach, loaded raycast, permissions, owner check, bounded requests and targeted snapshots | Reopen/replacement races, viewer updates and match four-tick sphere sync cadence without disclosing unrelated sphere records |
| Machine rendering | 6 | Six original JSON parts baked through mesh, pivot transforms, rain tracking, packed light and chunk-tracked poses | Holograms, launch effects, placement preview, projectile and render-distance details |
| Audio and advancements | 7 | Two sound registrations, tracking cues, recipe unlocks, root and six explicit-subscription milestones every 200 overworld ticks | Client timing, duplicate grant suppression and exact resource reload behavior |
| Operator commands | 0 | Source identified | Port permission-level-four command tree and sphere suggestions |

## Differences and limitations

- The original projectile references missing textures/block/cannon.png. Its model remains in pending-models outside the pack. No replacement was invented. The sun overlay and associated shader are deliberately excluded. Physical tracking and daylight remain enabled.
- The stable SDK exposes separate save, player slot and world write calls. No atomic commit across these operations has been established. Rejected writes have recovery paths, but process interruption or secondary failures can lose or duplicate items or energy. Unrecognized metadata is refused. Cargo drops use the controller center and zero initial velocity. Sky checks use the top of the verified structure column because SimHost counts all non-air blocks as opaque.
- The GUI uses the server menu position and session, rechecks both the controller and the actual hit cell and resolves the sphere on the server. The client sends a one-byte action and four-byte generation. Poses refresh every five ticks and expire after twenty. The GUI polls while open. The 40-byte reply contains displayed values only. Exact in-game ray targeting, cursor handling and live callback order remain unverified.
- Source-limited and SDK-sensitive work is listed separately from unfinished implementation. No blanket SDK block is assumed.

## Configuration

The server reads config/dyson-cube-marrow/Config.json at world load. The optional JSON object accepts the seven original integer keys in Config.example.json. Missing keys use their defaults. POWER_PER_SAIL permits zero. All other values must be positive. The maximum is 2147483647. Invalid, oversized (over 4096 bytes), unknown or duplicate fields cause a fallback to defaults. The upstream SHOW_AT_MAX_PROGRESS setting only affects the excluded solar overlay.

## Validation

Run `marrow test ./dyson_cube_marrow --all-errors`, `marrow check ./dyson_cube_marrow --strict-wiring` and `./Test-Models.ps1` with the pinned tools. The latter copies source into build/model-tests and adds one generated geometry test per original machine part. The combined 38 tests include 32 core tests and six geometry checks. They cover session rejection, subscribe/unsubscribe, protected child interaction, shared power, interrupted work, cargo retry, quick move, config reload, milestones, angle pivots and expected mesh vertex/index counts. The local output is build/dyson-machines.clot.

No live Minecraft, multiplayer, restart or screenshot comparison has been performed. Before gameplay, check both controllers across chunk boundaries and restarts, all faces for ports, removal with full cargo, two viewers with different permissions, repeated screen opens, the appearance of all moving parts, weather changes, audio timing and advancement unlocks. This is a development checkpoint.

## Attribution

The original Dyson code and assets retain their MIT attribution in LICENSE. The separate GUI atlas at dyson_cube_marrow/assets/dysoncubeproject/textures/gui/sprites/titanium.png is an unmodified copy of assets/titanium/textures/gui/background.png from [Titanium 1.21-4.0.40](https://maven.blamejared.com/com/hrznstudio/titanium/1.21-4.0.40/), copyright 2025 Horizon Studio. Its LGPL v3 notice is in LICENSE-Titanium.txt. Review third-party distribution obligations before publishing. No Titanium executable is bundled.
