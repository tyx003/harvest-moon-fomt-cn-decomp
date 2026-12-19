#include "prelude.h"
#undef EC
extern u8 D_080E4E68[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {i32 w[8];} Rec32;
typedef struct {void **vt;u8 pad[44];} Obj;
Obj *func_0805E410(Obj*,u8*);
void func_080D314C(void*,void*,i32);
static inline void setup(u8*d,Obj*p){func_0805E410(p,d);}
void func_080AD6DC(Rec32 **arg0,i32 arg1){
 Rec32 *dst=*arg0;Rec32 buf;Obj obj;u16*p[2];void**vt;Obj*q;
 {u8*d=(u8*)0x082B3AE0;setup(d,&obj);}
 q=&obj;vt=obj.vt;
 ((void(*)(u16**,Obj*,i32))vt[3])(p,q,arg1);
 buf=((Rec32(*)(Obj*,i32))vt[4])(q,*p[0]);
 obj.vt=(void**)D_080E4E68;
 func_080D314C(&buf,&buf,32);*dst=buf;
}
