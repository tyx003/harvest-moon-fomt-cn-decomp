/* HMcn semantic names: generated ABI aliases */
#define GameState_GetFlagBit0 func_08010E28
#define GameState_GetFlagBit1 func_08010E30
#define GameState_GetFlagBit2 func_08010E38
#include "prelude.h"
#define func_080D09A2 func_080D0706
#define sub_0800AF70 func_0800AF3C
#define sub_0800BF28 func_0800BEF4
#define sub_0800BF30 func_0800BEFC
#define sub_0800BF48 func_0800BF14
#define sub_0800BF64 func_0800BF30
#define sub_0800BF98 func_0800BF64
#define sub_0800BFA0 func_0800BF6C
#define sub_0800BFA8 func_0800BF74
#define sub_0800BFB0 func_0800BF7C
#define sub_0800BFC0 func_0800BF8C
#define sub_0800BFC8 func_0800BF94
#define sub_0800BFE0 func_0800BFAC
#define sub_0800C574 func_0800C540
#define sub_0800C584 func_0800C550
#define sub_0800C5AC func_0800C578
#define sub_0800C5D8 func_0800C5A4
#define sub_0800C68C func_0800C658
#define sub_0800CE78 func_0800CE44
#define sub_0800CE88 func_0800CE54
#define sub_0800CEB0 func_0800CE7C
#define sub_0800CEBC func_0800CE88
#define sub_0800CEE8 func_0800CEB4
#define sub_0800CF14 func_0800CEE0
#define sub_0800CF1C func_0800CEE8
#define sub_0800E9B4 func_0800E980
#define sub_0800F5EC func_0800F5B8
#define sub_08010E5C GameState_GetFlagBit0
#define sub_08010E64 GameState_GetFlagBit1
#define sub_08010E6C GameState_GetFlagBit2
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define M2C_FIELD(p,T,o) (*(T)((u8*)(p)+(o)))
namespace A66 {extern "C" {
const void *sub_0800AF70(void *,void *,void *);           /* extern */
u32 sub_0800BB88(const void*);                                 /* extern */
u32 sub_0800BF28(void *);                           /* extern */
u8 *sub_0800BF30(void *);                           /* extern */
u8 *sub_0800BF48(void *);                           /* extern */
u8 *sub_0800BF64(void *);                           /* extern */
u32 sub_0800BF98(void *);                           /* extern */
u32 sub_0800BFA0(void *);                           /* extern */
u32 sub_0800BFA8(void *);                           /* extern */
u32 sub_0800BFB0(void *);                           /* extern */
u32 sub_0800BFC0(void *);                           /* extern */
u32 sub_0800BFC8(void *);                           /* extern */
u32 sub_0800BFE0(void *);                           /* extern */
i32 sub_0800C574(void *);                           /* extern */
u32 sub_0800C584(void *);                           /* extern */
u32 sub_0800C5AC(void *, u32);                      /* extern */
u32 sub_0800C5D8(void *);                           /* extern */
u32 sub_0800C68C(void *, i32);                      /* extern */
i32 sub_0800CE78(void *);                           /* extern */
u32 sub_0800CE88(void *);                           /* extern */
u32 sub_0800CEB0(void *);                           /* extern */
u32 sub_0800CEBC(void *, u32);                      /* extern */
u32 sub_0800CEE8(void *, u32);                      /* extern */
u32 sub_0800CF14(void *);                           /* extern */
u32 sub_0800CF1C(void *);                           /* extern */
u32 GameDate_GetEffectiveSeason(void *);                              /* extern */
i32 sub_0800E9B4(void *);                           /* extern */
i32 sub_0800F5EC(void *);                           /* extern */
u32 sub_08010E5C(void *);                           /* extern */
u32 sub_08010E64(void *);                           /* extern */
u32 sub_08010E6C(void *);                           /* extern */
u32 func_0809D2DC(void *);                           /* extern */
u32 func_0809D2F0(void *);                           /* extern */
i32 func_0809D30C(void *, u32, u32);                 /* extern */
const void *func_0809DAE4(void *,u32,u32);                 /* extern */
void func_080A5610(void *,const void*,i32,i32);        /* extern */
void func_080A56F8(void*);                             /* extern */
void func_080A5A5C(void *, u32);                  /* extern */
void func_080A5AB4(void *, u32);                  /* extern */
void func_080A5DF0(void *, i32);                  /* extern */
void func_080A9F78(void *,i32,i32,i32,const void*);   /* extern */
void func_080AA108(void *,i32,i32,void *,const void*); /* extern */
void func_080AA288(void *, i32);                  /* extern */
u32 func_080AA328(void *);                           /* extern */
void func_080AA6F0(void *);                       /* extern */
u32 func_080D09A2(u32, i32);                         /* extern */

}}

