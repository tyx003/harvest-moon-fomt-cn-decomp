#include "prelude.h"

extern "C" {
struct Axis {i32 p,v;};
struct MoveRect {i16 x,y,X,Y; MoveRect(){} MoveRect(const MoveRect &a,int dx,int dy){int ax=a.x,ay=a.y,aX=a.X,aY=a.Y;x=dx+ax;y=dy+ay;X=dx+aX;Y=dy+aY;} MoveRect(int a,int b,int c,int d){x=a;y=b;X=c;Y=d;}};
typedef struct MoveObj {void **root; u16 id,pad; i32 x,y,z; void **vt; i32 dx,dy; u8 pad20[24]; void *schedule; u8 a,b,c,wait; u16 timer;} MoveObj;
typedef struct MoveList {u16 count,pad; void *entries;} MoveList;
typedef struct MovePhase {u32 unused; void *path;} MovePhase;
typedef struct MovePath {void *entries; u16 count; u8 pad[5]; u8 flags;} MovePath;
typedef struct MoveStep {i16 a,b; u16 duration; u8 flags,pad;} MoveStep;
void *_call_via_r1(void *,void *);
void *_call_via_r2(void *,i32,void *);
}
static inline int Test(const MoveRect &a,const MoveRect &b) {
 return ((a.x-b.X)&(b.x-a.X)&(a.y-b.Y)&(b.y-a.Y));
}
typedef MoveRect (*RectFn)(MoveObj *);
static inline MoveRect GetRect(MoveObj *o) {
 return ((RectFn)o->vt[3])(o);
}
static inline int ShouldSkip(MoveObj *p, MoveList *list, MovePhase *phase, u32 time) {
 int r = 0;
 if (p->b + 1 < list->count && time >= *(u16 *)(phase + 1)) r = 1;
 return r;
}
extern "C" void func_08035114(MoveObj *p) {
 void **root; MoveList *list; MovePhase *phase; MovePath *path; MoveStep *step;
 u32 clock; int hour; u32 time; int update;
 do{root=p->root;}while(0);
 if(!p->schedule)return;
 list=((MoveList **)((void **)p->schedule)[2])[p->a];
 if(!list)return;
 if(p->b>=list->count)return;
 phase=(MovePhase *)list->entries+p->b;
 path=(MovePath*)phase->path;
 if(!path)return;
 clock=*(u16 *)((u8 *)_call_via_r1(root,(*(void ***)root)[81])+10);
 hour=((clock<<27)>>27)-6; if(hour<0)hour+=24;
 time=hour*60+((clock<<21)>>26);
 update=0;
 if(path->entries && path->count) {
  if(p->c>=path->count)return;
  if((i32)(path->flags<<27)>=0) {
   MoveStep *step; i32 axp,axv,ayp,ayv; i32 *x,*v; int axis,f,old,next,whole,delta,skip,allowed,target;
   step=(MoveStep *)path->entries+p->c;
   f=0;if((i32)((u8)step->duration<<31)==0)f=1;axis=f;
   axp=p->x;ayp=p->y;axv=p->dx;ayv=p->dy;
   if(f){x=&axp;v=&axv;}else{x=&ayp;v=&ayv;}
   old=*x>>16;next=*x+*v;whole=next>>16;delta=whole-old;
   skip=0; {i32 t=p->timer; i32 lim=750; if(t>=lim)skip=1;}
   allowed=1;
   if(p->wait){allowed=0;if(skip)p->wait=0;else p->wait--;if(!p->wait)update=1;}
   if(!skip && delta){
    MoveObj *other;
    other=(MoveObj*)_call_via_r2(root,0,(*((void ***)root))[16]);
    if(other && other->id==p->id) {
     const MoveRect &a=GetRect(p); const MoveRect &b=GetRect(other);  int dx,dy;
 if(axis){dx=delta;dy=0;}else{dx=0;dy=delta;}
 if(Test(a,b)>=0) {
  if(Test(MoveRect(a,dx,dy),b)<0)allowed=0;
 }
    }
   }
   if(allowed){
    target=step->b;
    int lo;
    if(old==target || whole==target || (lo=(target<old),(target<whole && !lo) || (target>=whole && lo))){
     *x=target<<16;*v=0;
     if(++p->c<path->count)update=1;
     else {if(p->b+1>=list->count)return;p->c=0;p->b++;update=2;}
    }else *x=next;
    p->x=axp;p->y=ayp;p->dx=axv;p->dy=ayv;
   }else p->timer++;
  }else{
   MoveStep *step; i32 axp,axv,ayp,ayv; i32 *x,*v;int axis;int skip,old,next,whole,delta,allowed,target;
   step=(MoveStep *)path->entries+p->c;
   int f=0;if(((step->flags<<29)&0x80000000u)==0)f=1;axis=f;
   skip=ShouldSkip(p,list,phase,time);
   if(skip && p->id!=(i32)_call_via_r1(root,(*(void ***)root)[5])){p->c=0;p->b++;update=2;goto notify;}
   if(!p->timer){
    axp=p->x;ayp=p->y;axv=p->dx;ayv=p->dy;
    if(axis){x=&axp;v=&axv;}else{x=&ayp;v=&ayv;}
    old=*x>>16;next=*x+*v;whole=next>>16;delta=whole-old;
    allowed=1;
    if(p->wait){allowed=0;if(skip)p->wait=0;else p->wait--;if(!p->wait)update=1;}
    if(!skip && delta){
     MoveObj *other;
     other=(MoveObj*)_call_via_r2(root,0,(*((void ***)root))[16]);
     if(other && other->id==p->id) {
     const MoveRect &a=GetRect(p); const MoveRect &b=GetRect(other);  int dx,dy;
 if(axis){dx=delta;dy=0;}else{dx=0;dy=delta;}
 if(Test(a,b)>=0) {
  if(Test(MoveRect(a,dx,dy),b)<0)allowed=0;
 }
    }
    }
    if(allowed){
     target=step->a;
     if(whole==target || ((target-old)^(target-whole))<0){
      *x=target<<16;*v=0;
      if(skip || !step->duration){
       if(++p->c>=path->count){p->c=0;if(skip)p->b++;update=2;}else update=1;
      }else{p->timer=1;update=1;}
     }else *x=next;
     p->x=axp;p->y=ayp;p->dx=axv;p->dy=ayv;
    }
   }else if(skip || ++p->timer>step->duration){
    p->timer=0;
    if(++p->c>=path->count){p->c=0;if(skip)p->b++;update=2;}else update=1;
    goto notify;
   }
  }
 }else if(p->b+1<list->count && time>=*(u16 *)(phase+1)){
  p->c=0;p->b++;update=2;
 }
 if(update<=0)return;
 notify: _call_via_r2(p,update,p->vt[15]);
}
