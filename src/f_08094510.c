#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080D30CC(void *, i32, void *);
/* ABI: func_080D30CC is the _call_via_r2 veneer; arguments pass through in r0-r2. Casts below keep this TU target signature. */
extern u32 D_03000C08[];

typedef struct { u32 a; u16 b; u16 pad; } Rec;

void func_08094510(u8 *arg0, u8 *arg1) {
    u32 i;
    u8 *group;
    i32 *entry, *end;
    u32 table;
    Rec *src, *dst;
    u32 n;

    table = (u32)arg0 + 0x814;
    for (i = 0; i < 4; i++) {
        group = arg0 + (i * 0x204 + 4);
        entry = (i32 *)(group + 4);
        end = (i32 *)(group + 4 + (*(i32 *)group * 4));
        func_080D30CC(entry, (i32)end, D_03000C08);
        while (entry != end) {
            src = (Rec *)(((*entry & 0x7F) * 8) + table);
            n = *arg1;
            if (n <= 0x7F) {
                dst = (Rec *)(arg1 + (n * 8 + 4));
                dst->a = src->a;
                dst->b = src->b;
                *arg1 = n + 1;
            }
            entry++;
        }
    }
    *arg0 = 0;
}
