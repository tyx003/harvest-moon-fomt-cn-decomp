# Scene transition commands

Calls in the [event script dispatcher](../f_0803F550.cc). The resume request is the return-to-scene record kind, distinct from the script opcode. The town-map command constructs its transition directly.

| Opcode | ROM address | Resume request | Implementation |
|---|---|---|---|
| `0xA2` | `0x08013830` | `0x1F` | [RunGameCubeLink](./SceneTransitionCommands_opsA2_RunGameCubeLink.c) |
| `0xD3` | `0x080138C4` | `0x20` | [RunHarvestSpriteAnimalCareMinigame](./SceneTransitionCommands_opsD3_RunHarvestSpriteAnimalCareMinigame.c) |
| `0xD4` | `0x08013968` | `0x21` | [RunHarvestSpriteHarvestingMinigame](./SceneTransitionCommands_opsD4_RunHarvestSpriteHarvestingMinigame.c) |
| `0xD5` | `0x08013A0C` | `0x22` | [RunHarvestSpriteWateringMinigame](./SceneTransitionCommands_opsD5_RunHarvestSpriteWateringMinigame.c) |
| `0xA4` | `0x08013AB0` | `0x28` | [StartFarmInheritanceFlashback](./SceneTransitionCommands_opsA4_StartFarmInheritanceFlashback.c) |
| `0xA5` | `0x08013B44` | `0x2A` | [OpenRucksackMenu](./SceneTransitionCommands_opsA5_OpenRucksackMenu.c) |
| `0xA6` | `0x08013BD8` | None (map mode 0 or 2) | [OpenTownMap](./SceneTransitionCommands_opsA6_OpenTownMap.c) |
| `0xA7` | `0x08013C9C` | `0x2C` | [SelectFestivalAnimal](./SceneTransitionCommands_opsA7_SelectFestivalAnimal.c) |
| `0xA8` | `0x08013D40` | `0x2D` | [RunStaffCredits](./SceneTransitionCommands_opsA8_RunStaffCredits.c) |
| `0xA9` | `0x08013DCC` | `0x2E` | [OpenFarmingTutorial](./SceneTransitionCommands_opsA9_OpenFarmingTutorial.c) |
| `0xA3` | `0x08013E5C` | `0x2B` | [OpenNameEntry](./SceneTransitionCommands_opsA3_OpenNameEntry.c) |
