# Player and UI script commands

This group owns player-side interaction and UI/control commands. NPC interaction
records and effect/result waits live in [050](../050NpcInteractionCommands/opcodes.md).
General playback, fade, and status operations belong to [SceneAudio](../049bSceneAudio/README.md);
`0x66` remains here because it coordinates BGM with player interaction.

| Opcode | ROM address | Implementation |
|---|---|---|
| `0x64` | `0x08016A40` | [ClosePlayerInteraction](./PlayerUiScriptCommands_ops64_ClosePlayerInteraction.c) |
| `0x65` | `0x08016A60` | [FinishPlayerInteraction](./PlayerUiScriptCommands_ops65_FinishPlayerInteraction.c) |
| `0x66` | `0x08016ADC` | [FadeOutBgmForPlayerInteraction](./PlayerUiScriptCommands_ops66_FadeOutBgmForPlayerInteraction.c) |
| `0x67` | `0x08016B14` | [ResetPlayerInteractionState](./PlayerUiScriptCommands_ops67_ResetPlayerInteractionState.c) |
| `0x68` | `0x08016B30` | [GetPlayerInteractionMap](./PlayerUiScriptCommands_ops68_GetPlayerInteractionMap.c) |
| `0x69` | `0x08016B44` | [EatRandomMeal](./PlayerUiScriptCommands_ops69_EatRandomMeal.cc) |
| `0x6A` | `0x08016C10` | [PreparePlayerUiState](./PlayerUiScriptCommands_ops6A_PreparePlayerUiState.c) |
| `0x6B` | `0x08016C30` | [GetPlayerUiState](./PlayerUiScriptCommands_ops6B_GetPlayerUiState.c) |
| `0x139` | `0x08016C58` | [SetPlayerUiPosition](./PlayerUiScriptCommands_ops139_SetPlayerUiPosition.c) |
| `0x13A` | `0x08016C84` | [SetPlayerUiMode](./PlayerUiScriptCommands_ops13A_SetPlayerUiMode.c) |
| `0x76` | `0x08016CA0` | [SetPlayerInputEnabled](./PlayerUiScriptCommands_ops76_SetPlayerInputEnabled.c) |
| `0x5A` | `0x08016CC8` | [SetPlayerControlMode](./PlayerUiScriptCommands_ops5A_SetPlayerControlMode.c) |
| `0x129` | `0x08016CF4` | [StartPlayerScriptedAnimation](./PlayerUiScriptCommands_ops129_StartPlayerScriptedAnimation.c) |
| `0x12E` | `0x08016D38` | [SetPlayerScriptedAnimation](./PlayerUiScriptCommands_ops12E_SetPlayerScriptedAnimation.c) |

## Shared helpers

- `0x08016A80`: [RefreshAndSuspendAnimalEntity](./PlayerUiScriptCommands_RefreshAndSuspendAnimalEntity.c), shared by `0xBD` and `0xC3` after the coop/barn lookup.
- `0x08016AC8`: [RemoveWorldEntity](./PlayerUiScriptCommands_RemoveWorldEntity.c), a wrapper around world slot `+0x3C`; no direct VM opcode found.
