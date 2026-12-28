# ItemRecordSpriteController

The owner factory at `0x08037C30` allocates `0x58` bytes. The constructor installs `0x080E6870`; the table points to timer and drawing overrides. The owner append routine calls the timer setter, the update decrements it, and drawing shifts the sprite up by two pixels while it is nonzero. `0x08037DBC` installs a separate AEntity-derived vtable at object offset `+0x14`, outside this block. The original class name is unconfirmed.

| Address | Function | Evidence |
|---|---|---|
| `0x08037C84` | `ItemRecordSpriteController_Construct` | initializes owner sprite resources and clears the drawing offset timer |
| `0x08037CF4` | `ItemRecordSpriteController_TickOffsetTimer` | decrements the timer at 0x54 when nonzero |
| `0x08037D08` | `ItemRecordSpriteController_StartOffsetTimer` | sets the timer at 0x54 to ten |
| `0x08037D10` | `ItemRecordSpriteController_Draw` | draws the owner sprite with a temporary two-pixel vertical offset and uploads pending sprite data |
