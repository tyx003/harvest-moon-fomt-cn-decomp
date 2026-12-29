#include "prelude.h"
#undef EC
extern u8 D_080E5690[];
extern u8 D_080E69A8[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080D30CC(void *, i32, void *);
void func_08000608(void *);

void func_080DC700(void *p, i32 flags) {
    u32 i, n;
    void *owned;
    void *owned2;
    void *entries;
    u8 *ep;
    void *item;
    void **ip;

    *(i32 *)((u8 *)p + 20) = (i32)(D_080E69A8);
    owned = *(void **)((u8 *)p + 16);
    if (owned) {
        entries = *(void **)((u8 *)p + 24);
        i = 0;
        n = *(u32 *)((u8 *)owned + 8);
        if (i < n) {
            ep = (u8 *)entries;
            ip = (void **)((u8 *)owned + 12);
            do {
                item = *ip;
                if (item)
                    func_080D30CC(item, (i32)ep, *(void **)((u8 *)*(void **)((u8 *)item + 0x4C) + 0x14));
                ep += 16;
                ip += 1;
                i += 1;
            } while (i < n);
        }
    }
    *(i32 *)((u8 *)p + 20) = (i32)(D_080E5690);
    owned2 = *(void **)((u8 *)p + 16);
    if (owned2)
        func_080D30CC(owned2, 3, *(void **)((u8 *)*(void **)((u8 *)owned2 + 4) + 8));
    if (1 & flags)
        func_08000608(p);
}
