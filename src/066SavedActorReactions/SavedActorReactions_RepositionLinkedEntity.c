#define SavedActorReactions_RepositionLinkedEntity func_08021054
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080ABAA8(u8*,u16*); void func_08038290(void*);
typedef struct {i32 x,y,z;} Rec12;
typedef struct {u16 x[4];} Rec8;
void SavedActorReactions_RepositionLinkedEntity(u8 *p) {
u8 *h,*o; i32 x,y,i; u16 id; Rec12 pos; Rec12 *posp; Rec8 rect;
h=((u8*(*)(void*,i32))(*(void**)(*(u8**)(*(u8**)p)+0x40)))(*(u8**)p,75);
if(!h || !h[38]) return;
x=*(i32*)(p+8); y=*(i32*)(p+12); i=8; id=*(u16*)(p+4); o=*(u8**)p;
if(id!=((i32(*)(void*))(*(void**)(*(u8**)o+20)))(o) && id!=2)i=0;
pos=((Rec12(*)(void*,i32))(*(void**)(*(u8**)o+52)))(o,id); posp=&pos;
for(;;) {i32 off; u8 direction; off=i<<16; direction=p[32];
switch(direction){
case 0: *(i32*)(h+8)=x; *(i32*)(h+12)=y+off;break;
case 1: *(i32*)(h+8)=x; *(i32*)(h+12)=y-off;break;
case 2: *(i32*)(h+8)=x-off; *(i32*)(h+12)=y;break;
case 3: *(i32*)(h+8)=x+off; *(i32*)(h+12)=y;break;
}
if(--i<0)break;
{void **vt; vt=*(void***)(h+20); rect=((Rec8(*)(void*))vt[3])(h);}
if(!(u8)func_080ABAA8((u8*)posp,rect.x))break;
}func_08038290(h);
}
