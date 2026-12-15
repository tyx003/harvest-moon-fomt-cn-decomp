#include "prelude.h"
#undef EC

typedef struct { i32 v[6]; } SIdx6;
extern SIdx6 D_08106F80;
u8 func_0809FF3C(i32); i32 func_0809FE54(i32);
i32 func_0800F90C(void *,i32); void *func_0809FC30(void *,i32);
i32 func_0800B524(void *,i32); i32 func_0800DC14(void *);
u8 func_0800DBF0(void *); i32 func_0800DB10(u8 *);
u32 func_0809DED0(void *); u32 func_0809DEE4(void *);
i32 func_080AA328(u8 *arg0) {
 SIdx6 ids; u8 b; u8 *o94; u8 *base; u8 *t; i32 *p; u32 i; i32 found; i32 r; void *e;
 o94=arg0+0x94; base=(u8 *)(*(i32 *)o94+0x1CD4);
 if(func_0809FF3C((i32)base))return 0;
 if(func_0809FE54((i32)base))return 0;
 t=(u8 *)(*(i32 *)o94+0x1C34);found=0;
 if((u8)func_0800DC14(t)==0) {b=func_0800DBF0(t);if(func_0800DB10(&b)==0x4B)goto set_found;}
 r=func_0800F90C((void *)(*(i32 *)o94+0x1C38),0x4B);
 if(r!=-1)goto set_found;
 if(func_0800B524((void *)(*(i32 *)o94+0x380),0x4B)==r)goto check;
 set_found: found=1;
 check: if(found)return 0;
 ids=D_08106F80;i=0;p=ids.v;
 for(;i<=5;i++){e=func_0809FC30(base,*p);if(e){if(func_0809DED0(e)>0xC34FU){if(func_0809DEE4(e)<=3U)return 1;}}p++;}
 return 0;
}
