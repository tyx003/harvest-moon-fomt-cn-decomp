#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

struct GridCell { u8 kind:4; u16 value:6; u16 rest:6; } __attribute__((packed,aligned(2)));
static inline u32 GridKind(u8 *p){return ((struct __attribute__((packed)) { u8 kind:4; }*)p)->kind;}
u32 func_0809D30C(u8 *p,i32 x,i32 y);
i32 func_0809D438(void *,u32,void *);
i32 func_0809D3EC(u8 *p,i32 x,i32 y,i32 a){
u8 *q; i32 result=0;
q=p+(x*2+y*56);
if(GridKind(q+4)==4){result=func_0809D438(p,((struct GridCell *)(q+4))->value,(void *)a);((struct GridCell *)(q+4))->kind=0;((struct GridCell *)(q+4))->value=0;}
return result;}
static inline u32 ConvertValue(u32 n){
u32 result;u32 threshold;
if(n<=9) return n;
result=25;{if(n!=255){result=24;if(n<=79){result=10;threshold=19;
while(threshold<=79){if(n<threshold)break;if(n==threshold){result++;break;}result+=2;threshold+=10;}}}}
return result;}
i32 func_0809CE50(void *unused,u32 n);
u32 func_0809D1D4(void *unused,u32 n);
