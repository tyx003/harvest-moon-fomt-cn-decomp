#include "prelude.h"
#undef EC

extern u16 D_08106E80[],D_08106E8C[]; void func_080A4624(void*);
void func_080A5EF0(void *obj) { u8 *base,*p; u16 *t; u32 kind,v,mask,w; u16 *t2; u8 z; func_080A4624(obj); base=*(u8 **)((u8*)obj+148); if (*(i32*)obj==6) { kind=(u32)(base[0x21A0]<<30)>>30; if(kind==1) {p=(u8*)obj+180;t=D_08106E80; v=p[2]+1; z=0;p[2]=v;mask=255; v&=mask; if((u8)v>=t[4]) {p[2]=z;p[1]=kind;} p=(u8*)obj+184;t2=D_08106E8C;w=p[2]+1;p[2]=w; if((w&mask)>=t2[4]) {p[2]=z;p[1]=kind;} } } }
