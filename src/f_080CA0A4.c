#include "prelude.h"
void func_08075824(void *, i32, i32);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {
    i32 unk0;
    u32 unk4;
    u8 unk8;
    u8 pad[3];
    i32 unkC;
    i32 unk10;
    i32 unk14;
    void *unk18;
} Struct080CA8E4;

void func_0804E81C(u16 *dst, u16 tile, u32 w, u32 h, u16 pal, i32 stride);
i32 func_0804EBDC(i32 number, i32 tiles, u16 base, u16 pal, i32 stride);
void func_0827A4EA(void *obj, i32 start, i32 end);
i32 func_080D0692(i32 arg0, i32 arg1);

void func_080CA0A4(Struct080CA8E4 *this, i32 arg1, u32 arg2, i32 arg3)
{
    void *b;
    u32 v;

    this->unkC = *(i32 *)((u8 *)this->unk18 + 0x10) * 2 + 4;
    this->unk10 = arg3;
    this->unk0 = arg1;
    if (arg2 > 99)
        this->unk4 = 99;
    else
        this->unk4 = arg2;

    b = this->unk18;
    v = func_080D0692(*(u32 *)((u8 *)*(u32 *)((u8 *)b + 8) + 0x1AA8), this->unk0);
    if (v < this->unk4)
        this->unk4 = v;

    {
        void *p = *(void **)((u8 *)b + 0x1C);
        i32 row = this->unkC + 1;
        i32 base = *(i32 *)((u8 *)p + 0x18);
        func_0804E81C((u16 *)(base + (row << 6) + arg3 * 2), 0x2E, 1, 1, 0, 0x20);
    }
    {
        void *p = *(void **)((u8 *)this->unk18 + 0x1C);
        i32 row = this->unkC + 1;
        i32 base = *(i32 *)((u8 *)p + 0x18);
        i32 tiles = base + (row << 6) + (arg3 + 2) * 2;
        func_0804EBDC(this->unk14, tiles, 0x24, 0, 0x20);
    }
    {
        void *p = *(void **)((u8 *)this->unk18 + 0x1C);
        i32 row = this->unkC + 1;
        i32 base = *(i32 *)((u8 *)p + 0x18);
        func_0804E81C((u16 *)(base + (row << 6) + (arg3 + 3) * 2), 0x30, 1, 1, 0, 0x20);
    }
    {
        void *p = *(void **)((u8 *)this->unk18 + 0x1C);
        i32 row = this->unkC + 1;
        i32 base = *(i32 *)((u8 *)p + 0x18);
        func_0804E81C((u16 *)(base + (row << 6) + (arg3 + 4) * 2), 0x2F, 1, 1, 0, 0x20);
    }
    {
        void *q = *(void **)((u8 *)this->unk18 + 0x1C);
        i16 w = *(i16 *)((u8 *)q + 0xC);
        func_08075824(q, w / 8, (w + 0x100) / 8);
    }
    this->unk8 = 1;
}
