#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080E2F58(void *,i32);void func_080CD9AC(void *);i32 func_0800C040(i32);
void func_0808C190(void *p,i32 a);
typedef struct {u32 a,vt;i32 base;u8 pad[0x8c];u8 flag;u8 pad2[0x63];i32 x,y,z,state;} O882;
void *func_0808C138(O882 *p){i32 base;i32 *out;func_080CD9AC(p);p->vt=0x080E71B4;p->flag=0;p->x=(base=p->base)+0x1C2C;p->y=base+0x1C38;out=&p->z;*out=func_0800C040(base+0x1F4);p->state=0;return p;}
u8 func_0808D87A(u8 a);
void func_0808D3E2(void);
