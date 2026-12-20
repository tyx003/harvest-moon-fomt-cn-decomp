#include "prelude.h"
#undef EC
extern u8 D_080E5A20[];
extern u8 D_080E6B14[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline u8 eqDE(void *a, void *b) { u8 v=0; if (a==b) v=1; return v; }
i32 func_08000608(void *);
void func_080D30CC(void *, i32, i32);

void func_080DD968(void *arg0, i32 arg1) {
    void *sp[4];
    void *temp_r1;
    i32 var_r1;

    *(i32 *)((u8 *)arg0 + 4) = (i32)(D_080E6B14);
    sp[1] = (void *)( (((*(i32 *)((u8 *)arg0 + 8)) << 2)) + (int)arg0 + 0xC);
    sp[3] = (void *)((int)arg0 + 0xC);
    for (;;) {
        var_r1 = eqDE(sp[1], sp[3]);
        if (var_r1 != 0) {
            break;
        }
        temp_r1 = *(void **)((u8 *)sp[1] - 4);
        if (temp_r1 != NULL) {
            func_080D30CC(temp_r1, 3, *(i32 *)((u8 *)*(void **)((u8 *)temp_r1 + 0x4C) + 8));
        }
        sp[1] = (void *)((u8 *)sp[1] - 4);
    }
    *(i32 *)((u8 *)arg0 + 4) = (i32)(D_080E5A20);
    if (1 & arg1) {
        func_08000608(arg0);
    }
}
