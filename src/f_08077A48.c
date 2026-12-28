/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define GameState_GetFlagBit0 func_08010E28
#define GameState_GetFlagBit1 func_08010E30
#define GameState_GetFlagBit2 func_08010E38
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Load the map screen's graphics for the current season. func_0800E304 on the
 * scene state (p+8) returns the season 0..3; season 3 (winter) swaps in the
 * snow variants of everything. Loads: Huffman-compressed 8x8 tile graphics
 * to VRAM 0x06000000, a 48-colour palette (192 bytes) to 0x05000020, and two
 * 30x13-tile maps into BG screen banks 30 and 29 (func_080779BC). On top it
 * copies small seasonal decoration rectangles over the maps
 * (func_080779EC scene, bank, x, y, w, h, tiles): spring and autumn
 * put a 5x3 patch at (10,10) on bank 30, summer a 3x2 patch at (24,7) on
 * bank 29; three more 29-bank patches are drawn only while the
 * func_08010E28/E64/E6C state flags (bit getters on the scene state) are
 * set, each with its own winter variant. */
static inline u8 isThree(i32 v){u8 r=0;if(v==3)r=1;return r;}
extern u8 D_087558A4[],D_08758288[],D_08757B3C[],D_0875A3B4[],D_084DB1DC[],D_084DDBC0[],D_084DB4E8[],D_084DDECC[],D_08757C34[],D_08757C08[],D_08757C28[],D_0875A474[],D_08757BFC[],D_0875A494[],D_08757C68[],D_0875A480[],D_08757C54[];
i32 GameDate_GetEffectiveSeason(void*);i32 GameState_GetFlagBit0(void*);i32 GameState_GetFlagBit1(void*);i32 GameState_GetFlagBit2(void*);
void func_080D07E4(void*,void*);void DmaTransfer_CopyMemoryDma3(void*,void*,i32);
void func_080779BC(void*,i32,void*);void func_080779EC(void*,i32,i32,i32,i32,i32,i32);
void func_08077A48(u8 *scene){
i32 season,winter;void *tiles,*palette,*tilemapBank30,*tilemapBank29;
season=GameDate_GetEffectiveSeason(*(u8**)(scene+8)+16);
winter=isThree(season);
tiles=(u8*)0x084DB7F4;if(winter)tiles=(u8*)0x084DE1D8;func_080D07E4(tiles,(void*)MEM_VRAM);
palette=(u8*)0x084DDA8C;if(winter)palette=(u8*)0x084E0304;DmaTransfer_CopyMemoryDma3(palette,(void*)(MEM_PALETTE + 0x20),192);
tilemapBank30=D_084DB1DC;if(winter)tilemapBank30=D_084DDBC0;func_080779BC(scene,30,tilemapBank30);
tilemapBank29=D_084DB4E8;if(winter)tilemapBank29=D_084DDECC;func_080779BC(scene,29,tilemapBank29);
if(season==0)func_080779EC(scene,30,10,10,5,3,(i32)(u8*)0x084DDB84); /* spring patch */
else if(season==2)func_080779EC(scene,30,10,10,5,3,(i32)(u8*)0x084DDB58); /* autumn patch */
if(season==1)func_080779EC(scene,29,24,7,3,2,(i32)(u8*)0x084DDB78); /* summer patch */
if((u8)GameState_GetFlagBit0(*(void**)(scene+8)))func_080779EC(scene,29,0,5,3,2,winter?(i32)(u8*)0x084E03C4:(i32)(u8*)0x084DDB4C);
if((u8)GameState_GetFlagBit1(*(void**)(scene+8)))func_080779EC(scene,29,14,5,2,2,winter?(i32)(u8*)0x084E03E4:(i32)(u8*)0x084DDBB8);
if((u8)GameState_GetFlagBit2(*(void**)(scene+8)))func_080779EC(scene,29,27,6,3,3,winter?(i32)(u8*)0x084E03D0:(i32)(u8*)0x084DDBA4);
}
