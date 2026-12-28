# Saved player actor actions

The contiguous block begins with the saved player constructor hook; the following tool routines operate on the saved player action state. Keep the hook with this block in ROM order. The exact meaning of tool kind 14 and the end boundary remain to be verified.

- `0x0802C070`: [EmptyConstructionHook](SavedPlayerActorActions_EmptyConstructionHook.c) - empty hook called at end of saved player construction.
- `0x0802C074`: [BeginToolAction](SavedPlayerActorActions_BeginToolAction.c) - selects tool animation and sound and applies action cost with animal targeting for selected tools.
- `0x0802C5F4`: [BeginToolActionKind14](SavedPlayerActorActions_BeginToolActionKind14.c) - special tool kind 14 path sets action timer and conditionally applies cost.
- `0x0802C69C`: [AdvanceToolCharge](SavedPlayerActorActions_AdvanceToolCharge.c) - increments the charge level after twenty ticks and plays sound at level five.
- `0x0802C718`: [PrepareSelectedToolAction](SavedPlayerActorActions_PrepareSelectedToolAction.c) - maps selected tool to action and charge limit and checks terrain and water for watering cans.
- `0x0802CB60`: [ApplyMovementWithCollision](SavedPlayerActorActions_ApplyMovementWithCollision.c) - resolves entity and terrain collisions and synchronizes the mounted horse position.
- `0x0802CEEC`: [SelectActionAnimation](SavedPlayerActorActions_SelectActionAnimation.c) - selects animation from action state and updates tool overlay and horse animation.
- `0x0802D330`: [UpdateMountedInput](SavedPlayerActorActions_UpdateMountedInput.c) - processes movement and dismount input while mounted.
- `0x0802D5D8`: [HandleState6ExitInput](SavedPlayerActorActions_HandleState6ExitInput.c) - handles input transition from state 6 to state 24.
- `0x0802D67C`: [HandleToolSlotShortcutInput](SavedPlayerActorActions_HandleToolSlotShortcutInput.c) - state 5 handles tool slot cycling and event 0x3CE.
- `0x0802D740`: [HandleHeldItemShortcutInput](SavedPlayerActorActions_HandleHeldItemShortcutInput.cc) - state 4 cycles inventory and consumes eligible held food through stat callback.
- `0x0802D984`: [HandleInventoryShortcutInput](SavedPlayerActorActions_HandleInventoryShortcutInput.c) - state 3 handles inventory shortcuts and held food consumption.
- `0x0802DC28`: [UpdateToolActionInput](SavedPlayerActorActions_UpdateToolActionInput.c) - state 2 handles tool charging and facing while held and dispatches the action on release.
- `0x0802DE90`: [UpdateContextInteractionInput](SavedPlayerActorActions_UpdateContextInteractionInput.c) - state 1 handles held buttons and dispatches facing target interactions through the world.
- `0x0802E994`: [UpdateIdleInput](SavedPlayerActorActions_UpdateIdleInput.cc) - state zero handles pending actions and idle input plus footsteps and pedometer updates.
- `0x0802EE80`: [UpdateAction](SavedPlayerActorActions_UpdateAction.cc) - dispatches the player action state and advances actions using input and animation completion.
