#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_080E1AF4(void *x) {
    void *y;
    if (*(u8 *)x == 0 && *(u32 *)(*(u32 *)((u8 *)x + 4) + 4) == (u32)x) {
        x = *(void **)((u8 *)x + 0xC);
    } else if (*(void **)((u8 *)x + 8) != 0) {
        y = *(void **)((u8 *)x + 8);
        while (*(void **)((u8 *)y + 0xC) != 0)
            y = *(void **)((u8 *)y + 0xC);
        x = y;
    } else {
        y = *(void **)((u8 *)x + 4);
        while (x == *(void **)((u8 *)y + 8)) {
            x = y;
            y = *(void **)((u8 *)y + 4);
        }
        x = y;
    }
    return x;
}
