#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u32 D_08100AF0;
u32 func_080943A4(void);

i32 func_080943BC(i32 arg0);

void func_080C7D84(void *, i32);
void func_080837C8(void *p, i32 a) {
    *(u32 *)((u8 *)p + 4) = 0x080E7144;
    func_080C7D84(p, a);
}

extern u16 D_081078F8[];
struct S080B3A40 { u8 pad[0x934]; i32 v; };
u16 func_080B3448(struct S080B3A40 *p);
