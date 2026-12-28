# Player sprite controller accessors

ROM-order tail of the player sprite controller following the player action dispatcher. The palette flag at `+0x281` is read and cleared by the earlier controller draw method, and the resource setters write its auxiliary animation at `+0xB4`. This is not a new class. At `0x08031D34`, the code instead reads the selected animal slot from the player actor at `+0xB2`.

- `0x08031CB4`: [RequestPaletteRefresh](PlayerSpriteController_RequestPaletteRefresh.c) - sets the controller palette refresh byte at offset 0x281.
- `0x08031CC4`: [SetActorResource](PlayerSpriteController_SetActorResource.c) - sets the auxiliary animation using world archive slot 0x68.
- `0x08031CFC`: [SetItemResource](PlayerSpriteController_SetItemResource.c) - sets the auxiliary animation using world archive slot 0x64.
