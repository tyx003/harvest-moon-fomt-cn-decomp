# NPC and world script commands

Names in this batch are function-level semantic classifications; several action/state fields remain provisional.

| Opcode | ROM address | Implementation |
|---|---|---|
| `0xFE` | `0x08014AAC` | [RefreshAllNpcSchedules](./NpcWorldScriptCommands_opsFE_RefreshAllNpcSchedules.c) |
| `0x5B` | `0x08014AE0` | [ChangePlayerStaminaAndFatigue](./NpcWorldScriptCommands_ops5B_ChangePlayerStaminaAndFatigue.c) |
| `0x100` | `0x08014B08` | [CreateFarmHorse](./NpcWorldScriptCommands_ops100_CreateFarmHorse.c) |
| `0x101` | `0x08014C04` | [RemoveFarmHorse](./NpcWorldScriptCommands_ops101_RemoveFarmHorse.c) |
| `0x103` | `0x08014C30` | [GetInteractingAnimalIndex](./NpcWorldScriptCommands_ops103_GetInteractingAnimalIndex.c) |
| `0x5C` | `0x08014C50` | [IsPlayerHoldingTool](./NpcWorldScriptCommands_ops5C_IsPlayerHoldingTool.c) |
| `0x110` | `0x08014C70` | [ShowLivestockNeglectDeathSummary](./NpcWorldScriptCommands_ops110_ShowLivestockNeglectDeathSummary.c) |
| `0x142` | `0x08015630` | [SetNpcAnimation](./NpcWorldScriptCommands_ops142_SetNpcAnimation.c) |
| `0x61` | `0x08015660` | [TriggerNpcAction](./NpcWorldScriptCommands_ops61_TriggerNpcAction.c) |
| `0x62` | `0x0801568C` | [ClearNpcAction](./NpcWorldScriptCommands_ops62_ClearNpcAction.c) |
| `0xD2` | `0x080156B4` | [GetNpcActionValue](./NpcWorldScriptCommands_opsD2_GetNpcActionValue.c) |
| `0x6C` | `0x080156E4` | [GetNpcStateValue0](./NpcWorldScriptCommands_ops6C_GetNpcStateValue0.c) |
| `0x6D` | `0x08015704` | [GetNpcStateValue1](./NpcWorldScriptCommands_ops6D_GetNpcStateValue1.c) |
| `0x6E` | `0x08015724` | [GetNpcStateValue2](./NpcWorldScriptCommands_ops6E_GetNpcStateValue2.c) |
| `0x134` | `0x08015744` | [SetNpcStateValue](./NpcWorldScriptCommands_ops134_SetNpcStateValue.c) |
| `0x135` | `0x08015BC4` | [RefreshNpcSchedule](./NpcWorldScriptCommands_ops135_RefreshNpcSchedule.c) |

## Inline world-state commands

These commands are implemented directly in the VM dispatcher rather than by a
separate address-named source file:

| Opcode | Classification | Behavior |
|---|---|---|
| `0x60` | `RemoveMatchingHeldArticles` | Removes matching held articles from the shipping/rucksack state and clears matching entries from the farmhouse shelf. |
| `0x12A` | `SetAllAnimalEventFlag` | Writes the supplied flag/value to the player, horse, coop animals, and barn animals. |
| `0x133` | `CountPendingWorldRecords` | Returns the number of records in the world table at `WLD + 0x2214` whose status flag is set. |
| `0x13B` | `GetCalendarValue` | Converts a script argument to the packed calendar representation and returns its value. |
| `0x13C` | `GetArticleValue` | Converts an article/item identifier and returns its packed item value. |
| `0x13D` | `GetTimeValue` | Converts a time/date script argument and returns the packed result. |
| `0x13E`–`0x143` | Reserved/no-op | These cases currently fall through to `dispatcherDone` without a native call. |
| `0x145` | `GetVmScratchValue` | Pushes the VM field at `vm + 0x358`. |
| `0x146` | `SkipMatchingToolEntries` | Iterates tool-stack entries and skips entries whose kind matches one of the excluded values. |
| `0x111` | `0x08015044` | [OpenNpcInteraction](./NpcWorldScriptCommands_ops111_OpenNpcInteraction.c) |
| `0x112` | `0x08015150` | [CloseNpcInteraction](./NpcWorldScriptCommands_ops112_CloseNpcInteraction.c) |
| `0x113` | `0x08015524` | [ResetNpcInteraction](./NpcWorldScriptCommands_ops113_ResetNpcInteraction.c) |
