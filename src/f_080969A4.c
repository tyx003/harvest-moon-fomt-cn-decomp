#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u8 a:1,b:1,rest:6;u8 id,x,y;} Record;typedef struct{i32 item,out;u8 rec[4];} Frame;
void *func_0800EFE4(Record*,i32);i32 func_0800DE98(i32,void*);i32 func_0800DEBC(void*);u32 func_0800DED0(volatile u8*);void func_0800EFCC(Record*);i32 *func_0800B7EC(i32,i32);i32 func_0800C028(i32);i32 *func_0800FCBC(i32,i32);
static inline i32 join(u8*p,i32 v,i32 shift){return (*p<<shift)|v;}
u8 func_080969A4(u8*arg0,i32*arg1,i32 arg2,i32 arg3){Frame S;u8 r8=0;
if(arg2==0){if(arg3<*(i32*)(arg0+0x2BA0)){*arg1=*func_0800FCBC(*(i32*)(arg0+0x8C)+0x1C38,arg3);r8=1;}else{func_0800EFCC((Record*)&S.item);*arg1=S.item;}}
else {S.item=*func_0800B7EC(func_0800C028(*(i32*)(arg0+0x8C)+0x1F4),(arg2-1)*8+arg3);if((func_0800DEBC(&S.item)<<24)==0){i32*pout=&S.out;u8*prec=S.rec;i32 v;func_0800DE98((i32)prec,&S.item);v=join(&S.rec[1],*prec,8);v=join(&S.rec[2],v,16);func_0800EFE4((Record*)pout,v);*arg1=S.out;r8=(u8)func_0800DED0((volatile u8*)&S.item);}else{func_0800EFCC((Record*)&S.out);*arg1=S.out;}}
return r8;}
