#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u32 kind:4; u32 rest:28; } F8;
void func_080DD020(void *a, void *b);

typedef struct { u32 kind:4; u32 rest:28; } F990a;
typedef struct { u32 lo:4; u32 hi:4; } F990b;
void func_080DD0F8(void *a, void *b) {
    F990b *n = (F990b *)((u8 *)b + 0xC);
    ((F990a *)b)->kind = 6;
    *(u32 *)((u8 *)b + 4) = *(u32 *)((u8 *)a + 0x50);
    *(u16 *)((u8 *)b + 8) = *(u16 *)((u8 *)a + 0x54);
    *(u16 *)((u8 *)b + 0xA) = *(u16 *)((u8 *)a + 0x56);
    n->lo = ((u8 *)a)[0x78] & 0xF;
    n->hi = ((u8 *)a)[0x79];
}

void func_080DD148(void *a, void *b, void *c, void *d);

void func_080D30CC(void*,i32,void*);
typedef struct Obj {void (**vt)(void);i32 a,b,c;} Obj;
typedef struct Frame {Obj *p;i32 aux;Obj **ref;Obj *saved;} Frame;
void *func_080005D4(i32);
void *func_08087CA8(void*,i32*,i32,i32);
Obj **func_080DB49C(Obj **out,Obj*in);
