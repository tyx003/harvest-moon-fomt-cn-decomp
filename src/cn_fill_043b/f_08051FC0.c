#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D0692(i32, i32);
i32 func_080D099C(void);
extern u16 D_080F99AC[][10];

typedef struct { u8 a; u8 pad; u16 v; } Rec;

void func_08051FC0(Rec *rec, i32 arg1) {
    i32 base = arg1 != 0 ? func_080D0692(arg1 - 1, 0x19) : 0;
    /* unused locals: they only shift i's pseudo number so GCSE's hash order numbers base<<2 before i+1,
       which gives the ROM's spill-slot order ([sp]=base*4, [sp+4]=i+1) */
    i32 u0, u1, u2, u3, u4, u5, u6, u7, u8, u9, u10, u11;
    i32 i;
    for (i = 0; i <= 9; i++) {
        i32 j;
        i32 uniq;
        do {
            ((Rec *)((u32)rec + (i << 2)))->a = ((func_080D099C() >> 8) % 0x1E) + 1;
            uniq = 1;
            for (j = 0; j <= 9; j++) {
                if (i != j && ((Rec *)((u32)rec + (i << 2)))->a == rec[j].a)
                    uniq = 0;
            }
        } while (!uniq);
        ((Rec *)((u32)rec + (i << 2)))->v = D_080F99AC[base][i] + ((func_080D099C() >> 8) % 0xA);
    }
}
