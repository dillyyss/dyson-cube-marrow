# Dyson Cube Project for Marrow

Unofficial alpha port in Blood for Minecraft 26.4.1, Marrow 0.3.29 and Blood 0.0.28. Based on [Innovative Online Industries, Dyson Cube Project 1.0.5](https://github.com/InnovativeOnlineIndustries/Dyson-Cube-Project/tree/13c01e04e324ad08d430a280e045f1399b499e6b) for NeoForge 1.21.1. The original MIT notice is in LICENSE.

## Unreleased development checkout

Use matching builds on Marrow 0.3.29. The development manifest still carries the previous alpha version. Keep local builds separate from the published release. The registered level pre-tick hook controls generation and machine work. The ejector accepts fixed time when the other launch conditions hold. Receiver eligibility still requires daylight.

Use the configured Drop key over a slot to throw one item or hold Control to throw the stack. With a carried stack, right-click outside the panel to toss one or left-click to toss all. In creative mode, drag the pick-item binding over multiple eligible slots to fill them. Test on a backed-up world. See [the current audit](PARITY-REVIEW.md).

## 0.0.4 alpha

Right-click any controller or structure block to open its machine menu. Hover outlines and walking collision follow the original machine geometry clipped to the selected block. Aim at solid parts of the receiver rim and lens. The upper ejector cell remains clickable without drawing a cube around the moving barrel. Empty clearance positions have no interaction target.

Use Minecraft 26.4.1 with Marrow 0.3.28 on both endpoints. Menu v11 requires matching builds. Back up the world before switching. The new cargo format can store an arbitrary item carrying a Dyson component. Do not downgrade a world containing new cargo records. See [the source audit](SOURCE-AUDIT.md) for verification scope.

## Historical 0.0.2 alpha

Both controllers now use their original base models in the chunk renderer. The animated renderer handles the gun, plate, stands and lens separately. It requests missing textures and retries incomplete uploads every 20 ticks. Check both machines after placement and world reload on the launcher.

This is an incomplete development release. It has passed automated simulator and packaging checks. It has not been verified in Minecraft. Use a disposable world or a backed-up copy. Save migration is not reversible with an older build.

Use matching builds on the client and server. The standalone Windows x86-64 clot targets Minecraft 26.4.1 and Marrow 0.3.19. Blood 0.0.25 is needed for source builds. The source and asset layers are for Marrow tooling. Do not load those archives as additional mods.

The sun overlay is intentionally excluded. The projectile texture is missing upstream. Expect differences in machine cargo metadata, custom dimensions, random effects, inventory edge cases and visual details. See [attribution and license exceptions](dyson_cube_marrow/NOTICE.txt).

## Local implementation audit

See [the upstream class audit](SOURCE-AUDIT.md) for file mappings and multiplayer checks.

**Standalone parity remains open.** See the [source re-audit](PARITY-REVIEW.md) for confirmed differences, failure paths and repeatable comparisons. Coverage below describes implementation only. The earlier score missed independent behaviors within each area.

| Area | Implemented | Remaining |
| --- | --- | --- |
| Content | Four components, two controller items, three blocks, creative tab, six recipes, tags, six languages and original machine assets | Verify data pack loading on 26.4.1 |
| Multiblocks | Clearance, UUID binding, claims, rollback, loaded footprints, owned child forwarding and two-way teardown, clipped controller and child shapes, child pick item. Client mining redirects for loaded child cells | Handle refused controller loot, check clipped outlines and cracks in-game |
| Sphere and configuration | Indexed UUID and named records, detached generation, seven server settings. One-time paged UUID and named-record recovery, signed arithmetic and server solar angles | Invalid or oversized catalogs stop safely |
| Ejector | Titanium work/reset order, cooldown, ramp, launch, component-preserving cargo, bottom item insertion and extraction, bottom FE input and upper child FE. Effective item defaults, overrides, tombstones and non-Dyson carriers | Compare custom stack behavior in a live host |
| Receiver | Dimension daylight, raised sky probe, weather, recoverable sphere-to-receiver transfers, reserved downward output and partial refunds and extractable bottom port | Interruption during external FE delivery |
| Inventory and menu | Original 176×184 atlas, information panel, energy/progress, inventory display, vanilla item hover tooltips, Shift-click quick move, left/right split, plain and bounded component stack swaps and double-click collection, drag, centered translated titles, creative Pick Block, mapped hotbar and offhand swaps, cursor recovery and subscription buttons. Temporary owner-only previews through 1 MiB per stack | Correct Unsubscribe bounds and compare live tint and hover placement |
| Multiplayer | Session generation, sender identity, reach, loaded raycast, permissions, owner check, bounded requests, tick-driven replies, generation-aware cursor recovery and targeted viewer closure, per-open reply tokens and four-tick sphere updates | Verify chunk entry under latency and dense builds |
| Machine rendering | Two static bases and four instanced parts, saved angles, world-frame interpolation, pivot transforms, rain tracking, packed light and chunk-tracked poses with two-box placement hologram, charge arcs, launch beam and shock rings | Projectile glow missing, independent random stream |
| Audio and advancements | Two sound registrations, client-timed positional cues, recipe unlocks, root and six explicit-subscription milestones every 200 overworld ticks | Verify live resource reload behavior |
| Operator commands | Level-four set/add for beams and panels, signed deltas, quoted IDs and indexed UUID and named suggestions. Permission-checked prefix queries filter before truncation | Host accepts 128 replies of 128 bytes per query |

## Differences and limitations

- The original projectile references missing textures/block/cannon.png. The [official 1.0.5 JAR](https://www.curseforge.com/minecraft/mc-mods/dyson-cube-project/files/8082907) also references block/cannon without supplying that PNG. Its model remains in pending-models outside the pack. No replacement was invented. The sun overlay and associated shader are deliberately excluded. Physical tracking and daylight remain enabled.
- Dyson records a pending update before changing a sphere and its machine. The stable SDK exposes separate save, player slot and world write calls. No atomic commit across these operations has been established. Rejected writes have recovery paths, but process interruption or secondary failures can lose or duplicate items or energy. Unrecognized metadata is refused. In the unreleased checkout cargo stays recorded until full acceptance. Refused controller loot is retried from the directory. An unresolved delivery marker pauses that machine to prevent replay. Preserve the save and avoid downgrading with pending deliveries. See PARITY-REVIEW.md. Both machines now sample sky light one block above the controller. Structure children explicitly propagate skylight. SimHost tests supply the light levels because the simulator does not propagate light through those children.
- The GUI uses the server menu position and session, rechecks both the controller and the actual hit cell and resolves the sphere on the server. Menu protocol v11 sends a one-byte action, four-byte generation, optional eight-byte action data and an eight-byte per-open echo token. Mutations append an eight-byte sequence number. The token rejects delayed replies and conveys no authority. Actions 116–152 collect matching items with equivalent components from an emptied slot, partial stacks first. Drag masks are restricted to 37 slots. Actions 153–162 carry the hovered slot for hotbar and offhand swaps. Action 163 clones the hovered stack only for creative players with an empty cursor. Development actions 164 through 167 toss one or all from a slot or the cursor. Action 168 carries a creative drag mask. The server reads the source and stack limit. The 43-byte pose_v4 snapshot carries the saved launch tick, charge progress and monotonic server tick. Active slots reject older and duplicate snapshots. Both machines send a 43-byte pose to tracking players every server tick. At 20 TPS this costs 860 payload bytes per second per tracked machine before framing. They expire after twenty ticks. The GUI polls while open. Full 58-byte replies include sphere data on initial sync and every fourth overworld tick. Compact 34-byte replies retain live energy, progress, inventory and cursor updates. Use matching builds on both endpoints. Exact in-game ray targeting, cursor handling and live callback order remain unverified.
- Source-limited and SDK-sensitive work is listed separately from unfinished implementation. No blanket SDK block is assumed.

## Save migration and compatibility

- The sphere catalog stores up to 1,024 pages of 64 references. Each full page implies a possible successor. UUID records and quoted operator names have separate identity checks. The SDK accepts at most 128 command suggestions per player and argument.
- On first load the migration scans pages of owned blob keys, checks each identity and key, then indexes detached sphere records. A completion marker is written last. Failed passes can retry without duplicating records.
- Receiver balances migrate out of the shared directory into identity-checked records. A completed migration clears the old amount and marks the slot. Older builds cannot read the separate balance. Partial downstream acceptance refunds the difference against the latest persisted balance. A crash between external writes is still a risk.
- Menu v11 keeps canonical item data on the server. Only the owning viewer receives host-filtered previews. Each stored patch and each preview is limited to 1 MiB. The server refuses unsupported or lossy storage before moving items. Large previews arrive one page per poll. Both icons update together after validation. Unchanged items use a 66-byte reply. Cursor saves alternate between two records to preserve the previous state through a failed swap.
- The server queries the loaded dimension for its effective solar angle and daylight separately. The known vanilla clock fallback preserves fixed Nether and End poses. Unknown clocks without an angle cannot authorize a launch.

## Local development after 0.0.1

Use matching development builds on both endpoints. The local script targets Marrow 0.3.29 and uses build/tools329 for the SDK and runtime and Blood 0.0.28 in build/tools329/blood/bin. It writes build/dyson-dev329.clot. The registry builds its own platform binaries from the source and asset layers.

Back up your world before trying the development build. The first 128 directory records retain their offsets. When all slots are occupied, placement appends another 128 records within the SDK save payload limit. An extended directory cannot be opened by the alpha. The client uses visible controller coordinates to distinguish tracking updates with the same slot hint.

Marrow 0.3.19 and Blood 0.0.25. The original 1.21.1 client bytecode was checked for the camera cutoff and solar clock. Tests cover the 64-block boundary, a full day of solar phases, clear and damp daylight transitions, duplicate and revoked milestones, and same-state controller replacement. No live game verification yet.

## Historical Marrow 0.3.17 checkpoint

- Isolated tools under build/tools317 use the official Windows Marrow runtime and SDK archives plus anomalyco/blood 0.0.25. SHA-256 matched the published digests. Run ./Build-Local.ps1 from this checkout. No global installation is required.
- is_area_loaded checks the complete placement and teardown footprint and interaction ray bounds. Client item_components_snbt reads do not provide durable metadata restoration. Per-player sound targets individual listeners, while the upstream machine cues are positional. Block shape property masks address state-key lookup, separate from forwarding child break overlays.
- The server uses player_inventory_transfer against specific slots, with dry runs before mutations. Plain Dyson cargo is the supported cursor scope. Separate UUID records keep held items across disconnects. Closing the menu or changing sessions calls player_give. No shared transaction spans inventory and Save. Test full inventory, reconnect and abrupt server exit before gameplay.
- Controller geometry uses the float override for the exact 15.9-pixel cap. Children use per-position dynamic QuarterBox shapes on all three channels with the controller pick hash. Empty selections clear overrides. Confirm that the host respects the declared empty default for the empty top gun cell. Moving block-scene volumes use uniform scale and collision from existing states. They do not provide the per-position outline or pick behavior needed here.
- The standalone screen uses its own inventory. Declarative stack_clicks targets registered item interactions, and detached menus operate on detached containers. Neither directly implements the Titanium machine slot. BlockBreakCommitted records player and passive removals. Loaded-footprint reconciliation handles cleanup and fallback.
- The placement preview uses the original hologram fragment calculations with a GLSL 450 interface. The vertex shader receives tick time and clearance via UV and camera data via the frame uniform. Run node Compile-Shaders.cjs after editing GLSL (dependency command in script). Build-Local checks all six SPIR-V binaries in the clot. Live pipeline compilation, depth, color, camera alignment and main/offhand targeting still need in-game checks. Compare both machines on all six faces with clear and obstructed space. Rail effects use the original GLSL calculations with timing and intensity via UV. Check arcs from progress 36 through 119, beam on ticks 1 through 27 after launch and seven shock rings on ticks 1 through 5. Client jitter uses a local Java-style 48-bit generator because the client level random stream is unavailable. Test two viewers, interruption and late tracking. Simulator draw tests cover geometry transport only.
- Operator commands require permission level four in both the Brigadier declaration and the handler. UUID spheres use machine saves. Named IDs use separate collision-checked records bounded to 512 bytes. Suggestions include UUIDs in the machine directory only. Feedback goes to the sender.

## Configuration

The server reads config/dyson-cube-marrow/Config.json at world load. The optional JSON object accepts the seven original integer keys in Config.example.json. Missing keys use their defaults. POWER_PER_SAIL permits zero. All other values must be positive. The maximum is 2147483647. Invalid, oversized (over 4096 bytes), unknown or duplicate fields cause a fallback to defaults. The upstream SHOW_AT_MAX_PROGRESS setting only affects the excluded solar overlay.

## Validation

Run `./Build-Local.ps1` with the isolated toolchain above. It runs the core suite, six generated geometry checks, strict wiring and asset checks, and a release build. The final step verifies six embedded SPIR-V modules byte for byte.

No live Minecraft, multiplayer, restart or screenshot comparison has been performed. Before gameplay, check both controllers across chunk boundaries and restarts, all faces for ports, removal with full cargo, two viewers with different permissions, repeated screen opens, the appearance of all moving parts, weather changes, audio timing and advancement unlocks. This is a development checkpoint.

## Attribution

The original Dyson code and assets retain their MIT attribution in LICENSE. The separate GUI atlas at dyson_cube_marrow/assets/dysoncubeproject/textures/gui/sprites/titanium.png is an unmodified copy of assets/titanium/textures/gui/background.png from [Titanium 1.21-4.0.40](https://maven.blamejared.com/com/hrznstudio/titanium/1.21-4.0.40/), copyright 2025 Horizon Studio. Its LGPL v3 notice is in LICENSE-Titanium.txt. No Titanium executable is bundled.


### Local upgrade checks

Menu v11 and pose_v4 require matching development builds. Back up the world before testing. Older builds cannot read extended cargo lengths. Test named cargo through split, merge, disconnect, reload and teardown. Confirm a private loot seed survives on the server and is absent from client previews.

Generation follows signed Java multiplication and refill. Negative balances cannot supply energy. This deliberately avoids reproducing negative transfers. The absent upstream projectile texture is excluded from scoring. In-world verification is pending.