// Original field.hh FieldPlot is a four-byte bitfield record.
struct FieldPlotA66 {u32 kind:2,id:6,state:4;u16 age:5,water:3;};
struct FieldA66 {
 FieldPlotA66 plots[43*25];
 static bool InBounds(i32 x,i32 y){return x>=0&&y>=0&&x<=42&&y<=24;}
 FieldPlotA66&PlotAt(i32 x,i32 y){return plots[x+y*43];}
 FieldPlotA66*Checked(i32 x,i32 y){
  if(InBounds(x,y))return &PlotAt(x,y);
  return 0;
 }
};
typedef char PlotSizeA66[sizeof(FieldPlotA66)==4?1:-1];
typedef char FieldSizeA66[sizeof(FieldA66)==4300?1:-1];
static inline const void*GraphicA66(FieldA66&field,FieldPlotA66*cur,i32 x,i32 y){
 return A66::sub_0800AF70(cur,field.Checked(x,y+1),field.Checked(x,y-1));
}
#define FIELDA66 (*(FieldA66*)(M2C_FIELD(self,u8**,0x94)+0x9DC))
static inline void DrawFieldA66(u8*self){
 for(u32 y=0;y<25;++y)for(u32 x=0;x<43;++x){
  A66::func_080AA108(self,34+2*x,22+2*y,&FIELDA66.PlotAt(x,y),GraphicA66(FIELDA66,&FIELDA66.PlotAt(x,y),x,y));
 }
}

