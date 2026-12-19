#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0809B334(void *p);
void func_080233EC(void *p) {
    func_0809B334(*(void **)((u8 *)p + 0x34));
}

typedef struct { u32 a, b, c; u8 d; } Agg;
i32 func_080005D4(i32);
i32 func_08032250(void *, void *, i32, i32, Agg);

void *func_080372D0(void *p);
