#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 func_0803B840(i32);
extern void func_0803BB90(void*,i32,i32,i32,i32,i32,i32,i32,i32);
extern void *func_080005D4(i32);
extern void *func_080E0234(void*);
extern u8 D_080E6BE4[];
i32 func_0803BC44(i32 *p);
typedef struct {u32 a,b,c0; u8 c,d,e,f;} Ctor;
void *func_0803BD0C(void *p,i32 a,i32 b,i32 c,i32 d,i32 e){
func_0803BB90(p,0,136,240,24,a,b,c,d);
*(void**)((u8*)p+4)=D_080E6BE4;
*(void**)((u8*)p+8)=func_080E0234(func_080005D4(0x41c));
((Ctor*)p)->c=e;((Ctor*)p)->d=0;((Ctor*)p)->e=1;((Ctor*)p)->f=1;return p;
}
typedef struct __attribute__((packed)) {u8 pad[11]; u32 low:7; u32 state:8;} Status;
void func_0803BB4C(Status *p);
void func_0803BB1C(Status *p);
