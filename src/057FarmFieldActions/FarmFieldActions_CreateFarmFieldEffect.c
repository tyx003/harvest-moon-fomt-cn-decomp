/* HMcn semantic names: generated ABI aliases */
#define FarmFieldActions_CreateFarmFieldEffect func_0801C2E4
#include "prelude.h"

#define CP(n,o) n=(Cell *)((u8 *)o+HZ(o))
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct { u16 *p; u32 extra; } Ret8;
typedef struct { u8 a:2; u8 b:2; u8 p0:4; u8 p1; u16 c:10; u16 d:6; u16 e:10; u16 pp:6; u16 q; u16 h; } Cell;
typedef struct { u32 x:10; u32 y:16; u32 z:6; } Hi;
extern u8 *D_0300040C;
extern u32 D_080E6078[];
void *__builtin_new(i32);
void sub_080A4770(void *, void **, i32, i32);
i32 _call_via_r1(void **, i32);
void _call_via_r2(void *, i32, void *);
void sub_080D3964(u16 **, i32, u16, i32);
typedef struct { u32 w[8]; } Blob; static inline Blob *const AsB(u8 *p){return (Blob *)p;}
static inline u32 low16(u32 x){return (u16)x;}
void FarmFieldActions_CreateFarmFieldEffect(void **obj, i32 idx, u32 a2, u32 a3, i32 a4, u32 a6)
{
Ret8 result; Cell *c; i32 *r4; u8 *r5; i32 *r6; u8 **slot; u8 *dst;
u16 v=a6; u8 *base=D_0300040C+0x4DC;
c=(Cell *)(base+(idx+idx*2)*4);
c->a=1;
c->c=_call_via_r1(obj,*(i32 *)((u8 *)*obj+0x14));
c->d=low16(a2) & 63;
{Cell *c1,*c2,*c3; CP(c1,c); c1->e=(u16)a2>>6;
CP(c2,c1); ((Hi *)((u8 *)c2+4))->y=(u16)a3;
CP(c3,c2); c3->b=a4; c3->h=v;}
slot=(u8 **)((u8 *)obj+0x10B0); slot+=idx;
r5=__builtin_new(0x4C);
r4=(i32 *)_call_via_r1(obj,*(i32 *)((u8 *)*obj+0x64));
sub_080A4770(r5,obj,2,0x1B);
*(u32 **)(r5+0x24)=D_080E6078;
dst=r5+0x28;
r6=(i32 *)*r4;
result = ((Ret8 (*)(void *,u16))r6[3])(r4,v);
*AsB(dst) = ((Blob (*)(void *,u32))r6[4])(r4,*result.p);
r5[0x48]=1+HZ(r5);
{u8 **s2=slot; u8 *n=r5; if(n!=*s2 && *s2!=0) _call_via_r2(*s2,3,(void *)((i32 *)(*(i32 **)(*s2+0x24)))[2]);
*s2=n;}
}
