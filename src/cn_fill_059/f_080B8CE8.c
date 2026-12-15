#include "prelude.h"
#undef EC

/* func_080B8CE8: random-tick trigger of the festival race screen (the 0x080B
 * family: 64-byte actor records with x/y at +0x8A/+0x8C and facing word at
 * +0x74; phase word at +0xAC, counter byte at +0xCE). Rolls (func_080D099C()&0xFFFF)
 * >>9, i.e. 0..127, against one of eight probability bytes at self+0xB6A
 * ..0xB71. While the phase is still <= 1 (pre-race), the threshold comes
 * from func_080B90E0(self, x, y, word, sizes..., flag, h) passing (positions
 * at +0xCA/+0xCC etc.), or, failing that, from whether actor 0 stands to a
 * side of actor 1 (func_080B9998(self,1,0) direction test): thresholds
 * +0xB6A/B, +0xB6C/D and +0xB6E/F respectively; once the phase is past 1
 * it is always +0xB70/B71. Counter > 80 uses the "less than" comparison,
 * otherwise "greater than" (swapped for the third pre-race case). On a
 * winning roll func_080B8E5C advances the screen: sets the flags at
 * +0xD8/+0xD9, clears +0xDC/+0xC8, moves the phase to 5 and starts song
 * 0xCC. */
i32 func_080B8E5C(void*); i32 func_080B90E0(void*,u16,u16,i32,i32,i32,i32,i32); i32 func_080B9998(void*,i32,i32); u32 func_080D099C(void);
void func_080B8CE8(u8 *self) {
    if (*(u32*)(self+0xAC) <= 1) {
        if ((u8)func_080B90E0(self,*(u16*)(self+0xCA),*(u16*)(self+0xCC),*(u32*)(self+0xB4),*(u16*)(self+0x8A),*(u16*)(self+0x8C),self[0xB5D],*(u16*)(self+0xB72))) {
            if (self[0xCE] > 80) { if (((func_080D099C()&65535)>>9) < self[0xB6A]) func_080B8E5C(self); }
            else { if (((func_080D099C()&65535)>>9) > self[0xB6B]) func_080B8E5C(self); }
        } else if (!(u8)func_080B9998(self,1,0)) {
            if (self[0xCE] > 80) { if (((func_080D099C()&65535)>>9) < self[0xB6C]) func_080B8E5C(self); }
            else { if (((func_080D099C()&65535)>>9) > self[0xB6D]) func_080B8E5C(self); }
        } else {
            if (self[0xCE] > 80) { if (((func_080D099C()&65535)>>9) > self[0xB6E]) func_080B8E5C(self); }
            else { if (((func_080D099C()&65535)>>9) < self[0xB6F]) func_080B8E5C(self); }
        }
    } else {
        if (self[0xCE] > 80) { if (((func_080D099C()&65535)>>9) < self[0xB70]) func_080B8E5C(self); }
        else { if (((func_080D099C()&65535)>>9) > self[0xB71]) func_080B8E5C(self); }
    }
}
