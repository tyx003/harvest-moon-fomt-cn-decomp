#include "prelude.h"
#undef EC

void func_080A5198(void *);
i32 GetMapHeader(i32);
i32 DecompressHuffman(i32, i32);
i32 FillMemoryDma3(i32, i32, i32);
i32 func_080A5324(i32 *, void *, i32, i32);
i32 func_080A4178(void *, i32, i32, i32);
i32 sub_0805E838(void *, i32, i32, i32);

void func_080A6078(void *p) {
    u8 *a;
    u8 *b;
    func_080A5198(p);
    a = (u8 *)p + 0xB4;
    a[0] = 0;
    a[1] = 0;
    b = (u8 *)p + 0xB8;
    b[0] = 0;
    b[1] = 0;
}

void func_080A56F8(void *p);

typedef struct { i32 w0; i32 w1; } Res8;

void func_080A5398(void *p, i32 a1, i32 a2);

void *func_080A4438(void *p, i32 a1, i32 a2, i32 a3, i32 a4, i32 a5, u8 a6);
