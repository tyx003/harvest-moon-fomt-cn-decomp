#include "prelude.h"
void func_08039D24(void *, void *, void *, void *, i32, i32, i32, i32);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct O { void **vt; u32 a,b,c,d,e,f; u8 flag; } O;
typedef struct F { O *p; u32 aux; O **ref; O *saved; } F;
void *func_080005D4(i32);void func_080D30CC(void*,i32,void*);
extern void *D_080E5ED0[];
O **func_080DAAD4(O **out,O *in);

typedef struct { u32 kind:4; u32 rest:28; } Flags;
void func_080DD3D8(void *a,void *b);
void func_080DD3FC(void *a,void *b,void *c,void *d) {
func_08039D24(a,b,c,d,*(i16*)((u8*)a+0x54),*(i16*)((u8*)a+0x56),*(i32*)((u8*)a+0x68)>>16,2);
}
void func_080DD628(void *a,void *b);
