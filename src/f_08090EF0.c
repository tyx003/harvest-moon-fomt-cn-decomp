#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080E2F58(void *,i32);void func_080CDBD4(void *);i32 func_0800DB10(i8 *);
void func_0808E8F8(void *p,i32 a);
typedef struct {u32 a,vt;i32 base;u8 pad[0x8c];u8 flag;u8 pad2[0x63];i32 x,y,z,state;} O882;
void *func_0808E8A4(O882 *p);
u8 func_080903F0(u8 a);
i32 func_08090EF0(i32 unused,i8 a){i8 v=a;if(func_0800DB10(&v)<=0x2f && (7&func_0800DB10(&v))==5)return 1;return 0;}
