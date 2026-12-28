# Farm field actions

Address-ordered field routines verified from their callers:

| Address | Classification | Behavior |
|---|---|---|
| `0x0801C030` | [TillPlotAndQueueEffect](FarmFieldActions_TillPlotAndQueueEffect.c) | Tills the decoded plot and redraws it on the current map; queues an effect for result 3. |
| `0x0801C170` | [NoOpWorldCallback_0801C170](FarmFieldActions_NoOpWorldCallback_0801C170.c) | Empty world vtable callback; retained with neighboring farm actions without assuming a purpose. |
| `0x0801C174` | [SpawnPendingPlotEffects](FarmFieldActions_SpawnPendingPlotEffects.c) | Consumes pending plot effect slots and creates the corresponding scene objects. |
| `0x0801C480` | `WaterFarmFieldTile` | Applies water to one crop-grid tile, redraws soil/plant graphics, and returns the crop result code. |
| `0x0801C608` | [HitFarmPlotWithHammer](FarmFieldActions_HitFarmPlotWithHammer.c) | Hits one plot or all four cells of a large obstacle and emits effects from the result. |
| `0x0801C7B0` | [UseHammerAtLocation](FarmFieldActions_UseHammerAtLocation.c) | Converts hammer charge to power and applies it to a farm plot or field item. |
| `0x0801CA78` | [ApplyAxeToFarmPlot](FarmFieldActions_ApplyAxeToFarmPlot.cc) | Applies axe power to one plot and refreshes its tiles on the farm map. |
| `0x0801CB50` | [HitFarmPlotWithAxe](FarmFieldActions_HitFarmPlotWithAxe.c) | Hits one plot or a four-cell obstacle and handles lumber and break effects. |
| `0x0801CC90` | [UseAxeAtLocation](FarmFieldActions_UseAxeAtLocation.c) | Converts axe charge to power and strikes a farm plot or outdoor item. |
| `0x0801CD4C` | [UseAxeAcrossMap](FarmFieldActions_UseAxeAcrossMap.c) | Applies axe power across the farm grid or matching outdoor item records and posts an event on success. |
| `0x0801CE98` | `FindForagePickup` | Searches field cells for a requested forage/pickup result and fills an output record. |
| `0x0801CFD0` | [UseSickleAtLocation](FarmFieldActions_UseSickleAtLocation.c) | Cuts a farm plot with the sickle; adds barn fodder for result 1 and refreshes neighboring tiles. |
| `0x0801D190` | [WaterSoilAtLocation](FarmFieldActions_WaterSoilAtLocation.c) | Waters the decoded plot and refreshes its tiles on the current map; reports result 1. |
| `0x0801D274` | [PlantSeedsAtLocation](FarmFieldActions_PlantSeedsAtLocation.c) | Decodes a farm plot, plants seeds and refreshes the current map tile. |
| `0x0801D350` | [PickUpPlotContentsOrFieldItem](FarmFieldActions_PickUpPlotContentsOrFieldItem.c) | Picks up plot contents or falls back to the field item lookup. |
| `0x0801D440` | [PickUpFieldItemAtLocation](FarmFieldActions_PickUpFieldItemAtLocation.c) | Looks up and picks up a field item by map, season and location; clears the visible tile footprint. |
| `0x0801D544` | [PlaceArticleAtLocation](FarmFieldActions_PlaceArticleAtLocation.c) | Places a supported article on a resolved plot and redraws it on the current map. |
| `0x0801D620` | [CheckPlotArticlePlacement](FarmFieldActions_CheckPlotArticlePlacement.c) | Returns 0 if placement is allowed, 1 if blocked, or 2 if the target is outside a farm plot. |
| `0x0801DC48` | [CutNearestMatureGrass](FarmFieldActions_CutNearestMatureGrass.c) | Finds the nearest mature grass plot by squared distance; cuts it and redraws the surrounding rows when the farm map is active. |

These are field action helpers rather than event-script opcode handlers. Their
original address symbols remain as ABI aliases.
