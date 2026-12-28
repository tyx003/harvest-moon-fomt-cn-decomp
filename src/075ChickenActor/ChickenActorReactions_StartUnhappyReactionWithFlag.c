#define ChickenActorReactions_StartUnhappyReactionWithFlag func_08022840
#include "prelude.h"
i32 func_080226E4(void *);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0801FE58(void *a, i32 b);
i32 func_08022648(void *a, i32 b, u8 c);
void func_0809AD14(i32 a, i32 b);
void func_0809B070(void *a);
i32 func_0809B6E4(void *a);
i32 func_0809B764(i32 a, i32 *b);
void func_08032118(void *a, i32 b, u8 c);
i32 func_080AB1C0(i32 x);

void ChickenActorReactions_StartUnhappyReactionWithFlag(void *arg0)
{
    u32 sp0;
    u16 x;
    i32 idx;
    i32 var;
    i32 res;

    x = (u16)(func_080AB1C0(0x78) + 0xF0);
    sp0 = (sp0 & 0xFFFF0000) | x;
    sp0 = sp0 & 0xFF80FFFF;
    sp0 = sp0 | (0xF0 << 14);
    sp0 = sp0 | (0x80 << 16);
    sp0 = sp0 & 0x00FFFFFF;
    func_0809B764(*(i32 *)((u8 *)arg0 + 0x34), &sp0);
    idx = func_080226E4(arg0);
    func_08022648(arg0, idx, *(u8 *)((u8 *)arg0 + 0x20));
    func_0809AD14(*(i32 *)((u8 *)arg0 + 0x34), 0xA);
    func_0809B070(*(void **)((u8 *)arg0 + 0x34));
    func_08032118(arg0, 2, 0);
    res = func_0809B6E4(*(void **)((u8 *)arg0 + 0x34));
    var = 0xA5;
    if (res == 1)
        var = 0xA6;
    func_0801FE58(arg0, var);
}
