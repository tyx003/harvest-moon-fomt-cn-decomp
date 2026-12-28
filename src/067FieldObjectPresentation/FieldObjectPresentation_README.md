# Field object presentation

Helpers used by the map scene to refresh object graphics and create the map-specific message window. Original address symbols remain ABI aliases.

- `0x0801D9B8`: [StartMapAnimation](FieldObjectPresentation_StartMapAnimation.c). Creates or restarts the map animation sprite in world slot +0x1058.
- `0x0801DA3C`: [ClearMapAnimation](FieldObjectPresentation_ClearMapAnimation.c). Destroys and clears the map animation sprite in world slot +0x1058.
- `0x0801EB94`: [ShowItemLanding](FieldObjectPresentation_ShowItemLanding.c). Shows the dropped item's icon on land (returning a 16-tick duration) or a splash on water (returning zero). Also handles the dropped-item friendship penalty, water offerings, and hot-spring boiled eggs.
- `0x0801F070`: [RefreshBeachHouseSprite](FieldObjectPresentation_RefreshBeachHouseSprite.cc). Selects one of four beach-house sprites according to the saved hour on map 35; clears the sprite on other maps.
- `0x0801F384`: [SetVaseArticleId](FieldObjectPresentation_SetVaseArticleId.c). Updates the farmhouse vase article and refreshes its field presentation.
- `0x0801F510`: [RefreshWinterAndFireplaceSprites](FieldObjectPresentation_RefreshWinterAndFireplaceSprites.cc). Clears both overlay slots and recreates sprites for winter or lit fireplaces on the applicable maps.
- `0x0801F85C`: [SetWeatherEffect](FieldObjectPresentation_SetWeatherEffect.cc). Replaces the scene's rain or snow particle effect; on the farm, the particle budget is reduced based on the number of entities assigned to that map.
