#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline void Clear(u8 *p){u8 *q=p+0x6A8;i32 z=0;*q=z;*(i32*)(p+0x6EC)=z;}
void func_080C797C(u8 *, i32);u32 func_080D3330(const void *);void *func_080D314C(void *, const void *, u32);
void *func_0807AC94(u8 *object,i32 arg1,i32 arg2){u8 *name;u8 *dest;i32 *field;u32 len;i32 i;i32 zero;
func_080C797C(object,arg1);*(u32*)(object+4)=0x080E701C;field=(i32*)(object+0x6A4);if(arg2!=0)*field=4;else *field=arg2;
Clear(object);i=8;name=(u8*)0x080FD150;zero=0;do{i--;}while(i!=zero-1);
dest=object+0x2234;len=func_080D3330(name);if(len>127)len=127;func_080D314C(dest,name,len);dest[len]=0;zero=0;*(u8*)(object+0x22B4)=zero;return object;}
