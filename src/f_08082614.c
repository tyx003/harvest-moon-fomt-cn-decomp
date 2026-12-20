#include "prelude.h"
#undef EC
i32 func_0800F170();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* func_08082614: Saibara the blacksmith's order handler on the forge screen.
 * itemId 0x17 is Adamantite Ore (the 20,000G, five-day special job); any
 * other id is the tool/material to be forged in one day. The player must own
 * one already - found in the item container at scene+0x1C38 (func_0800F6F4,
 * -1 = absent) or held in hand (record at scene+0x1C2C: not empty, kind 1,
 * and its article mapped through func_0800DF34 matches itemId) - otherwise
 * the "you need ..." message plays (0x080FE8B8 / 0x080FE950), error sound
 * 0xA8 and screen state (word at self+0x6A4) 2. With the material present,
 * the money word at scene+0x1AA8 decides: too little plays "So you don't
 * have the money? Too bad!" (0x080FE77C / 0x080FE7EC), sound 0xA8, state 3;
 * enough money records the order (item word self+0x48DC, days word
 * self+0x48E4 = 5/1, price self+0x48E0), plays "It will take me N day(s) to
 * make. Are you sure?" (0x080FE858 / 0x080FE888), jingle 0xA9 and state 5.
 * func_08050BDC(self+0x348, song) plays the sound, func_080CA3B0 the dialog. */
i32 func_0800DF34(i8 *);
i32 func_0800F1E4(i32);
i8 func_0800F238(i32);
i32 func_0800F6F4(i32, i32);
i32 func_08050BDC(void *, i32);
i32 func_080CA3B0(void *, i32);

void func_08082614(void *self, i32 itemId, u32 price) {
    i8 article;
    i32 *stateSlot;
    i32 money;
    i32 result;
    i32 flag;
    i32 haveMaterial;

    haveMaterial = 0;
    if (func_0800F6F4((i32)*(void **)((i8 *)self + 8) + 0x1C38, itemId) == -1) {
        if (((func_0800F170(*(void **)((i8 *)self + 8) + 0x1C2C) << 0x18) == 0) && (func_0800F1E4((i32)*(void **)((i8 *)self + 8) + 0x1C2C) == 1)) {
            article = func_0800F238((i32)*(void **)((i8 *)self + 8) + 0x1C2C);
            result = func_0800DF34(&article);
            flag = 0;
            if (result == itemId) {
                flag = 1;
            }
            if (flag != 0) {
                haveMaterial = 1;
            }
        }
        if (haveMaterial != 0) {
            goto block_8;
        }
        goto unavailable;
    }
block_8:
        money = *(u32 *)((i8 *)*(void **)((i8 *)self + 8) + 0x1AA8);
        flag = 0;
        if (price > (u32)money) {
            flag = 1;
        }
        if (flag != 0) {
            if (itemId == 0x17) {
                func_080CA3B0(self, 0x080FE77C); /* "don't have the money" (ore) */
            } else {
                func_080CA3B0(self, 0x080FE7EC); /* "don't have the money" */
            }
            func_08050BDC(self + 0x348, 0xA8);
            stateSlot = self + 0x6A4;
            result = 3;
        } else {
            *(i32 *)((i8 *)self + 0x48DC) = itemId;
            if (itemId == 0x17) {
                *(i32 *)((i8 *)self + 0x48E4) = 5;
                *(u32 *)((i8 *)self + 0x48E0) = price;
                func_080CA3B0(self, 0x080FE858); /* "five days to make. Sure?" */
            } else {
                *(i32 *)((i8 *)self + 0x48E4) = 1;
                *(u32 *)((i8 *)self + 0x48E0) = price;
                func_080CA3B0(self, 0x080FE888); /* "one day to make. Sure?" */
            }
            func_08050BDC(self + 0x348, 0xA9);
            stateSlot = self + 0x6A4;
            result = 5;
        }
    goto done;
unavailable:
        if (itemId == 0x17) {
            func_080CA3B0(self, 0x080FE8B8); /* "you need Adamantite Ore" */
        } else {
            func_080CA3B0(self, 0x080FE950); /* "you need the item" */
        }
        func_08050BDC(self + 0x348, 0xA8);
        stateSlot = self + 0x6A4;
        result = 2;

done:
    *stateSlot = result;
}
