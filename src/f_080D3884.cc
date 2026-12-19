#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" void*func_080D314C(void*,const void*,unsigned long);

typedef unsigned int u32;typedef unsigned short u16;typedef unsigned char u8;typedef signed short i16;
struct __attribute__((packed,aligned(2))) Location {Location(){} Location(u32 m,u32 a,u32 b):map(m),x(a),y(b){}u16 map:10;i16 x:16,y:16;};
struct ActorLocation:Location {ActorLocation(){} ActorLocation(const Location&l,int f):Location(l),facing(f){}u8 facing;};
struct X {X();ActorLocation location;u16 a,b;};
X::X():location(Location(0x234,0,0),0),a(0),b(0){}
extern "C" X*func_080D3884() __attribute__((alias("__1X")));
