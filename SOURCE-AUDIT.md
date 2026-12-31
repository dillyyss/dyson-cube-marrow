# Standalone coverage against Dyson Cube Project 1.0.5

Reference commit 13c01e04e324ad08d430a280e045f1399b499e6b. Each row identifies the corresponding Blood files and known differences. A mapped class does not establish behavioral parity. The [current re-audit](PARITY-REVIEW.md) supersedes earlier scores and records known failures separately from in-game checks.

| Upstream class | Local implementation | Scope and open work |
| --- | --- | --- |
| Config | config | Server rules, signed generation and capacity, and per-item clamping after operator edits. Invalid negative energy transfers remain refused. |
| DCPAttachments | lib, rail | Two namespaced integer components with eight registered defaults. Per-stack values, explicit zero and removal control tooltips, inputs and launches. |
| DCPContent | items | Component items, controllers, structure, sounds and tab. Verify live registry data. |
| DysonCubeProject | lifecycle, commands, awards, power, ports | Tick ordering, grants and commands. Detached generation and suggestions use catalog.blood. Successful edits use command_send_success with admin broadcast. |
| DefaultMultiblockControllerBlock | structure, lifecycle, menu | Placement, binding, removal, and validated interaction. Growing directory with stable save offsets, replacement invalidation and independent client poses for matching slot hints. |
| EMRailEjectorControllerBlock | structure, collision | Controller shape and installation. Compare live shape selection. |
| MultiblockStructureBlock | lifecycle, collision | The selection, interaction and collision channels share each clipped child shape. Controller picking and removal remain linked. |
| RayReceiverControllerBlock | structure, collision | Tall placement and shapes. Check live selection. |
| EMRailEjectorBlockEntity | rail, tracking, ports, menu | Progress, cargo, bottom extraction and launch rollback. Canonical cargo survives reloads, drops and transfers. Explicit stack limits 1–99 are preserved within the 64-item slot. Other item types can carry Dyson values. Recovery uses native container drops. |
| MultiblockStructureBlockEntity | lifecycle, menu, ports | Committed child and controller removals invalidate menus and ports before loaded cleanup, including same-state replacement. Client ticks retarget independent breaker IDs from loaded children to tracked controllers. |
| RayReceiverBlockEntity | power, tracking, ports, sound | Sky, rain, migrated FE balances, partial output refunds, tracking and client timing. The server uses dimension daylight and sun angles. Interrupted external energy transfers cannot be made crash-atomic. |
| ClientSetup | render, preview, screen | Client hooks. Resource reload and host timing require comparison. |
| DCPExtraModels | render, pending-models | Two original controller bases rendered through blockstates and four instanced parts. Projectile model needs block/cannon, absent in both source and release. |
| DCPRenderTypes | preview, launch | Alpha blending, double-sided geometry and color writes. Check live reverse depth and sorting. |
| DCPShaders | shaders, Compile-Shaders.cjs | Hologram, beam and electric stages. Solar overlay intentionally omitted. |
| DysonProgressGuiAddon | screen | Information rows and beam warning. Check alignment and text tint. |
| SubscribeDysonGuiAddon | screen, menu | Active controller owner only. |
| UnsubscribeDysonGuiAddon | screen, menu | Clears explicit subscription. |
| HologramRender | preview | Both hands and boxes. Validate placement colors on all faces. |
| SkyRender | excluded | User excluded the sun overlay. |
| EMRailEjectorRender | render, launch | Beam, rings and arcs. Default strict 64-block camera radius applied. Local random stream differs. Missing cannon texture is an upstream omission. |
| RayReceiverRender | render | Lens and mount transforms. Default 64-block radius applied. Compare live pivot and lighting. |
| DCPAdvancementProvider | awards, data | Root and milestones. Server completion checks skip missing and completed milestones and award remaining criteria after revocation. Simulator covers registration changes and repeated passes. |
| DCPBlockstateProvider | items, assets | Models and resource registration. Verify live reload. |
| DCPBlockTagsProvider | data | Check mining tags against 26.4.1 tools. |
| DCPLangItemProvider | assets, screen | Six language resources. Locale and fallback behavior need comparison. |
| DCPLootTableDataProvider | data, lifecycle, rail | Controller loot and cargo recovery. Container splitting and scatter use the host level RNG via drop_container_stack. |
| DCPRecipesProvider | items, data | Six recipes. Verify live recipe book and unlocks. |
| DysonComponentItem | items, lib | Four default components. See DCPAttachments. |
| MultiblockStructure | structure, lifecycle | Controller footprints, clearance, rollback and loaded chunks. |
| ClientSubscribeSphereMessage | menu, persistence | Validated session and sender. Server resolves the ID instead of accepting arbitrary IDs. |
| DysonSphereSyncMessage | menu | Four-tick refresh and initial snapshot scoped to the viewer. No unrelated sphere or subscriber records. |
| NumberUtils | screen | Grouping, ratios and suffixes. Local post-alpha build matches Java DecimalFormat at tested binary halfway cases for power and progress. In-world display remains unverified. Panel DecimalFormat values use JVM symbols, including localized digits. |
| ClientDysonSphere | screen | Current authorized menu only, cleared on world and dimension changes. Menu v11 transports host-filtered previews to the owner. No global client copy of private records. |
| DysonSphereProgressSavedData | persistence, commands | Indexed UUID and named operator records. A world-local migration indexes detached UUIDs and names. Operator completions query the entire index by prefix. |
| DysonSphereStructure | lib, power | Counts, generation and consumption. Java signed addition, multiplication and clamping, including negative panel display and threshold checks. |

