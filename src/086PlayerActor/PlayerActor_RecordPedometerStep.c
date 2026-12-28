#include "prelude.h"
#define PlayerActor_RecordPedometerStep func_0802AB14
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline void Set(i32*q,i32 v){i32 z=0;q[0]=v;q[1]=z;}
/* Increment the saved pedometer. Queue a milestone event only when the
 * count changes and the new value is exactly one of the listed thresholds. */
u32 func_0800E938(void*);void func_0800ED6C(void*);i32 func_080D30D0(void*,void*,i32,i32);
void PlayerActor_RecordPedometerStep(u8*obj){u32 old;old=func_0800E938(*(void**)(obj+0x38));func_0800ED6C(*(void**)(obj+0x38));if(old==func_0800E938(*(void**)(obj+0x38))){}else{switch(func_0800E938(*(void**)(obj+0x38))){case 10000:{i32 t[2];i32*q;u8*p;i32*f;i32 zero;p=*(u8**)obj;f=(i32*)(*(u32*)p+0x140);q=t;Set(q,822);func_080D30D0(p,q,1,*f);break;}case 100000:{i32 t[2];i32*q;u8*p;i32*f;i32 zero;p=*(u8**)obj;f=(i32*)(*(u32*)p+0x140);q=t;Set(q,823);func_080D30D0(p,q,1,*f);break;}case 1000000:{i32 t[2];i32*q;u8*p;i32*f;i32 zero;p=*(u8**)obj;f=(i32*)(*(u32*)p+0x140);q=t;Set(q,824);func_080D30D0(p,q,1,*f);break;}case 10000000:{i32 t[2];i32*q;u8*p;i32*f;i32 zero;p=*(u8**)obj;f=(i32*)(*(u32*)p+0x140);q=t;Set(q,825);func_080D30D0(p,q,1,*f);break;}case 100000000:{i32 t[2];i32*q;u8*p;i32*f;i32 zero;p=*(u8**)obj;f=(i32*)(*(u32*)p+0x140);q=t;Set(q,826);func_080D30D0(p,q,1,*f);break;}case 1000000000:{i32 t[2];i32*q;u8*p;i32*f;i32 zero;p=*(u8**)obj;f=(i32*)(*(u32*)p+0x140);q=t;Set(q,827);func_080D30D0(p,q,1,*f);break;}}}}
