#include "prelude.h"
#define PlayerSpriteController_AddFootprint func_0802B200
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0805E5A4(void *,i32);
static inline void reset(u8*q){u32 zero=0,one=1;*q=one;q+=2;*q=zero;q++;*q=one;}
typedef struct {i16 x,y;} Pos;
static inline void setpos(Pos*p,i32 x,i32 y){p->x=x;p->y=y;}
static inline i32 getseq(i32 base,u8 kind){i32 seq;
switch(kind){
case 0:default:seq=base+0x650;break;
case 1:seq=base+0x652;break;
case 2:seq=base+0x654;break;
case 3:seq=base+0x656;break;
}
return seq;}
void PlayerSpriteController_AddFootprint(void*arg0){
Pos pos;
i32 x,y,mult;
void *state;
u8 *rec, *arr;
u8 kind,idx;
i32 base,seq,k;
u32 temp,next;
state=*(void**)arg0;
idx=*((u8*)arg0+0x280);
arr=(u8*)arg0+0xCC;
mult=idx*0x48+4;
x=*(i16*)((u8*)state+10);
y=*(i16*)((u8*)state+14);
kind=*((u8*)state+32);
base=idx&1;
rec=arr+mult;*rec=1;
setpos(&pos,x,y);
*(u32*)(rec+0x44)=*(volatile u32*)&pos;
seq=getseq(base,kind);
func_0805E5A4(rec+0x2C,seq);reset(rec+0x40);
temp=idx+1;next=0;if(temp<=5U)next=temp;
*((u8*)arg0+0x280)=next;
}
