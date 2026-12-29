#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_080CFA7C(i32);
void *func_080D3378(i32);

void *func_080E3B94(void *p);

void *func_080E22C8(void *x) {
    void *y;
    if (*(void **)((u8 *)x + 0xC) != 0) {
        x = *(void **)((u8 *)x + 0xC);
        while (*(void **)((u8 *)x + 8) != 0)
            x = *(void **)((u8 *)x + 8);
    } else {
        y = *(void **)((u8 *)x + 4);
        while (x == *(void **)((u8 *)y + 0xC)) {
            x = y;
            y = *(void **)((u8 *)y + 4);
        }
        if (*(void **)((u8 *)x + 0xC) != y)
            x = y;
    }
    return x;
}

void *func_080E1AF4(void *x);
