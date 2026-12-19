#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {i32 a,b;} Rect24;
void func_080321A0(void*,void*);
i32 func_080D30C8(void*,i32);
static inline void make24(Rect24 *a,i32 x,i32 y){i16 *q=(i16*)a;q[0]=x-7;q[1]=y-9;q[2]=x+7;q[3]=y+5;}
Rect24 func_08024990(u8*p){
 Rect24 a,b;
 if((u8)func_080D30C8(p,*(i32*)(*(u8**)(p+20)+64))){
 make24(&a,*(i16*)(p+10),*(i16*)(p+14));return a;
 }else {func_080321A0(&b,p);return b;}

}
