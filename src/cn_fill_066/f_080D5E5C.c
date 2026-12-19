#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u32 a:1,b:10,c:1,d:8,e:1,f:3;u32 gh:10 __attribute__((packed));u32 rest:20;} Head;typedef struct {u32 w[12];} Blk;typedef struct {u16 w[4];} Pair;void func_080D32E0(void*,void*);
u8 *func_080D5E5C(u8*d,u8*s){((Head*)d)->a=((Head*)s)->a;((Head*)d)->b=((Head*)s)->b;((Head*)d)->c=((Head*)s)->c;((Head*)d)->d=((Head*)s)->d;((Head*)d)->e=((Head*)s)->e;((Head*)d)->f=((Head*)s)->f;((Head*)d)->gh=((Head*)s)->gh;func_080D32E0(d+8,s+8);
{Blk*dp=(Blk*)(d+0x18);i32 i=7;Blk*sp=(Blk*)(s+0x18);do{*dp=*sp;dp++;sp++;}while(--i!=-1);}
{Pair*dp=(Pair*)(d+0x198);i32 i=7;Pair*sp=(Pair*)(s+0x198);do{*dp=*sp;dp++;sp++;}while(--i!=-1);}
{u32*dp=(u32*)(d+0x1D8);i32 i=1;u32*sp=(u32*)(s+0x1D8);do{*dp=*sp;dp++;sp++;}while(--i!=-1);}return d;}
