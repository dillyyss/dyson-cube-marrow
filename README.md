# Dyson Cube Project for Marrow

Unofficial local development port in Blood for Minecraft 26.4.1, Marrow 0.3.15 and Blood 0.0.23. Based on [Innovative Online Industries, Dyson Cube Project 1.0.5](https://github.com/InnovativeOnlineIndustries/Dyson-Cube-Project/tree/13c01e04e324ad08d430a280e045f1399b499e6b) for NeoForge 1.21.1. The original MIT notice is in LICENSE.

## Local development checkpoint

The sun overlay and its shaders are explicitly excluded. Daylight, weather, sky access and physical machine tracking remain in scope.

- Registered the main creative tab, four components, two controller blocks and items, and the internal structure block. Six shaped recipes retain the upstream ingredient tags, output counts and patterns with modern item definitions. Original machine models, textures and six language files are included.
- The server BlockPlace hook checks the full 3×3×3 or 3×6×3 air volume and rejects unavailable cells. The staged controller may occupy the bottom center. No other cell is exempt. The server checks the placing UUID and interaction permission at each child, saves the subscribed sphere and controller identity, and attempts rollback on failed writes. A bounded world directory supports 128 machines. Server ticks inspect loaded footprints, remove matching children after controller removal and request controller loot after child loss. Both original controller loot tables are included.
- Ray receivers share a sphere budget with generation after machine work. Energy persists in the directory. The bottom output simulates acceptance on the upward face of the block below and reserves power before committing. The vanilla Overworld clock curve and rain checks drive work. Sky checks use the top of the verified transparent column because SimHost treats every non-air block as opaque. Check that against upstream pos.above() in game.
- Rail ejectors use dynamic insert-only PortBus endpoints for plain component stacks and FE. The single slot, power, ramp, progress, cooldown and last execution use independent slot records. No component metadata is discarded on input because non-plain stacks are rejected. Titanium 1.21-4.0.40 was checked against its published SHA-256 and inspected locally. Its increasing bar does work each tick, resets at 120 and invokes finish before the controller decrements cooldown. Zero initial ramp is intentional.
- Original collision boxes, tracking angles and milestone thresholds remain standalone logic. The upstream projectile model references the missing block/cannon texture. Its source is retained under pending-models outside the pack.

## Remaining implementation and risks

1. Verify placement timing, canceled or partially applied writes, controller drops, loaded chunk transitions and real world restarts. Queued host commands and separate save records are not atomic. A failed save or interrupted transfer can lose energy or cargo. Verify inventory recovery on break before gameplay. Replace the directory limit and implement exact collision.
2. Verify live dynamic port routing, metadata, sided automation and neighbor FE fallback. Test dimensions and daylight against original. Generation currently visits only spheres referenced by the directory. Add configurable settings.
3. Wire GUI, player inventory, server-validated subscription buttons, multiplayer snapshots, advancement awards, animated machine rendering, sound and holograms. Keep the sun overlay excluded.

## Verification

Run marrow test ./dyson_cube_marrow --all-errors and marrow check ./dyson_cube_marrow --strict-wiring. 21 tests passed including denied placement, unloaded cleanup, replacement preservation, two receivers sharing power, partial FE acceptance, rail warmup and interruption, a simulated port request, roof obstruction and both directions of teardown. Save reads were exercised inside SimHost. No Minecraft restart, live port callback, multiplayer session or in-world comparison has been verified. The partial local build is build/dyson-machines.clot.
