# NPC interaction commands

This group handles NPC interaction records, hooks, and effect/result waits.
Player-side controls live in [051](../051PlayerAndUiScriptCommands/opcodes.md);
scene BGM is [separate](../049bSceneAudio/README.md).

| Opcode | ROM address | Implementation |
|---|---|---|
| `0x11B` | `0x08016540` | [GetNpcInteractionData](./NpcInteractionCommands_ops11B_GetNpcInteractionData.c) |
| `0x12D` | `0x08016570` | [StartNpcInteraction](./NpcInteractionCommands_ops12D_StartNpcInteraction.c) |
| `0x118` | `0x080165C8` | [SetNpcInteractionParameter](./NpcInteractionCommands_ops118_SetNpcInteractionParameter.c) |
| `0x119` | `0x08016668` | [SetNpcInteractionFlag](./NpcInteractionCommands_ops119_SetNpcInteractionFlag.c) |
| `0x11A` | `0x08016890` | [GetNpcInteractionState](./NpcInteractionCommands_ops11A_GetNpcInteractionState.c) |
| `0xC7` | `0x08016938` | [SetNpcInteractionMode](./NpcInteractionCommands_opsC7_SetNpcInteractionMode.c) |
| `0xC8` | `0x08016954` | [SetNpcInteractionParameter2](./NpcInteractionCommands_opsC8_SetNpcInteractionParameter2.c) |
| `0xC9` | `0x08016970` | [RunNpcInteractionHook](./NpcInteractionCommands_opsC9_RunNpcInteractionHook.c) |
| `0xCA` | `0x08016988` | [RunNpcInteractionHook2](./NpcInteractionCommands_opsCA_RunNpcInteractionHook2.c) |
| `0x12F` | `0x080169C0` | [ShowNpcInteractionEffect](./NpcInteractionCommands_ops12F_ShowNpcInteractionEffect.c) |
| `0x130` | `0x080169DC` | [ShowNpcInteractionEffectAndWait](./NpcInteractionCommands_ops130_ShowNpcInteractionEffectAndWait.c) |
| `0x131` | `0x08016A00` | [ShowNpcInteractionResult](./NpcInteractionCommands_ops131_ShowNpcInteractionResult.c) |
| `0x132` | `0x08016A1C` | [ShowNpcInteractionResultAndWait](./NpcInteractionCommands_ops132_ShowNpcInteractionResultAndWait.c) |

## Native helper

- `0x080169A4`: [RequestMap1DUpdate](./NpcInteractionCommands_RequestMap1DUpdate.c) calls the world callback at `+0x104`. On map `0x1D` it sets the runtime flag at `+0x98`; the flag’s downstream meaning is not assumed. No direct VM opcode.