## Multiplayer checks for a local game

1. Open a controller and one of its children from two clients. Confirm both show the same charge and energy. Verify a third player using a different machine stays unaffected.
2. With a partial stack on the cursor, close and immediately reopen. Confirm inventory plus cursor plus machine counts are conserved. Repeat across disconnect and with a full inventory.
3. Compare two named or enchanted stacks of the same item before and after a swap and reconnect. Rebind a hotbar key and swap-offhand. Try empty, occupied and incompatible slots. Check that the rail refuses unrelated items and preserves the original slot.
4. Remove a controller while two viewers are connected. Replace it at the same position. Verify both old screens close and no delayed action applies to the replacement.
5. Watch sphere values through multiple charging cycles. Inventory actions should update independently of the four-tick sphere cadence.


### Local 0.3.19 checkpoint

Menu v8 requires matching endpoints. The server validates action 163 against creative mode and reads the hovered source itself. Titanium centers the translated title using measured text width. Bit 6 flags ejector metadata after any cursor patch with a trailing two-byte cargo length. Bit 5 marks reuse of acknowledged item data. A 21-byte poll can supply a signature over the session, generation, stack identities, counts and patch contents. This is a bandwidth optimization only. The server still authorizes the target and player independently. Each patch is limited to 16,384 bytes. The server rejects lossy exports and unsupported overrides. Test named cargo through split, merge, disconnect, reload and teardown before live use.

Generation follows signed Java multiplication and refill. Negative balances cannot supply energy. This deliberately avoids reproducing negative transfers. The absent upstream projectile texture is excluded from scoring. No live verification or new publication.

#### Local validation and remaining differences

