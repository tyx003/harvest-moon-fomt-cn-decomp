/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline u8 *step(u8*p,u32 n){return p+n;}
extern void DmaTransfer_FillMemoryDma3(i32,i32,i32);
extern void DmaTransfer_CopyMemoryDma3(i32,i32,i32);
void func_0804E5C8(u32,void*,u32);
void func_0807753C(void *arg0) {
u32 size; u16 *ps; u16 width,height; i32 i; u8 *dest,*tiles;
DmaTransfer_FillMemoryDma3(0,(MEM_VRAM + 0xC00),0xE00);
ps=(u16*)&size;width=28;height=2;tiles=(u8*)arg0+20;dest=(u8*)(MEM_VRAM + 0x1A00);
for(i=8;i>=0;i--){ps[0]=width;ps[1]=height;func_0804E5C8(size,tiles,0);DmaTransfer_CopyMemoryDma3((i32)tiles,(i32)dest,0x700);dest=step(dest,0x700);}
}
