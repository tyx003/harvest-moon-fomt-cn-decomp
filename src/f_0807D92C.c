#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080C797C(void *,i32);
typedef struct { u32 a,vt; u8 pad[0x69c]; u8 flag; u8 pad2[0x63]; u32 state; u8 flag2; } ObjA;
typedef struct { u32 a,vt; u8 pad[0x69c]; i32 value; u8 flag; u8 pad2[0x63]; u32 state; } ObjB;
void *func_0807CCFC(ObjA *p,i32 a);
void *func_0807D92C(ObjB *p,i32 a,i32 b) { func_080C797C(p,a); p->vt=0x080E7038; p->value=b; p->flag=0; p->state=0; return p; }
