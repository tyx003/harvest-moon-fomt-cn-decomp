# Farming tutorial sprite controller

The MFoMT counterpart identifies the controller and its three resource setters. In CN, the constructor installs vtable `0x080E5A84` at `+4`; the update and draw paths use the auxiliary sprite at `+0x8C`. The interleaved actor factory remains in this continuous range, but is not a controller method. `0x0802C068` instead reads the actor motion-active byte at `+0x54` and is left for the next batch.

- `0x0802BCC0`: [FarmingTutorialSpriteController_Construct](FarmingTutorialSpriteController_Construct.c) - initializes base sprite controller and installs vtable 0x080E5A84.
- `0x0802BD34`: [FarmingTutorialSpriteController_Update](FarmingTutorialSpriteController_Update.c) - ticks base and active auxiliary sprite animations.
- `0x0802BD78`: [FarmingTutorialSpriteController_Draw](FarmingTutorialSpriteController_Draw.c) - draws auxiliary graphic and shadow with actor motion offsets then draws base sprite.
- `0x0802BFA4`: [FarmingTutorialActor_CreateActor](FarmingTutorialActor_CreateActor.c) - interleaved factory allocates 0x5C for the tutorial actor rather than the sprite controller.
- `0x0802BFBC`: [FarmingTutorialSpriteController_SetItemResourceAndIndex](FarmingTutorialSpriteController_SetItemResourceAndIndex.c) - selects archive at world slot 0x64 and saves the index at controller offset 0xCC.
- `0x0802BFF8`: [FarmingTutorialSpriteController_SetActorResource](FarmingTutorialSpriteController_SetActorResource.c) - selects archive at world slot 0x68 and resets auxiliary animation flags.
- `0x0802C030`: [FarmingTutorialSpriteController_SetItemResource](FarmingTutorialSpriteController_SetItemResource.c) - selects archive at world slot 0x64 without writing controller offset 0xCC.
