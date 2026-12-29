#include "prelude.h"
#undef EC
extern i32 D_080FE414[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline i32 slot(u8 *b,i32 i){u8 *p=b+(i*4+4);return *(i32 *)p;}
static inline i32 field(i32 *t,i32 k,i32 off){i32 *p;k*=28;p=t+off;return *(i32 *)((u8 *)p+k);}
extern i32 D_080FE414[];
i32 func_0800DC88();
i32 func_0800DDB4();
i32 func_080CA3FC();
void func_080816B8(u8 *obj,i32 index) {
u8 tmp[4];
i32 *table=D_080FE414;
u8 *base=obj+0x2A4;
i32 k=slot(base,*(i32 *)(obj+16));
if(field(table,k,3)==0) {
k=slot(base,index);
func_0800DC88(tmp,table[k*7]);
func_080CA3FC(obj,func_0800DDB4(tmp));
} else {
k=slot(base,index);
func_080CA3FC(obj,field(table,k,2));
}
}
