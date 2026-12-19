#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080D2F30(u8 *a,u8 *b,i32 n) { i32 count=n-1; if(n!=0) { do { *b=*a; a++; b++; } while(--count!=-1); } }
void sub_080D377C(void *unused,u8 *p);