#define DRAW A66::func_080A5610
#define D94 (*(u8**)(self+0x94))
#define T(a) ((const void*)(a))
#define B8(e) ((u8)(e)!=0)
extern "C" void func_080A6098(u8 *self) {
    A66::func_080A56F8(self);
    i32 season = A66::GameDate_GetEffectiveSeason(D94 + 0x10);
    switch (*(i32*)self) {
    case 0: break;
    case 45: case 46: season = 1; break;
    case 47: season = 3; break;
    }
    u8 *data = D94;
    u8 *ext = data + 0x214C;
    switch (*(i32*)self) {
    case 1:
        if ((((u32)data[0x219C] << 25) >> 30) == 1) DRAW(self, T(0x0810687C), 23, 17);
        break;
    case 6:
        if ((((u32)data[0x21A9] << 30) >> 30) == 1) DRAW(self, T(0x08106DA4), 19, 17);
        if ((((u32)data[0x21A0] << 30) >> 30) == 1) DRAW(self, T(0x08106E54), 22, 16);
        if ((((u32)*(u16*)(data+0x219A) << 23) >> 30) == 1) DRAW(self, T(0x08106D78), 19, 17);
        if ((((u32)data[0x219B] << 26) >> 30) == 1) DRAW(self, T(0x08106D78), 19, 17);
        if ((((u32)(u8)*(u16*)(data+0x219A) << 28) >> 30) == 1) {
            DRAW(self, T(0x08106D4C), 8, 12);
            DRAW(self, T(0x08106DFC), 17, 15);
        }
        if ((((u32)data[0x219D] << 27) >> 30) == 1) DRAW(self, T(0x08106DD0), 23, 23);
        if ((((u32)data[0x219E] << 29) >> 30) == 1) DRAW(self, T(0x08106D4C), 8, 12);
        if ((((u32)data[0x21A1] << 27) >> 30) == 1) {
            DRAW(self, T(0x08106D4C), 8, 12);
            DRAW(self, T(0x08106DFC), 17, 15);
        }
        if ((((u32)data[0x21A2] << 29) >> 30) == 1) DRAW(self, T(0x08106D4C), 8, 12);
        if ((ext[0x4C] >> 6) == 1) {
            DRAW(self, T(0x08106E28), 27, 26);
            DRAW(self, T(0x08106D78), 19, 17);
        }
        break;
    case 7: break;
    }
    u32 state = *(u32*)(self + 4);
    switch (state) {
    case 8:
        if (season == 1) DRAW(self, T(0x08106864), 10, 25);
        if (B8(A66::sub_08010E6C(D94))) DRAW(self, T(0x08106834), 23, 52);
        break;
    case 9:
        if (B8(A66::sub_08010E6C(D94))) DRAW(self, T(0x0810684C), 23, 52);
        break;
    case 0x13: A66::func_080AA288(self, 0); break;
    case 0x16: A66::func_080AA288(self, 1); break;
    case 0x17: A66::func_080AA288(self, 2); A66::func_080AA288(self, 3); break;
    case 0x1E: A66::func_080AA288(self, 6); A66::func_080AA288(self, 7); break;
    case 0x30: A66::func_080AA288(self, 8); break;
    case 0x18: {
        u8 *d = D94;
        if ((((u32)d[0x2186] << 25) >> 30) == 2) {
            u32 day = ((u32)d[0x10] << 29) >> 29;
            u32 hour = ((u32)d[0x11] << 30) >> 30;
            u32 min = ((u32)d[0x11] << 25) >> 27;
            day += 6;
            u32 v = min + (hour * 30 + day * 120);
            if (v > 6) v = A66::func_080D09A2(v, 7);
            if ((u8)(v & 7) == 3) DRAW(self, T(0x08106954), 40, 29);
        }
        A66::func_080AA288(self, 4);
        A66::func_080AA288(self, 5);
        break;
    }
    case 0x38: case 0x39: case 0x3A: case 0x3B: case 0x3D: {
        i32 top;
        switch (state) {
        case 0x38: top = 7; break;
        case 0x3B: top = 7; break;
        case 0x3A: top = 7; break;
        case 0x39: top = 7; break;
        case 0x3D: default: top = 7; break;
        }
        u8 *grid = D94 + 0x2E58;
        for (u32 y = 0; y < A66::func_0809D2F0(grid); y++)
            for (u32 x = 0; x < A66::func_0809D2DC(grid); x++) {
                i32 v = A66::func_0809D30C(grid, x, y);
                A66::func_080A9F78(self, x * 2 + 2, y * 2 + top, v, A66::func_0809DAE4(grid, x, y));
            }
        break;
    }
    case 0x1F: A66::func_080AA288(self, 10); A66::func_080AA288(self, 11); break;
    case 0x19:
        A66::func_080AA288(self, 9);
        switch (A66::sub_0800F5EC(D94 + 0x1C38)) {
        case 0: DRAW(self, T(0x081068C4), 33, 20); break;
        case 1:
            if (A66::sub_0800E9B4(D94 + 0x1BD8) == 7) DRAW(self, T(0x081068C4), 33, 20);
            break;
        }
        if (B8(A66::func_080AA328(self))) DRAW(self, T(0x081068DC), 33, 23);
        switch (season) {
        case 0: DRAW(self, T(0x0810690C), 12, 20); break;
        case 1: DRAW(self, T(0x08106924), 12, 20); break;
        case 2: DRAW(self, T(0x0810693C), 12, 20); break;
        }
        break;
    case 6:
        if (B8(A66::sub_08010E64(D94))) DRAW(self, T(0x08106804), 60, 0);
        break;
    case 7:
        if (B8(A66::sub_08010E64(D94))) DRAW(self, T(0x0810681C), 60, 0);
        break;
    case 0:
        DrawFieldA66(self);
        switch (A66::sub_0800BF28(D94 + 0x1F4)) {
        case 0: DRAW(self, T(0x08106474), 26, 3); break;
        case 1: DRAW(self, T(0x081064A4), 18, 3); break;
        case 2: DRAW(self, T(0x081064D4), 10, 2); break;
        }
        switch (A66::sub_0800CE78(D94 + 0x5F0)) {
        case 0: DRAW(self, T(0x08106504), 58, 2); break;
        case 1: DRAW(self, T(0x08106534), 58, 2); break;
        }
        switch (A66::sub_0800C574(D94 + 0x410)) {
        case 0: DRAW(self, T(0x08106564), 14, 52); break;
        case 1: DRAW(self, T(0x08106594), 14, 52); break;
        }
        break;
    case 1:
        DrawFieldA66(self);
        switch (A66::sub_0800BF28(D94 + 0x1F4)) {
        case 0: DRAW(self, T(0x0810648C), 26, 3); break;
        case 1: DRAW(self, T(0x081064BC), 18, 3); break;
        case 2: DRAW(self, T(0x081064EC), 10, 2); break;
        }
        switch (A66::sub_0800CE78(D94 + 0x5F0)) {
        case 0: DRAW(self, T(0x0810651C), 58, 2); break;
        case 1: DRAW(self, T(0x0810654C), 58, 2); break;
        }
        switch (A66::sub_0800C574(D94 + 0x410)) {
        case 0: DRAW(self, T(0x0810657C), 14, 52); break;
        case 1: DRAW(self, T(0x081065AC), 14, 52); break;
        }
        break;
    case 0x29:
        DRAW(self, T(0x081065DC), 25, 15);
        if (u8 *c = A66::sub_0800BF64(D94 + 0x1F4)) {
            if (B8(A66::sub_0800BB88(c))) DRAW(self, T(0x0810666C), 1, 17);
            else DRAW(self, T(0x08106684), 1, 17);
        } else DRAW(self, T(0x08106654), 1, 17);
        if (B8(A66::sub_0800BFB0(D94 + 0x1F4))) DRAW(self, T(0x081066FC), 19, 6);
        if (B8(A66::sub_0800BFC0(D94 + 0x1F4))) DRAW(self, T(0x08106714), 8, 2);
        if (B8(A66::sub_0800BFC8(D94 + 0x1F4))) DRAW(self, T(0x0810672C), 5, 3);
        break;
    case 0x2A:
        DRAW(self, T(0x081065DC), 40, 15);
        if (B8(A66::sub_0800BFE0(D94 + 0x1F4))) DRAW(self, T(0x0810669C), 2, 1);
        if (A66::sub_0800BF30(D94 + 0x1F4)) DRAW(self, T(0x0810660C), 11, 3);
        if (A66::sub_0800BF48(D94 + 0x1F4)) DRAW(self, T(0x0810663C), 15, 2);
        if (u8 *c = A66::sub_0800BF64(D94 + 0x1F4)) {
            if (B8(A66::sub_0800BB88(c))) DRAW(self, T(0x0810666C), 16, 17);
            else DRAW(self, T(0x08106684), 16, 17);
        } else DRAW(self, T(0x08106654), 16, 17);
        if (B8(A66::sub_0800BFA8(D94 + 0x1F4))) DRAW(self, T(0x081066E4), 23, 10);
        if (B8(A66::sub_0800BFB0(D94 + 0x1F4))) DRAW(self, T(0x081066FC), 34, 6);
        if (B8(A66::sub_0800BFC0(D94 + 0x1F4))) DRAW(self, T(0x08106714), 23, 2);
        if (B8(A66::sub_0800BFC8(D94 + 0x1F4))) DRAW(self, T(0x0810672C), 20, 3);
        break;
    case 0x2B:
        DRAW(self, T(0x081065DC), 54, 15);
        if (B8(A66::sub_0800BFE0(D94 + 0x1F4))) DRAW(self, T(0x0810669C), 10, 1);
        if (A66::sub_0800BF30(D94 + 0x1F4)) DRAW(self, T(0x0810660C), 19, 3);
        if (A66::sub_0800BF48(D94 + 0x1F4)) DRAW(self, T(0x0810663C), 23, 2);
        if (u8 *c = A66::sub_0800BF64(D94 + 0x1F4)) {
            if (B8(A66::sub_0800BB88(c))) DRAW(self, T(0x0810666C), 24, 17);
            else DRAW(self, T(0x08106684), 24, 17);
        } else DRAW(self, T(0x08106654), 24, 17);
        DRAW(self, T(0x081066B4), 4, 1);
        if (B8(A66::sub_0800BFA0(D94 + 0x1F4))) DRAW(self, T(0x081066CC), 52, 5);
        if (B8(A66::sub_0800BFA8(D94 + 0x1F4))) DRAW(self, T(0x081066E4), 31, 10);
        if (B8(A66::sub_0800BFB0(D94 + 0x1F4))) DRAW(self, T(0x081066FC), 42, 6);
        if (B8(A66::sub_0800BFC0(D94 + 0x1F4))) DRAW(self, T(0x08106714), 31, 2);
        if (B8(A66::sub_0800BFC8(D94 + 0x1F4))) DRAW(self, T(0x0810672C), 28, 3);
        if (B8(A66::sub_0800BF98(D94 + 0x1F4))) A66::func_080AA288(self, 12);
        break;
    case 0x24: {
        u8 *m = D94 + 0x410;
        for (u32 i = 0; i < A66::sub_0800C584(m); i++)
            if (B8(A66::sub_0800C5AC(m, i))) A66::func_080A5A5C(self, i);
        if (B8(A66::sub_0800C68C(D94 + 0x410, 0))) A66::func_080A5DF0(self, 0);
        break;
    }
    case 0x25: {
        u8 *m = D94 + 0x410;
        for (u32 i = 0; i < A66::sub_0800C584(m); i++)
            if (B8(A66::sub_0800C5AC(m, i))) A66::func_080A5A5C(self, i);
        if (B8(A66::sub_0800C5D8(m))) DRAW(self, T(0x08106774), 2, 5);
        if (B8(A66::sub_0800C68C(D94 + 0x410, 0))) A66::func_080A5DF0(self, 0);
        if (B8(A66::sub_0800C68C(D94 + 0x410, 1))) A66::func_080A5DF0(self, 1);
        break;
    }
    case 0x26: {
        u8 *b = D94 + 0x5F0;
        for (u32 i = 0; i < A66::sub_0800CE88(b); i++)
            if (B8(A66::sub_0800CEBC(b, i))) A66::func_080A5AB4(self, i);
        for (u32 i = 0; i < A66::sub_0800CEB0(b); i++)
            if (B8(A66::sub_0800CEE8(b, i))) A66::func_080A5AB4(self, i + 16);
        break;
    }
    case 0x27: {
        u8 *b = D94 + 0x5F0;
        for (u32 i = 0; i < A66::sub_0800CE88(b); i++)
            if (B8(A66::sub_0800CEBC(b, i))) A66::func_080A5AB4(self, i);
        for (u32 i = 0; i < A66::sub_0800CEB0(b); i++)
            if (B8(A66::sub_0800CEE8(b, i))) A66::func_080A5AB4(self, i + 16);
        if (B8(A66::sub_0800CF14(b))) DRAW(self, T(0x081067A4), 12, 5);
        if (B8(A66::sub_0800CF1C(b))) DRAW(self, T(0x0810678C), 8, 5);
        break;
    }
    case 0xE:
        if (B8(A66::sub_08010E5C(D94))) DRAW(self, T(0x08106894), 36, 2);
        break;
    case 0xF:
        DRAW(self, T(0x081067EC), 32, 32);
        if (B8(A66::sub_08010E5C(D94))) DRAW(self, T(0x081068AC), 36, 2);
        break;
    }
    A66::func_080AA6F0(self);
}
