#include "prelude.h"
/* ABI: func_0800F084 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800F084();
/* ABI: func_0800F1EC full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 func_0800F1EC();
/* ABI: func_0800F274 full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 func_0800F274();
/* ABI: func_080CB300's C definition declares (u8 *, i32, u16), but these ROM
   callers pass a data pointer in r1 and an extra ignored int in r3. */
void func_080CB300(void *, void *, u16, i32);
void func_080CAB14(void *, i32, i32, u16, u32);
#undef EC
i32 func_0800F170();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline u8 *InitIconByte(u8 *article, u32 value) {
    *article = value;
    return article;
}
extern u8 D_083ED9FC[], D_0858BA84[];
extern void *func_0800FCBC();
extern int func_0800F04C(), func_0800F07C(), func_0800F0C8(), func_0800F0FC(), func_0800DCC0(), func_0800DF64(), func_0800F1E4(), func_0800F238(), func_0800F324(), func_0809B56C(), func_0809B6E4();
extern void *func_0800C874();

/* Draw the rucksack slot icons and the icon for the currently held item. */
void func_0808C1A4(u8 *inventory, u32 slotCount) {
    u32 i;
    u16 heldIconId;
    struct { u32 record, food; u8 rucksackArticle, heldArticle; } scratch;
    for (i = 0; i < slotCount; i++) {
        u16 slotIconId;
        scratch.record = *(u32 *)func_0800FCBC(*(void **)(inventory + 256), i);
        if (!(u8)func_0800F04C(&scratch.record)) {
            slotIconId = 0;
            switch (func_0800F07C(&scratch.record)) {
            case 0:
                func_0800F084(&scratch.food, &scratch.record);
                slotIconId = func_0800DCC0(&scratch.food);
                break;
            case 1:
                slotIconId = func_0800DF64(InitIconByte(&scratch.rucksackArticle, func_0800F0C8(&scratch.record)));
                break;
            }
            if ((u8)func_0800F0FC(&scratch.record))
                slotIconId = 352;
            func_080CAB14(*(void **)(inventory + 120), i, (i32)D_083ED9FC, slotIconId, 1);
        }
    }
    if (!(u8)func_0800F170(*(void **)(inventory + 252))) {
        switch (func_0800F1E4(*(void **)(inventory + 252))) {
        case 0:
            func_0800F1EC(&scratch.record, *(void **)(inventory + 252));
            heldIconId = func_0800DCC0(&scratch.record);
            func_0800F274(&scratch.record, *(void **)(inventory + 252));
            if ((u8)func_0800F0FC(&scratch.record))
                heldIconId = 352;
            func_080CB300(*(void **)(inventory + 120), D_083ED9FC, heldIconId, 1);
            break;
        case 1:
            heldIconId = func_0800DF64(InitIconByte(&scratch.heldArticle, func_0800F238(*(void **)(inventory + 252))));
            func_0800F274(&scratch.record, *(void **)(inventory + 252));
            if ((u8)func_0800F0FC(&scratch.record))
                heldIconId = 352;
            func_080CB300(*(void **)(inventory + 120), D_083ED9FC, heldIconId, 1);
            break;
        case 2:
            if (func_0809B56C(*(u8 **)(inventory + 8) + 7280) == 0)
                func_080CB300(*(void **)(inventory + 120), (u8*)0x08311B84, 986, 1);
            else
                func_080CB300(*(void **)(inventory + 120), (u8*)0x08311B84, 884, 1);
            break;
        case 3: {
            void *chicken;
            i32 chickenIndex;
            chickenIndex = func_0800F324(*(void **)(inventory + 252));
            chicken = func_0800C874(*(u8 **)(inventory + 8) + 1040, chickenIndex);
            if (chicken) {
                if (func_0809B6E4(chicken) == 0)
                    func_080CB300(*(void **)(inventory + 120), (u8*)0x08311B84, 1853, 1);
                else
                    func_080CB300(*(void **)(inventory + 120), (u8*)0x08311B84, 1844, 1);
            }
            break;
        }
        case 4:
            func_080CB300(*(void **)(inventory + 120), D_083ED9FC, 53, 1);
            break;
        case 5:
            break;
        }
    }
}
