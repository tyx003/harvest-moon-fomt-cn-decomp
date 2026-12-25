# ScriptEntityOps 操作码对照

以 [`func_0803F550` 的事件脚本分发器](../f_0803F550.cc)为准。操作码用十六进制表示；ROM 地址是对应 C 函数的入口。表中链接指向实现文件，链接文字省略共同前缀 `ScriptEntityOps_`。

| 操作码 | ROM 地址 | 实现 | 功能 |
|---|---|---|---|
| `0x02` | `0x08011F34` | [Opcode02_SetEntityPosition](./ScriptEntityOps_Opcode02_SetEntityPosition.c) | 把指定实体放到当前地图的 `(x, y)`；角色类实体同时设置朝向。 |
| `0x03` | `0x08011F74` | [Opcode03_GetEntityX](./ScriptEntityOps_Opcode03_GetEntityX.c) | 读取 X 像素坐标；找不到实体时返回 `0`。 |
| `0x04` | `0x08011F94` | [Opcode04_GetEntityY](./ScriptEntityOps_Opcode04_GetEntityY.c) | 读取 Y 像素坐标；找不到实体时返回 `0`。 |
| `0x05` | `0x08011FB4` | [Opcode05_SetEntityFacing](./ScriptEntityOps_Opcode05_SetEntityFacing.c) | 设置角色朝向；朝向有变化时刷新精灵动画。 |
| `0x06` | `0x08011FE4` | [Opcode06_GetEntityFacing](./ScriptEntityOps_Opcode06_GetEntityFacing.c) | 读取角色朝向；找不到实体时返回 `0`。 |
| `0x07` | `0x08012024` | [Opcode07_SetEntitySpritePriority](./ScriptEntityOps_Opcode07_SetEntitySpritePriority.c) | 设置角色的精灵绘制优先级。 |
| `0x08`、`0x09` | `0x08012044` | [Opcode08_MoveEntityXTo](./ScriptEntityOps_Opcode08_MoveEntityXTo.c) | 沿 X 轴移动到绝对目标坐标。`0x08` 的速度是整数，`0x09` 直接传入 16.16 定点速度。 |
| `0x0A`、`0x0B` | `0x0801206C` | [Opcode0A_MoveEntityYTo](./ScriptEntityOps_Opcode0A_MoveEntityYTo.c) | 沿 Y 轴移动到绝对目标坐标。`0x0A` 的速度是整数，`0x0B` 直接传入 16.16 定点速度。 |
| `0x0C` | `0x08012094` | [Opcode0C_WaitForEntityMovement](./ScriptEntityOps_Opcode0C_WaitForEntityMovement.c) | 等待指定实体移动完成，再继续执行脚本。 |
| `0x0D` | `0x080120BC` | [Opcode0D_SetEntityAnimation](./ScriptEntityOps_Opcode0D_SetEntityAnimation.c) | 设置角色的基础动画 ID，沿用当前朝向。 |
| `0x0E` | `0x080120E8` | [Opcode0E_IgnoreScriptArgument](./ScriptEntityOps_Opcode0E_IgnoreScriptArgument.c) | 分发器弹出一个参数；函数体为空。 |
| `0x0F` | `0x080120EC` | [Opcode0F_MoveEntityOffMap](./ScriptEntityOps_Opcode0F_MoveEntityOffMap.c) | 将实体的地图设为 `MAP_NONE`，不销毁实体。 |
| `0x10` | `0x0801218C` | [Opcode10_SetEntityAuxRenderProfile](./ScriptEntityOps_Opcode10_SetEntityAuxRenderProfile.c) | 设置附加精灵的渲染配置编号。 |
| `0x11` | `0x08012144` | [Opcode11_ShowEntityEmote](./ScriptEntityOps_Opcode11_ShowEntityEmote.c) | 播放角色表情动画；最后一个参数决定是否持续显示。 |
| `0x12` | `0x08012170` | [Opcode12_HideEntityEmote](./ScriptEntityOps_Opcode12_HideEntityEmote.c) | 关闭角色表情动画。 |
| `0x14` | `0x08012004` | [Opcode14_GetEntityMapId](./ScriptEntityOps_Opcode14_GetEntityMapId.c) | 读取实体所在地图；找不到实体时返回 `MAP_NONE`（`0x234`）。 |
| `0x15` | `0x0801210C` | [Opcode15_ShowHarvestSpriteEffectAtOffset](./ScriptEntityOps_Opcode15_ShowHarvestSpriteEffectAtOffset.c) | 在收获精灵位置加上 `(dx, dy)` 的地方播放效果，不移动精灵。 |
| `0x16` | `0x080121B0` | [Opcode16_ChangeMap](./ScriptEntityOps_Opcode16_ChangeMap.c) | 按地图 ID 和 `(x, y)` 换图，并刷新 NPC 日程相关状态。 |
| `0x17` | `0x0801225C` | [Opcode17_PanCameraTo](./ScriptEntityOps_Opcode17_PanCameraTo.c) | 让镜头以指定速度移向 `(x, y)`。 |
| `0x18` | `0x08012274` | [Opcode18_WaitForCameraMovement](./ScriptEntityOps_Opcode18_WaitForCameraMovement.c) | 如果镜头仍在移动，就暂停脚本直到移动完成。 |

`0x13` 也在分发器里：它反转朝向（`0 ↔ 1`、`2 ↔ 3`），直接把结果压栈，因此没有单独的 `040` 实现文件。`0x19` 起的场景命令见 [041 的操作码对照表](../041FieldScriptCommands/opcodes.md)。

### Farm scene hooks

| Opcode | ROM address | World virtual slot | Implementation |
|---|---|---|---|
| `0xB8` | `0x08013FB0` | `+0xA0` | [RefreshChickenFeedTrough](./ScriptEntityOps_OpcodeB8_RefreshChickenFeedTrough.c) |
| `0xBF` | `0x08013F98` | `+0x9C` | [RefreshBarnFeedTrough](./ScriptEntityOps_OpcodeBF_RefreshBarnFeedTrough.c) |
| `0xC0` | `0x08013FC8` | `+0x80` | [StartShipmentBoxDepositAnimation](./ScriptEntityOps_OpcodeC0_StartShipmentBoxDepositAnimation.c) |