The isolated Windows build uses [Marrow 0.3.20](https://github.com/MarrowMC/marrow/releases/tag/v0.3.20), Blood 0.0.25 and Minecraft 26.4.1. The 108 automated checks include 102 core checks and six model checks. Simulator coverage includes simultaneous cursor and cargo patches over 12 KB each, cache invalidation, creative cloning and survival refusal, a partial player transfer and reversal calculation, custom stack limits, command demotion, delayed poses, signed capacity, charge timing and per-item launch order. The simulator does not test GPU pixels or process crashes.

- The [host serializer](https://github.com/MarrowMC/marrow/blob/v0.3.19/host/src/mc264/java/com/marrow/mc264/Mc264StackSerializer.java) encodes max_stack_size as tagged big-endian NBT. Empty, malformed, removed or out-of-range overrides are refused. This historical 16 KiB limit was superseded in menu v10. The six unlock criteria use the native 26.4.1 recipes field.
- Player inventory writes, external FE transfers, drops and Save writes do not share a transaction. Net movement is reconciled on partial quick moves and cursor clicks. Failed recovery writes or interruption between commits still need fault testing.
- The new block_outline_boxes read and block_set_pick_item override do not forward mining cracks. Existing set_block_shape already sets the plain controller pick item. Empty channels clear the override and depend on the registered empty shape. Compare the empty upper ejector cell and lens gaps in-world.
- No equivalent found for arbitrary dimension fixed time, the level random stream, enumeration of old unindexed Save records or gamerule-aware sendSuccess operator feedback. A server-wide broadcast would disclose commands to nonoperators. Suggestion lists remain bounded to 128 words and demotion clears the per-player list at refresh.
- Check a second client joining while charging, reconnect with named cargo, limit-16 right split, controller teardown, panel tint, shader sorting and lighting against the original. A pose_v4 sample uses the server tick to reject replay while tracked. Initial acquisition still waits for the next tracker update, up to five ticks for an idle ejector.

#### Machine recovery and frame timing

- An 88-byte world-local record captures the sphere UUID, machine key, previous and proposed machine digests, absolute sphere totals and a checksum. An unchanged machine cancels the pending operation. A committed machine applies the new totals once. Identical totals on retry require only clearing the record. Recovery runs before directory access, sphere access and generation. A conflict or invalid record blocks those paths to avoid overwriting either side. Preserve the world and inspect the affected records before attempting repairs. Older builds do not understand this recovery record.
- This covers ejector launches and energy credited from the sphere to a receiver within Dyson's own save. It depends on Marrow's save snapshots. Simulated reloads and injected interruptions do not establish disk durability. External port calls, player inventory changes and item entity spawns have no shared commit or operation receipt. Replaying them could duplicate items or energy.
- Receiver pitch and ejector pitch/yaw persist by position, dimension, type, owner and directory slot. New placements initialize their own angles. World reload clears transient ejector cooldown while retaining charge, ramp, launch time and cargo. Target angles are recomputed each tick. Validate reload while moving, freeze and resume, then test a second viewer joining during charge.
- Launch effects now take partial ticks from the active frame's CameraPose. Ui.delta_tracker is scoped to HUD extraction. The simulator verifies beam, shock and charge draw submission with no HUD frame, including dimension rejection. It does not render pixels.
- Stable 0.3.19 provides server-only set_block_destroy_progress and local-player-only break_progress. The source reads the client renderer's full breaking map and redirects each breaker ID to its controller. The available pair cannot reproduce that behavior. Similarly, command permission levels and game_rule_bool do not provide the command source's operator recipient filter or its localized admin feedback path.

## Local changes after 0.0.2

Indexed translation arguments and escaped percent signs are covered by simulator checks. Menu updates preserve drag selections across energy changes and cancel distribution when the held stack changes. Test with a second client under latency. These changes are local and do not affect registry availability.

## Local Marrow 0.3.20 audit

An expired pose retains its server tick until the slot is reused or the client changes world or dimension. A repeated charge snapshot cannot replay its sound during that interval. The regression covers a changed lookup hint, an older packet, a newer packet and a fresh world at tick zero. A recycled slot has no history for the displaced machine. No extra per-position history is allocated.

- Checked Java generation and refill against the signed 32-bit multiply, add and minimum. At the accepted positive configuration limits, ceiling division and the 64-item ramp cost fit the existing wide intermediates. The Java ejector uses Math.pow and double arithmetic. Negative capacity or energy caused by overflow remains clamped at unsigned transfer boundaries. Exact negative transfers would violate conservation.
- The SDK has no JVM formatting-locale or DecimalFormat symbols service. Minecraft translation selection alone cannot determine the user's numeric separators.
- Full break overlays still need client breaker IDs and stages. Custom daylight needs the dimension's fixed or dynamic clock. Exact drops need level RNG access. Operator broadcast needs command-source recipient filtering and localized feedback.
- No in-world verification, installation or publication of this checkpoint.

## Local 0.0.3 on Marrow 0.3.26 and Blood 0.0.26

This section supersedes older SDK notes above. Build-Local.ps1 passed 107 core checks and 113 including the six generated model checks, strict wiring, asset validation, release compilation, content inspection and byte comparisons of all six shader modules. No gameplay verification, installation or publication.

- The receiver asks dimension_is_day for the actual level. SimHost verifies a custom level whose daylight contradicts the raw clock. Ejector charging still needs a solar angle as well as daylight. Unknown custom clocks fail closed. The default clock and daylight boolean alone cannot identify an arbitrary sky angle.
- Cargo recovery saves an empty record first, calls drop_container_stack once with the original components and restores on zero acceptance. Tests cover refusal and a single successful retry. This change concerns cargo only. Electric effects still have their own random stream.
- Level-four commands send escaped literal components via command_send_success with admin feedback enabled. Host permission and source checks apply. The panel uses number_format_symbols for Java DecimalFormat values, including grouping, minus signs, decimal separators and localized digits. Short unscaled NumberUtils values keep Java integer spelling.
- Menu v9 carries increasing action IDs. The server checks player UUID, active generation, target, permissions and reach before applying an action. High water marks cover the latest generation per player in a bounded 1,024-entry world-local table. They expire on eviction or world reload. Polls do not consume IDs. Committed player transfers request a cooldown-limited player_save. Refusal to queue a save never retries the transfer. This cannot make separate saves crash-atomic.
- The original MultiblockStructureBlockEntity.clientTick moves each active breaker entry from the child to the controller on that client. WorldRead.breaking_overlays reads it, but WorldWrite.set_block_destroy_progress is server-only. A separate mesh cannot remove the original entry or redirect vanilla resource-pack rendering. A scoped client-side retarget of an existing breaker entry is still needed. No client-authoritative broadcasts were added.

Idle ejectors now emit a pose every server tick on the controller chunk tracking channel. A six-tick simulator check verifies the packet size, idle state and consecutive timestamps. A client still needs the actual controller loaded before accepting a pose. Network framing, packet loss and large installations with more than 128 simultaneous pose messages per client tick require live checks.

## Historical menu v10 checkpoint

Marrow 0.3.26 and Blood 0.0.26 for MC 26.4.1. The release build passed 110 core and six generated model checks including cached results. Six packaged shader binaries verified. No gameplay validation in this pass.

- The private server record uses component_read and verifies a lossless component_merge round trip. Only component_export supplies preview bytes. SimHost cannot prove live recursive loot seed filtering. Confirm with a nested loot-bearing stack on an isolated server.
- Legacy cargo records retain their 64-byte header. A length of 65535 introduces a 32-bit length before the patch. Menu cargo has the corresponding extended footer. Each canonical patch and preview is bounded at 262144 bytes. Unsupported replacements fail before overwriting the existing stack.
- Each authorized poll returns at most one page of 32752 data bytes with a 74-byte header. The viewer tracks one assembly per open menu. Token, ordering, length and content digest checks precede display. Tests cover two 82 KB items, reordered and duplicate pages, corruption and retry, persistence at the exact limit and rejection one byte above it.
- Manual checks still include latency with two players, reconnect during transfer, visual comparisons, and actual host save and reload. Separate player, machine and external energy writes remain vulnerable to abrupt process failure. [#4003](https://github.com/MarrowMC/marrow/issues/4003) was declined. Retain reservation, compensation, save requests and replay checks.

### Historical 0.3.26 SDK boundaries

- [#4055](https://github.com/MarrowMC/marrow/issues/4055) Read-only mining overlays cannot retarget an existing child crack on the client.
- [#4057](https://github.com/MarrowMC/marrow/issues/4057) Server solar angle for custom level timelines merged in PR 4061 for 0.3.27. The 0.3.26 release cannot query this angle.
- [#4058](https://github.com/MarrowMC/marrow/issues/4058) Custom integer item component registration and effective defaults for upstream attachment overrides.
- [#4060](https://github.com/MarrowMC/marrow/issues/4060) Detached records from before indexing cannot be discovered without a known key. New saves maintain their own catalog.
- [#4062](https://github.com/MarrowMC/marrow/issues/4062) Static suggestions permit 128 words per argument. Prefix-aware lookup is needed for larger catalogs.
- [#4063](https://github.com/MarrowMC/marrow/issues/4063) The client item intern ceiling is 256 KiB. The decision to cap raw server patches at the same size is local and conservative.
- [#4064](https://github.com/MarrowMC/marrow/issues/4064) Charge arcs use a separate random stream. Exact client level visual draws are unavailable.


## 0.0.4 implementation audit on stable Marrow 0.3.27

Requested change to targeting. The child block has a full default outline and raycast shape so server outline rays and client targeting agree. Per-position client shapes override that default for outline, interaction and collision together. The upper ejector cell has no static geometry. It retains the fallback click target with the vanilla cube outline suppressed while targeted. The two controllers retain their own shape definitions. Simulator tests exercise the interaction handler on 11 ejector cells and 17 receiver cells. A separate test checks the serialized shape channels. Reach, claims, controller identity and structure integrity remain mandatory. In Minecraft, aim at the receiver rim from below and check the shallow stepped outline. Test the separated lens supports, the ejector corner and upper barrel. Check that moving to a normal block immediately restores its outline. Right-click the solid model parts and check walking collision.

The six SDK requests implemented by Marrow are wired into this local build. Both endpoints require menu v11. The pose channel is unchanged. The 0.0.3 release remains public.

- [#4055](https://github.com/MarrowMC/marrow/issues/4055) forwards active client cracks only for a tracked footprint with a loaded controller and a real structure child. Tests cover two breakers, cancellation and unrelated positions.
- [#4057](https://github.com/MarrowMC/marrow/issues/4057) supplies the effective server angle for aiming and charge eligibility, independently of the daylight predicate. Simulator coverage includes a custom dimension with an offset angle.
- [#4058](https://github.com/MarrowMC/marrow/issues/4058) supplies the two integer definitions and all eight defaults. A tagged vanilla egg test covers simulated versus committed insertion, the host stack limit, item identity, saved checksum corruption, preview and exact extraction. The new trailer stores the item hash and stack limit inside the checksum.
- [#4060](https://github.com/MarrowMC/marrow/issues/4060) enables legacy recovery. Finish reading the key cursor before any index mutation. Validate record kind, magic, identity and recomputed key. Retain existing entries, retry incomplete indexing, and mark successful migrations once per world. Scans are capped at 4096 pages of 256 keys and 65536 sphere identities.
- [#4062](https://github.com/MarrowMC/marrow/issues/4062) replaces periodic static suggestions with an authorized argument callback. Tests cover a matching name after 129 UUIDs, quoted spaces and permission loss. The SDK still limits each reply to 128 words of 128 bytes. Prefix folding covers ASCII.
- [#4063](https://github.com/MarrowMC/marrow/issues/4063) provides ephemeral menu handles up to 1 MiB. The server retains the original data and sends only host-filtered previews. Tests include two simultaneous 280 KB patches, reordered and corrupt pages, clean retry and a single 1 MiB patch. A handle grants no server authority.

Two differences remain. [#4064](https://github.com/MarrowMC/marrow/issues/4064) was declined because the client level stream is nondeterministic and unsafe to share. The local 48-bit generator reproduces the distribution. [#4003](https://github.com/MarrowMC/marrow/issues/4003) was declined because separate saves and external transfers cannot be committed atomically across a process crash. Keep backups.

Before live use compare the GUI and shaders against upstream, mine a child with two players, exercise the ejector on a custom clock, reconnect with a large tagged stack and reload a copy of a pre-index world. Verify filtered previews with private loot data on a real host. Dylan handles in-world testing.

## Receiver rendering follow-up, local 0.0.4

RayReceiverRender in the pinned 1.0.5 source draws a cyan holo_hex sheet at controller Y + 2.3 and four column sides from Y + 2.5 to Y + 3.75. The placed receiver now uses that fragment shader with the original 0.75 scale, clock, face winding and vertex tints, independent of the held-item preview. The in-game title is Dyson Cube Project. The mod ID and upstream notices remain intact.

Marrow 0.3.27 passed 121 core checks and six generated model checks. Both new SPIR-V assets were verified in the clot and a restricted rebuild from the packed layers succeeded. All 48 plate face UV rectangles sample opaque texels at native resolution. This does not establish in-game depth behavior. Compare the rim from above and below with the crosshair on and off the rim, check for missing metal faces, and verify the animated hex sheet and column with an empty hand.

For tracked raised receiver cells only, suppress the vanilla hover overlay and draw depth-tested, non-additive lines on the clipped shape boxes in the world render pass. The railgun and stationary bases retain their previous handling. The renderer traces the union of the clipped boxes. The outer rim seam regression passes on all sides and corners. Check the visible result and crosshair changes in game. The reported sky-coloured hover artifact still needs visual confirmation. The updated build passed 123 core checks plus six model checks. The previous build also passed a restricted packed-source rebuild.
