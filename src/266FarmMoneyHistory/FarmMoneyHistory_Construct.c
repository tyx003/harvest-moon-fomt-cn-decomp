#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_0809AA50(void *p, u32 i);

void *func_0809AA70(void *p, u32 i);

void *Animal_GetName(void *p);

void func_0809A8A4(void *p);

typedef struct { u32 a; u8 f1:1; u8 f2:1; u8 f3:6; } AbcT;

void *func_0809A5C4(void *p) {
    AbcT *s = (AbcT *)p;

    *(u32 *)p = 500;
    s->f1 = 0;
    s->f2 = 0;
    *(u32 *)((u8 *)p + 8) = 0;
    *(u32 *)((u8 *)p + 0xFC) = 0;
    *(u32 *)((u8 *)p + 0x120) = 0;
    *(u32 *)((u8 *)p + 0x124) = 0;
    *(u32 *)((u8 *)p + 0x128) = 0;
    *(u32 *)((u8 *)p + 0x12C) = 0;
    func_0809A8A4(p);
    return p;
}
