#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" void func_080D76C0(char*);

typedef unsigned int u32;typedef unsigned short u16;typedef short i16;
struct __attribute__((packed,aligned(2))) Location {Location(u32 m,u32 a,u32 b):map(m),x(a),y(b){}u16 map:10;i16 x:16,y:16;};

extern "C" void func_080DBA68(void*self,u32 map,int x,int y){void*p=*(void**)((char*)self+0xa8);void(**slot)(void*,const Location&,int)=(void(**)(void*,const Location&,int))(*(char**)p+0xb4);Location location(map,x,y);(*slot)(p,location,1);func_080D76C0((char*)self);}
