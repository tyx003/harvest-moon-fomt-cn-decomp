# Entity sprite controller

Both constructors install vtable `0x080E5CF4` at controller offset `+4`. The update and draw routines use the same two sprite components at `+0x08` and `+0x48`. The trailing priority-mode helper is shared by derived controller draw paths. At `0x080326C8`, the code instead calls the actor constructor and installs actor vtable `0x080E5C68` at `+0x14`.

- `0x08032250`: [Construct](EntitySpriteController_Construct.c) - binds the actor and initializes its main and auxiliary sprite animators.
- `0x080322F4`: [ConstructWithPaletteTable](EntitySpriteController_ConstructWithPaletteTable.cc) - constructs the same controller with an explicit palette table.
- `0x080323A0`: [Update](EntitySpriteController_Update.c) - advances both sprite animations and updates upload flags.
- `0x08032424`: [Draw](EntitySpriteController_Draw.c) - draws the actor sprite and optional effect and shadow in camera coordinates.
- `0x08032694`: [GetActorSpritePriorityMode](EntitySpriteController_GetActorSpritePriorityMode.c) - selects a rendering mode from the map and position.
