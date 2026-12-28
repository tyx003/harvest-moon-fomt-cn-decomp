#include "prelude.h"
#define SavedPlayerActorActions_ApplyMovementWithCollision func_0802CB60
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i16 x,y,r,b; } __attribute__((aligned(4))) RectCD;
typedef struct ObjCD { void **root; u16 map,pad; i32 x,y,z; void **vt; i32 dx,dy; u8 dir; u8 pad21[0x1b]; u8 kind; u8 pad3d; u8 mode; u8 tail[0x74]; u8 timer,charge; } ObjCD;
extern u32 D_080F0ED4[],D_080F0FC4[];
#define sub_080D3960(a,b,f) ((void *(*)(void *,i32))(f))(a,b)
#define sub_080D395C(a,f) ((i32 (*)(void *))(f))(a)
#define sub_080D3964(a,b,c,f) ((i32 (*)(void *,i32,i32))(f))(a,b,c)
void func_08025100(void *,i32,i32);
i32 func_080ABAA8(void *,void *);
static inline RectCD getrect(ObjCD *p) { return ((RectCD (*)(ObjCD *))p->vt[3])(p); }
static inline RectCD movebox(RectCD *p,i32 x,i32 y) { RectCD r; i32 a,b,c,d; RectCD *out; a=p->x;b=p->y;c=p->r;d=p->b;out=&r;out->x=x+a;out->y=y+b;out->r=x+c;out->b=y+d;return r; }
static inline u8 hitbox(RectCD *a,RectCD *b) { return (u32)((b->x-a->r)&(a->x-b->r)&(b->y-a->b)&(a->y-b->b))>>31; }
static inline u8 special(u32 id) { return id-43<=26; }
static inline void moveinto7(RectCD *out,RectCD*p,i32 y,i32 x){i32 a=p->x,b=p->y,c=p->r,d=p->b;out->x=x+a;out->y=y+b;out->r=x+c;out->b=y+d;}
typedef struct {i32 v[3];} Area7;
void SavedPlayerActorActions_ApplyMovementWithCollision(ObjCD *p) {
 Area7 area;
 void **root;
 u32 map,able,dir,charge,n,*ids,i,id;
 ObjCD *qa[1];
 RectCD a,b,c,d;
 RectCD *pa,*pb,*pc;
 i32 x,y,ox,oy,dy,dx,lim;
 u32 overlap;
 u32 j;
 ObjCD *t;
 if(p->timer) {
  if(--p->timer==0) {
   for(j=43;j<=69;j++) { t=sub_080D3960(p->root,j,((void **)*p->root)[16]); if(t) sub_080D395C(t,t->vt[16]); }
  } else if(p->charge<90) p->charge++;
 } else if(p->charge) p->charge--;
 root=p->root;map=p->map;
 if((p->dx || (dy=p->dy)) && p->kind!=44 && p->kind!=53) {
  a=getrect(p);pa=&a;
  able=(u8)(sub_080D395C(p,p->vt[16])^1);
  dir=p->dir;charge=p->charge;
  b=movebox(pa,((i16 *)&p->dx)[1],((i16 *)&p->dy)[1]);
  pb=&b;
  if(p->mode!=2) { n=60;ids=D_080F0ED4; } else { n=21;ids=D_080F0FC4; }
  for(i=0;i<n;i++) {
   id=ids[i];qa[0]=sub_080D3960(root,id,((void **)*root)[16]);
   if(qa[0] && qa[0]->map==map) {
    c=getrect(qa[0]);pc=&c;
    overlap=(u32)((pc->x-pa->r)&(pa->x-pc->r)&(pc->y-pa->b)&(pa->y-pc->b))>>31;
    if(!overlap && hitbox(pb,pc)) {
     p->dx=0;p->dy=0;
     if(able && special(id)) { sub_080D3964(qa[0],dir,charge,qa[0]->vt[33]);p->timer=8; }
    }
   }
  }
 }
 dx=p->dx;dy=p->dy;
 if(dx==0 && dy==0) return;
 ox=p->x;oy=p->y;x=dx+ox;y=dy+oy;
 if(x<0) x=0;else {lim=(i32)sub_080D3960(root,map,((void **)*root)[11])<<16;if(x>lim)x=lim;}
 if(y<0) y=0;else {lim=(i32)sub_080D3960(root,map,((void **)*root)[12])<<16;if(y>lim)y=lim;}
 if((u8)(p->kind-44)<=1) {p->x=x;p->y=y;} else {
  area=((Area7(*)(void*,u32))((void**)*root)[13])(root,map);
  d=getrect(p);
  if((u8)func_080ABAA8(&area,&d)) { p->x=x;p->y=y; }
  else {
   RectCD next; i32 ddx,ddy;
   ddx=(x>>16)-(ox>>16);ddy=(y>>16)-(oy>>16);
   {i32 a=d.x,b=d.y,c=d.r,e=d.b;RectCD *out=&next;out->x=ddx+a;out->y=ddy+b;out->r=ddx+c;out->b=ddy+e;}
   {u8 bad[1]; bad[0]=func_080ABAA8(&area,&next); bad[0]^=1;
   if(bad[0]) {apply7:p->x=x;p->y=y;}
   else if(ddx>0) func_08025100(p,3,ddx);
   else if(ddx<0) func_08025100(p,2,-ddx);
   else if(ddy>0) func_08025100(p,0,ddy);
   else if(ddy<0) func_08025100(p,1,-ddy);}
  }
 }
 if((u8)sub_080D395C(p,p->vt[16])) {ObjCD *attached=sub_080D3960(root,44,((void **)*root)[16]);attached->x=p->x;attached->y=p->y;}
}
