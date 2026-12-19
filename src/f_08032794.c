#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u32 a,b,c;u8 d;} Agg;
i32 func_08032250(void *,void *,i32,i32,Agg);
extern u8 D_080E5CA4[];
void *func_08032794(void *p,void *q) {
func_08032250(p,q,6,32,(Agg){1,0,0,({0;})});
*(void **)((u8 *)p+4)=D_080E5CA4;
return p;
}
