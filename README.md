# Dyson Cube Project for Marrow

Unofficial local development port in Blood for Minecraft 26.4.1, Marrow 0.3.17 and Blood 0.0.25. Based on [Innovative Online Industries, Dyson Cube Project 1.0.5](https://github.com/InnovativeOnlineIndustries/Dyson-Cube-Project/tree/13c01e04e324ad08d430a280e045f1399b499e6b) for NeoForge 1.21.1. The original MIT notice is in LICENSE.

## Local implementation audit

Estimated standalone implementation is **84/100**. Each of the ten areas below has ten points. Scores reflect source coverage and remaining behavior, with partial credit judged per area. Tests, live verification, integrations requiring other mods and the intentionally excluded sun overlay are outside the denominator.

| Area | Points | Implemented | Remaining |
| --- | ---: | --- | --- |
| Content | 10 | Four components, two controller items, three blocks, creative tab, six recipes, tags, six languages and original machine assets | Verify data pack loading on 26.4.1 |
| Multiblocks | 9 | Clearance, UUID binding, claims, rollback, loaded footprints, owned child forwarding and two-way teardown, clipped controller and child shapes, child pick item | Check live empty shape fallback and forward break overlay. Replace 128-controller directory limit |
| Sphere and configuration | 9 | Versioned UUID records, shared pre-tick generation, seven server settings | Detached sphere scheduling, extreme integer values and custom dimension clocks |
| Ejector | 8 | Titanium work/reset order, cooldown, ramp, launch, plain cargo, bottom item/FE input and upper child FE | Stateful item components, extraction rules and exact break scatter |
| Receiver | 7 | Overworld daylight, verified transparent column, weather, persistent FE, simulated downward output and extractable bottom port | Dimension-specific daylight, neighbor fallback and interruption-safe accounting |
| Inventory and menu | 9 | Original 176×184 atlas, information panel, energy/progress, inventory display, vanilla item hover tooltips, Shift-click quick move, left/right split, plain Dyson stack swaps and double-click collection, drag, cursor recovery and subscription buttons | Non-Dyson stacks, number keys, locale-specific separators and precise tint/hover details |
| Multiplayer | 8 | Session generation, sender identity, reach, loaded raycast, permissions, owner check, bounded requests, tick-driven replies, generation-aware cursor recovery and targeted viewer closure on teardown | Viewer updates and match four-tick sphere sync cadence without disclosing unrelated sphere records |
| Machine rendering | 9 | Six original JSON parts baked through mesh, pivot transforms, rain tracking, packed light and chunk-tracked poses with two-box placement hologram, charge arcs, launch beam and shock rings | Projectile, exact random stream and render-distance details |
| Audio and advancements | 7 | Two sound registrations, tracking cues, recipe unlocks, root and six explicit-subscription milestones every 200 overworld ticks | Client timing, duplicate grant suppression and exact resource reload behavior |
| Operator commands | 8 | Level-four set/add for beams and panels, signed deltas, quoted IDs and active machine UUID suggestions | Detached ID suggestions and operator feedback broadcast |

## Differences and limitations

- The original projectile references missing textures/block/cannon.png. The [official 1.0.5 JAR](https://www.curseforge.com/minecraft/mc-mods/dyson-cube-project/files/8082907) also references block/cannon without supplying that PNG. Its model remains in pending-models outside the pack. No replacement was invented. The sun overlay and associated shader are deliberately excluded. Physical tracking and daylight remain enabled.
- The stable SDK exposes separate save, player slot and world write calls. No atomic commit across these operations has been established. Rejected writes have recovery paths, but process interruption or secondary failures can lose or duplicate items or energy. Unrecognized metadata is refused. Cargo drops use the controller center and zero initial velocity. Sky checks use the top of the verified structure column because SimHost counts all non-air blocks as opaque.
- The GUI uses the server menu position and session, rechecks both the controller and the actual hit cell and resolves the sphere on the server. Menu protocol v2 sends a one-byte action and four-byte generation. Actions 116–152 collect matching plain components from an emptied slot, partial stacks first. Drag actions add an eight-byte slot mask, restricted to 37 slots. The 35-byte pose_v2 snapshot adds the saved launch tick and charge progress. Poses refresh every five ticks, every tick during the charge effect and immediately on launch or interruption. They expire after twenty ticks. The GUI polls while open. The 42-byte reply includes two cursor bytes. Use matching builds on both endpoints. Exact in-game ray targeting, cursor handling and live callback order remain unverified.
- Source-limited and SDK-sensitive work is listed separately from unfinished implementation. No blanket SDK block is assumed.

## Marrow 0.3.17 checkpoint

- Isolated tools under build/tools317 use the official Windows Marrow runtime and SDK archives plus anomalyco/blood 0.0.25. SHA-256 matched the published digests. Run ./Build-Local.ps1 from this checkout. No global installation is required.
- is_area_loaded checks the complete placement and teardown footprint and interaction ray bounds. Client item_components_snbt reads do not provide durable metadata restoration. Per-player sound targets individual listeners, while the upstream machine cues are positional. Block shape property masks address state-key lookup, separate from forwarding child break overlays.
- The server uses player_inventory_transfer against specific slots, with dry runs before mutations. Plain Dyson cargo is the supported cursor scope. Separate UUID records keep held items across disconnects. Closing the menu or changing sessions calls player_give. No shared transaction spans inventory and Save. Test full inventory, reconnect and abrupt server exit before gameplay.
- Controller geometry uses the float override for the exact 15.9-pixel cap. Children use per-position dynamic QuarterBox shapes on all three channels with the controller pick hash. Empty selections clear overrides. Confirm that the host respects the declared empty default for the empty top gun cell. Moving block-scene volumes use uniform scale and collision from existing states. They do not provide the per-position outline or pick behavior needed here.
- The standalone screen uses its own inventory. Declarative stack_clicks targets registered item interactions, and detached menus operate on detached containers. Neither directly implements the Titanium machine slot. BlockBreakCommitted alone does not cover command or explosion replacements. Loaded-footprint reconciliation remains authoritative.
- The placement preview uses the original hologram fragment calculations with a GLSL 450 interface. The vertex shader receives tick time and clearance via UV and camera data via the frame uniform. Run node Compile-Shaders.cjs after editing GLSL (dependency command in script). Build-Local checks all six SPIR-V binaries in the clot. Live pipeline compilation, depth, color, camera alignment and main/offhand targeting still need in-game checks. Compare both machines on all six faces with clear and obstructed space. Rail effects use the original GLSL calculations with timing and intensity via UV. Check arcs from progress 36 through 119, beam on ticks 1 through 27 after launch and seven shock rings on ticks 1 through 5. Client jitter uses a local Java-style 48-bit generator because the client level random stream is unavailable. Test two viewers, interruption and late tracking. Simulator draw tests cover geometry transport only.
- Operator commands require permission level four in both the Brigadier declaration and the handler. UUID spheres use machine saves. Named IDs use separate collision-checked records bounded to 512 bytes. Suggestions include UUIDs in the machine directory only. Feedback goes to the sender.

## Configuration

The server reads config/dyson-cube-marrow/Config.json at world load. The optional JSON object accepts the seven original integer keys in Config.example.json. Missing keys use their defaults. POWER_PER_SAIL permits zero. All other values must be positive. The maximum is 2147483647. Invalid, oversized (over 4096 bytes), unknown or duplicate fields cause a fallback to defaults. The upstream SHOW_AT_MAX_PROGRESS setting only affects the excluded solar overlay.

## Validation

Run `marrow test ./dyson_cube_marrow --all-errors`, `marrow check ./dyson_cube_marrow --strict-wiring` and `./Test-Models.ps1` with the pinned tools. The latter copies source into build/model-tests and adds one generated geometry test per original machine part. The combined 50 tests include 44 core tests and six geometry checks. They cover session rejection, subscribe/unsubscribe, protected child interaction, shared power, interrupted work, cargo retry, quick move, config reload, milestones, angle pivots and expected mesh vertex/index counts. The local output is build/dyson-machines.clot.

No live Minecraft, multiplayer, restart or screenshot comparison has been performed. Before gameplay, check both controllers across chunk boundaries and restarts, all faces for ports, removal with full cargo, two viewers with different permissions, repeated screen opens, the appearance of all moving parts, weather changes, audio timing and advancement unlocks. This is a development checkpoint.

## Attribution

The original Dyson code and assets retain their MIT attribution in LICENSE. The separate GUI atlas at dyson_cube_marrow/assets/dysoncubeproject/textures/gui/sprites/titanium.png is an unmodified copy of assets/titanium/textures/gui/background.png from [Titanium 1.21-4.0.40](https://maven.blamejared.com/com/hrznstudio/titanium/1.21-4.0.40/), copyright 2025 Horizon Studio. Its LGPL v3 notice is in LICENSE-Titanium.txt. Review third-party distribution obligations before publishing. No Titanium executable is bundled.
