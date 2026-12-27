# Dyson Cube Project for Marrow

Unofficial local development port in Blood for Minecraft 26.4.1, Marrow 0.3.15 and Blood 0.0.23. Based on [Innovative Online Industries, Dyson Cube Project 1.0.5](https://github.com/InnovativeOnlineIndustries/Dyson-Cube-Project/tree/13c01e04e324ad08d430a280e045f1399b499e6b) for NeoForge 1.21.1. The original MIT notice is in LICENSE.

## Local development checkpoint

The sun overlay and its shaders are explicitly excluded. Daylight, weather, sky access and physical machine tracking remain in scope.

- Registered the main creative tab, four components, two controller blocks and items, and the internal structure block. Six shaped recipes retain the upstream ingredient tags, output counts and patterns with modern item definitions. Original machine models, textures and six language files are included.
- The server BlockPlace hook checks the full 3×3×3 or 3×6×3 air volume and rejects unavailable cells. The staged controller may occupy the bottom center. No other cell is exempt. Child footprints and clipped collision boxes have standalone implementations only.
- Standalone Blood logic covers default sphere capacity, generation, shared draws, launch checks, energy debit, ramp and finish rules, angles and advancement thresholds. World-scoped save functions round-trip the four sphere fields and UUID subscriptions. They are not yet invoked by a live machine lifecycle.
- The upstream projectile model references a missing block/cannon texture. Its source is retained under pending-models outside the pack. No replacement texture was invented.

## Remaining implementation

1. Validate actual server placement timing, then wire owned child placement, teardown, collision, loot and rollback. Do not overwrite unrelated blocks. Verify server actor identity before binding subscriptions.
2. Connect world load/save, ticking, input slots, energy ports and receiver output. Verify Titanium progress semantics. Implement configuration bounds and custom settings.
3. Add machine GUI, authoritative subscriptions and sync, advancement awards, controller rendering, audio and holograms. Check game behavior against the original. Do not install this partial build for gameplay.

## Verification

Run marrow test ./dyson_cube_marrow --all-errors and marrow check ./dyson_cube_marrow --strict-wiring. The local build/dyson-machines.clot passed digest inspection with 10 content records, six recipes and 18 models. All 15 tests passed. No Minecraft session or multiplayer comparison was run.
