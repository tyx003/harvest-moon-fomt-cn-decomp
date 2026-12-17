#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_08057CF4(void);
typedef struct { u8 pad[0x2C]; u8 f:2; } B57F38;

void func_08057CB4(void *arg0);

i32 func_080005D4(i32);
i32 func_08052088(i32, i32, u8);

void *func_08057B68(void *p, i32 *q, i32 a, u8 b) {
    i32 v;
    *(u32 *)p = 0x080E6D90;
    *(i32 *)((u8 *)p + 4) = func_08052088(func_080005D4(0x23A8), a, b);
    v = *q;
    *q = 0;
    *(i32 *)((u8 *)p + 8) = v;
    return p;
}

typedef struct { i16 x, y, tile, value; } Row5A6F8;
typedef struct { u8 pad[0x738]; Row5A6F8 rows[212]; i16 count; } Obj5A6F8;

void func_0805A458(Obj5A6F8 *p, i16 x, i16 y, i16 tile, i16 value);

i32 func_08057DFC(i32, i32, u8);

void *func_0805CC00(void *p, i32 *q, i32 a, u8 b);
