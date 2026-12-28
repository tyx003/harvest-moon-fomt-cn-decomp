# Field palette cache

These field-world callbacks manage the sprite palette cache beginning at world offset `+0x19C`, consumed by [FieldSceneRuntime_Draw](../053FieldSceneRuntime/FieldSceneRuntime_Draw.cc). They do not perform collision queries or decode farm cells.

| ROM address | Implementation | Behavior |
|---|---|---|
| `0x0801B354` | [SelectPaletteSlot](FieldPaletteCache_SelectPaletteSlot.c) | Selects fixed slots for known palette IDs and map conditions, or reserves a free slot from the applicable range. |
| `0x0801B77C` | [SetPaletteSlotColors](FieldPaletteCache_SetPaletteSlotColors.c) | Stores the base 16-color palette, marks it dirty, and, where applicable, prepares and blends lighting variants for upload by the renderer. |
