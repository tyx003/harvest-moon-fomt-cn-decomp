#include "prelude.h"
#undef EC

extern u16 D_08106C5C[];
extern u16 D_08106C68[];
extern u16 D_08106C74[];
extern u16 D_08106C80[];
extern u16 D_08106CA4[];
extern u16 D_08106CB0[];
extern u16 D_08106CBC[];
extern u16 D_08106CC8[];
extern u16 D_08106CD4[];
extern u16 D_08106CE0[];
extern u16 D_08106CEC[];
extern u16 D_08106CF8[];
extern u16 D_08106D04[];
extern u16 D_08106D10[];
extern u16 D_08106D1C[];
extern u16 D_08106D28[];
extern u16 D_08106D34[];
extern u16 D_08106D40[];
#define Tick(P,D) {u32 v;q=(P);do{do{do{do{t=(D);}while(0);}while(0);}while(0);}while(0);v=q[2]+1; q[2]=v; if ((v&mask)>=t[4]) {q[2]=zero;q[1]=1;} }
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define Tick2(P,D) {u32 v;q=(P);t=(D);v=q[2]+1; q[2]=v; if ((v&mask)>=t[4]+HZ(mask)) {q[2]=zero;q[1]=1;} }
#define TickL(P,D) {u32 v;u8*q2;u16*t2;q2=(P);t2=(D);v=q2[2]+1; q2[2]=v; if ((v&mask)>=t2[4]) {q2[2]=zero;q2[1]=1;} }
#define First(P,D) {u32 v;q=(P);do{do{do{do{t=(D);}while(0);}while(0);}while(0);}while(0);v=q[2]+1; zero=0; q[2]=v; mask=HZ(v)+255; if ((u8)v>=t[4]) {q[2]=zero;q[1]=1;} }
static inline void Single(u8 *q,u16 *t) {if(++q[2]>=t[4]){q[2]=0;q[1]=1;}}
void func_080A4624(u8 *p) {
 if (*(i32 *)(p+0x8c)) {
 do{ *(i32 *)(p+8)+=*(i32 *)(p+0x84);
 *(i32 *)(p+12)+=*(i32 *)(p+0x88);
 --*(i32 *)(p+0x8c); p[0x29]=1;}while(0);
 }
 switch (*(i32 *)(p+4)) {
 case 14: {u32 zero;u32 mask;u8 *q;u16 *t; First(p+0x40,D_08106CD4);Tick(p+0x44,D_08106CE0);TickL(p+0x48,D_08106CEC);break;}
 case 15: {u32 zero;u32 mask;u8 *q;u16 *t; First(p+0x40,D_08106CF8);Tick(p+0x44,D_08106D04);TickL(p+0x48,D_08106D10);break;}
 case 60: Single(p+0x50,D_08106D40);break;
 case 31: Single(p+0x54,D_08106D28);break;
 case 8: Single(p+0x4c,D_08106D1C);break;
 case 9: Single(p+0x4c,D_08106D34);break;
 case 6: {u32 zero;u32 mask;u8 *q;u16 *t; First(p+0x38,D_08106CA4);TickL(p+0x3c,D_08106CB0);break;}
 case 7: {u32 zero;u32 mask;u8 *q;u16 *t; First(p+0x38,D_08106CBC);TickL(p+0x3c,D_08106CC8);break;}
 case 0: case 62: case 63: {u32 zero;u32 mask;u8 *q;u16 *t; First(p+0x30,D_08106C5C);TickL(p+0x34,D_08106C74);break;}
 case 1: {u32 zero;u32 mask;u8 *q;u16 *t; First(p+0x30,D_08106C68);TickL(p+0x34,D_08106C80);break;}
 }
}
