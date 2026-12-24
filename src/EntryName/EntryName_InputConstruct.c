/* HMcn semantic names: generated ABI aliases */
#define EntryName_InputConstruct func_0800592C
#define TilePaletteManager_PaletteHandleSet_Init func_08007714
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_TileHandleSet_Init func_08008364
#define TilePaletteManager_TileHandleSet_Destroy func_0800836C
#define SceneContext_Construct func_0800844C
#define SoundManager_Unresolved_08008B5C func_08008B5C
// 0x0800592C —— 名牌登记对象构造（cn_fill_011 第 32 函数），中文版
// 来源：美版 src/sub_08005A6C.c（美版 0x08005A6C，224B 同长）
// 映射（0x08/07 组 -0xC 漂移）：sub_08008458->func_0800844C,
//   sub_08008370->func_08008364, sub_08008378->func_0800836C,
//   sub_08007720->func_08007714, sub_08007728->func_0800771C,
//   sub_08008B68->func_08008B5C, sub_08050CD4->func_08050A4C,
//   sub_080005E8->__builtin_new, D_080E8C30->gUnk_080E805C；
//   vtable 0x080E5B00->0x080E4EF4；偏移 -0xC0（0x45F0->0x4530 等）
#include "prelude.h"
#undef EC
#define EC

extern u32 gUnk_080E805C[];
EC void * __builtin_new(u32);
EC void SceneContext_Construct(void *);
EC void TilePaletteManager_TileHandleSet_Init(void *);
EC void TilePaletteManager_PaletteHandleSet_Init(void *);
EC void TilePaletteManager_PaletteHandleSet_Destroy(void *, i32);
EC void TilePaletteManager_TileHandleSet_Destroy(void *, i32);
EC void SoundManager_Unresolved_08008B5C(void *, i32);
EC i32 func_08050A4C(i32, i32, i32, i32, i32, void *, void *);

EC void * EntryName_InputConstruct(void *obj, i32 arg1, u8 *arg2)
{
    i32 wait;
    i32 v0;
    i32 v1;
    i32 handle;
    u8 *p;
    u8 *d;
    u8 *s;
    i32 i;
    u32 *q;

    SceneContext_Construct(obj);
    *(u32 *)((u8 *)obj + 4) = 0x080E4EF4;
    wait = 7;
    do {
        wait--;
    } while (wait != -1);
    SoundManager_Unresolved_08008B5C((u8 *)obj + 0x4530, 1);
    SoundManager_Unresolved_08008B5C((u8 *)obj + 0x4534, 2);
    handle = (i32)__builtin_new(4);
    TilePaletteManager_TileHandleSet_Init(&v0);
    TilePaletteManager_PaletteHandleSet_Init(&v1);
    *(i32 *)((u8 *)obj + 0x4538) = func_08050A4C(handle, 0, 0xF, 4, 0, &v0, &v1);
    TilePaletteManager_PaletteHandleSet_Destroy(&v1, 2);
    TilePaletteManager_TileHandleSet_Destroy(&v0, 2);
    *(i32 *)((u8 *)obj + 0x453C) = arg1;
    p = (u8 *)obj + 0x455C;
    q = (u32 *)p;
    __builtin_memcpy(q, gUnk_080E805C, 13);
    if (arg2 != 0) {
        i = 0;
        if (arg2[0] != 0) {
            d = p;
            s = arg2;
            do {
                d[i] = *s;
                s++;
                i++;
            } while (i <= 12 && *s != 0);
        }
    }
    return obj;
}
