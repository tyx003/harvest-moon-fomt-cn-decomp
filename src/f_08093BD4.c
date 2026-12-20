#include "prelude.h"
#undef EC
extern u8 D_08100804[], D_081008F4[];
extern u8 D_081001F8[], D_08100220[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 _call_via_r1(void*,i32);
typedef struct Menu94140 Menu94140;
struct Menu94140 { u8 (* *vtable)(Menu94140*); i32 unused; i32 state; u8 flag; u8 pad[3]; i32 result; };
extern u8 D_081001F8[], D_08100220[];
void func_08093BD4(Menu94140 *p,i32 event){
 void *state;
 if(event==1) _call_via_r1(p,((i32*)p->vtable)[15]);
 if((u8)_call_via_r1(p,((i32*)p->vtable)[16])){
 if((u8)_call_via_r1(p,((i32*)p->vtable)[18])) state=(void *)(0x08100248);
 else if((u8)_call_via_r1(p,((i32*)p->vtable)[17])){p->result=1;state=D_08100220;}
 else if(p->flag==0){p->result=1;state=(void *)(0x08100220);}
 else if(!(u8)_call_via_r1(p,((i32*)p->vtable)[23])){p->result=2;state=D_081001F8+40;}
 else state=(void *)(0x081001F8);
 p->state=(i32)(state);
 }
}
