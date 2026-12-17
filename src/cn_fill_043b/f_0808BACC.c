#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0800DC14(void *);
i8 func_0800DBF0(void *);
i32 func_0800F170();
i32 func_0800F04C(void *);
u8 *func_0800FCBC(u8 *, i32);
i32 *func_0800FDF8(i32, i32);
void func_08050B54(void *, void *, i32, i32);
i32 func_080CD994(void *, i32, i32);
u8 *func_080CE86C(void *, u8 *, u8 *, i32);
u8 *func_080CEF10(void *, u8 *, i32);
u8 *func_080CF2BC(void *, u8 *, i32);
extern u8 D_080FFA30[];
typedef struct __attribute__((packed)) { i32 v; } P4;
typedef struct __attribute__((packed)) { volatile i32 v; } P4v;

/* Show the data for the item the player selected, or a blank card on empty. */
void func_0808BACC(u8 *player, i32 itemIndex)
{
    void *data;
    P4 bagItem;
    P4v volatileBagItem;
    u8 tool, bagTool;
    data = 0;
    *(u8 *)(player + 0x98) = 0;
    switch (itemIndex) {
    case 0: {
        void **equipped = (void **)(player + 0xFC);
        if ((func_0800DC14(*equipped) << 0x18) == 0) {
            tool = func_0800DBF0(*equipped);
            data = func_080CE86C(player, player + 0x98, &tool, 1);
        }
        break;
    }
    case 9: {
        i32 *record = (i32 *)(player + 0x100);
        if ((func_0800F170(*record) << 0x18) == 0)
            data = func_080CEF10(player, player + 0x98, *record);
        break;
    }
    default:
        if (itemIndex <= 8) {
            i32 *tools = (i32 *)(player + 0x104);
            if ((func_0800DC14((void *)func_0800FDF8(*tools, func_080CD994(player, itemIndex, 0))) << 0x18) == 0) {
                void *dest = player + 0x98;
                bagTool = func_0800DBF0((void *)func_0800FDF8(*tools, func_080CD994(player, itemIndex, 0)));
                data = func_080CE86C(player, dest, &bagTool, 0);
            }
        } else {
            bagItem.v = *(i32 *)func_0800FCBC((u8 *)*(i32 *)(player + 0x104), func_080CD994(player, itemIndex, 0));
            if ((func_0800F04C(&bagItem) << 0x18) == 0) {
                volatileBagItem.v = bagItem.v;
                data = func_080CF2BC(player, player + 0x98, bagItem.v);
            }
        }
    }
    if (data != 0)
        func_08050B54(player + 0x80, data, 0, 0);
    else
        func_08050B54(player + 0x80, D_080FFA30, 0, 0);
}
