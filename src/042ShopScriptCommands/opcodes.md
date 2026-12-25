# Shop script commands

Direct calls in the [event script dispatcher](../f_0803F550.cc). The resume request is a separate identifier confirmed against the matching MFOMT GameScene entry.

| Opcode | ROM address | Resume request | Implementation |
|---|---|---|---|
| `0x8C` | `0x08012B20` | `0x0A` | [OpenSupermarketPurchase](./ShopScriptCommands_ops8C_OpenSupermarketPurchase.c) |
| `0x8D` | `0x08012BC4` | `0x0B` | [OpenWonShop](./ShopScriptCommands_ops8D_OpenWonShop.c) |
| `0x8E` | `0x08012C58` | `0x0C` | [OpenCarpenterShop](./ShopScriptCommands_ops8E_OpenCarpenterShop.c) |
| `0x8F` | `0x08012CEC` | `0x0D` | [OpenBlacksmithShop](./ShopScriptCommands_ops8F_OpenBlacksmithShop.c) |
| `0x90` | `0x08012D90` | `0x0E` | [OpenClinicShop](./ShopScriptCommands_ops90_OpenClinicShop.c) |
| `0x91` | `0x08012E24` | `0x0F` | [OpenBeachCafeShop](./ShopScriptCommands_ops91_OpenBeachCafeShop.c) |
| `0x92` | `0x08012EB8` | `0x10` | [OpenYodelRanchShop](./ShopScriptCommands_ops92_OpenYodelRanchShop.c) |
| `0x93` | `0x08012F50` | `0x11` | [OpenWineryShop](./ShopScriptCommands_ops93_OpenWineryShop.c) |
| `0x94` | `0x08012FE4` | `0x12` | [OpenInnShop](./ShopScriptCommands_ops94_OpenInnShop.c) |
| `0x95` | `0x08013078` | `0x13` | [OpenPoultryFarmShop](./ShopScriptCommands_ops95_OpenPoultryFarmShop.c) |
| `0x97` | `0x080131A4` | `0x16` | [OpenGiftWrappingMenu](./ShopScriptCommands_ops97_OpenGiftWrappingMenu.c) |
