#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u32 kind:4; u32 rest:28; } Flags;
static inline void reset(u8 *q) { u32 zero=0,one=1; *q=one; q+=2; *q=zero; q++; *q=one; }
i32 WanderStep(void *, void *, i32);
void func_0805E5A4(void *, i32);

void func_080DCCF4(u8 *a);

void func_080DCD48(void *a, void *b) {
    ((Flags*)b)->kind = 9;
    *(u32*)((u8*)b+4) = *(u32*)((u8*)a+0x50);
    *(u16*)((u8*)b+8) = *(u16*)((u8*)a+0x54);
    *(u16*)((u8*)b+10) = *(u16*)((u8*)a+0x56);
}

void func_080DCF48(void *a, void *b);

void func_080D30CC(void*,i32,void*);
typedef struct Obj {void (**vt)(void);i32 a,b,c;} Obj;
typedef struct Frame {Obj *p;i32 aux;Obj **ref;Obj *saved;} Frame;
void *func_080005D4(i32);
void *func_0807ABDC(void*,i32*,i32,i32);

Obj **func_080DB2E0(Obj **out,Obj*in);
