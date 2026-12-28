#define EntitySpriteController_ConstructWithPaletteTable func_080322F4
#include "prelude.h"
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u8 x;} __attribute__((packed)) B;
extern "C" {
i32 func_080D30C8(void *obj,i32 fn);
void func_080A43D8(void *dst,i32 a,i32 b,i32 c,i32 d,i32 e,i32 g,B f);
void func_080A4438(void *dst,i32 a,i32 b,i32 c,i32 d,i32 e,bool f);
}
static inline u8 *inline_fn(void *arg0){return (u8 *)arg0;}
static inline i32 inline_fn2(u8 *arg0){return *((i32 *)arg0);}
static inline i32 inline_fn23(i32 *arg0){return *arg0;}
extern "C" void *EntitySpriteController_ConstructWithPaletteTable(void *arg0,void *arg1,i32 arg2,i32 arg3,i32 a4,i32 a5,i32 a6,i32 a7,B a8) {
 i32 new_var; u8 b=(&a8)->x; u8 *o=inline_fn(arg0); int new_var2; u8 z;
 *((void **)o)=arg1; *((i32 *)(o+4))=0x080E5CF4;
 new_var2=0x68; new_var=inline_fn2((*((u8 **)(*((void **)arg1))))+new_var2);
 func_080A43D8(o+8,func_080D30C8(*((void **)arg1),new_var),(*((u16 *)(inline_fn(arg1)+0x22)))+(*(u8 *)((u8 *)arg1+0x20)),inline_fn2((u8 *)arg1),arg2,arg3,a4,(B){b});
 func_080A4438(o+0x48,func_080D30C8(*((void **)arg1),inline_fn2(0x6C+(*((u8 **)(*((void **)arg1)))))),0,inline_fn23((i32 *)arg1),2,0x0E,false);
 o[0x88]=(u8)(z=0,a5); o[0x89]=z; o[0x8A]=(a6<<1)<<1; o[0x8B]=(u8)a7;
 return o;
}
