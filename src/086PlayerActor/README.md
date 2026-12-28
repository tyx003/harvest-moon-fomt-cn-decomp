# PlayerActor interaction and progression

Continuous pending PlayerActor block: `0x0802A92C` through `0x0802ADE8`. The preceding inventory rank selector is separate; at `0x0802AFF4` the sprite controller installs vtable `0x080E6754` at `+4` and initializes its own held sprite and footprint storage.

- `0x0802A92C`: [GetFacingInteractionBounds](PlayerActor_GetFacingInteractionBounds.cc) — actor coordinates and directional interaction callers.
- `0x0802A9C0`: [SelectNearestAnimal](PlayerActor_SelectNearestAnimal.c) — animal slot scan and MFoMT counterpart.
- `0x0802AB14`: [RecordPedometerStep](PlayerActor_RecordPedometerStep.c) — farmer counter and MFoMT milestone counterpart.
- `0x0802AC38`: [IsTerrainBlocked](PlayerActor_IsTerrainBlocked.c) — virtual bounds and mine step-script mask; MFoMT counterpart.
- `0x0802ADE8`: [CheckMineCollectionEvents](PlayerActor_CheckMineCollectionEvents.c) — jewel exchanges and mine collection checks; MFoMT counterpart.
