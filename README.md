# Dyson Cube Project for Marrow

Unofficial local development port in Blood for Minecraft 26.4.1, Marrow 0.3.15 and Blood 0.0.23. Based on [Innovative Online Industries, Dyson Cube Project 1.0.5](https://github.com/InnovativeOnlineIndustries/Dyson-Cube-Project/tree/13c01e04e324ad08d430a280e045f1399b499e6b) for NeoForge 1.21.1. The original MIT notice is in LICENSE.

## Local checkpoint

The compiled package has no registered game hooks or content yet. Do not install this build for gameplay. Run `marrow test ./dyson_cube_marrow --all-errors` with the pinned toolchain. The reference checkout is under ignored build/upstream.

- Ported default sphere and power rules, ceiling division, capacity and progress from Config and DysonSphereStructure.
- Implemented the four DCPContent cargo definitions and the operating checks, work debit and finish callbacks from EMRailEjectorBlockEntity. The source initializes ramp to zero, charges quadratically and sets a 30-tick cooldown. Caller must advance cooldown and progress.
- Implemented the RayReceiverBlockEntity sphere draw and shared generation budget. Adjacent energy transfer remains open.
- Five automated tests and a no-export release compile passed. These cover default rules and valid machine states only. Custom rule validation and overflow behavior are pending.

## Next implementation

1. Register items, recipe data and original assets. Verify component identity before consuming cargo.
2. Port multiblock orientation, controller ownership, safe loaded-world checks, inventory and tick lifecycle. Verify timing against Titanium.
3. Persist spheres and subscriptions, enforce server-authoritative membership and synchronize bounded state.
4. Connect energy storage and receiver output, then port the multiblock GUI, holograms, sky and machine renderers, configuration and advancements.
