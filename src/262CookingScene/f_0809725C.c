#include "prelude.h"
#undef EC
extern u16 D_08101140[][2];
extern u8 D_08100A0C[], D_08100A34[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_08100944[],D_08100A34[],D_08100A8E[];
typedef struct {u32 a,b;void *state;u32 c;u32 flag;} S;
void func_08094188(S*p,i32 n);
void func_080944C8(void *unused,u8 *dst,u8 *src);
typedef struct {u16 a,b,c,d;u32 rest[3];} Input;
void func_08099FC4(Input*);
extern u16 D_08101140[][2];
u16 func_0809725C(void *unused,void *unused2,Input *p){Input tmp;i32 i;u16 *values,*masks,*base;u32 flags;func_08099FC4(&tmp);*p=tmp;if(p->a==0){p->b=0;p->c=0;i=0;base=(u16*)(u8*)0x08100C24;flags=p->d;values=base+1;masks=base;do{if((u32)*masks & flags){p->a=*values;break;}values+=2;masks+=2;i++;}while(i<=7);if(p->a==0)p->a=base[17];}return p->a;}
