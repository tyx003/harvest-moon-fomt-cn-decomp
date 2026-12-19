#include "prelude.h"
#undef EC
i32 func_08020FF8(void *object);
extern u16 D_080F0168[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
typedef struct { i16 x1,y1,x2,y2; } Bounds21610;
Bounds21610 func_08021390(void *p);
u8 func_08021138(void *p);
i32 func_08020FF8(void *p) {
 i32 v;
 switch(F(F(p,void *,0x34),u32,0x20)) {
 default: case 4: return 3;
 case 0: return F(F(p,void *,0x34),u8,0x26);
 case 1: case 2: case 3: case 5: return 2;
 case 6: { u32 flag=F(F(p,void *,0x34),u8,0x26); v=2; if(flag) v=11; return v; }
 }
}
extern i32 func_0809B56C(i32);
extern u16 D_080F0168[];
u16 func_08020EA0(void *p,i32 i);
