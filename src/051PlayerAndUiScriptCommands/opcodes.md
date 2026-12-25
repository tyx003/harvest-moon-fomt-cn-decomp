# Player and UI script commands

| Opcode | ROM address | Implementation |
|---|---|---|
| `0x64` | `0x08016A40` | [ClosePlayerInteraction](./PlayerUiScriptCommands_ops64_ClosePlayerInteraction.c) |
| `0x65` | `0x08016A60` | [FinishPlayerInteraction](./PlayerUiScriptCommands_ops65_FinishPlayerInteraction.c) |
| `0x66` | `0x08016ADC` | [FadeOutBgmForPlayerInteraction](./PlayerUiScriptCommands_ops66_FadeOutBgmForPlayerInteraction.c) |
| `0x67` | `0x08016B14` | [ResetPlayerInteractionState](./PlayerUiScriptCommands_ops67_ResetPlayerInteractionState.c) |
| `0x68` | `0x08016B30` | [GetPlayerInteractionMap](./PlayerUiScriptCommands_ops68_GetPlayerInteractionMap.c) |
| `0x6A` | `0x08016C10` | [PreparePlayerUiState](./PlayerUiScriptCommands_ops6A_PreparePlayerUiState.c) |
| `0x6B` | `0x08016C30` | [GetPlayerUiState](./PlayerUiScriptCommands_ops6B_GetPlayerUiState.c) |
| `0x139` | `0x08016C58` | [SetPlayerUiPosition](./PlayerUiScriptCommands_ops139_SetPlayerUiPosition.c) |
| `0x13A` | `0x08016C84` | [SetPlayerUiMode](./PlayerUiScriptCommands_ops13A_SetPlayerUiMode.c) |
| `0x76` | `0x08016CA0` | [SetPlayerInputEnabled](./PlayerUiScriptCommands_ops76_SetPlayerInputEnabled.c) |
| `0x5A` | `0x08016CC8` | [SetPlayerControlMode](./PlayerUiScriptCommands_ops5A_SetPlayerControlMode.c) |
| `0x129` | `0x08016CF4` | [StartPlayerScriptedAnimation](./PlayerUiScriptCommands_ops129_StartPlayerScriptedAnimation.c) |
| `0x12E` | `0x08016D38` | [SetPlayerScriptedAnimation](./PlayerUiScriptCommands_ops12E_SetPlayerScriptedAnimation.c) |

## Related direct-call helpers

The dispatcher also calls these address-named helpers outside the current
player/UI file group:

| Opcode | Address | Classification |
|---|---|---|
| `0x1D` | `0x08016518` | `FadeOutSceneBgmIfActive` — fades the scene player with mode `5`. |
| `0xBD`, `0xC3` | `0x08016A80` | `SetAnimalInteractionResult` — writes the result of a coop/barn lookup into the entity interaction state. |
| `0x69` | `0x08016B44` | `ClearPlayerInteractionMap` — clears the player interaction map record; the source file is not currently present as a standalone unit. |

## Nearby audio/interaction helpers

These address-named helpers sit immediately before and after the player/UI
command group but are not currently dispatched by a dedicated opcode in the
main switch:

| Address | Classification | Behavior |
|---|---|---|
| `0x080164EC` | `PlaySceneSongFromEntityState` | Reads the active entity's song value and sends it to the secondary scene player. |
| `0x08016560` | `IsSceneSongPlayerActive` | Returns the active state of the scene player at `+0xBC`. |
| `0x08016AC8` | `DispatchEntityInteractionCommand` | Forwards an argument to the entity interaction virtual callback at vtable offset `+0x3C`. |
