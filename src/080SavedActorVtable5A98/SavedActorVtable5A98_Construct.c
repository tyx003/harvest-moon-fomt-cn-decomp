#define SavedActorVtable5A98_Construct func_08024708
#include "prelude.h"
void * func_0802B69C(void *, i32, i32);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080E5A98[];
extern u8 D_080F06E0[];
u16 func_0802CEEC(void *);
void func_0800EFCC(void *);
void func_0802C070(void *);
void func_08031F44(void *, u32);
typedef struct { u8 a, b; u16 pad; u32 w[6]; } Tail;
typedef struct { u8 b; } Byte;
static inline void initbyte(u8 *p) { ((Byte *)p)->b = 0; }
static inline void initshort(u16 *p) { *p = 0; }
static inline void inittail(Tail *p) {
p->a=0; p->b=0; p->w[0]=0; p->w[1]=0; p->w[2]=0; p->w[3]=0; p->w[4]=0; p->w[5]=0;
}
static inline u8 *setminus(u8 *p) { *(i32 *)p=-1; return p+4; } static inline void initgroup(u8 *q6) { initshort((u16 *)q6); q6+=2; q6=setminus(q6); q6=setminus(q6); initbyte(q6); q6++; initbyte(q6); }
void *SavedActorVtable5A98_Construct(void *arg0, i32 arg1, i32 arg2) {
u8 *q1,*q2,*q3,*q4,*q5,*q6,*q7;
u16 anim;
func_0802B69C(arg0,arg1,arg2);
*(u32 *)((u8 *)arg0+0x14)=(u32)D_080E5A98;
*(i32 *)((u8 *)arg0+0x34)=arg2;
*(i32 *)((u8 *)arg0+0x38)=arg2+0x1BD8;
q1=(u8 *)arg0; q1+=0x3C; initbyte(q1); q1++; initbyte(q1); q1++; initbyte(q1);
*(u8 *)((u8 *)arg0+0x3F)=0x0F;
q2=(u8 *)arg0; q2+=0x40; initbyte(q2); q2++; initbyte(q2); q2++; initbyte(q2); q2+=2; initshort((u16 *)q2);
q3=(u8 *)arg0; q3+=0x60; *(u32 *)q3=(u32)D_080F06E0; *(u16 *)(q3+4)=0;
func_0800EFCC((u8 *)arg0+0x68);
q3[0xC]=0; q3[0xD]=0; *(u32 *)(q3+0x10)=0x3B; q3[0x14]=0;
q4=(u8 *)arg0; q4+=0x78; initbyte(q4); q4++; initbyte(q4); q4++; initbyte(q4);
((struct {u16 h;} *)((u8 *)arg0+0x7C))->h=0xFFFF;
q5=(u8 *)arg0; q5+=0x80; *(u32 *)q5=0; q5+=8; inittail((Tail *)q5);
*(u8 *)((u8 *)arg0+0xA4)=1;
initgroup((u8 *)arg0+0xA6);
*(u8 *)((u8 *)arg0+0xB2)=0x64;
q7=(u8 *)arg0; q7+=0xB3; initbyte(q7); q7++; initbyte(q7); q7+=0xC;
initbyte(q7); q7++; initbyte(q7); q7++; initbyte(q7); q7++; initbyte(q7); q7++; initbyte(q7); q7++; initbyte(q7);
func_0802C070(arg0);
anim = func_0802CEEC(arg0);
if (*(u16 *)((u8 *)arg0+0x22) != anim) func_08031F44(arg0, anim);
return arg0;
}
