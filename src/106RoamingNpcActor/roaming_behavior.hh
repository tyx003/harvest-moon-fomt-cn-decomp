#ifndef ROAMING_BEHAVIOR_HH
#define ROAMING_BEHAVIOR_HH

// 中文版 ROM：每项 4 字节，依次为权重、基础时长、随机时长范围和保留字节。
// 前三类按白天、夜间分两行；宿屋二楼全天使用同一行。
#define ROAMING_BEHAVIOR(name, count, rows, timings, animations) \
    enum { name##ActionCount = count, name##RowCount = rows, \
           name##Timings = timings, name##Animations = animations }

// 镇南的鸡：10, 50, 30, 10, 0 / 0, 0, 0, 100, 0
ROAMING_BEHAVIOR(SouthTownRoamingNpc1, 5, 2, 0x080F0D98, 0x080F0DC0);

// 镇南的牛：10, 45, 30, 10, 5, 0, 0 / 0, 0, 0, 0, 100, 0, 0
ROAMING_BEHAVIOR(SouthTownRoamingNpc2, 7, 2, 0x080F0DCC, 0x080F0E04);

// 穆奇牧场屋内：10, 30, 10, 5, 5, 10, 5, 10, 5, 0, 5, 5, 0 / 5, 25, 0, 0, 0, 0, 0, 10, 60, 0, 0, 0, 0
ROAMING_BEHAVIOR(YodelRanchHouseRoamingNpc, 13, 2, 0x080F0E14, 0x080F0E7C);

// 宿屋二楼：40, 30, 30
ROAMING_BEHAVIOR(InnSecondFloorRoamingNpc, 3, 1, 0x080F0E98, 0x080F0EA4);

#undef ROAMING_BEHAVIOR
// 名称只用于源码；链接时仍然调用原地址的函数。
#define SelectWeightedBehavior func_080AB264
#define RandomBelow func_080AB1C0
#define GetRelativeFacing func_080AB1DC
#define SetRoamingFacing func_08031F2C
#define SetRoamingSpeed func_08036E2C
#define SetRoamingAnimation func_08031F44
#define ConstructSpriteController func_08032250
#define CallViaR1 func_080D30C8
#define InitializeRanchHouseLocation func_080A13C4
#define InitializeInnLocation func_080A1424

// 行为时长以秒为单位，游戏每秒更新 60 帧。
enum { RoamingFramesPerSecond = 60, RoamingTimingSize = 4 };

#endif
