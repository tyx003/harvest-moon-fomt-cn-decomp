/* HMcn semantic names: generated ABI aliases */
#define GameScene_GetPositionArray func_080100E4
#define GameScene_GetField378 func_080100F8
#define GameScene_GetField36C func_08010108
#define GameScene_GetField368 func_08010118
#define GameScene_GetConstant25 func_08010128
// 0x80100e4 + 0x48  —— 5 个 *0x0300040C + 常量的 getter
// 移植自美版 harvest-moon-fomt-decomp: （美版无对应条目）（美版地址 = CN + 0x34）
// 改动：common.h -> prelude.h、s32/s16/s8 -> i32/i16/i8、
//       美版调用符号 -> 中文版地址（见文件内注释）、数据指针 0x080E5C44 -> 0x080E5038。

#include "prelude.h"
#include "gbaio.h"
#undef EC
#define EC

/* 0x080100E4-0x0801012C（72 B）：一组取地址/常量的小 getter，美版未单独列出 */

i32 GameScene_GetPositionArray(void) { return *(i32 *)(MEM_IWRAM + 0x40C) + 0x4DC; }
i32 GameScene_GetField378(void) { return *(i32 *)(MEM_IWRAM + 0x40C) + 0x378; }
i32 GameScene_GetField36C(void) { return *(i32 *)(MEM_IWRAM + 0x40C) + 0x36C; }
i32 GameScene_GetField368(void) { return *(i32 *)(MEM_IWRAM + 0x40C) + 0x368; }
i32 GameScene_GetConstant25(void) { return 0x19; }
