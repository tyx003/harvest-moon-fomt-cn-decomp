# 040：事件脚本命令

本目录仅合并原 040–045 六组源码。以下按 opcode 数值升序排列；文件名和链接顺序不变。多条指令可共用同一实现。此表不是[分发器](../f_0803F550.cc)的完整指令集。

无独立 opcode 的辅助函数：[FieldScriptCommands_EnqueueScriptRequest](./FieldScriptCommands_EnqueueScriptRequest.c)（`0x080129F4`），按模式将脚本请求写入场景队列。

| Opcode | ROM 地址 | 实现 | 用途 |
|---|---|---|---|
| `0x02` | `0x08011F34` | [Opcode02_SetEntityPosition](./ops02_ScriptEntityOps_SetEntityPosition.c) | 把指定实体放到当前地图的 `(x, y)`；角色类实体同时设置朝向。 |
| `0x03` | `0x08011F74` | [Opcode03_GetEntityX](./ops03_ScriptEntityOps_GetEntityX.c) | 读取 X 像素坐标；找不到实体时返回 `0`。 |
| `0x04` | `0x08011F94` | [Opcode04_GetEntityY](./ops04_ScriptEntityOps_GetEntityY.c) | 读取 Y 像素坐标；找不到实体时返回 `0`。 |
| `0x05` | `0x08011FB4` | [Opcode05_SetEntityFacing](./ops05_ScriptEntityOps_SetEntityFacing.c) | 设置角色朝向；朝向有变化时刷新精灵动画。 |
| `0x06` | `0x08011FE4` | [Opcode06_GetEntityFacing](./ops06_ScriptEntityOps_GetEntityFacing.c) | 读取角色朝向；找不到实体时返回 `0`。 |
| `0x07` | `0x08012024` | [Opcode07_SetEntitySpritePriority](./ops07_ScriptEntityOps_SetEntitySpritePriority.c) | 设置角色的精灵绘制优先级。 |
| `0x08` | `0x08012044` | [Opcode08_MoveEntityXTo](./ops08_ScriptEntityOps_MoveEntityXTo.c) | 沿 X 轴移动到绝对目标坐标。`0x08` 的速度是整数，`0x09` 直接传入 16.16 定点速度。 |
| `0x09` | `0x08012044` | [Opcode08_MoveEntityXTo](./ops08_ScriptEntityOps_MoveEntityXTo.c) | 沿 X 轴移动到绝对目标坐标。`0x08` 的速度是整数，`0x09` 直接传入 16.16 定点速度。 |
| `0x0A` | `0x0801206C` | [Opcode0A_MoveEntityYTo](./ops0A_ScriptEntityOps_MoveEntityYTo.c) | 沿 Y 轴移动到绝对目标坐标。`0x0A` 的速度是整数，`0x0B` 直接传入 16.16 定点速度。 |
| `0x0B` | `0x0801206C` | [Opcode0A_MoveEntityYTo](./ops0A_ScriptEntityOps_MoveEntityYTo.c) | 沿 Y 轴移动到绝对目标坐标。`0x0A` 的速度是整数，`0x0B` 直接传入 16.16 定点速度。 |
| `0x0C` | `0x08012094` | [Opcode0C_WaitForEntityMovement](./ops0C_ScriptEntityOps_WaitForEntityMovement.c) | 等待指定实体移动完成，再继续执行脚本。 |
| `0x0D` | `0x080120BC` | [Opcode0D_SetEntityAnimation](./ops0D_ScriptEntityOps_SetEntityAnimation.c) | 设置角色的基础动画 ID，沿用当前朝向。 |
| `0x0E` | `0x080120E8` | [Opcode0E_IgnoreScriptArgument](./ops0E_ScriptEntityOps_IgnoreScriptArgument.c) | 分发器弹出一个参数；函数体为空。 |
| `0x0F` | `0x080120EC` | [Opcode0F_MoveEntityOffMap](./ops0F_ScriptEntityOps_MoveEntityOffMap.c) | 将实体的地图设为 `MAP_NONE`，不销毁实体。 |
| `0x10` | `0x0801218C` | [Opcode10_SetEntityAuxRenderProfile](./ops10_ScriptEntityOps_SetEntityAuxRenderProfile.c) | 设置附加精灵的渲染配置编号。 |
| `0x11` | `0x08012144` | [Opcode11_ShowEntityEmote](./ops11_ScriptEntityOps_ShowEntityEmote.c) | 播放角色表情动画；最后一个参数决定是否持续显示。 |
| `0x12` | `0x08012170` | [Opcode12_HideEntityEmote](./ops12_ScriptEntityOps_HideEntityEmote.c) | 关闭角色表情动画。 |
| `0x13` | — | [分发器内联](../f_0803F550.cc) | 返回相反朝向（0 ↔ 1，2 ↔ 3），其他值返回 1。 |
| `0x14` | `0x08012004` | [Opcode14_GetEntityMapId](./ops14_ScriptEntityOps_GetEntityMapId.c) | 读取实体所在地图；找不到实体时返回 `MAP_NONE`（`0x234`）。 |
| `0x15` | `0x0801210C` | [Opcode15_ShowHarvestSpriteEffectAtOffset](./ops15_ScriptEntityOps_ShowHarvestSpriteEffectAtOffset.c) | 在收获精灵位置加上 `(dx, dy)` 的地方播放效果，不移动精灵。 |
| `0x16` | `0x080121B0` | [Opcode16_ChangeMap](./ops16_ScriptEntityOps_ChangeMap.c) | 按地图 ID 和 `(x, y)` 换图，并刷新 NPC 日程相关状态。 |
| `0x17` | `0x0801225C` | [Opcode17_PanCameraTo](./ops17_ScriptEntityOps_PanCameraTo.c) | 让镜头以指定速度移向 `(x, y)`。 |
| `0x18` | `0x08012274` | [Opcode18_WaitForCameraMovement](./ops18_ScriptEntityOps_WaitForCameraMovement.c) | 如果镜头仍在移动，就暂停脚本直到移动完成。 |
| `0x19` | `0x0801229C` | [`ops19_PlayBgmWithParameters`](./ops19_FieldScriptCommands_PlayBgmWithParameters.c) | 分发器传入默认播放参数。 |
| `0x1A` | `0x08012324` | [`ops1A_StopBgm`](./ops1A_FieldScriptCommands_StopBgm.c) | 停止场景 BGM 播放器。 |
| `0x1B` | `0x08012334` | [`ops1B_PlaySongOnAvailablePlayer`](./ops1B_FieldScriptCommands_PlaySongOnAvailablePlayer.c) | 选择播放器并按模式播放。 |
| `0x1C` | `0x08012394` | [`ops1C_StopAllPlayers`](./ops1C_FieldScriptCommands_StopAllPlayers.c) | 停止全部播放器。 |
| `0x1E` | `0x080124BC` | [`ops1E_DestroyDialogueWindow`](./ops1E_FieldScriptCommands_DestroyDialogueWindow.c) | 销毁对话窗口及关联对象。 |
| `0x1F` | `0x080123A0` | [`ops1F_OpenDialogueWindow`](./ops1F_FieldScriptCommands_OpenDialogueWindow.c) | 创建或打开对话窗口。 |
| `0x20` | `0x08012528` | [`ops20_CloseDialogueWindow`](./ops20_FieldScriptCommands_CloseDialogueWindow.c) | 请求关闭对话窗口。 |
| `0x21` | `0x0801255C` | [`ops21_ShowDialogueText`](./ops21_FieldScriptCommands_ShowDialogueText.c) | 显示对话文本；标志为 `0x100` |
| `0x22` | `0x0801255C` | [`ops21_ShowDialogueText`](./ops21_FieldScriptCommands_ShowDialogueText.c) | 显示对话文本；标志为 `0x40` |
| `0x23` | `0x0801255C` | [`ops21_ShowDialogueText`](./ops21_FieldScriptCommands_ShowDialogueText.c) | 显示对话文本；标志为 `0` |
| `0x24` | `0x08012730` | [`ops24_ShowNumberedChoices`](./ops24_FieldScriptCommands_ShowNumberedChoices.c) | 显示选择框，传入 3 个字符串 |
| `0x25` | `0x08012730` | [`ops24_ShowNumberedChoices`](./ops24_FieldScriptCommands_ShowNumberedChoices.c) | 显示选择框，传入 4 个字符串 |
| `0x26` | `0x08012730` | [`ops24_ShowNumberedChoices`](./ops24_FieldScriptCommands_ShowNumberedChoices.c) | 显示选择框，传入 5 个字符串 |
| `0x27` | `0x080127A0` | [`ops27_ShowChoices`](./ops27_FieldScriptCommands_ShowChoices.c) | 显示选择框，传入 2 个字符串 |
| `0x28` | `0x080127A0` | [`ops27_ShowChoices`](./ops27_FieldScriptCommands_ShowChoices.c) | 显示选择框，传入 3 个字符串 |
| `0x29` | `0x080127A0` | [`ops27_ShowChoices`](./ops27_FieldScriptCommands_ShowChoices.c) | 显示选择框，传入 4 个字符串 |
| `0x2A` | `0x080127A0` | [`ops27_ShowChoices`](./ops27_FieldScriptCommands_ShowChoices.c) | 显示选择框，传入 5 个字符串 |
| `0x2B` | `0x080127A0` | [`ops27_ShowChoices`](./ops27_FieldScriptCommands_ShowChoices.c) | 显示选择框，传入 6 个字符串 |
| `0x2C` | `0x080125B4` | [`ops2C_SetDialogueNpcLabel`](./ops2C_FieldScriptCommands_SetDialogueNpcLabel.c) | 按 NPC 索引设置标签。 |
| `0x2D` | `0x080125F0` | [`ops2D_SetDialogueLabel`](./ops2D_FieldScriptCommands_SetDialogueLabel.c) | 使用脚本字符串设置标签。 |
| `0x2E` | `0x0801261C` | [`ops2E_ClearDialogueLabel`](./ops2E_FieldScriptCommands_ClearDialogueLabel.c) | 清除标签。 |
| `0x2F` | `0x08012630` | [`ops2F_SetDialogueIndicator`](./ops2F_FieldScriptCommands_SetDialogueIndicator.c) | 设置对话指示器。 |
| `0x30` | `0x0801265C` | [`ops30_ClearDialogueIndicator`](./ops30_FieldScriptCommands_ClearDialogueIndicator.c) | 清除对话指示器。 |
| `0x31` | `0x08012670` | [`ops31_SetDialogueAffectionLevel`](./ops31_FieldScriptCommands_SetDialogueAffectionLevel.c) | 按 NPC 好感度设置显示等级。 |
| `0x32` | `0x0801271C` | [`ops32_ClearDialogueAffectionLevel`](./ops32_FieldScriptCommands_ClearDialogueAffectionLevel.c) | 清除好感等级显示。 |
| `0x33` | `0x0801284C` | [`ops33_BeginScreenTransition`](./ops33_FieldScriptCommands_BeginScreenTransition.c) | 启动屏幕转场，末两个标志为 `(1,1)` |
| `0x34` | `0x0801284C` | [`ops33_BeginScreenTransition`](./ops33_FieldScriptCommands_BeginScreenTransition.c) | 启动屏幕转场，末两个标志为 `(0,1)` |
| `0x35` | `0x0801284C` | [`ops33_BeginScreenTransition`](./ops33_FieldScriptCommands_BeginScreenTransition.c) | 启动屏幕转场，末两个标志为 `(0,0)` |
| `0x36` | `0x08012A7C` | [`ops36_SetPendingSceneValue`](./ops36_FieldScriptCommands_SetPendingSceneValue.c) | 写入场景计数器；场景更新将其逐帧减至零。 |
| `0x37` | `0x080129D4` | [`ops37_ResetScriptSceneState`](./ops37_FieldScriptCommands_ResetScriptSceneState.c) | 重置脚本场景状态。 |
| `0x38` | `0x08012974` | [`ops38_SetDialogueTextArgument`](./ops38_FieldScriptCommands_SetDialogueTextArgument.c) | 使用默认模式 `0`。 |
| `0x39` | `0x080129AC` | [`ops39_SetDialogueTextArgumentWithMode`](./ops39_FieldScriptCommands_SetDialogueTextArgumentWithMode.c) | 使用脚本指定的模式。 |
| `0x3A` | `0x0801299C` | [`ops3A_ForwardDialogueStringArgument`](./ops3A_FieldScriptCommands_ForwardDialogueStringArgument.c) | 设置对话文本变量为脚本指定的字符串 |
| `0x45` | `0x080140C0` | [UsePlayerHeldItem](./ops45_HeldItemScriptCommands_UsePlayerHeldItem.c) | 使用手持物 |
| `0x46` | `0x080140E8` | [ClearPlayerHeldItem](./ops46_HeldItemScriptCommands_ClearPlayerHeldItem.c) | 清除手持物 |
| `0x47` | `0x08014038` | [SetPlayerHeldItem](./ops47_HeldItemScriptCommands_SetPlayerHeldItem.c) | 手持指定食物（未包装） |
| `0x48` | `0x08014038` | [SetPlayerHeldItem](./ops47_HeldItemScriptCommands_SetPlayerHeldItem.c) | 手持指定物品（未包装） |
| `0x49` | `0x08014038` | [SetPlayerHeldItem](./ops47_HeldItemScriptCommands_SetPlayerHeldItem.c) | 手持指定食物（包装） |
| `0x4A` | `0x08014038` | [SetPlayerHeldItem](./ops47_HeldItemScriptCommands_SetPlayerHeldItem.c) | 手持指定物品（包装） |
| `0x4C` | `0x08014000` | [TryShipPlayerHeldItem](./ops4C_HeldItemScriptCommands_TryShipPlayerHeldItem.c) | 尝试出货手持物，将结果压栈 |
| `0x4D` | `0x08014098` | [ThrowPlayerHeldItem](./ops4D_HeldItemScriptCommands_ThrowPlayerHeldItem.c) | 投掷手持物 |
| `0x63` | `0x08013FE0` | [IsPlayerRidingHorse](./ops63_HeldItemScriptCommands_IsPlayerRidingHorse.c) | 查询骑马状态并压栈 |
| `0x72` | `0x0801406C` | [GivePlayerBasket](./ops72_HeldItemScriptCommands_GivePlayerBasket.c) | 给玩家篮子 |
| `0x8B` | `0x08012A8C` | [`ops8B_QueueSceneRequest09`](./ops8B_FieldScriptCommands_QueueSceneRequest09.c) | 创建类型为 `0x09` 的场景请求；它与操作码 `0x8B` 是两个不同的编号。 |
| `0x8C` | `0x08012B20` | [OpenSupermarketPurchase](./ops8C_ShopScriptCommands_OpenSupermarketPurchase.c) | 打开超市指定商品购买界面；场景返回请求 `0x0A` |
| `0x8D` | `0x08012BC4` | [OpenWonShop](./ops8D_ShopScriptCommands_OpenWonShop.c) | 打开霍安商店；场景返回请求 `0x0B` |
| `0x8E` | `0x08012C58` | [OpenCarpenterShop](./ops8E_ShopScriptCommands_OpenCarpenterShop.c) | 打开木工店；场景返回请求 `0x0C` |
| `0x8F` | `0x08012CEC` | [OpenBlacksmithShop](./ops8F_ShopScriptCommands_OpenBlacksmithShop.c) | 打开锻冶屋；场景返回请求 `0x0D` |
| `0x90` | `0x08012D90` | [OpenClinicShop](./ops90_ShopScriptCommands_OpenClinicShop.c) | 打开诊所商店；场景返回请求 `0x0E` |
| `0x91` | `0x08012E24` | [OpenBeachCafeShop](./ops91_ShopScriptCommands_OpenBeachCafeShop.c) | 打开海边咖啡店商店；场景返回请求 `0x0F` |
| `0x92` | `0x08012EB8` | [OpenYodelRanchShop](./ops92_ShopScriptCommands_OpenYodelRanchShop.c) | 打开约德尔牧场商店；场景返回请求 `0x10` |
| `0x93` | `0x08012F50` | [OpenWineryShop](./ops93_ShopScriptCommands_OpenWineryShop.c) | 打开酒庄商店；场景返回请求 `0x11` |
| `0x94` | `0x08012FE4` | [OpenInnShop](./ops94_ShopScriptCommands_OpenInnShop.c) | 打开旅馆商店；场景返回请求 `0x12` |
| `0x95` | `0x08013078` | [OpenPoultryFarmShop](./ops95_ShopScriptCommands_OpenPoultryFarmShop.c) | 打开养鸡场商店；场景返回请求 `0x13` |
| `0x96` | `0x08013110` | [OpenSpecialMerchantShop](./ops96_ShopScriptCommands_OpenSpecialMerchantShop.c) | 打开特殊商人商店；场景返回请求 `0x15`。 |
| `0x97` | `0x080131A4` | [OpenGiftWrappingMenu](./ops97_ShopScriptCommands_OpenGiftWrappingMenu.c) | 打开礼品包装菜单；场景返回请求 `0x16` |
| `0x98` | `0x08013238` | [ShowReferencePage](./ops98_MenuScriptCommands_ShowReferencePage.c) | 打开指定资料页；场景返回请求 `0x17` |
| `0x99` | `0x080132DC` | [OpenBookList](./ops99_MenuScriptCommands_OpenBookList.c) | 打开书籍列表；场景返回请求 `0x17` |
| `0x9A` | `0x08013378` | [OpenLetterList](./ops9A_MenuScriptCommands_OpenLetterList.c) | 打开信件列表；场景返回请求 `0x17` |
| `0x9B` | `0x08013418` | [OpenCalendar](./ops9B_MenuScriptCommands_OpenCalendar.c) | 打开日历；场景返回请求 `0x18` |
| `0x9C` | `0x080134AC` | [OpenToolChest](./ops9C_MenuScriptCommands_OpenToolChest.c) | 打开工具箱；场景返回请求 `0x19` |
| `0x9D` | `0x08013540` | [OpenRefrigerator](./ops9D_MenuScriptCommands_OpenRefrigerator.c) | 打开冰箱；场景返回请求 `0x1A` |
| `0x9E` | `0x080135D4` | [OpenShelf](./ops9E_MenuScriptCommands_OpenShelf.c) | 打开置物架；场景返回请求 `0x1B` |
| `0x9F` | `0x08013668` | [OpenClock](./ops9F_MenuScriptCommands_OpenClock.c) | 打开时钟；场景返回请求 `0x1C` |
| `0xA0` | `0x080136FC` | [OpenCookingMenu](./opsA0_MenuScriptCommands_OpenCookingMenu.c) | 打开烹饪菜单；场景返回请求 `0x1D` |
| `0xA1` | `0x08013794` | [OpenRecipeList](./opsA1_MenuScriptCommands_OpenRecipeList.c) | 打开食谱列表；场景返回请求 `0x1E` |
| `0xA2` | `0x08013830` | [RunGameCubeLink](./opsA2_SceneTransitionCommands_RunGameCubeLink.c) | 启动 GameCube 联机；场景返回请求 `0x1F` |
| `0xA3` | `0x08013E5C` | [OpenNameEntry](./opsA3_SceneTransitionCommands_OpenNameEntry.c) | 打开指定目标的命名界面；场景返回请求 `0x2B` |
| `0xA4` | `0x08013AB0` | [StartFarmInheritanceFlashback](./opsA4_SceneTransitionCommands_StartFarmInheritanceFlashback.c) | 播放继承农场剧情；场景返回请求 `0x28` |
| `0xA5` | `0x08013B44` | [OpenRucksackMenu](./opsA5_SceneTransitionCommands_OpenRucksackMenu.c) | 打开背包菜单；场景返回请求 `0x2A` |
| `0xA6` | `0x08013BD8` | [OpenTownMap](./opsA6_SceneTransitionCommands_OpenTownMap.c) | 打开城镇地图，参数决定是否允许传送 |
| `0xA7` | `0x08013C9C` | [SelectFestivalAnimal](./opsA7_SceneTransitionCommands_SelectFestivalAnimal.c) | 选择祭典参赛动物；场景返回请求 `0x2C` |
| `0xA8` | `0x08013D40` | [RunStaffCredits](./opsA8_SceneTransitionCommands_RunStaffCredits.c) | 播放制作人员名单；场景返回请求 `0x2D` |
| `0xA9` | `0x08013DCC` | [OpenFarmingTutorial](./opsA9_SceneTransitionCommands_OpenFarmingTutorial.c) | 打开指定务农教程；场景返回请求 `0x2E` |
| `0xAA` | `0x08013F08` | [PrepareClockMenuTransition](./opsAA_MenuScriptCommands_PrepareClockMenuTransition.c) | 时钟菜单打开前准备 |
| `0xAB` | `0x08013F20` | [RestoreAfterClockMenu](./opsAB_MenuScriptCommands_RestoreAfterClockMenu.c) | 时钟菜单关闭后恢复 |
| `0xAC` | `0x08013F38` | [PrepareCookingMenuTransition](./opsAC_MenuScriptCommands_PrepareCookingMenuTransition.c) | 烹饪菜单打开前准备 |
| `0xAD` | `0x08013F50` | [RestoreAfterCookingMenu](./opsAD_MenuScriptCommands_RestoreAfterCookingMenu.c) | 烹饪菜单关闭后恢复 |
| `0xAE` | `0x08013F68` | [PrepareRecipeMenuTransition](./opsAE_MenuScriptCommands_PrepareRecipeMenuTransition.c) | 食谱菜单打开前准备 |
| `0xAF` | `0x08013F80` | [RestoreAfterRecipeMenu](./opsAF_MenuScriptCommands_RestoreAfterRecipeMenu.c) | 食谱菜单关闭后恢复 |
| `0xB8` | `0x08013FB0` | [RefreshChickenFeedTrough](./opsB8_ScriptEntityOps_RefreshChickenFeedTrough.c) | 刷新鸡舍食槽 |
| `0xBF` | `0x08013F98` | [RefreshBarnFeedTrough](./opsBF_ScriptEntityOps_RefreshBarnFeedTrough.c) | 刷新畜棚食槽 |
| `0xC0` | `0x08013FC8` | [StartShipmentBoxDepositAnimation](./opsC0_ScriptEntityOps_StartShipmentBoxDepositAnimation.c) | 播放出货箱投放动画 |
| `0xD3` | `0x080138C4` | [RunHarvestSpriteAnimalCareMinigame](./opsD3_SceneTransitionCommands_RunHarvestSpriteAnimalCareMinigame.c) | 启动收获精灵动物照料小游戏；场景返回请求 `0x20` |
| `0xD4` | `0x08013968` | [RunHarvestSpriteHarvestingMinigame](./opsD4_SceneTransitionCommands_RunHarvestSpriteHarvestingMinigame.c) | 启动收获精灵收割小游戏；场景返回请求 `0x21` |
| `0xD5` | `0x08013A0C` | [RunHarvestSpriteWateringMinigame](./opsD5_SceneTransitionCommands_RunHarvestSpriteWateringMinigame.c) | 启动收获精灵浇水小游戏；场景返回请求 `0x22` |
| `0xFB` | `0x0801258C` | [`opsFB_ShowDialogueTextWithFlag40`](./opsFB_FieldScriptCommands_ShowDialogueTextWithFlag40.c) | 固定传入标志 `0x40`，使用独立入口，与 `0x22` 不共用函数。 |
| `0x102` | `0x0801299C` | [`ops3A_ForwardDialogueStringArgument`](./ops3A_FieldScriptCommands_ForwardDialogueStringArgument.c) | 将动物名字写进对话文本变量 |
| `0x11B` | `0x0801299C` | [`ops3A_ForwardDialogueStringArgument`](./ops3A_FieldScriptCommands_ForwardDialogueStringArgument.c) | 将当前交互记录的字符串写进对话文本变量 |
| `0x126` | `0x080121B0`、`0x08011F34` | [ChangeMap](./ops16_ScriptEntityOps_ChangeMap.c)、[SetEntityPosition](./ops02_ScriptEntityOps_SetEntityPosition.c) | 读取存档状态选择坐标，切到地图 `0x1D`，再设置玩家位置及朝向。 |
| `0x144` | `0x0801299C` | [`ops3A_ForwardDialogueStringArgument`](./ops3A_FieldScriptCommands_ForwardDialogueStringArgument.c) | 解析物品相关字符串并写进对话文本变量 |
