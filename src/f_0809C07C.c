#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u16 *func_080E35C0(u16*,u16*,u16*); void func_080D31B0(void*,void*,i32);
static inline void move16(u16 *a,u16*b,u16*end){if(end!=b)func_080D31B0(a,b,(u8*)end-(u8*)b);}
void func_0809C07C(u8 *p,u16 value){u16 tmp;u16*end;u16*found;u16*next;u16*last;u16*begin;
tmp=value;
begin=(u16*)(p+4);
end=(u16*)(p+(*(u32*)p*2+4));
found=func_080E35C0(begin,end,&tmp);
if(found!=end){if(*(u32*)p){last=(u16*)(p+(*(u32*)p*2+4));next=found+1;if(next!=last)move16(found,next,last);--*(u32*)p;}}
}
