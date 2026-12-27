#include "prelude.h"

/* Water one tile of the farm field (43x25 tile grid at *(field+0x1038)+0x9DC).
 * mapX/mapY (tileX*2+0x22, tileY*2+0x16) place the tile in BG-map space.
 * First the four on-field actor records are scanned (+0x1081 flags byte
 * {kind:2, state:2}, stride 12: u16 x/y at +0x1084, entity pointer at +8):
 * watering an actor of kind 1 that is not yet splashed (state != 2) plays
 * song 0xC0, marks it splashed, restarts its splash animation 0x873 on the
 * entity, resets its reaction flags and returns 0 without wetting the tile.
 * Otherwise the tile's crop cell is advanced by the water amount
 * (D_0800A240 returns the outcome), its 12-byte tile graphic record is
 * chosen against the cells above and below (D_0800AF3C), and the field
 * renderer D_080AA108 redraws soil and plant. Returns the crop outcome
 * (0 unusable tile, 1 nothing planted, 2 watered/still growing, 3..8 a
 * crop-specific event the caller turns into a particle effect). */
static inline void InitializeEntryFlags(u8 *p, u32 kind)
{
    u32 zero = 0;
    *p = kind;
    p += 2;
    *p = zero;
    ++p;
    *p = kind;
}
u32 D_0800A240(void *, i32);                 /* extern */
i32 D_0800AF3C(i32 *, i32 *, i32 *);          /* extern */
void D_0800EED8(void *);                      /* extern */
void Script_PlaySong(void *, i32, i32);         /* extern: 0x08012478 */
void D_0805E5A4(void *, i32);         /* extern: 0x0805E874 */
void D_080AA108(i32, i32, i32, i32, i32);     /* extern */
i32 _call_via_r1(void *, i32);                  /* extern */

typedef struct {u8 kind:2,state:2,rest:4;} ActorFlags;

#define FarmFieldActions_WaterFarmFieldTile func_0801C480
i32 FarmFieldActions_WaterFarmFieldTile(void *field, i32 tileX, i32 tileY, i32 waterAmount) {
    i32 amount;
    i32 result;
    i32 mapX;
    i32 mapY;
    i32 tileArg;
    i32 mapY2;
    i32 *stateSlot;
    i32 gridBase;
    u32 *farmCells, *cell;
    i32 index;
    i32 tileAddr;
    i32 rowBelow;
    i32 rowAbove;
    i32 gridBase2;
    i32 renderer;
    i32 belowValid;
    i32 aboveValid;
    i32 cellBelow;
    i32 cellAbove;
    i32 found;
    u8 *flags;
    u8 *entry;
    u32 i;
    u32 kind;
    u8 f;
    i32 zero;

    amount=waterAmount;result=0;found=0;
    if(_call_via_r1(field,*(i32*)((u8*)*(void**)field+0x14))==2){ /* vtable slot +0x14: farm mode gate */
    mapX=tileX*2+0x22;mapY2=tileY*2+0x16;
    {
                    i=0;
                    flags=(u8*)field+0x1081;
                    entry=(u8*)field+0x1084;
                    for(;i<4;flags+=12,entry+=12,i++) { /* four on-field actor records, stride 12 */
                        f=*flags;kind=(u32)(f<<30)>>30;
                        if(kind==1 && mapX==*(u16*)entry && mapY2==*(u16*)(entry+2)) {
                            if(((u32)(f<<28)>>30)!=2) { /* not already splashed */
                                Script_PlaySong(*(void**)((u8*)field+0x1054),0,0xC0);
                                ((ActorFlags*)flags)->state=2;
                                entry=*(u8**)(entry+4);
                                D_0805E5A4(entry+0x28,0x873);
                                InitializeEntryFlags(entry+0x3C,kind);
                                D_0800EED8((void*)(zero=*(i32*)((u8*)field+0x1038)+0x1BD8));
                            }
                            return result;
                        }
                    }
                    if(found) return result;
                    stateSlot=(i32*)((u8*)field+0x1038);
                    farmCells=(u32*)(*stateSlot+0x9DC);
                    index=tileY*43+tileX;
                    cell=farmCells+index;
                    tileAddr=(i32)cell;
                    tileArg = tileAddr;
                    result = D_0800A240((void*)tileAddr, amount); /* advance the crop */
                    renderer = *(i32*)((u8*)field+4);
                    farmCells=(u32*)(*stateSlot+0x9DC);
                    gridBase2=(i32)farmCells;
                    cell=farmCells+index;
                    rowBelow = tileY + 1;
                    belowValid = 0;
                    if ((tileX >= 0) && (rowBelow >= 0) && (tileX <= 0x2A) && (rowBelow <= 0x18)) { /* in the 43x25 grid */
                        belowValid = 1;
                    }
                    if (belowValid != 0) {
                        cellBelow = gridBase2 + (((0x2B * rowBelow) + tileX) * 4);
                    } else {
                        cellBelow = 0;
                    }
                    rowAbove = tileY - 1;
                    aboveValid = 0;
                    if ((tileX >= 0) && (rowAbove >= 0) && (tileX <= 0x2A) && (rowAbove <= 0x18)) {
                        aboveValid = 1;
                    }
                    if (aboveValid != 0) {
                        cellAbove = gridBase2 + (((0x2B * rowAbove) + tileX) * 4);
                    } else {
                        cellAbove = 0;
                    }
                    D_080AA108(renderer, mapX, mapY2, tileArg, D_0800AF3C((i32*)cell, (i32*)cellBelow, (i32*)cellAbove));
    }
    }
    return result;
}
