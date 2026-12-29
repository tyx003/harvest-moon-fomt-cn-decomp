/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetResourceQueue func_08008928
#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u32 words[8];} Result;
i32 SceneContext_GetResourceQueue(void *);
void func_08075744(void *, i32, void *, i32, i32);
void *func_080D314C(void *, const void *, u32);

void func_0806FD9C(void *arg0) {
    u8 *p = (u8 *)arg0;
    void **base0 = (void **)(p + 0xD0);
    void **cur = base0[0];
    void **end = base0[1];
    if (cur != end) {
        u8 *r8 = p + 0x18;
        do {
            i32 r6;
            void **entry;
            void *tmp;
            i32 idx;
            void *b;
            u16 val;
            Result buf;
            void (*fp)(void *, void *, u16);
            i32 v14;
            i32 r3;
            i32 v10;
            i32 sp0;
            u8 *bufptr;

            r6 = SceneContext_GetResourceQueue(p);
            entry = *(void **)((u8 *)cur + 8);
            tmp = *entry;
            idx = *(u16 *)((u8 *)cur + 0x14);
            idx = idx * 4;
            b = *(void **)((u8 *)cur + 0x0C);
            b = (void *)((u8 *)b + idx);
            val = *(u16 *)b;
            bufptr=(u8*)&buf;
            buf=((Result(*)(void*,u16))((void**)tmp)[4])(entry,val);
            func_080D314C(bufptr, bufptr, 0x20);
            v14 = *(i32 *)(p+0x14) / 256;
            r3 = *(i32 *)((u8 *)cur) - v14;
            v10 = *(i32 *)(p+0x10) / 256;
            sp0 = *(i32 *)((u8 *)cur + 0x04) - v10;
            func_08075744(r8, r6, bufptr, r3, sp0);
            cur = (void **)((u8 *)cur + 0x1C);
        } while (cur != end);
    }
}
