#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern void func_08076A44(void *,i32);
extern u32 func_080D3330(const char *);
extern void func_080D314C(void *,const void *,u32);
extern void func_080D32E0(void *,const char *);
void func_080E11F4(u8 *p,i32 flags);
u8 *func_080E1144(u8 *p,void **a,i32 kind) { char buf[32]; const char *s; u32 n; if(kind==255) { s=a[1]; n=func_080D3330(s); if(n>31)n=31; func_080D314C(buf,s,n); buf[n]=0; *p=1; func_080D32E0(p+4,buf); } else { buf[0]=0; *p=0; func_080D32E0(p+4,buf); } return p; }
