/* HMcn semantic names: generated ABI aliases */
#define GameState_GetFlagBit0 func_08010E28
#define GameState_GetFlagBit1 func_08010E30
#define GameState_GetFlagBit2 func_08010E38
#include "prelude.h"
#include "gbaio.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define F(expr,type_ptr,offset) (*(type_ptr)((u8 *)(expr)+(offset)))
#define M2C_FIELD F
#define WORLD F(arg0,i32 *,0x350)
#define W WORLD
extern "C" {
u32 func_0800C548(i32);                  /* extern */
u32 func_0800C540(i32);                       /* extern */
u32 func_08009C44(i32);                           /* extern */
u32 func_0800BFF4(i32);                /* extern */
u32 func_08009B00(i32);                              /* extern */
u8 func_08009B20(i32);                               /* extern */
u32 func_0800BEF4(i32);                              /* extern */
u8 func_0800BF64(i32);                               /* extern */
u8 func_0800BF6C(i32);                               /* extern */
u8 func_0800BF74(i32);                               /* extern */
u8 func_0800BF7C(i32);                               /* extern */
u8 func_0800BF8C(i32);                               /* extern */
u8 func_0800BF94(i32);                               /* extern */
u8 func_0800BF9C(i32);                               /* extern */
u8 func_0800BFAC(i32);                               /* extern */
u8 func_0800BFB4(i32);                               /* extern */
u8 func_0800BFBC(i32);                               /* extern */
u8 func_0800BFC4(i32);                               /* extern */
u8 func_0800BFCC(i32);                               /* extern */
u8 func_0800BFD4(i32);                               /* extern */
u8 func_0800BFDC(i32);                               /* extern */
u8 func_0800BFE4(i32);                               /* extern */
u8 func_0800BFEC(i32);                               /* extern */
u32 func_0800C028(i32);                              /* extern */
u32 func_0800C040(i32);                              /* extern */
u32 func_0800C05C(i32);                              /* extern */
u32 func_0800CE44(i32);                              /* extern */
u32 func_0800CE4C(i32);                              /* extern */
u8 func_0800E4C8(i32);                               /* extern */
u32 func_0800E4D0(i32);                              /* extern */
u32 func_0800E4DC(i32);                              /* extern */
u32 func_0800E4FC(i32);                              /* extern */
u8 func_0800E51C(i32);                               /* extern */
u32 func_0800E938(i32);                              /* extern */
u32 func_0800F5B8(i32);                              /* extern */
u8 GameState_GetFlagBit0(i32);                               /* extern */
u8 GameState_GetFlagBit1(i32);                               /* extern */
u8 GameState_GetFlagBit2(i32);                               /* extern */
u32 func_080451F8(i32, i32, i32);                    /* extern */
u32 func_0804524C(i32, i32, i32, i32, bool);               /* extern */
u32 func_0809AC60(i32);                              /* extern */
u32 func_0809B56C(i32);                              /* extern */
u32 func_0809B648(i32);                                 /* extern */
u8 func_0809E508(i32);                                  /* extern */
u32 func_0809E510(i32);                                 /* extern */
u8 func_0809E518(i32);                                  /* extern */
u32 func_0809FDD4(i32);                              /* extern */
i32 func_080A043C(i32);                              /* extern */
void *func_080A0EB8(i32);                            /* extern */

typedef struct { u32 day:3; u32 week:5; } EarlyYearBits;
typedef struct { u32 season:2; u32 day:5; } EarlyDateBits;

static inline const u32 & MinYearValue(const u32 &a,const u32 &b) { if (a > b) return b; return a; }

struct __attribute__((packed)) DayOfWeek9 { u32 value:3; DayOfWeek9(u32 x) { if (x > 6) x %= 7; value = x; } u32 Get() const { return value; } };

u32 func_08045734(i32 arg0,u32 arg1) {
 switch(arg1) {
case 0x0: {
i32 world = W;
u32 maximum = 200;
u8 packed = F(world,u8*,0x10);
u32 days = (packed >> 3) * 7 + ((u32)packed << 29 >> 29);
return MinYearValue(maximum,days);
}
case 0x1: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x11) << 30) >> 30;
}
case 0x2: {
return ((u32)F(W,u8*,0x11) << 25 >> 27) + 1;
}
case 0x3: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x12) << 27) >> 27;
}
case 0x4: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x12) << 21) >> 26;
}
case 0x5: {
i32 world = W;
u32 year = (u32)F(world,u8*,0x10) << 29 >> 29;
u8 date = F(world,u8*,0x11);
u32 season = (u32)date << 30 >> 30;
u32 day = (u32)date << 25 >> 27;
year += 6;
u32 value = day + (season * 30 + year * 120);
return DayOfWeek9(value).Get();
}
case 0x6: {
return M2C_FIELD(WORLD, u32 *, 0x8);
}
case 0x7: {
return M2C_FIELD(WORLD, u32 *, 0xC);
}
case 0x8: {
return ((u32)(func_0800E4C8(W + 0x1BD8) << 30) >> 30);
}
case 0x9: {
return ((u32)(func_0800E4C8(W + 0x1BD8) << 25) >> 27) + 1;
}
case 0xA: {
return func_0800E4D0(W + 0x1BD8);
}
case 0xB: {
return func_0800E4FC(W + 0x1BD8);
}
case 0xC: {
return func_0800E4DC(W + 0x1BD8);
}
case 0xD: {
return func_0800E51C(W + 0x1BD8);
}
case 0x28: {
return func_08009B00(W + 0x14);
}
case 0x29: {
return func_0800CE4C(W + 0x5F0);
}
case 0x2A: {
return func_0800C548(W + 0x410);
}
case 0x2B: {
return func_08009B20(W + 0x14);
}
case 0xE: {
return func_0800BEF4(W + 0x1F4);
}
case 0xF: {
return func_0800C540(W + 0x410);
}
case 0x10: {
return func_0800CE44(W + 0x5F0);
}
case 0x11: {
return GameState_GetFlagBit0(W);
}
case 0x12: {
return GameState_GetFlagBit1(W);
}
case 0x13: {
return GameState_GetFlagBit2(W);
}
case 0x14: {
return func_0800BF64(W + 0x1F4);
}
case 0x15: {
return func_0800C028(W + 0x1F4) != 0;
}
case 0x16: {
return func_0800C040(W + 0x1F4) != 0;
}
case 0x18: {
return func_0800BF74(W + 0x1F4);
}
case 0x19: {
return func_0800BF6C(W + 0x1F4);
}
case 0x1A: {
return func_0800BF8C(W + 0x1F4);
}
case 0x1B: {
return func_0800BF94(W + 0x1F4);
}
case 0x1C: {
return func_0800BF7C(W + 0x1F4);
}
case 0x1D: {
return func_0800C05C(W + 0x1F4) != 0;
}
case 0x17: {
return func_0800BFAC(W + 0x1F4);
}
case 0x20: {
return func_0800BFB4(W + 0x1F4);
}
case 0x21: {
return func_0800BFBC(W + 0x1F4);
}
case 0x22: {
return func_0800BFC4(W + 0x1F4);
}
case 0x23: {
return func_0800BFCC(W + 0x1F4);
}
case 0x24: {
return func_0800BFD4(W + 0x1F4);
}
case 0x25: {
return func_0800BFDC(W + 0x1F4);
}
case 0x26: {
return func_0800BFE4(W + 0x1F4);
}
case 0x27: {
return func_0800BFEC(W + 0x1F4);
}
case 0x1E: {
return func_0800BF9C(W + 0x1F4);
}
case 0x2C: {
return func_0800F5B8(W + 0x1C38);
}
case 0x41: {
return func_0809B56C(W + 0x1C70);
}
case 0x42: {
return func_0809AC60(W + 0x1C70);
}
case 0x2D: {
return func_0800E938(W + 0x1BD8);
}
case 0x1F: {
return func_0800BFF4(W + 0x1F4);
}
case 0x24D: {
return func_0809FDD4(W + 0x1CD4);
}
case 0x2E: {
i32 object = func_080A043C(W + 0x1CD4);
if (object == 0) return 0;
return func_0809E510(object);
}
case 0x2F: {
i32 object = func_080A043C(W + 0x1CD4);
if (object == 0) return 0;
return func_0809E518(object);
}
case 0x30: {
i32 object = func_080A043C(W + 0x1CD4);
if (object == 0) return 0;
return ((u32)(func_0809E508(object) << 30) >> 30);
}
case 0x31: {
i32 object = func_080A043C(W + 0x1CD4);
if (object == 0) return 0;
return ((u32)(func_0809E508(object) << 25) >> 27) + 1;
}
case 0x36: {
return func_080451F8(arg0,0x13,0);
}
case 0x37: {
return func_080451F8(arg0,0x3,0);
}
case 0x38: {
return func_080451F8(arg0,0xC,0);
}
case 0x39: {
return func_080451F8(arg0,0x15,0);
}
case 0x3A: {
return func_080451F8(arg0,0x19,0);
}
case 0x3B: {
return func_080451F8(arg0,0x1F,0);
}
case 0x3C: {
return func_080451F8(arg0,0x13,1);
}
case 0x3D: {
return func_080451F8(arg0,0x3,1);
}
case 0x3E: {
return func_080451F8(arg0,0xC,1);
}
case 0x3F: {
return func_080451F8(arg0,0x15,1);
}
case 0x40: {
return func_080451F8(arg0,0x19,1);
}
case 0x32: {
i32 world = W;
i32 flags = world + 0x214C;
u32 first = F(flags,u8*,0x1B) >> 7;
u8 second = F(flags,u8*,0x1C);
if ((((second & 1) << 1) | first) != 2 &&
    ((u32)(second << 29) >> 30) != 2 &&
    ((u32)(second << 27) >> 30) != 2 &&
    ((u32)(second << 25) >> 30) != 2 &&
    ((u32)(F(flags,u16*,0x1C) << 23) >> 30) != 2 &&
    ((u32)(F(world,u8*,0x2197) << 30) >> 30) != 2) return 0;
return F(W,u32*,0x2144);
}
case 0x33: {
return (u32)F(func_080A0EB8(W + 0x1CD4),u8*,1) << 30 >> 30;
}
case 0x34: {
return ((u32)(F(func_080A0EB8(W + 0x1CD4),u8*,1) << 25) >> 27) + 1;
}
case 0x35: {
return M2C_FIELD(WORLD, u8 *, 0x2148);
}
case 0x43: {
return func_08009C44(W + 0x14) != 0;
}
case 0x44: {
u32 object = func_08009C44(W + 0x14);
return object != 0 ? func_0809B648(object) : 0;
}
case 0x45: {
u32 object = func_08009C44(W + 0x14);
return object != 0 ? func_0809AC60(object) : 0;
}
case 0x191: {
return F(*(i32 *)(MEM_IWRAM + 0x40C),u32*,0x368);
}
case 0x46: {
return func_0804524C(arg0,0x46,0x13,1,false);
}
case 0x47: {
return func_0804524C(arg0,0x47,0x13,2,false);
}
case 0x49: {
return func_0804524C(arg0,0x49,0x13,3,false);
}
case 0x4A: {
return func_0804524C(arg0,0x4A,0x13,4,false);
}
case 0x4B: {
return func_0804524C(arg0,0x4B,0x13,5,false);
}
case 0x4C: {
return func_0804524C(arg0,0x4C,0x13,6,false);
}
case 0x4E: {
return func_0804524C(arg0,0x4E,3,1,false);
}
case 0x4F: {
return func_0804524C(arg0,0x4F,3,2,false);
}
case 0x50: {
return func_0804524C(arg0,0x50,3,3,false);
}
case 0x52: {
return func_0804524C(arg0,0x52,3,4,false);
}
case 0x54: {
return func_0804524C(arg0,0x54,3,5,false);
}
case 0x55: {
return func_0804524C(arg0,0x55,3,6,false);
}
case 0x57: {
return func_0804524C(arg0,0x57,0x19,1,false);
}
case 0x58: {
return func_0804524C(arg0,0x58,0x19,2,false);
}
case 0x5A: {
return func_0804524C(arg0,0x5A,0x19,3,false);
}
case 0x5C: {
return func_0804524C(arg0,0x5C,0x19,4,false);
}
case 0x5E: {
return func_0804524C(arg0,0x5E,0x19,5,false);
}
case 0x5F: {
return func_0804524C(arg0,0x5F,0x19,6,false);
}
case 0x61: {
return func_0804524C(arg0,0x61,0xC,1,false);
}
case 0x62: {
return func_0804524C(arg0,0x62,0xC,2,false);
}
case 0x64: {
return func_0804524C(arg0,0x64,0xC,3,false);
}
case 0x65: {
return func_0804524C(arg0,0x65,0xC,4,false);
}
case 0x66: {
return func_0804524C(arg0,0x66,0xC,5,false);
}
case 0x67: {
return func_0804524C(arg0,0x67,0xC,6,false);
}
case 0x69: {
return func_0804524C(arg0,0x69,0x15,1,false);
}
case 0x6A: {
return func_0804524C(arg0,0x6A,0x15,2,false);
}
case 0x6B: {
return func_0804524C(arg0,0x6B,0x15,3,false);
}
case 0x6D: {
return func_0804524C(arg0,0x6D,0x15,4,false);
}
case 0x6E: {
return func_0804524C(arg0,0x6E,0x15,5,false);
}
case 0x6F: {
return func_0804524C(arg0,0x6F,0x15,6,false);
}
case 0x172: {
return func_0804524C(arg0,0x172,0x1F,5,false);
}
case 0x173: {
return func_0804524C(arg0,0x173,0x1F,6,false);
}
case 0x71: {
return func_0804524C(arg0,0x71,0x13,1,true);
}
case 0x72: {
return func_0804524C(arg0,0x72,0x13,2,true);
}
case 0x73: {
return func_0804524C(arg0,0x73,0x13,3,true);
}
case 0x74: {
return func_0804524C(arg0,0x74,0x13,4,true);
}
case 0x75: {
return func_0804524C(arg0,0x75,0x13,5,true);
}
case 0x76: {
return func_0804524C(arg0,0x76,0x13,5,true);
}
case 0x77: {
return func_0804524C(arg0,0x77,0x13,5,true);
}
case 0x7A: {
return func_0804524C(arg0,0x7A,3,1,true);
}
case 0x7B: {
return func_0804524C(arg0,0x7B,3,2,true);
}
case 0x7C: {
return func_0804524C(arg0,0x7C,3,3,true);
}
case 0x7D: {
return func_0804524C(arg0,0x7D,3,4,true);
}
case 0x7E: {
return func_0804524C(arg0,0x7E,3,5,true);
}
case 0x7F: {
return func_0804524C(arg0,0x7F,3,5,true);
}
case 0x82: {
return func_0804524C(arg0,0x82,0x19,1,true);
}
case 0x83: {
return func_0804524C(arg0,0x83,0x19,2,true);
}
case 0x84: {
return func_0804524C(arg0,0x84,0x19,3,true);
}
case 0x85: {
return func_0804524C(arg0,0x85,0x19,4,true);
}
case 0x86: {
return func_0804524C(arg0,0x86,0x19,5,true);
}
case 0x87: {
return func_0804524C(arg0,0x87,0x19,5,true);
}
case 0x8A: {
return func_0804524C(arg0,0x8A,0xC,1,true);
}
case 0x8B: {
return func_0804524C(arg0,0x8B,0xC,2,true);
}
case 0x8C: {
return func_0804524C(arg0,0x8C,0xC,3,true);
}
case 0x8D: {
return func_0804524C(arg0,0x8D,0xC,4,true);
}
case 0x8E: {
return func_0804524C(arg0,0x8E,0xC,5,true);
}
case 0x8F: {
return func_0804524C(arg0,0x8F,0xC,5,true);
}
case 0x92: {
return func_0804524C(arg0,0x92,0x15,1,true);
}
case 0x93: {
return func_0804524C(arg0,0x93,0x15,2,true);
}
case 0x94: {
return func_0804524C(arg0,0x94,0x15,3,true);
}
case 0x95: {
return func_0804524C(arg0,0x95,0x15,4,true);
}
case 0x96: {
return func_0804524C(arg0,0x96,0x15,5,true);
}
case 0x97: {
return func_0804524C(arg0,0x97,0x15,5,true);
}
case 0x4D: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215A) << 29) >> 30;
}
case 0x56: {
return M2C_FIELD(WORLD, u8 *, 0x215A) >> 6;
}
case 0x60: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215B) << 27) >> 30;
}
case 0x68: {
return M2C_FIELD(WORLD, u8 *, 0x215B) >> 6;
}
case 0x70: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215C) << 29) >> 30;
}
case 0x48: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215A) << 31) >> 31;
}
case 0x51: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215A) << 28) >> 31;
}
case 0x53: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215A) << 26) >> 30;
}
case 0x59: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215B) << 31) >> 31;
}
case 0x5B: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215B) << 30) >> 31;
}
case 0x5D: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215B) << 29) >> 31;
}
case 0x63: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215B) << 26) >> 31;
}
case 0x6C: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215C) << 31) >> 31;
}
case 0x78: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215C) << 28) >> 31;
}
case 0x80: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215C) << 26) >> 31;
}
case 0x88: {
return M2C_FIELD(WORLD, u8 *, 0x215C) >> 7;
}
case 0x90: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215D) << 30) >> 31;
}
case 0x98: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215D) << 28) >> 31;
}
case 0x79: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215C) << 27) >> 31;
}
case 0x81: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215C) << 25) >> 31;
}
case 0x89: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215D) << 31) >> 31;
}
case 0x91: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215D) << 29) >> 31;
}
case 0x99: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215D) << 27) >> 31;
}
case 0x9A: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215D) << 25) >> 30;
}
case 0x9B: {
return ((u32)M2C_FIELD(WORLD, u32 *, 0x215C) << 15) >> 30;
}
case 0x9C: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215E) << 29) >> 30;
}
case 0x9D: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215E) << 27) >> 30;
}
case 0x9E: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215E) << 25) >> 30;
}
case 0x9F: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x215E) << 23) >> 30;
}
case 0xA0: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215F) << 29) >> 30;
}
case 0xA1: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215F) << 27) >> 30;
}
case 0xA2: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x215F) << 25) >> 30;
}
case 0xA3: {
typedef struct { u8 before_bytes[0x215F]; u32 before:7; u32 value:2; } __attribute__((packed)) Bits;
return ((Bits *)WORLD)->value;
}
case 0xA4: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2160) << 29) >> 30;
}
case 0xA5: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2160) << 27) >> 30;
}
case 0xA6: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2160) << 25) >> 30;
}
case 0xA7: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x2160) << 23) >> 30;
}
case 0xA8: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2161) << 29) >> 30;
}
case 0xA9: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2161) << 27) >> 30;
}
case 0xAA: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2161) << 25) >> 30;
}
case 0xAB: {
return ((u32)M2C_FIELD(WORLD, u32 *, 0x2160) << 15) >> 30;
}
case 0xAC: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2162) << 29) >> 30;
}
case 0xAD: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2162) << 27) >> 30;
}
case 0xAE: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2162) << 25) >> 30;
}
case 0xAF: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x2162) << 23) >> 30;
}
case 0xB0: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2163) << 29) >> 30;
}
case 0xB1: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2163) << 27) >> 30;
}
case 0xB2: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2163) << 25) >> 30;
}
case 0xB3: {
typedef struct { u8 before_bytes[0x2163]; u32 before:7; u32 value:2; } __attribute__((packed)) Bits;
return ((Bits *)WORLD)->value;
}
case 0xB4: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2164) << 29) >> 30;
}
case 0xB5: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2164) << 27) >> 30;
}
case 0xB6: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2164) << 25) >> 30;
}
case 0xB7: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x2164) << 23) >> 30;
}
case 0xB8: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2165) << 29) >> 30;
}
case 0xB9: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2165) << 27) >> 30;
}
case 0xBA: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2165) << 25) >> 30;
}
case 0xBB: {
return ((u32)M2C_FIELD(WORLD, u32 *, 0x2164) << 15) >> 30;
}
case 0xBC: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2166) << 29) >> 30;
}
case 0xBD: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2166) << 27) >> 30;
}
case 0xBE: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2166) << 25) >> 30;
}
case 0xBF: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x2166) << 23) >> 30;
}
case 0xC0: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2167) << 29) >> 30;
}
case 0xC1: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2167) << 27) >> 30;
}
case 0xC2: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2167) << 25) >> 30;
}
case 0xC3: {
typedef struct { u8 before_bytes[0x2167]; u32 before:7; u32 value:2; } __attribute__((packed)) Bits;
return ((Bits *)WORLD)->value;
}
case 0xC4: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2168) << 29) >> 30;
}
case 0xC5: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2168) << 27) >> 30;
}
case 0xC6: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2168) << 25) >> 30;
}
case 0xC7: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x2168) << 23) >> 30;
}
case 0xC8: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2169) << 29) >> 30;
}
case 0xC9: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2169) << 27) >> 30;
}
case 0xCA: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2169) << 25) >> 30;
}
case 0xCB: {
return ((u32)M2C_FIELD(WORLD, u32 *, 0x2168) << 15) >> 30;
}
case 0xCC: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x216A) << 29) >> 30;
}
case 0xCD: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x216A) << 27) >> 30;
}
case 0xCE: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x216A) << 25) >> 30;
}
case 0xCF: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x216A) << 23) >> 30;
}
case 0xD0: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x216B) << 29) >> 30;
}
case 0xD1: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x216B) << 27) >> 30;
}
case 0xD2: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x216B) << 25) >> 30;
}
case 0xD3: {
typedef struct { u8 before_bytes[0x216B]; u32 before:7; u32 value:2; } __attribute__((packed)) Bits;
return ((Bits *)WORLD)->value;
}
case 0xD4: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x216C) << 29) >> 30;
}
case 0xD5: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x216C) << 27) >> 30;
}
case 0xD6: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x216C) << 25) >> 30;
}
case 0xD7: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x216C) << 23) >> 30;
}
case 0xD8: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x216D) << 29) >> 30;
}
case 0xD9: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x216D) << 27) >> 30;
}
case 0xDA: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x216D) << 25) >> 30;
}
case 0xDB: {
return ((u32)M2C_FIELD(WORLD, u32 *, 0x216C) << 15) >> 30;
}
case 0xDC: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x216E) << 29) >> 30;
}
case 0xDD: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x216E) << 27) >> 30;
}
case 0xDE: {
typedef struct { u8 before_bytes[0x216F]; u32 before:4; u32 value:7; } __attribute__((packed)) Bits;
return ((Bits *)WORLD)->value;
}
case 0xDF: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2170) << 27) >> 30;
}
case 0xE0: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2170) << 25) >> 30;
}
case 0xE1: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x2170) << 23) >> 30;
}
case 0xE2: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2171) << 29) >> 30;
}
case 0xE3: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2171) << 27) >> 30;
}
case 0xE4: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2171) << 25) >> 30;
}
case 0xE5: {
return M2C_FIELD(WORLD, u8 *, 0x2171) >> 7;
}
case 0xE6: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2172) << 30) >> 30;
}
case 0xE7: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2172) << 28) >> 30;
}
case 0xE8: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2172) << 26) >> 30;
}
case 0xE9: {
return M2C_FIELD(WORLD, u8 *, 0x2172) >> 6;
}
case 0xEA: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2173) << 30) >> 30;
}
case 0xEB: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2173) << 28) >> 30;
}
case 0xEC: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2173) << 26) >> 30;
}
case 0xED: {
return M2C_FIELD(WORLD, u8 *, 0x2173) >> 6;
}
case 0xEE: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2174) << 30) >> 30;
}
case 0xEF: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2174) << 28) >> 30;
}
case 0xF0: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2174) << 26) >> 30;
}
case 0xF1: {
return M2C_FIELD(WORLD, u8 *, 0x2174) >> 6;
}
case 0xF2: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2175) << 30) >> 30;
}
case 0xF3: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2175) << 28) >> 30;
}
case 0xF4: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2175) << 27) >> 31;
}
case 0xF5: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2175) << 26) >> 31;
}
case 0xF6: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2175) << 25) >> 31;
}
case 0xF7: {
return M2C_FIELD(WORLD, u8 *, 0x2175) >> 7;
}
case 0xF8: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2176) << 31) >> 31;
}
case 0xF9: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2176) << 29) >> 30;
}
case 0xFA: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2176) << 27) >> 30;
}
case 0xFB: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2176) << 25) >> 30;
}
case 0xFC: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x2176) << 23) >> 30;
}
case 0xFD: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2177) << 29) >> 30;
}
case 0xFE: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2177) << 28) >> 31;
}
case 0xFF: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2177) << 26) >> 30;
}
case 0x100: {
return M2C_FIELD(WORLD, u8 *, 0x2177) >> 6;
}
case 0x101: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2178) << 31) >> 31;
}
case 0x102: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2178) << 29) >> 30;
}
case 0x103: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2178) << 26) >> 29;
}
case 0x104: {
return M2C_FIELD(WORLD, u8 *, 0x2178) >> 6;
}
case 0x105: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2179) << 30) >> 30;
}
case 0x106: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2179) << 28) >> 30;
}
case 0x107: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2179) << 26) >> 30;
}
case 0x108: {
return ((u32)M2C_FIELD(WORLD, u32 *, 0x2178) << 14) >> 28;
}
case 0x109: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x217A) << 29) >> 31;
}
case 0x10A: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x217A) << 27) >> 30;
}
case 0x10B: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x217A) << 25) >> 30;
}
case 0x10C: {
return M2C_FIELD(WORLD, u8 *, 0x217A) >> 7;
}
case 0x10D: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x217B) << 27) >> 27;
}
case 0x10E: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x217B) << 25) >> 30;
}
case 0x10F: {
typedef struct { u8 before_bytes[0x217B]; u32 before:7; u32 value:2; } __attribute__((packed)) Bits;
return ((Bits *)WORLD)->value;
}
case 0x110: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x217C) << 29) >> 30;
}
case 0x111: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x217C) << 27) >> 30;
}
case 0x112: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x217C) << 25) >> 30;
}
case 0x113: {
return M2C_FIELD(WORLD, u8 *, 0x217C) >> 7;
}
case 0x114: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x217D) << 30) >> 30;
}
case 0x115: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x217D) << 28) >> 30;
}
case 0x116: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x217D) << 26) >> 30;
}
case 0x117: {
return M2C_FIELD(WORLD, u8 *, 0x217D) >> 6;
}
case 0x118: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x217E) << 30) >> 30;
}
case 0x119: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x217E) << 28) >> 30;
}
case 0x11A: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x217E) << 26) >> 30;
}
case 0x11B: {
return M2C_FIELD(WORLD, u8 *, 0x217E) >> 6;
}
case 0x11C: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x217F) << 30) >> 30;
}
case 0x11D: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x217F) << 28) >> 30;
}
case 0x11E: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x217F) << 26) >> 30;
}
case 0x11F: {
return M2C_FIELD(WORLD, u8 *, 0x217F) >> 6;
}
case 0x120: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2180) << 30) >> 30;
}
case 0x121: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2180) << 28) >> 30;
}
case 0x122: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2180) << 26) >> 30;
}
case 0x123: {
return M2C_FIELD(WORLD, u8 *, 0x2180) >> 6;
}
case 0x124: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2181) << 30) >> 30;
}
case 0x125: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2181) << 28) >> 30;
}
case 0x126: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2181) << 26) >> 30;
}
case 0x127: {
return M2C_FIELD(WORLD, u8 *, 0x2181) >> 6;
}
case 0x128: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2182) << 30) >> 30;
}
case 0x129: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2182) << 29) >> 31;
}
case 0x12A: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2182) << 27) >> 30;
}
case 0x12B: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2182) << 25) >> 30;
}
case 0x12C: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x2182) << 23) >> 30;
}
case 0x12D: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2183) << 29) >> 30;
}
case 0x12E: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2183) << 27) >> 30;
}
case 0x12F: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2183) << 25) >> 30;
}
case 0x130: {
typedef struct { u8 before_bytes[0x2183]; u32 before:7; u32 value:2; } __attribute__((packed)) Bits;
return ((Bits *)WORLD)->value;
}
case 0x131: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2184) << 30) >> 31;
}
case 0x132: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2184) << 28) >> 30;
}
case 0x133: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2184) << 26) >> 30;
}
case 0x134: {
return M2C_FIELD(WORLD, u8 *, 0x2184) >> 6;
}
case 0x135: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2185) << 30) >> 30;
}
case 0x136: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2185) << 28) >> 30;
}
case 0x137: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2185) << 26) >> 30;
}
case 0x138: {
return M2C_FIELD(WORLD, u8 *, 0x2185) >> 6;
}
case 0x139: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2186) << 30) >> 30;
}
case 0x13A: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2186) << 27) >> 29;
}
case 0x13B: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2186) << 25) >> 30;
}
case 0x13C: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x2186) << 23) >> 30;
}
case 0x13D: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2187) << 29) >> 30;
}
case 0x13E: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2187) << 27) >> 30;
}
case 0x13F: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2187) << 25) >> 30;
}
case 0x140: {
typedef struct { u8 before_bytes[0x2187]; u32 before:7; u32 value:2; } __attribute__((packed)) Bits;
return ((Bits *)WORLD)->value;
}
case 0x141: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2188) << 29) >> 30;
}
case 0x142: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2188) << 27) >> 30;
}
case 0x143: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2188) << 25) >> 30;
}
case 0x144: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x2188) << 22) >> 29;
}
case 0x145: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2189) << 28) >> 30;
}
case 0x146: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2189) << 26) >> 30;
}
case 0x147: {
return ((u32)M2C_FIELD(WORLD, u32 *, 0x2188) << 14) >> 28;
}
case 0x148: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x218A) << 28) >> 30;
}
case 0x149: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x218A) << 26) >> 30;
}
case 0x14A: {
return M2C_FIELD(WORLD, u8 *, 0x218A) >> 6;
}
case 0x14B: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x218B) << 30) >> 30;
}
case 0x14C: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x218B) << 27) >> 30;
}
case 0x14D: {
typedef struct { u8 before_bytes[0x218B]; u32 before:5; u32 value:4; } __attribute__((packed)) Bits;
return ((Bits *)WORLD)->value;
}
case 0x14E: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x218C) << 29) >> 30;
}
case 0x14F: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x218C) << 27) >> 30;
}
case 0x150: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x218C) << 25) >> 30;
}
case 0x151: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x218C) << 23) >> 30;
}
case 0x152: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x218D) << 29) >> 30;
}
case 0x153: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x218D) << 27) >> 30;
}
case 0x154: {
return ((u32)M2C_FIELD(WORLD, u32 *, 0x218C) << 15) >> 28;
}
case 0x155: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x218E) << 29) >> 30;
}
case 0x156: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x218E) << 27) >> 30;
}
case 0x157: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x218E) << 26) >> 31;
}
case 0x158: {
return M2C_FIELD(WORLD, u8 *, 0x218E) >> 6;
}
case 0x159: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x218F) << 30) >> 30;
}
case 0x15A: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x218F) << 28) >> 30;
}
case 0x15B: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x218F) << 26) >> 30;
}
case 0x15C: {
return M2C_FIELD(WORLD, u8 *, 0x218F) >> 6;
}
case 0x15D: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2190) << 30) >> 30;
}
case 0x15E: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2190) << 28) >> 30;
}
case 0x15F: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2190) << 26) >> 30;
}
case 0x160: {
return M2C_FIELD(WORLD, u8 *, 0x2190) >> 6;
}
case 0x161: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2191) << 30) >> 30;
}
case 0x162: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2191) << 28) >> 30;
}
case 0x163: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2191) << 26) >> 30;
}
case 0x164: {
return M2C_FIELD(WORLD, u8 *, 0x2191) >> 6;
}
case 0x165: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2192) << 30) >> 30;
}
case 0x166: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2192) << 28) >> 30;
}
case 0x167: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2192) << 26) >> 30;
}
case 0x168: {
return M2C_FIELD(WORLD, u8 *, 0x2192) >> 6;
}
case 0x169: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2193) << 30) >> 30;
}
case 0x16A: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2193) << 28) >> 30;
}
case 0x16B: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2193) << 26) >> 30;
}
case 0x16C: {
return M2C_FIELD(WORLD, u8 *, 0x2193) >> 6;
}
case 0x16D: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2194) << 30) >> 30;
}
case 0x16E: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2194) << 28) >> 30;
}
case 0x16F: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2194) << 26) >> 30;
}
case 0x170: {
return M2C_FIELD(WORLD, u8 *, 0x2194) >> 6;
}
case 0x171: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2195) << 30) >> 30;
}
case 0x174: {
return M2C_FIELD(WORLD, u8 *, 0x2195) >> 6;
}
case 0x175: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2196) << 30) >> 30;
}
case 0x176: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2196) << 28) >> 30;
}
case 0x177: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2196) << 26) >> 30;
}
case 0x178: {
return M2C_FIELD(WORLD, u8 *, 0x2196) >> 6;
}
case 0x179: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2197) << 30) >> 30;
}
case 0x17A: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2197) << 28) >> 30;
}
case 0x17B: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2197) << 26) >> 30;
}
case 0x17C: {
return M2C_FIELD(WORLD, u8 *, 0x2197) >> 6;
}
case 0x17D: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2198) << 30) >> 30;
}
case 0x17E: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2198) << 28) >> 30;
}
case 0x17F: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2198) << 26) >> 30;
}
case 0x180: {
return M2C_FIELD(WORLD, u8 *, 0x2198) >> 6;
}
case 0x181: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2199) << 30) >> 30;
}
case 0x182: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2199) << 29) >> 31;
}
case 0x183: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2199) << 28) >> 31;
}
case 0x184: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2199) << 27) >> 31;
}
case 0x185: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2199) << 26) >> 31;
}
case 0x186: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x2199) << 25) >> 31;
}
case 0x187: {
return ((u32)M2C_FIELD(WORLD, u32 *, 0x2198) << 15) >> 30;
}
case 0x188: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219A) << 30) >> 31;
}
case 0x189: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219A) << 28) >> 30;
}
case 0x18A: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219A) << 27) >> 31;
}
case 0x18B: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219A) << 25) >> 30;
}
case 0x18C: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x219A) << 23) >> 30;
}
case 0x18D: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219B) << 28) >> 29;
}
case 0x18E: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219B) << 26) >> 30;
}
case 0x18F: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219B) << 25) >> 31;
}
case 0x190: {
typedef struct { u8 before_bytes[0x219B]; u32 before:7; u32 value:3; } __attribute__((packed)) Bits;
return ((Bits *)WORLD)->value;
}
case 0x192: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219C) << 28) >> 30;
}
case 0x193: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219C) << 27) >> 31;
}
case 0x194: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219C) << 25) >> 30;
}
case 0x195: {
return M2C_FIELD(WORLD, u8 *, 0x219C) >> 7;
}
case 0x196: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219D) << 30) >> 30;
}
case 0x197: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219D) << 29) >> 31;
}
case 0x198: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219D) << 27) >> 30;
}
case 0x199: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219D) << 26) >> 31;
}
case 0x19A: {
return M2C_FIELD(WORLD, u8 *, 0x219D) >> 6;
}
case 0x19B: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219E) << 31) >> 31;
}
case 0x19C: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219E) << 29) >> 30;
}
case 0x19D: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219E) << 28) >> 31;
}
case 0x19E: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219E) << 26) >> 30;
}
case 0x19F: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x219E) << 23) >> 29;
}
case 0x1A0: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219F) << 29) >> 30;
}
case 0x1A1: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219F) << 28) >> 31;
}
case 0x1A2: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x219F) << 26) >> 30;
}
case 0x1A3: {
return M2C_FIELD(WORLD, u8 *, 0x219F) >> 6;
}
case 0x1A4: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A0) << 30) >> 30;
}
case 0x1A5: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A0) << 29) >> 31;
}
case 0x1A6: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A0) << 28) >> 31;
}
case 0x1A7: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A0) << 27) >> 31;
}
case 0x1A8: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A0) << 25) >> 30;
}
case 0x1A9: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x21CA) << 22) >> 29;
}
case 0x1AA: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A1) << 30) >> 30;
}
case 0x1AB: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A1) << 29) >> 31;
}
case 0x1AC: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A1) << 27) >> 30;
}
case 0x1AD: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A1) << 26) >> 31;
}
case 0x1AE: {
return M2C_FIELD(WORLD, u8 *, 0x21A1) >> 6;
}
case 0x1AF: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A2) << 31) >> 31;
}
case 0x1B0: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A2) << 29) >> 30;
}
case 0x1B1: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A2) << 28) >> 31;
}
case 0x1B2: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A2) << 26) >> 30;
}
case 0x1B3: {
return M2C_FIELD(WORLD, u8 *, 0x21A2) >> 6;
}
case 0x1B4: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A3) << 30) >> 30;
}
case 0x1B5: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A3) << 28) >> 30;
}
case 0x1B6: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A3) << 26) >> 30;
}
case 0x1B7: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A3) << 25) >> 31;
}
case 0x1B8: {
typedef struct { u8 before_bytes[0x21A3]; u32 before:7; u32 value:2; } __attribute__((packed)) Bits;
return ((Bits *)WORLD)->value;
}
case 0x1B9: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A4) << 30) >> 31;
}
case 0x1BA: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A4) << 28) >> 30;
}
case 0x1BB: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A4) << 27) >> 31;
}
case 0x1BC: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A4) << 25) >> 30;
}
case 0x1BD: {
return M2C_FIELD(WORLD, u8 *, 0x21A4) >> 7;
}
case 0x1BE: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A5) << 30) >> 30;
}
case 0x1BF: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A5) << 29) >> 31;
}
case 0x1C0: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A5) << 27) >> 30;
}
case 0x1C1: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A5) << 25) >> 30;
}
case 0x1C2: {
return ((u32)M2C_FIELD(WORLD, u32 *, 0x21A4) << 14) >> 29;
}
case 0x1C3: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A6) << 29) >> 31;
}
case 0x1C4: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A6) << 28) >> 31;
}
case 0x1C5: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A6) << 27) >> 31;
}
case 0x1C6: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A6) << 26) >> 31;
}
case 0x1C7: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A6) << 25) >> 31;
}
case 0x1C8: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x21A6) << 23) >> 30;
}
case 0x1C9: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A7) << 29) >> 30;
}
case 0x1CA: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A7) << 27) >> 30;
}
case 0x1CB: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A7) << 25) >> 30;
}
case 0x1CC: {
typedef struct { u8 before_bytes[0x21A7]; u32 before:7; u32 value:2; } __attribute__((packed)) Bits;
return ((Bits *)WORLD)->value;
}
case 0x1CD: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A8) << 29) >> 30;
}
case 0x1CE: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A8) << 27) >> 30;
}
case 0x1CF: {
return M2C_FIELD(WORLD, u8 *, 0x21A8) >> 5;
}
case 0x1D0: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A9) << 30) >> 30;
}
case 0x1D1: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A9) << 28) >> 30;
}
case 0x1D2: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A9) << 27) >> 31;
}
case 0x1D3: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A9) << 26) >> 31;
}
case 0x1D4: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21A9) << 25) >> 31;
}
case 0x1D5: {
return M2C_FIELD(WORLD, u8 *, 0x21A9) >> 7;
}
case 0x1D6: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AA) << 31) >> 31;
}
case 0x1D7: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AA) << 30) >> 31;
}
case 0x1D8: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AA) << 29) >> 31;
}
case 0x1D9: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AA) << 28) >> 31;
}
case 0x1DA: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AA) << 27) >> 31;
}
case 0x1DB: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AA) << 26) >> 31;
}
case 0x1DC: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AA) << 25) >> 31;
}
case 0x1DD: {
return M2C_FIELD(WORLD, u8 *, 0x21AA) >> 7;
}
case 0x1DE: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AB) << 31) >> 31;
}
case 0x1DF: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AB) << 30) >> 31;
}
case 0x1E0: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AB) << 29) >> 31;
}
case 0x1E1: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AB) << 28) >> 31;
}
case 0x1E2: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x21B4) << 18) >> 24;
}
case 0x1E3: {
return ((u32)M2C_FIELD(WORLD, u32 *, 0x21B4) << 10) >> 24;
}
case 0x1E4: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x21B6) << 18) >> 24;
}
case 0x1E5: {
typedef struct { u8 before_bytes[0x21B7]; u32 before:6; u32 value:8; } __attribute__((packed)) Bits;
return ((Bits *)WORLD)->value;
}
case 0x1E6: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x21B8) << 18) >> 24;
}
case 0x1E7: {
return ((u32)M2C_FIELD(WORLD, u32 *, 0x21B8) << 10) >> 24;
}
case 0x1E8: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x21BA) << 18) >> 24;
}
case 0x1E9: {
typedef struct { u8 before_bytes[0x21BB]; u32 before:6; u32 value:8; } __attribute__((packed)) Bits;
return ((Bits *)WORLD)->value;
}
case 0x1EA: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x21BC) << 18) >> 24;
}
case 0x1EB: {
return ((u32)M2C_FIELD(WORLD, u32 *, 0x21BC) << 10) >> 24;
}
case 0x1EC: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x21BE) << 18) >> 24;
}
case 0x1ED: {
typedef struct { u8 before_bytes[0x21BF]; u32 before:6; u32 value:8; } __attribute__((packed)) Bits;
return ((Bits *)WORLD)->value;
}
case 0x1EE: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x21C0) << 23) >> 29;
}
case 0x1EF: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C1) << 29) >> 30;
}
case 0x1F0: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C1) << 28) >> 31;
}
case 0x1F1: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C1) << 27) >> 31;
}
case 0x1F2: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C1) << 26) >> 31;
}
case 0x1F3: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C1) << 25) >> 31;
}
case 0x1F4: {
return M2C_FIELD(WORLD, u8 *, 0x21C1) >> 7;
}
case 0x1F5: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C2) << 31) >> 31;
}
case 0x1F6: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C2) << 30) >> 31;
}
case 0x1F7: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C2) << 29) >> 31;
}
case 0x1F8: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C2) << 28) >> 31;
}
case 0x1F9: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C2) << 27) >> 31;
}
case 0x1FA: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C2) << 26) >> 31;
}
case 0x1FB: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C2) << 25) >> 31;
}
case 0x1FC: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x21C2) << 21) >> 28;
}
case 0x1FD: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C3) << 25) >> 28;
}
case 0x1FE: {
typedef struct { u8 before_bytes[0x21C3]; u32 before:7; u32 value:4; } __attribute__((packed)) Bits;
return ((Bits *)WORLD)->value;
}
case 0x1FF: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C4) << 28) >> 31;
}
case 0x200: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C4) << 27) >> 31;
}
case 0x201: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C4) << 26) >> 31;
}
case 0x202: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C4) << 25) >> 31;
}
case 0x203: {
return M2C_FIELD(WORLD, u8 *, 0x21C4) >> 7;
}
case 0x204: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C5) << 31) >> 31;
}
case 0x205: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C5) << 30) >> 31;
}
case 0x206: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C5) << 29) >> 31;
}
case 0x207: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C5) << 28) >> 31;
}
case 0x208: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C5) << 27) >> 31;
}
case 0x209: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C5) << 26) >> 31;
}
case 0x20A: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C5) << 25) >> 31;
}
case 0x20B: {
return M2C_FIELD(WORLD, u8 *, 0x21C5) >> 7;
}
case 0x20C: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C6) << 31) >> 31;
}
case 0x20D: {
return ((u32)M2C_FIELD(WORLD, u16 *, 0x21C6) << 23) >> 24;
}
case 0x20E: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C7) << 30) >> 31;
}
case 0x20F: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C7) << 29) >> 31;
}
case 0x210: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C7) << 28) >> 31;
}
case 0x211: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C7) << 27) >> 31;
}
case 0x212: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C7) << 26) >> 31;
}
case 0x213: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C7) << 25) >> 31;
}
case 0x214: {
return M2C_FIELD(WORLD, u8 *, 0x21C7) >> 7;
}
case 0x215: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C8) << 31) >> 31;
}
case 0x216: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C8) << 30) >> 31;
}
case 0x217: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AB) << 26) >> 30;
}
case 0x218: {
return M2C_FIELD(WORLD, u8 *, 0x21AB) >> 6;
}
case 0x219: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AC) << 30) >> 30;
}
case 0x21A: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AC) << 28) >> 30;
}
case 0x21B: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AC) << 26) >> 30;
}
case 0x21C: {
return M2C_FIELD(WORLD, u8 *, 0x21AC) >> 6;
}
case 0x21D: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AD) << 30) >> 30;
}
case 0x21E: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AD) << 28) >> 30;
}
case 0x21F: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AD) << 26) >> 30;
}
case 0x220: {
return M2C_FIELD(WORLD, u8 *, 0x21AD) >> 6;
}
case 0x221: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AE) << 30) >> 30;
}
case 0x222: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AE) << 28) >> 30;
}
case 0x223: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AE) << 26) >> 30;
}
case 0x224: {
return M2C_FIELD(WORLD, u8 *, 0x21AE) >> 6;
}
case 0x225: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AF) << 30) >> 30;
}
case 0x226: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AF) << 28) >> 30;
}
case 0x227: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21AF) << 26) >> 30;
}
case 0x228: {
return M2C_FIELD(WORLD, u8 *, 0x21AF) >> 6;
}
case 0x229: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21B0) << 30) >> 30;
}
case 0x22A: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21B0) << 28) >> 30;
}
case 0x22B: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21B0) << 26) >> 30;
}
case 0x22C: {
return M2C_FIELD(WORLD, u8 *, 0x21B0) >> 6;
}
case 0x22D: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21B1) << 30) >> 30;
}
case 0x22E: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21B1) << 28) >> 30;
}
case 0x22F: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21B1) << 26) >> 30;
}
case 0x230: {
return M2C_FIELD(WORLD, u8 *, 0x21B1) >> 6;
}
case 0x231: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21B2) << 30) >> 30;
}
case 0x232: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21B2) << 28) >> 30;
}
case 0x233: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21B2) << 26) >> 30;
}
case 0x234: {
return M2C_FIELD(WORLD, u8 *, 0x21B2) >> 6;
}
case 0x235: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21B3) << 30) >> 30;
}
case 0x236: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21B3) << 28) >> 30;
}
case 0x237: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21B3) << 26) >> 30;
}
case 0x238: {
return M2C_FIELD(WORLD, u8 *, 0x21B3) >> 6;
}
case 0x239: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21B4) << 30) >> 30;
}
case 0x23A: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21B4) << 28) >> 30;
}
case 0x23B: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21B4) << 26) >> 30;
}
case 0x23C: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C8) << 29) >> 31;
}
case 0x23D: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C8) << 28) >> 31;
}
case 0x23E: {
return M2C_FIELD(WORLD, u8 *, 0x21C8) >> 4;
}
case 0x23F: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C9) << 31) >> 31;
}
case 0x240: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C9) << 27) >> 28;
}
case 0x241: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C9) << 26) >> 31;
}
case 0x242: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21C9) << 25) >> 31;
}
case 0x243: {
return M2C_FIELD(WORLD, u8 *, 0x21C9) >> 7;
}
case 0x244: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21CA) << 30) >> 30;
}
case 0x245: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21CA) << 29) >> 31;
}
case 0x246: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21CA) << 28) >> 31;
}
case 0x247: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21CA) << 27) >> 31;
}
case 0x248: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21CA) << 26) >> 31;
}
case 0x249: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x21CA) << 25) >> 31;
}
case 0x24A: {
return M2C_FIELD(WORLD, u8 *, 0x21CB) >> 2;
}
case 0x24B: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x216E) << 26) >> 31;
}
case 0x24C: {
return ((u32)M2C_FIELD(WORLD, u8 *, 0x216E) << 25) >> 31;
}
default: return 0;
 }
}
}
