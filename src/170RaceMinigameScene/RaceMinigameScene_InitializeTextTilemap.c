/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#include "prelude.h"
#include "gbaio.h"
void func_0804E5C8(u32 size, void *dest, u32 color);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u32 D_080FA860[];
void DmaTransfer_FillMemoryDma3(i32, i32, i32);
void DmaTransfer_CopyMemoryDma3(i32, i32, i32);
void func_0804E780(u32, void *, u32, void *, u8 *, i32, i32);
inline static void copyTiles(void *src, void *dst, i32 n)
{
  DmaTransfer_CopyMemoryDma3((i32) src, (i32) dst, n);
}

void func_0805A17C(void)
{
  u8 buffer[0x804];
  u16 sz1[2];
  u16 sz2[2];
  volatile u32 *p;
  int new_var;
  u32 i;
  u32 j;
  u32 entry;
  u8 *dst;
  u16 *sz2ptr;
  u16 *sz1ptr;
  u8 *bufptr;
  u32 width;
  u32 height;
  DmaTransfer_FillMemoryDma3(0, (MEM_VRAM + 0x8000), 0x2C00);
  DmaTransfer_FillMemoryDma3(0, (MEM_VRAM + 0xF800), 0x800);
  i = 0;
  p = D_080FA860;
  for (; i <= 0x15; i++)
  {
    for (j = 0; j <= 0x1F; j++)
    {
      *((u16 *) (((MEM_VRAM + 0xF800) + (i * 0x40)) + (j * 2))) = (0x2000 + (i * 0x20)) + j;
    }

  }

  if ((*p) != 0)
  {
    sz1ptr = sz1;
    width = 0x20;
    height = 2;
    bufptr = buffer + 4;
 do { dst = (u8 *) (MEM_VRAM + 0x8000); sz2ptr = sz2; do { sz1ptr[0] = width; sz1ptr[1] = height; func_0804E5C8(*((u32 *) sz1ptr), bufptr, 0); entry = *(p++); new_var = 0; sz2ptr[new_var] = width; sz2ptr[1] = height; func_0804E780(*((u32 *) sz2ptr), bufptr, new_var, (void *)new_var, (u8 *) entry, 0, 1); copyTiles(bufptr, dst, 0x800); dst += 0x800; } while ((*p) != 0); } while (0);
  }
}
