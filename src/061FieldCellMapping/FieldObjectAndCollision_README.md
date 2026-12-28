# Field objects and collision

Address-ordered helpers for farm-cell coordinate decoding, field-object overlap selection, and pending interaction state. ABI entry names remain mapped to the original address symbols.

- `0x0801A674`: [RebuildEntitySlot](FieldObjectAndCollision_RebuildEntitySlot.cc) releases the old slot occupant, creates the eligible entity for its ID, and initializes it if creation succeeds.

- `0x0801D660`: [SuspendEntityUpdates](FieldObjectAndCollision_SuspendEntityUpdates.c). Sets the world suspension flag and tells all present entities to suspend normal updates.
- `0x0801D6DC`: [ResumeEntityUpdates](FieldObjectAndCollision_ResumeEntityUpdates.c). Clears the world suspension flag and resumes the player only under scripted NPC control, otherwise all present entities.
- `0x0801DE18`: [RecoverFarmEntityLocations](FieldObjectAndCollision_RecoverFarmEntityLocations.c). Checks farm animals and selected items for invalid map assignments or blocked terrain. Moves affected animals and the basket to fallback positions, clears affected egg and dog-ball slots, and restores the player's map if terrain checks switched maps.
- `0x0801E410`: [RepositionBlockedFarmhouseEntities](FieldObjectAndCollision_RepositionBlockedFarmhouseEntities.cc). On entering any of the three farmhouse layouts, randomly relocates selected blocked entities to layout-specific fallback positions and removes blocked eggs from the world and coop records.
- `0x0801F83C` and `0x0801F84C`: [GetEntity](FieldObjectAndCollision_GetEntity.c) and [GetEntityConst](FieldObjectAndCollision_GetEntityConst.c). Forward an entity ID to the mutable and const world entity lookup slots at vtable offsets `+0x40` and `+0x44`, respectively.
