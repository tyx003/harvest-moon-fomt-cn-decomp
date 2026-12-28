#define ActorCollisionProbes_FindClearStepAlongX func_08024F90
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define F(p,t,o) (*(t*)((u8*)(p)+(o)))
u32 func_0800E4D0(void*);
i32 func_080256D8(void*);
i32 func_080ABAA8(void*,void*);
u8 func_08025890(void *p);
i32 func_080258A4(void *p);
typedef struct {u16 x,y,x2,y2;} RectLocal;
struct PairLocal {u32 a,b;};
u32 func_08024FDC(void *unused,void *p,RectLocal *src,i32 delta,u32 max);
u32 ActorCollisionProbes_FindClearStepAlongX(void *unused,void *p,RectLocal *src,i32 delta,u32 max){
 u32 i; struct PairLocal words=*(struct PairLocal*)src;
 i=1; if(i<=max) do {F(&words,volatile u16,0)+=delta;F(&words,u16,4)+=delta;if(!(u8)func_080ABAA8(p,&words))break; i++;}while(i<=max);return i;
}
