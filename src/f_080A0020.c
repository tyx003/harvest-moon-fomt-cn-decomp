#include "prelude.h"
#undef EC
typedef struct { u32 f0 : 10; u32 f1 : 6; u32 f2 : 10; u32 f3 : 6; u32 f4 : 10; u32 f5 : 6; } AnimDesc0809;
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct{u32 w[5];} HeadA;typedef struct{HeadA head;u8 str[16];u8 b24,b25,b26;} RecA;typedef struct{u8 a:1,b:7;} FlagA;
void *func_080D314C(void*,const void*,u32);void *func_0809E4A4(u8*,u8*,i32);u8 *func_080D32E0(u8*,u8*);
void func_080A0020(u8*obj,u8*src){RecA rec;u8 buf[8];AnimDesc0809 par;AnimDesc0809 *pp;u32 bit,v;u8*r;
bit=((u32)obj[3]<<30)>>31;if(bit)return;
{u32 a=obj[3];u32 m=2;m|=a;*(volatile u8*)(obj+3)=m;}
pp=&par;v=29;pp->f0=v;v=36;pp->f1=v;v=1;pp->f2=v;v=36;pp->f3=v;v=1;pp->f4=v;
r=buf;func_080D314C(buf,pp,6);r[6]=bit;func_0809E4A4((u8*)&rec,src,(i32)buf);
*(HeadA*)(obj+4)=rec.head;func_080D32E0(obj+24,rec.str);obj[40]=rec.b24;{u32 a=rec.b25;u8*q=obj+41;*q=a;}{u32 a;u8*q;u32 b,m;a=(u32)rec.b26<<31;q=obj+42;a>>=31;b=*q;m=-2;m&=b;m|=a;*(volatile u8*)q=m;}}
