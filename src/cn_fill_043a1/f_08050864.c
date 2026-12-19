#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080508C8(void*);void func_080AD6DC(void*,u32);u32 func_080AD758(void);
void func_08050864(u8*p,u32 n){
u32 lo=n>>31;lo>>=1;
if(n<lo||n>=func_080AD758()){func_080508C8(p);return;}
if((p[0x1dc]<<31)!=0){if(*(u32*)(p+0x1e0)==n)return;}else {{u32 v=1;v|=p[0x1dc];p[0x1dc]=v;}}
func_080AD6DC(p+0x1e4,n);*(u32*)(p+0x1e0)=n;p[0x1dc]|=2;
}
