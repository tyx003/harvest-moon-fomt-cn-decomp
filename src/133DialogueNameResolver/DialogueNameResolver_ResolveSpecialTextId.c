#include "prelude.h"

#define DialogueNameResolver_ResolveSpecialTextId func_0803B270
/* ABI: func_08009B08 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_08009B08();
/* ABI: func_08009B28 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_08009B28();
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080F11D4[],D_080F11E0_STR[],D_080F11E4[];
void *func_08009AFC(void *);
char *func_0800E4C0(void *); char *func_0800E4C4(void *);
char *func_0809AC2C(void *); char *func_0809E504(void *);
void *func_0809FDBC(void *);
u32 func_080D3330(const char *);
void func_080D314C(void *,const void *,u32);
void func_080D32E0(void *,const void *);
static inline void copy31(char *dst,char *src) { u32 n; n=func_080D3330(src); if(n>31)n=31; func_080D314C(dst,src,n);dst[n]=0; }
/* Resolve a special text ID to a bounded name and mark whether it was found. */
u8 *DialogueNameResolver_ResolveSpecialTextId(u8 *out,u8 *context,u32 textId) {
char name[32]; char *source;
switch(textId) {
case 0xFF21:
if((u8)func_08009B28(*(u8 **)(context+4)+20) && ((i32)((u32)*(u8 *)(*(u8 **)(context+4)+0x21C8)<<29)<0)) {source=(char *)D_080F11D4;copy31(name,source);}
else {source=func_0800E4C0(*(u8 **)(context+4)+0x1BD8);copy31(name,source);} *out=1; func_080D32E0(out+4,name); break;
case 0xFF22:
{ char *dst; void *animal; animal=(void *)func_08009B08(*(u8 **)(context+4)+20); dst=name;
if(animal)source=func_0809AC2C(animal);else source=(char *)D_080F11E0_STR;
copy31(dst,source); }*out=1;func_080D32E0(out+4,name);break;
case 0xFF23:
source=func_0809AC2C(*(u8 **)(context+4)+0x1C70);
copy31(name,source);*out=1;func_080D32E0(out+4,name);break;
case 0xFF29:
source=func_0800E4C4(*(u8 **)(context+4)+0x1BD8);
copy31(name,source);*out=1;func_080D32E0(out+4,name);break;
case 0xFF2A: {void *payload;
payload=func_0809FDBC(*(u8 **)(context+4)+0x1CD4);
if(payload) {source=func_0809E504(func_0809FDBC(*(u8 **)(context+4)+0x1CD4));copy31(name,source);}
else {u32 n; source=(char *)D_080F11E4;n=func_080D3330(source);if(n>31)n=31;func_080D314C(name,source,n);name[n]=(u32)payload;*out=1;func_080D32E0(out+4,name);return out;}
*out=1;func_080D32E0(out+4,name);break; }
case 0xFF24:
source=func_08009AFC(*(u8 **)(context+4)+20);
copy31(name,source);*out=1;func_080D32E0(out+4,name);break;
case 0xFF25:case 0xFF26:case 0xFF27:case 0xFF28:
{u8 found;found=1;func_080D32E0(name,(void *)(textId*24+(u32)context)-0x17EB70);*out=found;}func_080D32E0(out+4,(void *)name);break;
case 0xFF2B:source=(char *)(*(u8 **)(context+4)+0x21E0);copy31(name,source);*out=1;func_080D32E0(out+4,name);break;
case 0xFF2C:source=(char *)(*(u8 **)(context+4)+0x21F0);copy31(name,source);*out=1;func_080D32E0(out+4,name);break;
case 0xFF2D:source=(char *)(*(u8 **)(context+4)+0x2200);copy31(name,source);*out=1;func_080D32E0(out+4,name);break;
default:name[0]=0;*out=0;func_080D32E0(out+4,name);break;
}
return out;
}
