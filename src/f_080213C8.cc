#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" {
void*func_080005D4(u32);i32 func_0809B56C(void*);i32 func_080213B0(i32);i32 func_080213B4(i32);void func_0805E5A4(void*,i32);
}
struct Agg {i32 a,b,c;u8 d;Agg(i32 x,i32 y,i32 z,u8 f):a(x),b(y),c(z),d(f){}};
extern "C" void*func_08032250(void*,void*,i32,i32,i32,i32,i32,bool);
struct __attribute__((packed)) F2 {u8 low:2;u8 rest:6;};
static inline void setlow(F2*p,u32 v){p->low=v;}
struct Obj{u8 pad[0x34];void*parent;u8 kind;};struct New{u8 pad[0x70];u8 anim[0x14];u8 a,b,c,d;u8 p[2];F2 flags;};
extern "C" void*func_080213C8(Obj*p){i32 parent=func_0809B56C(p->parent);void*buf=func_080005D4(0x8c);i32 a=func_080213B0((i32)parent);i32 b=func_080213B4((i32)parent);void*res=func_08032250(buf,p,2,6,a,b,0,false);New*q=(New*)res;if(((u8*)p)[0x41]==8){func_0805E5A4(q->anim,8);q->a=1;q->c=0;q->d=1;setlow(&q->flags,2);}return q;}
