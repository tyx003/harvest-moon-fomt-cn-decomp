#include "prelude.h"
#undef EC
extern u8 D_08100338[], D_08100360[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 _call_via_r1(void*,i32);
typedef struct Menu945E0 Menu945E0;
struct Menu945E0 { i32 *vtable; i32 unused; i32 state; u8 flag; u8 pad[3]; i32 result; };
extern u8 D_08100338[], D_08100360[];
void func_08094074(Menu945E0 *p,i32 event){
 void *state;
 if(event==1) _call_via_r1(p,p->vtable[15]);
 if((u8)_call_via_r1(p,p->vtable[16])){
 if((u8)_call_via_r1(p,p->vtable[18])) state=(void *)(0x08100388);
 else if((u8)_call_via_r1(p,p->vtable[17])){p->result=1;state=D_08100360;}
 else if(p->flag==0){p->result=1;state=(void *)(0x08100360);}
 else if(!(u8)_call_via_r1(p,p->vtable[23])){p->result=2;state=D_08100338+40;}
 else state=(void *)(0x08100338);
 p->state=(i32)(state);
 }
}
