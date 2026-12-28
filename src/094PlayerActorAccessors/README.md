# Player actor accessors

ROM-order tail of the player actor, after the sprite controller accessors. The slot checks, coordinate transform and member offsets correspond to the MFoMT PlayerActor methods. The block ends at the mounted bounds helper `0x08031E10`. The next entry `0x08031E24` instead sums frame durations in an animation archive.

- `0x08031D34`: [GetSelectedAnimal](PlayerActor_GetSelectedAnimal.c) - validates selected animal slot at +0xB2 before world lookup.
- `0x08031D60`: [IsActionTargetEntityId](PlayerActor_IsActionTargetEntityId.c) - checks whether the entity ID is in slots 43 through 69.
- `0x08031D70`: [OrientOffset](PlayerActor_OrientOffset.c) - swaps or negates coordinate components according to facing.
- `0x08031DA8`: [GetHeldGraphic](PlayerActor_GetHeldGraphic.c) - returns the embedded held graphic at +0x88.
- `0x08031DAC`: [GetUpdateSuspended](PlayerActor_GetUpdateSuspended.c) - reads the update suspension byte at +0xC2.
- `0x08031DB4`: [SetUpdateSuspended](PlayerActor_SetUpdateSuspended.c) - writes the update suspension byte at +0xC2.
- `0x08031DBC`: [GetCaughtFish](PlayerActor_GetCaughtFish.c) - returns the embedded fishing result at +0x60.
- `0x08031DC0`: [GetStateFlagC1](PlayerActor_GetStateFlagC1.c) - Reads +0xC1; the flag meaning is unconfirmed.
- `0x08031DC8`: [IsPresentedItemGiftWrapped](PlayerActor_IsPresentedItemGiftWrapped.c) - Reads the wrapping flag.
- `0x08031DD0`: [GetPresentedItemId](PlayerActor_GetPresentedItemId.c) - Reads the presented item ID.
- `0x08031DD8`: [GetPresentedItemKind](PlayerActor_GetPresentedItemKind.c) - Reads the presented item kind.
- `0x08031DE0`: [GetInteractingAnimalIndex](PlayerActor_GetInteractingAnimalIndex.c) - Reads the interacting animal index.
- `0x08031DE8`: [IsHoldingTool](PlayerActor_IsHoldingTool.c) - Reads the holding-tool flag.
- `0x08031DF0`: [IsRidingHorse](PlayerActor_IsRidingHorse.c) - Checks action states 7 and 0x2D.
- `0x08031E08`: [GetActionActiveFlag](PlayerActor_GetActionActiveFlag.c) - Reads the action-active flag.
- `0x08031E10`: [GetMountedPlayerBounds](PlayerActor_GetMountedPlayerBounds.c) - Builds the mounted player rectangle.
