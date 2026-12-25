# FieldScriptCommands 操作码对照

以 [`func_0803F550` 的事件脚本分发器](../f_0803F550.cc#L163)为准。表中列的是能在 `case` 中确认的直接调用；多个操作码可以共用一个实现。函数名省略共同前缀 `FieldScriptCommands_`。

| 操作码 | ROM 地址 | 函数 | 说明 |
|---|---|---|---|
| `0x19` | `0x0801229C` | [`ops19_PlayBgmWithParameters`](./FieldScriptCommands_ops19_PlayBgmWithParameters.c) | 分发器传入默认播放参数。 |
| `0x1A` | `0x08012324` | [`ops1A_StopBgm`](./FieldScriptCommands_ops1A_StopBgm.c) | 停止场景 BGM 播放器。 |
| `0x1B` | `0x08012334` | [`ops1B_PlaySongOnAvailablePlayer`](./FieldScriptCommands_ops1B_PlaySongOnAvailablePlayer.c) | 选择播放器并按模式播放。 |
| `0x1C` | `0x08012394` | [`ops1C_StopAllPlayers`](./FieldScriptCommands_ops1C_StopAllPlayers.c) | 停止全部播放器。 |
| `0x1E` | `0x080124BC` | [`ops1E_DestroyDialogueWindow`](./FieldScriptCommands_ops1E_DestroyDialogueWindow.c) | 销毁对话窗口及关联对象。 |
| `0x1F` | `0x080123A0` | [`ops1F_OpenDialogueWindow`](./FieldScriptCommands_ops1F_OpenDialogueWindow.c) | 创建或打开对话窗口。 |
| `0x20` | `0x08012528` | [`ops20_CloseDialogueWindow`](./FieldScriptCommands_ops20_CloseDialogueWindow.c) | 请求关闭对话窗口。 |
| `0x21`、`0x22`、`0x23` | `0x0801255C` | [`ops21_ShowDialogueText`](./FieldScriptCommands_ops21_ShowDialogueText.c) | 分别传入标志 `0x100`、`0x40`、`0`。 |
| `0x24`–`0x26` | `0x08012730` | [`ops24_ShowNumberedChoices`](./FieldScriptCommands_ops24_ShowNumberedChoices.c) | 分别传入 3、4、5 个字符串参数。 |
| `0x27`–`0x2B` | `0x080127A0` | [`ops27_ShowChoices`](./FieldScriptCommands_ops27_ShowChoices.c) | 分别传入 2 至 6 个字符串参数。 |
| `0x2C` | `0x080125B4` | [`ops2C_SetDialogueNpcLabel`](./FieldScriptCommands_ops2C_SetDialogueNpcLabel.c) | 按 NPC 索引设置标签。 |
| `0x2D` | `0x080125F0` | [`ops2D_SetDialogueLabel`](./FieldScriptCommands_ops2D_SetDialogueLabel.c) | 使用脚本字符串设置标签。 |
| `0x2E` | `0x0801261C` | [`ops2E_ClearDialogueLabel`](./FieldScriptCommands_ops2E_ClearDialogueLabel.c) | 清除标签。 |
| `0x2F` | `0x08012630` | [`ops2F_SetDialogueIndicator`](./FieldScriptCommands_ops2F_SetDialogueIndicator.c) | 设置对话指示器。 |
| `0x30` | `0x0801265C` | [`ops30_ClearDialogueIndicator`](./FieldScriptCommands_ops30_ClearDialogueIndicator.c) | 清除对话指示器。 |
| `0x31` | `0x08012670` | [`ops31_SetDialogueAffectionLevel`](./FieldScriptCommands_ops31_SetDialogueAffectionLevel.c) | 按 NPC 好感度设置显示等级。 |
| `0x32` | `0x0801271C` | [`ops32_ClearDialogueAffectionLevel`](./FieldScriptCommands_ops32_ClearDialogueAffectionLevel.c) | 清除好感等级显示。 |
| `0x33`、`0x34`、`0x35` | `0x0801284C` | [`ops33_BeginScreenTransition`](./FieldScriptCommands_ops33_BeginScreenTransition.c) | 最后两个参数分别为 `(1,1)`、`(0,1)`、`(0,0)`。 |
| `0x36` | `0x08012A7C` | [`ops36_SetPendingSceneValue`](./FieldScriptCommands_ops36_SetPendingSceneValue.c) | 写入场景计数器；场景更新将其逐帧减至零。 |
| `0x37` | `0x080129D4` | [`ops37_ResetScriptSceneState`](./FieldScriptCommands_ops37_ResetScriptSceneState.c) | 重置脚本场景状态。 |
| `0x38` | `0x08012974` | [`ops38_SetDialogueTextArgument`](./FieldScriptCommands_ops38_SetDialogueTextArgument.c) | 使用默认模式 `0`。 |
| `0x39` | `0x080129AC` | [`ops39_SetDialogueTextArgumentWithMode`](./FieldScriptCommands_ops39_SetDialogueTextArgumentWithMode.c) | 使用脚本指定的模式。 |
| `0x3A`、`0x102`、`0x11B`、`0x144` | `0x0801299C` | [`ops3A_ForwardDialogueStringArgument`](./FieldScriptCommands_ops3A_ForwardDialogueStringArgument.c) | 同一实现，字符串来源由各分支决定。 |
| `0x8B` | `0x08012A8C` | [`ops8B_QueueSceneRequest09`](./FieldScriptCommands_ops8B_QueueSceneRequest09.c) | 创建类型为 `0x09` 的场景请求；它与操作码 `0x8B` 是两个不同的编号。 |
| `0xFB` | `0x0801258C` | [`opsFB_ShowDialogueTextWithFlag40`](./FieldScriptCommands_opsFB_ShowDialogueTextWithFlag40.c) | 固定传入标志 `0x40`，使用独立入口，与 `0x22` 不共用函数。 |
| — | `0x080129F4` | [`EnqueueScriptRequest`](./FieldScriptCommands_EnqueueScriptRequest.c) | 在此分发器中未找到直接调用；函数按模式选择队列。 |
