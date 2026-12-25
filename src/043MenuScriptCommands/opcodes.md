# Menu script commands

Calls in the [event script dispatcher](../f_0803F550.cc). Reference page, book list, and letter list share the same resume request, using a script-supplied page ID, `0x1000`, and `0x1001`, respectively.

| Opcode | ROM address | Resume request | Implementation |
|---|---|---|---|
| `0x98` | `0x08013238` | `0x17` | [ShowReferencePage](./MenuScriptCommands_ops98_ShowReferencePage.c) |
| `0x99` | `0x080132DC` | `0x17` | [OpenBookList](./MenuScriptCommands_ops99_OpenBookList.c) |
| `0x9A` | `0x08013378` | `0x17` | [OpenLetterList](./MenuScriptCommands_ops9A_OpenLetterList.c) |
| `0x9B` | `0x08013418` | `0x18` | [OpenCalendar](./MenuScriptCommands_ops9B_OpenCalendar.c) |
| `0x9C` | `0x080134AC` | `0x19` | [OpenToolChest](./MenuScriptCommands_ops9C_OpenToolChest.c) |
| `0x9D` | `0x08013540` | `0x1A` | [OpenRefrigerator](./MenuScriptCommands_ops9D_OpenRefrigerator.c) |
| `0x9E` | `0x080135D4` | `0x1B` | [OpenShelf](./MenuScriptCommands_ops9E_OpenShelf.c) |
| `0x9F` | `0x08013668` | `0x1C` | [OpenClock](./MenuScriptCommands_ops9F_OpenClock.c) |
| `0xA0` | `0x080136FC` | `0x1D` | [OpenCookingMenu](./MenuScriptCommands_opsA0_OpenCookingMenu.c) |
| `0xA1` | `0x08013794` | `0x1E` | [OpenRecipeList](./MenuScriptCommands_opsA1_OpenRecipeList.c) |

### World menu transition hooks

| Opcode | ROM address | World virtual slot | Implementation |
|---|---|---|---|
| `0xAA` | `0x08013F08` | `+0x84` | [PrepareClockMenuTransition](./MenuScriptCommands_opsAA_PrepareClockMenuTransition.c) |
| `0xAB` | `0x08013F20` | `+0x88` | [RestoreAfterClockMenu](./MenuScriptCommands_opsAB_RestoreAfterClockMenu.c) |
| `0xAC` | `0x08013F38` | `+0x8C` | [PrepareCookingMenuTransition](./MenuScriptCommands_opsAC_PrepareCookingMenuTransition.c) |
| `0xAD` | `0x08013F50` | `+0x90` | [RestoreAfterCookingMenu](./MenuScriptCommands_opsAD_RestoreAfterCookingMenu.c) |
| `0xAE` | `0x08013F68` | `+0x94` | [PrepareRecipeMenuTransition](./MenuScriptCommands_opsAE_PrepareRecipeMenuTransition.c) |
| `0xAF` | `0x08013F80` | `+0x98` | [RestoreAfterRecipeMenu](./MenuScriptCommands_opsAF_RestoreAfterRecipeMenu.c) |
