#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {i32 x,y;} PairC0;
typedef struct {u8 pad[8];u8 value:7,flag:1;} StatC0;
typedef struct {u8 count:3,rest:5;} CountC0;
extern u8 D_081036F8[];
void sub_0809B9A0(void*,void*);
void func_0809BAE4(void *p,PairC0*q){*(PairC0*)((u8*)p+16)=*q;*(i32*)((u8*)p+12)=2;}
void sub_0809C098(StatC0*p,i32 delta);
void func_0809BB7C(u8 *p);
void DayUpdate__5Sheep(void*p);
