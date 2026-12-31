# Submitted Dyson SDK requests

All three issues are closed. The development checkout uses the shipped Marrow 0.3.29 APIs. See [the current audit](PARITY-REVIEW.md) for implementation and validation. The original submission text follows.

[Fixed time #4118](https://github.com/MarrowMC/marrow/issues/4118) | [Level pre-tick #4119](https://github.com/MarrowMC/marrow/issues/4119) | [Player toss #4120](https://github.com/MarrowMC/marrow/issues/4120)

## [feat] Expose the fixed-time flag of a loaded server dimension

### Area

SDK / API / Capabilities

### Marrow version or commit checked

v0.3.28, Blood 0.0.28, Minecraft 26.4.1. Also checked main 4bb458e3f2f5 and plan.md. Source review only, no live reproduction.

### Problem and use case

The [rail ejector](https://github.com/InnovativeOnlineIndustries/Dyson-Cube-Project/blob/13c01e04e324ad08d430a280e045f1399b499e6b/src/main/java/com/buuz135/dysoncubeproject/block/tile/EMRailEjectorBlockEntity.java#L106-L110) rejects night. The [receiver](https://github.com/InnovativeOnlineIndustries/Dyson-Cube-Project/blob/13c01e04e324ad08d430a280e045f1399b499e6b/src/main/java/com/buuz135/dysoncubeproject/block/tile/RayReceiverBlockEntity.java#L77) requires day. In the pinned 1.21.1 Level bytecode both predicates are false in fixed-time levels. In 0.3.28, WorldRead.dimension_is_day also returns false for both ordinary night and fixed time. This prevents distinguishing the two for an exposed machine in a custom skylit dimension.

### Proposed design

Server, read-only WorldRead. Expose DimensionType.hasFixedTime() as a DIM_FLAG_HAS_FIXED_TIME bit in dimension_flags, retaining DIM_FLAG_LOADED as the validity check. Unknown or unloaded levels stay zero. Do not load dimensions or chunks. Keep existing side and capability checks.

Test a rotating level by day and night, a fixed-time skylit level with an identical sun angle, and an absent dimension. Exercise SimHost and the native bridge and verify current flag bits remain unchanged.

### Capability / ABI impact

Unsure. An additive flag in the existing WorldRead result should need no new capability or method.

### Alternatives considered

A default clock, ceiling, skylight, raw time or observed angle does not establish fixed time. The existing daylight query plus this single bit is sufficient. No new weather query needed.

### Related issues, `plan.md` milestones, or open questions

Extends the information available alongside #4001 and #4057. [Dyson port and source audit](https://github.com/dillyyss/dyson-cube-marrow). The pinned project is a behavior reference only. The proposed implementation uses vanilla 26.4.1.

### Are you planning to open a PR?

No

### Checklist

- [x] I searched existing issues, PRs, and `plan.md` for duplicates.
- [x] This fits standalone vanilla Minecraft 26.4.1 (no Forge, NeoForge, Fabric, Quilt, Mixin, or ASM shims).

## [feat] Expose a server level pre-tick callback with its registered dimension type

### Area

SDK / API / Capabilities

### Marrow version or commit checked

v0.3.28, Blood 0.0.28, Minecraft 26.4.1. Also checked main 4bb458e3f2f5 and plan.md. Source review only, no live reproduction.

### Problem and use case

[DysonCubeProject.java lines 59-72](https://github.com/InnovativeOnlineIndustries/Dyson-Cube-Project/blob/13c01e04e324ad08d430a280e045f1399b499e6b/src/main/java/com/buuz135/dysoncubeproject/DysonCubeProject.java#L59-L72) runs once before each ticking server level with the registered overworld type. It samples consumption every four level ticks, checks milestones every 200, and refills shared sphere power before machine work. A second custom level can share that type without sharing the level ID. ServerTick runs once per server pass and WorldRead.dimension_name returns the level ID.

### Proposed design

Offer an opt-in server hook immediately before each actual ServerLevel tick. Supply the existing dim handle, the level's current game time and its registered dimension type resource ID. Represent an unbound type explicitly. Deliver once per level in host order on the owning thread, with normal capability checks and hook error handling. Never load levels or chunks for this hook.

Test two levels sharing the overworld type with distinct IDs, one other type, skipped ticks, and a level removed between passes. Verify the callback precedes block entity work and observes the pre-tick clock. Include SimHost dispatch coverage.

### Capability / ABI impact

Unsure. This would add a server hook and event payload. Existing capabilities should continue to govern operations within the callback.

### Alternatives considered

Counting dimension_list entries or sampling world_info from ServerTick cannot establish ordering around each level's block entities. Ceiling and skylight flags do not identify a registered type. A scoped callback avoids a separate type lookup API.

### Related issues, `plan.md` milestones, or open questions

#1654 covers dimension flags. #4001 covers daylight. Neither provides this scheduling boundary. [Dyson port and source audit](https://github.com/dillyyss/dyson-cube-marrow). The pinned project is a behavior reference only. The proposed implementation uses vanilla 26.4.1.

### Are you planning to open a PR?

No

### Checklist

- [x] I searched existing issues, PRs, and `plan.md` for duplicates.
- [x] This fits standalone vanilla Minecraft 26.4.1 (no Forge, NeoForge, Fabric, Quilt, Mixin, or ASM shims).

## [feat] Allow a server mod to toss a validated stack using vanilla player drop semantics

### Area

SDK / API / Capabilities

### Marrow version or commit checked

v0.3.28, Blood 0.0.28, Minecraft 26.4.1. Also checked main 4bb458e3f2f5 and plan.md. Source review only, no live reproduction.

### Problem and use case

The [machine menu](https://github.com/InnovativeOnlineIndustries/Dyson-Cube-Project/blob/13c01e04e324ad08d430a280e045f1399b499e6b/src/main/java/com/buuz135/dysoncubeproject/block/tile/EMRailEjectorBlockEntity.java#L283-L286) uses a conventional inventory container. The standalone port validates a menu-local cursor on the server. Throwing one item or a stack from a slot, or clicking outside with carried items, needs the vanilla player-directed toss, including owner attribution, motion and pickup delay.

### Proposed design

Server-only WorldWrite.player_toss(player_id: u32, stack: StackHandle) -> bool for a single stack owned by the calling mod. Resolve the real connected player and snapshot their current transform on the owning server thread. Use the vanilla non-random-direction player drop path with thrower attribution. Preserve components. Do not debit a player slot, synthesize input or accept a caller-supplied position. Enforce normal player drop restrictions, limits and checks. Reject invalid, oversized or UI-only stacks and absent, dead, synthetic or spectator players with zero mutation. Deny client and remote-session calls. Return true only on accepted delivery.

Test component round-trip, single versus full stack, correct thrower and delay, refusal with no spawn, no inventory mutation and server-only enforcement. The mod remains responsible for menu authority, its own cursor reservation and avoiding replay.

### Capability / ABI impact

Adds or changes SDK opcodes (`SDK_SCHEMA_HASH`)

### Alternatives considered

Input.drop_held targets the selected hand. menu_click addresses host menu slots. player_give only drops overflow. drop_item_ex accepts caller-specified velocity and delay but cannot reproduce a player-attributed toss.

### Related issues, `plan.md` milestones, or open questions

Related to #676 and #1239. This asks solely for player-directed item emission and leaves persistence to the mod. [Dyson port and source audit](https://github.com/dillyyss/dyson-cube-marrow). The pinned project is a behavior reference only. The proposed implementation uses vanilla 26.4.1.

### Are you planning to open a PR?

No

### Checklist

- [x] I searched existing issues, PRs, and `plan.md` for duplicates.
- [x] This fits standalone vanilla Minecraft 26.4.1 (no Forge, NeoForge, Fabric, Quilt, Mixin, or ASM shims).
