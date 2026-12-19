#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_08075824(u8 *arg0, i32 arg1, i32 arg2);

/* Sets a BG layer's vertical scroll to scrollY (0..0x1FF). Writes the new
   value to the hardware register (or the child buffer when there is one),
   then works out the column range that needs a scroll-rect transfer and
   queues it. */
void func_080758E4(u8 *bg, u16 scrollY)
{
    i32 tileStart, tileEnd;
    i32 target;
    u16 vOfs;
    volatile u16 hwValue;

    if ((i16)scrollY + 0xA0 > *(i16 *)(bg + 0xE)) {
        *(u16 *)(bg + 8) = 0x60;
        return;
    }
    *(u16 *)(bg + 8) = (i16)scrollY % 0x100;
    if ((i16)((i16)scrollY % 0x100) != *(i16 *)(bg + 6)) {
        vOfs = *(u16 *)(bg + 8);
        if (*(u32 *)(bg + 0x14) != 0) {
            hwValue = vOfs;
            *(u16 *)(*(u8 **)(bg + 0x14) + 0x16) = vOfs;
        } else {
            REG_BG1VOFS = vOfs;
        }
        *(u16 *)(bg + 6) = *(u16 *)(bg + 8);
    }
    target = (i16)scrollY - 0x30;
    if (target <= 0 || *(i16 *)(bg + 0xE) <= 0x100) {
        *(u16 *)(bg + 0xC) = 0;
    } else {
        if ((i16)scrollY + 0xD0 >= *(i16 *)(bg + 0xE))
            *(u16 *)(bg + 0xC) = *(u16 *)(bg + 0xE) - 0x100;
        else
            *(u16 *)(bg + 0xC) = target;
    }
    if (*(i16 *)(bg + 0xC) != *(i16 *)(bg + 0xA)) {
        tileStart = 0;
        tileEnd = 0;
        if (*(i16 *)(bg + 0xA) < 0) {
            tileStart = *(i16 *)(bg + 0xC) / 8;
            tileEnd = (*(i16 *)(bg + 0xC) + 0x100) / 8;
        } else if (*(i16 *)(bg + 0xC) > *(i16 *)(bg + 0xA)) {
            if (*(i16 *)(bg + 0xC) - *(i16 *)(bg + 0xA) > 7) {
                tileStart = (*(i16 *)(bg + 0xA) + 0x100) / 8;
                tileEnd = (*(i16 *)(bg + 0xC) + 0x100) / 8;
            }
        } else if (*(i16 *)(bg + 0xA) > *(i16 *)(bg + 0xC)) {
            if (*(i16 *)(bg + 0xA) - *(i16 *)(bg + 0xC) > 7) {
                tileStart = *(i16 *)(bg + 0xC) / 8;
                tileEnd = *(i16 *)(bg + 0xA) / 8;
            }
        }
        func_08075824(bg, tileStart, tileEnd);
    }
}
