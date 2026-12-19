#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct __attribute__((packed,aligned(2))) { u32 id:10; u16 x:16; u16 y:16; } AnimPos080D7FE8;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct __attribute__((packed,aligned(2))) ReadPos {u32 id:10;i32 x:16;i32 y:16;} ReadPos;
typedef struct Rec { AnimPos080D7FE8 pos; u8 direction; } Rec;
void *func_080D30CC(void *,i32,void *);
void func_080D30C8(void *,void *);
void func_080D314C(void *,void *,i32);
void func_08031EB0(void *,void *);
void func_0801FC0C(void *,u32,i16,i16);
void func_080A04C8(void *);
void func_0800EEAC(void *,i32);
static inline void set(AnimPos080D7FE8 *p,i32 id,i16 x,i16 y) {p->id=id;p->x=x;p->y=y;}
/* Move an actor to a location and update the player's associated records. */
void func_080D7754(u8 *scene,i32 actorIndex,i32 location,i32 x,i32 y,i32 direction) {
 i32 id=location;
 Rec out;
 Rec *q;
 AnimPos080D7FE8 pos;
 void *actor;
 void *base;
 i32 item;
 if(actorIndex<=73) {
 actor=func_080D30CC(*(void **)(scene+168),actorIndex,*(void **)(**(u8 ***)(scene+168)+64));
 if(actor) {
 set(&pos,id,x,y);
 q=&out;func_080D314C(q,&pos,6); q->direction=direction;
 func_08031EB0(actor,&out);
 func_080D30C8(actor,*(void **)(*((u8 **)actor+5)+32));
 }
 } else {
 actor=func_080D30CC(*(void **)(scene+168),actorIndex,*(void **)(**(u8 ***)(scene+168)+64));
 if(actor) {
 set(&out.pos,id,x,y);
 func_0801FC0C(actor,((ReadPos *)&out)->id,((ReadPos *)&out)->x,((ReadPos *)&out)->y);
 func_080D30C8(actor,*(void **)(*((u8 **)actor+5)+32));
 }
 }
 if(actorIndex==0) {
 if(id==25) func_080A04C8(*(u8 **)(scene+140)+7380);
 item=0;
 if((u32)(id-53)<=254) item=id-52;
 else if((u32)(id-309)<=254) item=id-308;
 if(item>0) func_0800EEAC(*(u8 **)(scene+140)+7128,item);
 }
}
