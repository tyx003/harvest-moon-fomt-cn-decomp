/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#include "prelude.h"
#undef EC

typedef struct { i32 number; u32 a; u8 active; u8 pad[3]; i32 row,col,state; void *owner; } CAB;
void DmaTransfer_FillMemoryDma3(i32 fill, i32 addr, i32 size);
void func_0804EB50(i32 number, i16 *tiles, u32 base, i32 palette, i32 stride);
void func_08075824(void *obj, i32 a, i32 b);
void func_080CA304(CAB *obj) {
 u32 fill;
 fill=0x03FF03FF;
 {void *p=*(void **)((u8 *)obj->owner+0x1C); i32 row=obj->row+1; i32 base=*(i32 *)((u8 *)p+0x18);
 DmaTransfer_FillMemoryDma3(fill,base+(row<<6)+obj->col*2,0x10);}
 {void *p=*(void **)((u8 *)obj->owner+0x1C); i32 row=obj->row; i32 base=*(i32 *)((u8 *)p+0x18);
 DmaTransfer_FillMemoryDma3(fill,base+(row<<6)+0x18,0x1C);}
 {void *p=*(void **)((u8 *)obj->owner+0x1C); i32 row=obj->row+1; i32 base=*(i32 *)((u8 *)p+0x18);
 DmaTransfer_FillMemoryDma3(fill,base+(row<<6)+0x18,0x1C);}
 {void *p=*(void **)((u8 *)obj->owner+0x1C); i32 row=obj->row; i32 base=*(i32 *)((u8 *)p+0x18); i32 tiles=base+(row<<6)+0x32;
 func_0804EB50(obj->number,(i16 *)tiles,0xA0,0,0x20);}
 {void *p=*(void **)((u8 *)obj->owner+0x1C); i16 v=*(i16 *)((u8 *)p+0xC); func_08075824(p,v/8,(v+0x100)/8);}
 obj->active=0; obj->row=0; obj->state=1;
}
