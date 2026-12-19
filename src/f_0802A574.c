#include "prelude.h"
#undef EC
i32 IsRecordEmpty();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct __attribute__((packed,aligned(2))) { u16 id:10; i16 x:16; i16 y:16; u8 status; } PosA7;
typedef struct { u32 w[3]; } MapA7;
i32 sub_0800F39C(void*); u32 func_0800F1E4(void*); i32 func_0800F238(void*); i32 func_0800DF90(void*); i32 func_0800DF34(void*); i32 func_080AC008(void*,i32,i32); i32 func_080ABAA8(void*,void*);
i32 func_0802A574(u8 *obj) {
MapA7 map;
struct { PosA7 pos; u8 item; u8 pad[3]; i16 rect[3][4]; } local;
void *record; void *root; u32 id; i32 x,y,tx,ty; i16 *rect; i32 result; u8 *it; MapA7 *mp;
record=*(u8**)(obj+0x38)+0x54;
if((u8)IsRecordEmpty(record)) return 2;
if((u8)sub_0800F39C(record)) goto zero;
tx=*(i16*)(obj+0xA); ty=*(i16*)(obj+0xE); x=tx; y=ty;
switch(obj[0x20]) {
case 1: ty=y-20; y-=16; break;
case 0: ty=y+20; y+=16; break;
case 2: tx=x-20; x-=16; break;
case 3: tx=x+20; x+=16; break;
}
root=*(void**)obj; id=*(u16*)(obj+4);
map=((MapA7(*)(void*,i32))(*(u32**)root)[13])(root,id);
do{mp=&map;}while(0);
switch(func_0800F1E4(record)) {
case 0: goto zero;
default: break;
case 1:
{i32 r=func_0800F238(record); u8 *ip=&local.item; i32 ok; do{*ip=r;}while(0); ok=func_0800DF90(ip); ip=0; if(!(u8)ok) break;}
it=&local.item; switch(func_0800DF34(it)) {
case 0x31: if(!(u8)func_080AC008(mp,tx,ty)) break; goto zero;
case 0x35: return 3;
case 0x32: case 0x59: case 0x5A: break;
default: goto zero;
}
result=((i32(*)(void*,void*,void*))(*(u32**)root)[58])(root,({PosA7 *q=&local.pos; q->id=id; q->x=x; q->y=y; q;}),it);
switch(result) { case 1: break; case 0: return 1; case 2: if(func_0800DF34(&local.item)!=0x31) goto zero; break; }
break;
zero: return 0;
case 2: rect=local.rect[0]; goto rectangle;
case 3: rect=local.rect[1]; goto rectangle;
case 4: rect=local.rect[2];
rectangle:
rect[0]=x-7; rect[1]=y-4; rect[2]=x+7; rect[3]=y+5;
return (u8)func_080ABAA8(mp,rect)?2:1;
case 5: break;
}
return 2;
}
