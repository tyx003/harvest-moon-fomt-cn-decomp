#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" i32 func_080ABAA8(i32 arg1, i16 *rect);
extern "C" i32 func_08025028(i32 arg0, i32 arg1, i32 arg2, i16 *arg3){
    i16 bounds[4]; i16 rect0[4],rect1[4],rect2[4],rect3[4]; i32 a,b,c,d,k,t;
    register i32 x=0x88; i32 y; i16 *p=bounds;
    t=(x<<1)-1; ((volatile i16*)bounds)[0]=t; k=0xAF; p[1]=k; y=0x2B1; p[2]=(x<<1)+y; p[3]=y-0x70;
    if (((bounds[0] - (c=arg3[2])) & ((a=arg3[0]) - 0x3C1) & (k - (d=arg3[3])) & ((b=arg3[1]) - 0x241)) < 0) {
    switch(arg2){
    case 0: { i32 m=d-b; m+=0x10; rect0[0]=a; rect0[1]=m+b; rect0[2]=c; rect0[3]=m+d; if ((u8)(func_080ABAA8(arg1,rect0) ^ 1) != 0) return 1; break; }
    case 1: { i32 m=-(d-b+0x10); rect1[0]=a; rect1[1]=m+b; rect1[2]=c; rect1[3]=m+d; if ((u8)(func_080ABAA8(arg1,rect1) ^ 1) != 0) return 1; break; }
    case 2: { i32 m=-(c-a+0x10); rect2[0]=m+a; rect2[1]=b; rect2[2]=m+c; rect2[3]=d; if ((u8)(func_080ABAA8(arg1,rect2) ^ 1) != 0) return 1; break; }
    case 3: { i32 m=c-a; m+=0x10; rect3[0]=m+a; rect3[1]=b; rect3[2]=m+c; rect3[3]=d; if ((u8)(func_080ABAA8(arg1,rect3) ^ 1) != 0) return 1; break; }
    }} return 0;}
