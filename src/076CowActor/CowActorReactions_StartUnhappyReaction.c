#define CowActorReactions_StartUnhappyReaction func_0802335C
#include "prelude.h"
i32 func_0802310C(void *);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0801FE58(void *a, u32 b);
void func_08032118(void *a, u32 b, u32 c);
void func_0802309C(void *a, i32 b, u8 c);
void func_0809AD14(void *a, i32 b);
void func_0809B070(void *a);
i32 func_0809B2E8(void *a);
void func_0809B384(void *a, u32 *b);
i32 func_080AB1C0(i32 x);

void CowActorReactions_StartUnhappyReaction(void *arg0) {
    u32 sp0;
    if ((func_0809B2E8(*(void **)((u8 *)arg0 + 0x34)) << 24) == 0) {
        u16 x = (u16)(func_080AB1C0(0x78) + 0xF0);
        sp0 = ((((sp0 & 0xFFFF0000) | x) & 0xFF80FFFF) | (0xF0 << 14)) & 0xFF7FFFFF;
        sp0 = sp0 & 0x00FFFFFF;
        func_0809B384(*(void **)((u8 *)arg0 + 0x34), &sp0);
        func_0802309C(arg0, func_0802310C(arg0), *(u8 *)((u8 *)arg0 + 0x20));
    }
    func_0809AD14(*(void **)((u8 *)arg0 + 0x34), 0xA);
    func_0809B070(*(void **)((u8 *)arg0 + 0x34));
    func_08032118(arg0, 0, 0);
    func_0801FE58(arg0, 0xA2);
}
