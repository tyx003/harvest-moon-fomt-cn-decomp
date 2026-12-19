#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {
    u8 pad[0x50];
    u32 field_50;
    u16 field_54;
    u16 field_56;
} SrcStruct;

typedef struct {
    u8 field_0;
    u8 pad[3];
    u32 field_4;
    u16 field_8;
    u16 field_A;
} DstStruct;

void func_08039D24(void *a, void *b, void *c, void *d, i32 e, i32 f, i32 g, i32 h);

void func_080DCB5C(void *arg0, void *arg1, void *arg2, void *arg3);

void func_080DCB38(void *arg0, void *arg1);

void func_080DCBC4(void *arg0, void *arg1);

void func_080DCCA4(void *arg0, void *arg1) {
    u32 v;
    v = *(volatile u8 *)arg1;
    v = v & -0x10;
    v = v | 0xA;
    *(volatile u8 *)arg1 = v;
    *(u32 *)((u8 *)arg1 + 4) = *(u32 *)((u8 *)arg0 + 0x50);
    *(u16 *)((u8 *)arg1 + 8) = *(u16 *)((u8 *)arg0 + 0x54);
    *(u16 *)((u8 *)arg1 + 0xA) = *(u16 *)((u8 *)arg0 + 0x56);
}
