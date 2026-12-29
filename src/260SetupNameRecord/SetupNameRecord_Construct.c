#include "prelude.h"
#undef EC
extern u8 D_08100804[], D_081008F4[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_08100804[],D_081008F4[];
typedef struct {u32 a,b;void *state;u32 c;u32 flag;} S;
void func_08093CE8(S*p,i32 n);
typedef struct {u8 pad[32];i16 offset,count;union{i32 value;i16 offset;} target;} Member;
typedef struct{u32 a;Member *member;} Obj;
void func_080939B0(Obj*p);
i32 func_080943C8(void *);
i32 func_080943D0(void *);
i32 func_080005E4(i32);
typedef struct {u8 *base;i32 a,b;u8 pad[12];u8 flags[49];} Flags;
static inline i32 getflag(u8*base,i32 i){i32 q=i/8;i32 bit=i-q*8;u8 *bytes=base+0x21d4;return ((i32)bytes[q]>>bit)&1;}
Flags *func_08094280(Flags*p,u8*base){i32 i;p->base=base;p->a=func_080005E4(func_080943C8(p));p->b=func_080005E4(func_080943D0(p));for(i=0;i<=48;i++)p->flags[i]=getflag(p->base,i);return p;}
void func_08094438(void*unused,u8*dest,u8*src,u32 n);
