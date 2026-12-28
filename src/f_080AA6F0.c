#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Map-entry hook: draws every forage item (wild plants, berries, branches...)
 * spawned on this map. Picks the forage-sprite tile base + palette bank for
 * the map's area (word map+4), then walks the spawn-flag bitmap kept in the
 * save block at *(map+0x94)+0x34C8: first the current season's slot range
 * from the byte pairs at 0x08106F98 (gForageSeasonRanges: spring 0-0x1A,
 * summer 0x1A-0x3A, fall 0x3A-0x5E, winter 0x5E-0x60), then the all-season
 * slots 0x60..0x73 (berry bushes). Each flagged slot becomes a placement
 * record from gForageItemTable and is drawn. The table pointer must stay a
 * raw literal - an extern declaration stubs the literal-pool load. */
extern i32 GameDate_GetEffectiveSeason(i32);
extern i32 func_080A190C(i32, i32, i32);
extern void func_080A16F4(void *, i32, i32);
extern void func_080AA400(i32, void *);
extern void func_080AA84C(i32, i32, i32);

void func_080AA6F0(i32 map)
{
    i32 season;
    i32 flags;
    u32 slot;
    u32 end;
    u8 *ranges;
    u8 item[16];

    season = GameDate_GetEffectiveSeason(*(i32 *)(map + 0x94) + 0x10);
    switch (*(u32 *)(map + 4)) {
    case 14:
        func_080AA84C(map + 0x9C, 0xF2 << 2, 9);
        break;
    case 15:
        func_080AA84C(map + 0x9C, 0xF9 << 2, 9);
        break;
    case 8:
        func_080AA84C(map + 0x9C, 0xB0 << 2, 9);
        break;
    case 4:
        func_080AA84C(map + 0x9C, 0x3E6, 12);
        break;
    case 10:
    case 12:
        func_080AA84C(map + 0x9C, 0xF8 << 2, 9);
        break;
    case 11:
    case 13:
        func_080AA84C(map + 0x9C, 0xAD << 2, 9);
        break;
    case 0:
        func_080AA84C(map + 0x9C, 0, 0);
        if (season == 2) break; /* fall items only */
        return;
    default:
        func_080AA84C(map + 0x9C, 0, 0);
        return;
    }
    flags = *(i32 *)(map + 0x94) + 0x34C8;
    ranges = (u8*)0x08106F98;
    {u32 off=season*2;u8 *lo=ranges+off;u8 *hi=ranges+1;off=(u32)(hi+off);end=*(u8*)off;slot=*lo;}
    for (; slot < end; slot++) {
        if ((u8)func_080A190C(flags, slot, season)) {
            func_080A16F4(item, flags, slot);
            func_080AA400(map, item);
        }
    }
    for (slot = 0x60; slot < 0x74; slot++) {
        if ((u8)func_080A190C(flags, slot, season)) {
            func_080A16F4(item, flags, slot);
            func_080AA400(map, item);
        }
    }
}
