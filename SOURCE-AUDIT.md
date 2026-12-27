# Standalone coverage against Dyson Cube Project 1.0.5

Reference commit 13c01e04e324ad08d430a280e045f1399b499e6b. Each row identifies the corresponding Blood files and known differences. A mapped class does not establish behavioral parity. The standalone percentage is the weighted estimate in README.md.

| Upstream class | Local implementation | Scope and open work |
| --- | --- | --- |
| Config | config | Server rules. Check extreme integer combinations and invalid settings. |
| DCPAttachments | lib, rail | Plain component values mapped by item identity. Arbitrary attachment overrides remain unsupported. |
| DCPContent | items | Component items, controllers, structure, sounds and tab. Verify live registry data. |
| DysonCubeProject | lifecycle, commands, awards, power, ports | Tick ordering, grants and commands. Detached generation and suggestions use catalog.blood. Operator feedback broadcast remains open. |
| DefaultMultiblockControllerBlock | structure, lifecycle, menu | Placement, binding, removal, and validated interaction. Growing directory with stable save offsets, replacement invalidation and independent client poses for matching slot hints. |
| EMRailEjectorControllerBlock | structure, collision | Controller shape and installation. Compare live shape selection. |
| MultiblockStructureBlock | lifecycle, collision | Split collision, child picking, removal. Check empty shape handling. |
| RayReceiverControllerBlock | structure, collision | Tall placement and shapes. Check live selection. |
| EMRailEjectorBlockEntity | rail, tracking, ports, menu | Progress, cargo, bottom extraction and launch rollback. Canonical cargo survives reloads, drops and transfers. Stack limit and custom Dyson overrides remain unsupported. Source container scatter uses a separate RNG. |
| MultiblockStructureBlockEntity | lifecycle, menu, ports | Committed child and controller removals invalidate menus and ports before loaded cleanup, including same-state replacement. Break overlay forwarding remains open. |
| RayReceiverBlockEntity | power, tracking, ports, sound | Sky, rain, migrated FE balances, partial output refunds, tracking and client timing. Custom dimensions and transfer failure handling remain open. |
| ClientSetup | render, preview, screen | Client hooks. Resource reload and host timing require comparison. |
| DCPExtraModels | render, pending-models | Six parts. Projectile model needs block/cannon, absent in both source and release. |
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
| DCPLootTableDataProvider | data, lifecycle, rail | Controller loot and cargo recovery. Container split sizes, offsets and triangular velocity are implemented with a separate random stream. |
| DCPRecipesProvider | items, data | Six recipes. Verify live recipe book and unlocks. |
| DysonComponentItem | items, lib | Four default components. See DCPAttachments. |
| MultiblockStructure | structure, lifecycle | Controller footprints, clearance, rollback and loaded chunks. |
| ClientSubscribeSphereMessage | menu, persistence | Validated session and sender. Server resolves the ID instead of accepting arbitrary IDs. |
| DysonSphereSyncMessage | menu | Four-tick refresh and initial snapshot scoped to the viewer. No unrelated sphere or subscriber records. |
| NumberUtils | screen | Grouping, ratios and suffixes. Local post-alpha build matches Java DecimalFormat at tested binary halfway cases for power and progress. Marrow 0.3.18 with Blood 0.0.25 passed 80 core checks. In-world display remains unverified. JVM locale-specific separators remain open. |
| ClientDysonSphere | screen | Current authorized menu only, cleared on world and dimension changes. Menu v6 transports verified component patches to the owner. No global client copy of private records. |
| DysonSphereProgressSavedData | persistence, commands | Indexed UUID and named operator records. Legacy detached records need a new reference to become enumerable. |
| DysonSphereStructure | lib, power | Counts, generation and consumption. Extreme integer behavior needs further comparison. |

## Multiplayer checks for a local game

1. Open a controller and one of its children from two clients. Confirm both show the same charge and energy. Verify a third player using a different machine stays unaffected.
2. With a partial stack on the cursor, close and immediately reopen. Confirm inventory plus cursor plus machine counts are conserved. Repeat across disconnect and with a full inventory.
3. Compare two named or enchanted stacks of the same item before and after a swap and reconnect. Rebind a hotbar key and swap-offhand. Try empty, occupied and incompatible slots. Check that the rail refuses unrelated items and preserves the original slot.
4. Remove a controller while two viewers are connected. Replace it at the same position. Verify both old screens close and no delayed action applies to the replacement.
5. Watch sphere values through multiple charging cycles. Inventory actions should update independently of the four-tick sphere cadence.


### Local 0.3.18 checkpoint

Menu v6 requires matching endpoints. Bit 6 flags ejector metadata after any cursor patch with a trailing two-byte cargo length. Each patch is limited to 4096 bytes. The server rejects lossy exports and unsupported overrides. Test named cargo through split, merge, disconnect, reload and teardown before live use.

Generation follows signed Java multiplication and refill. Negative balances cannot supply energy. This deliberately avoids reproducing negative transfers. The absent upstream projectile texture is excluded from scoring. No live verification or new publication.
