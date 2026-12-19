#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct O { void **vt; u32 a,b,c,d,e,f; u8 flag; } O;
typedef struct F { O *p; u32 aux; O **ref; O *saved; } F;
void *func_080005D4(i32);void func_080D30CC(void*,i32,void*);
extern void *D_080E76E8[];
O **func_080DAE0C(O **out,O *in);
typedef struct { u32 kind:4; u32 rest:28; } Flags;
void func_080DD770(void *a,void *b);
void func_080DD810(void *a,void *b);
static inline void reset(u8 *q) { u32 zero=0,one=1; *q=one; q+=2; *q=zero; q++; *q=one; }
i32 func_08039F14(void *, void *, i32);
void func_0805E5A4(void *, i32);
void func_080DD7C0(u8 *a) {
i32 n;
if(func_08039F14(a,a+0x50,0x8000)) {
n=*(i32*)(a+0x50)+0x10;
if(*(u16*)(a+4)!=n) {
func_0805E5A4(a+0x30,n);
reset(a+0x44);
*(u16*)(a+4)=n;
}}}
