# Advanced script commands

| Opcode | ROM address | Implementation |
|---|---|---|
| `0xB2` | `0x08014108` | [GetEntityActionState](./AdvancedScriptCommands_opsB2_GetEntityActionState.c) |
| `0xB1` | `0x08014120` | [GetEntityActionValue](./AdvancedScriptCommands_opsB1_GetEntityActionValue.c) |
| `0x89` | `0x08014138` | [SetEntityEventScript](./AdvancedScriptCommands_ops89_SetEntityEventScript.c) |
| `0x8A` | `0x08014164` | [ClearEntityEventScript](./AdvancedScriptCommands_ops8A_ClearEntityEventScript.c) |
| `0xFC` | `0x0801418C` | [SetEntityMovementMode](./AdvancedScriptCommands_opsFC_SetEntityMovementMode.c) |
| `0xFD` | `0x080141A8` | [ClearEntityMovementMode](./AdvancedScriptCommands_opsFD_ClearEntityMovementMode.c) |
| `0xEF` | `0x080141C4` | [EnableScriptedNpcControl](./AdvancedScriptCommands_opsEF_EnableScriptedNpcControl.c) |
| `0xF0` | `0x080141D8` | [DisableScriptedNpcControl](./AdvancedScriptCommands_opsF0_DisableScriptedNpcControl.c) |
| `0xF4` | `0x080141EC` | [SetEntityLocation](./AdvancedScriptCommands_opsF4_SetEntityLocation.c) |
