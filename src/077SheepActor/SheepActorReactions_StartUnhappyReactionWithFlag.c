#define SheepActorReactions_StartUnhappyReactionWithFlag func_08024170
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0809B384(void *a, u32 *b);
void func_0809AD14(void *a, u32 b);
void func_0809B070(void *a);
void func_08032118(void *a, u32 b, u32 c);
void func_0801FE58(void *a, u32 b);
void func_08023D44(void *a, i32 b, u8 c);
i32 func_08023DB4(void *a);
i32 func_0809B2E8(void *a);
i32 func_080AB1C0(i32 x);

void SheepActorReactions_StartUnhappyReactionWithFlag(void *arg0) {
    u32 sp0;
    if ((func_0809B2E8(*(void **)((u8 *)arg0 + 0x34)) << 0x18) == 0) {
        u16 x = (u16)(func_080AB1C0(0x78) + 0xF0);
        sp0 = (sp0 & 0xFFFF0000) | x;
        sp0 = sp0 & 0xFF80FFFF;
        sp0 = sp0 | (0xF0 << 14);
        sp0 = sp0 | (0x80 << 16);
        sp0 = sp0 & 0x00FFFFFF;
        func_0809B384(*(void **)((u8 *)arg0 + 0x34), &sp0);
        func_08023D44(arg0, func_08023DB4(arg0), *(u8 *)((u8 *)arg0 + 0x20));
    }
    func_0809AD14(*(void **)((u8 *)arg0 + 0x34), 0x0A);
    func_0809B070(*(void **)((u8 *)arg0 + 0x34));
    func_08032118(arg0, 0, 0);
    func_0801FE58(arg0, 0xA4);
}
