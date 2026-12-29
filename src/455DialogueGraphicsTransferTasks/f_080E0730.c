/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 TilePaletteManager_TilePool_ResolveHandle(i32 unused,u32 arg1);
void func_080D2F04(u32 *dst,void *src,u32 size);
typedef struct {u32 *dest;i32 unk4;i32 handle;u8 flagC;u8 pad[3];} E;
typedef struct {u8 pad0[8];E *rows[3];u8 pad1[5];u8 flag19;u8 flag1A;} O;
i32 func_080E0730(void *arg) {
O *object; i32 i,j; E **slot;
object=*(O**)((u8*)arg+12);
for(i=0;i<3;i++){for(j=0;j<7;j++){E *row;E *entry;
slot=(E**)(i*4+(u32)object);slot+=2;row=*slot;entry=(E*)((u8*)row+j*16);
if(entry->flagC){u32 *p=(u32*)((u8*)entry+4);u32 handle=p[1];
if((i32)((0-handle)|handle)<0){func_080D2F04(entry->dest+1,(u8*)(MEM_VRAM + 0x10000)+(TilePaletteManager_TilePool_ResolveHandle((i32)p,handle)<<5),0x40);}
entry->flagC=0;}}}
if(object->flag19)object->flag19=0;
if(object->flag1A)object->flag1A=0;
return 0;}
