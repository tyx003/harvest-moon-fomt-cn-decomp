# Field scene utilities

Helpers invoked by map/field object updates to refresh field graphics and map-specific message windows. Original ROM addresses remain ABI aliases.

- `0x0801D73C`: [QueueScriptRequest](FieldSceneUtilities_QueueScriptRequest.c). Forwards a field-world request to the scene script queue.
- `0x0801D8D8`: [GetSceneDmaTransferQueue](FieldSceneUtilities_GetSceneDmaTransferQueue.c). Forwards the scene transfer-queue accessor through the field-world scene reference.
- `0x0801DAAC`: [ApplyMap41To43OverlayA](FieldSceneUtilities_ApplyMap41To43OverlayA.c). Forwards to the map overlay helper for asset `0x081065C4`. On map IDs 41–43 the helper stamps the overlay at x = 25, 40 or 54 respectively and y = 15; it sets the map update flag afterward.
- `0x0801DAB8`: [ApplyMap41To43OverlayB](FieldSceneUtilities_ApplyMap41To43OverlayB.c). Forwards to the map overlay helper for asset `0x081065DC`. On map IDs 41–43 the helper stamps the overlay at x = 25, 40 or 54 respectively and y = 15; it sets the map update flag afterward.
- `0x0801DAC4`: [ApplyMap42To43Overlay1065F4](FieldSceneUtilities_ApplyMap42To43Overlay1065F4.c). Stamps asset 0x081065F4 at (11, 3) on map 42 or (19, 3) on map 43. Sets the map update flag after the map-specific branch.
- `0x0801DAD0`: [ApplyMap42To43Overlay10660C](FieldSceneUtilities_ApplyMap42To43Overlay10660C.c). Stamps asset 0x0810660C at (11, 3) on map 42 or (19, 3) on map 43. Sets the map update flag after the map-specific branch.
- `0x0801DADC`: [ApplyMap42To43Overlay106624](FieldSceneUtilities_ApplyMap42To43Overlay106624.c). Stamps asset 0x08106624 at (15, 2) on map 42 or (23, 2) on map 43. Sets the map update flag after the map-specific branch.
- `0x0801DAE8`: [ApplyMap42To43Overlay10663C](FieldSceneUtilities_ApplyMap42To43Overlay10663C.c). Stamps asset 0x0810663C at (15, 2) on map 42 or (23, 2) on map 43. Sets the map update flag after the map-specific branch.
- `0x0801DAF4`: [ApplyIndexedMapOverlay](FieldSceneUtilities_ApplyIndexedMapOverlay.c). Stamps asset 0x081067BC at an indexed position on maps 38, 39 and 65. Sets the map update flag after the map-specific branch.

- `0x0801DB00`: [ApplyIndexedMap36To37And64Overlay](FieldSceneUtilities_ApplyIndexedMap36To37And64Overlay.c). Forwards to the indexed overlay for maps 36 through 37 and 64; stamps asset 0x081067D4 and sets the map update flag.

- `0x0801DB0C`: [SetMapByte58To20](FieldSceneUtilities_SetMapByte58To20.c). Sets map state byte +0x58 to 20; its downstream purpose is not yet established.

- `0x0801DB60`: [EnableIndexedMapOverlay](FieldSceneUtilities_EnableIndexedMapOverlay.c). Sets the indexed overlay flag in save state and refreshes its map tiles.
- `0x0801DB8C`: [DisableIndexedMapOverlay](FieldSceneUtilities_DisableIndexedMapOverlay.c). Clears the indexed overlay flag in save state and refreshes its map tiles.
- `0x0801DBB8`: [ApplyMap36And37And64Overlay106C0C](FieldSceneUtilities_ApplyMap36And37And64Overlay106C0C.c). Stamps asset 0x08106C0C at x=1 on maps 36, 37 and 64. The row depends on the map and on map 37 also on the forwarded argument.
- `0x0801DBC4`: [ApplyOverlay1068F4At33x20](FieldSceneUtilities_ApplyOverlay1068F4At33x20.c). Stamps asset 0x081068F4 at tile (33, 20) and marks the map dirty.
- `0x0801DBD0`: [ApplyOverlay1068F4At33x23](FieldSceneUtilities_ApplyOverlay1068F4At33x23.c). Stamps asset 0x081068F4 at tile (33, 23) and marks the map dirty.
- `0x0801DBDC`: [RequestMap1DUpdate](FieldSceneUtilities_RequestMap1DUpdate.c). Forwards to the map callback that sets byte +0x98 when the map state ID is 0x1D.
