#include "prelude.h"
#define SavedPlayerActorActions_UpdateMountedInput func_0802D330
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct __attribute__((packed,aligned(2))) { u32 id:10; i32 x:16; i32 y:16; u32 rest:22; } PosD5;
typedef struct { u32 *tiles; u8 *indices; u16 width,height; } MapD5;
typedef union { u32 value; struct { u8 a:4; u8 right:1; u8 left:1; u8 down:1; u8 up:1; u8 run:1; } __attribute__((packed)) bits; struct { u32 a:4; u32 right:1; u32 left:1; u32 down:1; u32 up:1; u32 run:1; } w; } KeysD5;
typedef struct __attribute__((packed)) {u32 b0:1;} FlagD5;
static __inline__ MapD5 *const AsMapD5(void *q){return (MapD5*)q;}
void *sub_0801FEA8(void*,void*); void func_08031F2C(void*,u8);
void *sub_080D3960(void*,i32,void*);
void sub_080D3964(void*,void*,u32,void*);
static __inline__ void mapD5(MapD5 *out, void *root, u32 id) { ((void(*)(void*,void*,u32))(*(void***)root)[13])(out,root,id); }
static __inline__ u32 *tileD5(MapD5 *m,u32 x,u32 y) { u32 i,w; u8 *indices; u32 *tiles; tiles=m->tiles; w=m->width; if(tiles && x<=w && y<=m->height) { indices=m->indices; i=w*y+x; {u32 *r; if(indices) r=tiles+indices[i]; else r=tiles+i; return r;} } return 0; }
static __inline__ void *actionD5(u32 *out,u32 value,u32 z) { out[0]=value; out[1]=z; return out; }
void SavedPlayerActorActions_UpdateMountedInput(u8 *p,u16 *input) {
struct { PosD5 pos; MapD5 map; u32 action[2]; KeysD5 keys; } local;
u16 pressed; u8 dx,dy,dir; u32 x,y,index; u32 *tile; u8 *other; void *root; void **vt;
local.keys.value=0; pressed=0;
if(input) { local.keys.value=input[0]; pressed=input[2]; }
p[0x3E]=0;
if(!p[0xC3] && (pressed&1)) {
sub_0801FEA8(&local.pos,p);
switch(p[0x20]) {
case 1: local.pos.y=((u32)local.pos.y*65536-0x100000)>>16; break;
case 0: local.pos.y=((u32)local.pos.y*65536+0x100000)>>16; break;
case 2: local.pos.x=(i16)(local.pos.x-16); break;
case 3: local.pos.x=(i16)(local.pos.x+16); break;
}
{u32 id=*(u16*)(p+4); void *r1=*(void**)p; *AsMapD5(&local.map)=((MapD5(*)(void*,u32))(*(void***)r1)[13])(r1,id);}
x=local.pos.x>>3; y=(i16)local.pos.y>>3;
do{do{tile=tileD5(&local.map,x,y);}while(0);}while(0);
if(tile && ((u16*)tile)[1]&0xFFFE) {
{void *r2=*(void**)p;
((void(*)(void*,void*,u32))(*(void***)r2)[80])(r2,actionD5(local.action,*tile>>17,0),0);} return;
}
}
do{dx=0;}while(0); dy=0; dir=p[0x20];
if(p[0xC3] || (pressed&3)) p[0x3C]=35;
else if(({KeysD5 k;k.value=local.keys.value;({u32 t1=k.w.down|k.w.up; u32 t2=k.w.left|t1; u32 t3=k.w.right|t2; k.w.run|t3;});})) {
KeysD5 *kp=&local.keys;
if(kp->bits.left) do{dir=2;}while(0);
else if(kp->bits.right) do{dir=3;}while(0);
else if(kp->bits.down) do{dir=1;}while(0);
else if(kp->bits.up) do{dir=0;}while(0);
switch(dir) {
case 2: do{dx=254;}while(0); break;
case 3: do{dx=2;}while(0); break;
case 1: dy=254; break;
case 0: dy=2; break;
}
do{do{do{if(!((FlagD5*)(*(u8**)(p+0x34)+0x2210))->b0) {
if((((u8*)kp)[1]&1)==0) p[0x3E]=1;
else { p[0x3E]=2; do{dx*=2;}while(0); dy*=2; }
} else {
if((((u8*)kp)[1]&1)==0) { p[0x3E]=2; do{dx*=2;}while(0); dy*=2; }
else p[0x3E]=1;
}
}while(0);}while(0);}while(0);
}
do{*(i32*)(p+0x18)=(i8)dx*65536;}while(0);
*(i32*)(p+0x1C)=(i8)dy*65536;
if(p[0x20]!=dir) func_08031F2C(p,dir);
{void *r3=*(void**)p;
other=((void*(*)(void*,i32))(*(void***)r3)[16])(r3,44);}
if(other[0x20]!=dir) func_08031F2C(other,dir);
}
