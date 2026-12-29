#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_08000608(void *);
void func_080D62B8(void *p,i32 f);
void func_080D63C0(void *p,i32 f);
void *func_080D6550(void *p,i32 n,void *tail){
 void *it=p+(n*4-4);
 *(void**)it=tail;
 while(it!=p){void *old=it;it-=4;*(void**)it=old;}
 return it;
}
void func_080D6650(void *p);
