#include "prelude.h"
/* ABI: func_0800DF64 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800DF64();
/* ABI: func_0800F084 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800F084();
/* ABI: func_0800F1EC full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 func_0800F1EC();
/* ABI: func_0800F274 full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 func_0800F274();
void func_080CC668(void *, i32, u16, u32);
void func_080CBF38(void *, i32, i32, u16, u32);
#undef EC
i32 func_0800F170();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline int icon(u8 *article, int value) {
    *article = value;
    return func_0800DF64(article);
}
extern u8 D_083ED9FC[], D_0858BA84[];
extern void *func_0800FCBC();
extern int func_0800F04C(), func_0800F07C(), func_0800F0C8(), func_0800F0FC(), func_0800DCC0(), func_0800DF64(), func_0800F1E4(), func_0800F238(), func_0800F324(), func_0809B56C(), func_0809B6E4();
extern void *func_0800C874();

/* Draw the rucksack slot icons and the icon for the currently held item. */
void func_08092220(u8 *inventory, u32 slotCount) {
    u32 i;
    u16 iconId;
    struct { u32 record, food; u8 rucksackArticle, heldArticle; } scratch;

    for (i = 0; i < slotCount; i++) {
        u16 slotIconId;
        scratch.record = *(u32 *)func_0800FCBC(*(void **)(inventory + 260), i);
        if (!(u8)func_0800F04C(&scratch.record)) {
            slotIconId = 0;
            switch (func_0800F07C(&scratch.record)) {
            case 0:
                func_0800F084(&scratch.food, &scratch.record);
                slotIconId = func_0800DCC0(&scratch.food);
                break;
            case 1:
                slotIconId = icon(&scratch.rucksackArticle, func_0800F0C8(&scratch.record));
                break;
            }
            if ((u8)func_0800F0FC(&scratch.record))
                slotIconId = 352;
            func_080CBF38(*(void **)(inventory + 124), i, (i32)D_083ED9FC, slotIconId, 1);
        }
    }
    if (!(u8)func_0800F170(*(void **)(inventory + 256))) {
        switch (func_0800F1E4(*(void **)(inventory + 256))) {
        case 0:
            func_0800F1EC(&scratch.record, *(void **)(inventory + 256));
            iconId = func_0800DCC0(&scratch.record);
            func_0800F274(&scratch.record, *(void **)(inventory + 256));
            if ((u8)func_0800F0FC(&scratch.record))
                iconId = 352;
            func_080CC668(*(void **)(inventory + 124), (i32)D_083ED9FC, iconId, 1);
            break;
        case 1:
            iconId = icon(&scratch.heldArticle, func_0800F238(*(void **)(inventory + 256)));
            func_0800F274(&scratch.record, *(void **)(inventory + 256));
            if ((u8)func_0800F0FC(&scratch.record))
                iconId = 352;
            func_080CC668(*(void **)(inventory + 124), (i32)D_083ED9FC, iconId, 1);
            break;
        case 2:
            if (func_0809B56C(*(u8 **)(inventory + 8) + 7280) == 0)
                func_080CC668(*(void **)(inventory + 124), (i32)(u8*)0x08311B84, 986, 1);
            else
                func_080CC668(*(void **)(inventory + 124), (i32)(u8*)0x08311B84, 884, 1);
            break;
        case 3: {
            void *chicken;
            int chickenIndex;
            chickenIndex = func_0800F324(*(void **)(inventory + 256));
            chicken = func_0800C874(*(u8 **)(inventory + 8) + 1040, chickenIndex);
            if (chicken) {
                if (func_0809B6E4(chicken) == 0)
                    func_080CC668(*(void **)(inventory + 124), (i32)(u8*)0x08311B84, 1853, 1);
                else
                    func_080CC668(*(void **)(inventory + 124), (i32)(u8*)0x08311B84, 1844, 1);
            }
            break;
        }
        case 4:
            func_080CC668(*(void **)(inventory + 124), (i32)D_083ED9FC, 53, 1);
            break;
        case 5:
            break;
        }
    }
}
