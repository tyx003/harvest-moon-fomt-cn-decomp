#include "prelude.h"
#define ActorMotion_SelectAnimation func_0802B9DC
#define ActorMotion_SetIndexedGraphicMotion func_0802BAE4
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

inline static void InitWords(u8 *p, i32 z, i32 v) { *(i32 *)(p+4)=z; *(i32 *)(p+8)=z; *(i32 *)(p+20)=v; }
inline static i32 Init(u8 *p, u16 id, i32 z) { i32 zero=0; i32 one; *(u16 *)p=id; p-=30; one=1; *p=one; p[1]=z; InitWords(p,zero,0x150000); return one; }
u32 ActorMotion_SelectAnimation(u8 *);
void func_08031F44(void *, u16);
void func_0805E594(i32 *, i32, i32);
i32 func_080D30C8(void *, void *);
void ActorMotion_SetIndexedGraphicMotion(u8 *arg0,u16 arg1,u8 arg2) {
 i32 *q; u8 *p,*new_var2,*t; i32 zero,one,c; i16 zz[1]; long d; void *fr,*a,*b,*e; void **new_var; unsigned long val;
 p=arg0+0x56; zz[0]=0; one=Init(p,arg1,zz[0]);
 fr=*(void **)(arg0+0x10);
 if(fr!=NULL) {
  new_var2=(u8 *)fr;
  if(!arg2) {
   a=*(void **)fr; new_var=(void **)a; b=*new_var; e=*(void **)b;
   val=((i32 (*)(void *))*(void **)((u8 *)e+0x64))(b);
   func_0805E594((i32 *)(new_var2+0xB4),val,arg1);
   t=new_var2+0xC8; *t=one; t+=2; *t=zz[0]; t++; *t=one;
  } else {
   a=*(void **)fr; b=*(void **)a; e=*(void **)b;
   val=((i32 (*)(void *))*(void **)((u8 *)e+0x68))(b); c=val;
   func_0805E594((i32 *)(new_var2+0xB4),c,arg1);
   t=new_var2+0xC8; *t=one; t+=2; *t=zz[0]; ++t; *t=one;
  }
 }
{u8 *p2=arg0+0x34; zero=0; *p2=3;} switch(*(u8 *)(arg0+0x20)) { case 2: {i32 c,d; i32 *q; q=(i32 *)(arg0+0x38); c=-0xA0000; d=0xC0000; q[1]=c; q[2]=zero; q[5]=d;} break; case 3: {i32 c,d; i32 *q; q=(i32 *)(arg0+0x38); c=0xA0000; d=0xC0000; q[1]=c; q[2]=0; q[5]=d;} break; case 1: {i32 c,d; i32 *q; q=(i32 *)(arg0+0x38); c=-0xA0000; d=0xC0000; q[1]=zero; q[2]=c; q[5]=d;} break; case 0: {i32 c,d; i32 *q; q=(i32 *)(arg0+0x38); c=0xA0000; d=0xC0000; q[1]=0; q[2]=c; q[5]=d;} break; }
 *(u8 *)(arg0+0x58)=1; func_08031F44(arg0,ActorMotion_SelectAnimation(arg0)); *(u8 *)(arg0+0x54)=1;
}
