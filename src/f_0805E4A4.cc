#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" {

}
struct Result { i32 ptr;u16 count;Result(i32 p,u16 n):ptr(p),count(n) {} };
extern "C" Result func_0805E4A4(u8 *obj,u32 i) {
 if(i < *(u16*)(obj+0x20)) {u8 *e=*(u8**)(obj+4)+i*4;u16 v1=*(u16*)(e+2);u16 v0=*(u16*)e;return Result(v1*4+*(i32*)(obj+0x1c),v0);}
 return Result(0,0);
}
