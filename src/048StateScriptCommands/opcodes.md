# State script commands

| Opcode | ROM address | Implementation |
|---|---|---|
| `0xDB` | `0x080144CC` | [RunFrisbeeGame](./StateScriptCommands_opsDB_RunFrisbeeGame.c) |
| `0xB3` | `0x08014568` | [LightFireplaceAtLocation](./StateScriptCommands_opsB3_LightFireplaceAtLocation.c) |
| `0xB5` | `0x08014584` | [SetVaseArticleId](./StateScriptCommands_opsB5_SetVaseArticleId.c) |
| `0xB9` | `0x080145A0` | [BeginEggIncubation](./StateScriptCommands_opsB9_BeginEggIncubation.c) |
| `0x127` | `0x080145D0` | [FlashScreenColor](./StateScriptCommands_ops127_FlashScreenColor.cc) |
| `0x128` | `0x080149CC` | [RebuildMapEntitiesForNewDay](./StateScriptCommands_ops128_RebuildMapEntitiesForNewDay.c) |

[GetSceneDmaTransferQueue](./StateScriptCommands_GetSceneDmaTransferQueue.c) (`0x08014560`) is a scene rendering helper, not a VM opcode.
