#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u32 D_080E70D0[];

void func_080D30CC(void *, i32, void *);
void func_080007EC(void *, i32);

void func_0808093C(void *arg0, i32 arg1) {
    void **temp_r1;
    void **temp_r1_2;

    *(i32 *)arg0 = (i32)D_080E70D0;
    temp_r1 = *(void ***)((u8 *)arg0 + 8);
    if (temp_r1 != NULL) {
        func_080D30CC(temp_r1, 3, *(void **)((u8 *)*(void **)temp_r1 + 8));
    }
    temp_r1_2 = *(void ***)((u8 *)arg0 + 4);
    if (temp_r1_2 != NULL) {
        func_080D30CC(temp_r1_2, 3, *(void **)((u8 *)*(void **)((u8 *)temp_r1_2 + 4) + 8));
    }
    func_080007EC(arg0, arg1);
}
