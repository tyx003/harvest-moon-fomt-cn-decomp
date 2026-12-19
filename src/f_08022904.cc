#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" {

void*func_080005D4(u32);i32 func_0809B6E4(void*);i32 func_080228EC(i32);i32 func_080228F0(i32);void*func_08032250(void*,void*,i32,i32,i32,i32,i32,bool);void func_0805E5A4(void*,i32);
}
struct __attribute__((packed)) F2 {u8 low:2;u8 rest:6;};static inline void setlow(F2*p,u32 v){p->low=v;}
extern "C" void*func_08022904(u8*p){i32 stage=func_0809B6E4(*(void**)(p+0x34));void*buf=func_080005D4(0x8c);i32 a=func_080228EC(stage);i32 b=func_080228F0(stage);u8*q=(u8*)func_08032250(buf,p,2,9,a,b,0,false);i32 cond=func_0809B6E4(*(void**)(p+0x34))?3:0;if(p[0x38]==cond){void*t=*(void**)p;void*v=((void*(*)(void*))(*(void***)t)[81])(t);u32 n=(((u32)((u8*)v)[10]<<27)>>27);if(n-6>14){func_0805E5A4(q+0x70,8);q[0x84]=1;q[0x86]=0;q[0x87]=1;setlow((F2*)(q+0x8a),2);}}return q;}
