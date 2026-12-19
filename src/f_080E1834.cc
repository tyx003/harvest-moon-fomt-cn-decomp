#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

struct EmptyAllocator{EmptyAllocator(){}EmptyAllocator(const EmptyAllocator&){}};
struct Storage{int untouched,ptr;Storage(int p):ptr(p){}};
struct A{int x,y;Storage b;A(EmptyAllocator p=EmptyAllocator()):x(0),y(0),b(0){}};struct C{A a,b,c;C();}; C::C(){}
extern "C" C*func_080E1834(C *self) __attribute__((alias("__1C")));
