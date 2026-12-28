#include "prelude.h"
#define AActorEntity_UpdateAnimationAndAxisMotion func_080321C0
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0801FBF4(void*,i32);
typedef struct {u8 pad[8];i32 a,b;u8 pad1[20];u16 countdown,reload;i32 step;i16 limit;u8 mode;} Obj;
void AActorEntity_UpdateAnimationAndAxisMotion(Obj *obj,i32 arg1){
    u16 n;
    u8 dir;
    i32 step,pos,hi,limit,next;
    i32 diff,saved;
    n=obj->countdown;
    if(n)obj->countdown=n-1;else obj->countdown=obj->reload;
    step=obj->step;
    if(step){
        dir=obj->mode==0;
        pos=dir?obj->a:obj->b;
        hi=pos>>16;
        limit=obj->limit;
        diff=limit-hi;
        saved=diff;
        if(diff==0){obj->step=0;}
        else{
            next=pos+step;
            if(diff<=0)next=pos-step;
            pos=next;
            if((pos>>16)!=hi){
                diff=limit-(pos>>16);
                if(saved>0?diff<=0:diff>=0)obj->step=0;
            }
            if(dir)obj->a=pos;else obj->b=pos;
        }
    }
    func_0801FBF4(obj,arg1);
}
