#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0800DF30(void *,u16); const char *func_0800DF38(void *); u32 func_080D3330(const char *); void func_080D314C(void *,const void *,u32); void func_080D32E0(void *,const char *);
u8 *func_080E092C(u8 *p,u8 *a,i32 kind) {char buf[32]; u32 tmp; const char*s;u32 n;if(kind==255){func_0800DF30(&tmp,*(u16*)(a+4));s=func_0800DF38(&tmp);n=func_080D3330(s);if(n>31)n=31;func_080D314C(buf,s,n);buf[n]=0;*p=1;func_080D32E0(p+4,buf);}else{buf[0]=0;*p=0;func_080D32E0(p+4,buf);}return p;}
