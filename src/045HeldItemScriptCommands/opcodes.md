# Player held-item script commands

See the [event script dispatcher](../f_0803F550.cc). The adjacent riding-state query is included with the player actor commands. Opcodes `0x47` through `0x4A` share an implementation and select food or an article, with or without wrapping.

| Opcode | ROM address | Implementation |
|---|---|---|
| `0x63` | `0x08013FE0` | [IsPlayerRidingHorse](./HeldItemScriptCommands_ops63_IsPlayerRidingHorse.c) |
| `0x4C` | `0x08014000` | [TryShipPlayerHeldItem](./HeldItemScriptCommands_ops4C_TryShipPlayerHeldItem.c) |
| `0x47` / `0x48` / `0x49` / `0x4A` | `0x08014038` | [SetPlayerHeldItem](./HeldItemScriptCommands_ops47_SetPlayerHeldItem.c) |
| `0x72` | `0x0801406C` | [GivePlayerBasket](./HeldItemScriptCommands_ops72_GivePlayerBasket.c) |
| `0x4D` | `0x08014098` | [ThrowPlayerHeldItem](./HeldItemScriptCommands_ops4D_ThrowPlayerHeldItem.c) |
| `0x45` | `0x080140C0` | [UsePlayerHeldItem](./HeldItemScriptCommands_ops45_UsePlayerHeldItem.c) |
| `0x46` | `0x080140E8` | [ClearPlayerHeldItem](./HeldItemScriptCommands_ops46_ClearPlayerHeldItem.c) |
