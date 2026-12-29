/* HMcn semantic names: generated ABI aliases */
#define SceneContext_InputGetRepeatKeys func_080088DC
#define SoundManager_PlaySongById func_08008B74
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#include "prelude.h"
#undef EC

typedef struct
{
  i32 unitPrice;   /* total shown = quantity * unitPrice */
  u32 maxValue;    /* quantity range 1..maxValue */
  u8 unk8;
  u8 pad[3];
  i32 mapRow;      /* tilemap row of this row's number display */
  i32 mapCol;      /* tilemap column */
  u32 quantity;    /* current selected quantity */
  void *owner;     /* owning scene: +0x18 music, +0x1C text window */
} ShopQuantityRow;
i32 SceneContext_InputGetRepeatKeys(void *p);
void DmaTransfer_FillMemoryDma3(i32 color, i32 dest, i32 len);
i32 func_0804EBDC(i32 number, i32 tiles, u16 base, u16 pal, i32 stride);
i32 func_0804EB50(i32 number, i32 tiles, u16 base, u16 pal, i32 stride);
void func_08075824(void *obj, i32 start, i32 end);
void SoundManager_PlaySongById(void *p, u16 id);

/* func_080CA19C: dpad-driven quantity stepper for a shop purchase row.
 * Up/Down step quantity by 1 (wrapping 1..maxValue); Right/Left jump by 10
 * (clamped). On a change it redraws the row inside the scene's text window
 * (owner+0x1C; window+0x18 = tilemap base): clears the old digits by
 * filling tilemap entries with 0x03FF (blank tile 0x3FF), writes the
 * quantity as 1x1 digit tiles (base 0x24) and the total price
 * quantity*unitPrice as 1x2 digit tiles (base 0xA0), queues the window
 * rectangle for VRAM transfer (window+0xC = scroll) and plays cursor sound
 * 0xCB. */
void func_080CA19C(ShopQuantityRow *this)
{
  i32 changed = 0;
  i32 old = this->quantity;
  u32 blankPair; /* 0x03FF03FF: two blank-tile tilemap entries */
  void *window;
  i16 w;
  if (((short) SceneContext_InputGetRepeatKeys(this->owner)) & 0x40) /* Up */
  {
    this->quantity = this->quantity + 1;
    if (this->quantity > this->maxValue)
    {
      this->quantity = 1;
    }
  }
  else
    if (((short) SceneContext_InputGetRepeatKeys(this->owner)) & 0x80) /* Down */
  {
    this->quantity = this->quantity - 1;
    if (this->quantity == 0)
    {
      this->quantity = this->maxValue;
    }
  }
  else
    if (((short) SceneContext_InputGetRepeatKeys(this->owner)) & 0x10) /* Right */
  {
    if (this->quantity == this->maxValue)
    {
      this->quantity = 1;
    }
    else
    {
      this->quantity = this->quantity + 10;
      if (this->quantity >= this->maxValue)
      {
        this->quantity = this->maxValue;
      }
    }
  }
  else
  {
    w = SceneContext_InputGetRepeatKeys(this->owner) & 0x20; /* Left */
    if (w)
    {
      if (this->quantity == 1)
      {
        this->quantity = this->maxValue;
      }
      else
        if (this->quantity <= 11)
      {
        this->quantity = 1;
      }
      else
      {
        this->quantity = this->quantity - 10;
      }
    }
  }
  if (old != this->quantity)
  {
    if (1)
    {
    }
    changed = 1;
  }
  if (changed)
  {
    blankPair = 0x03FF03FF;
    {
      void *p = *((void **) (((u8 *) this->owner) + 0x1C));
      i32 row = this->mapRow + 1;
      i32 base = *((i32 *) (((u8 *) p) + 0x18));
      DmaTransfer_FillMemoryDma3(blankPair, (base + (row << 6)) + ((this->mapCol + 1) << 1), 4);
    }
    if (this->owner && this->owner)
    {
    }
    {
      void *p = *((void **) (((u8 *) this->owner) + 0x1C));
      i32 row = this->mapRow;
      i32 base = *((i32 *) (((u8 *) p) + 0x18));
      DmaTransfer_FillMemoryDma3(blankPair, (base + (row << 6)) + 0x18, 0x1C);
    }
    {
      void *p = *((void **) (((u8 *) this->owner) + 0x1C));
      i32 row = this->mapRow + 1;
      i32 base = *((i32 *) (((u8 *) p) + 0x18));
      DmaTransfer_FillMemoryDma3(blankPair, (base + (row << 6)) + 0x18, 0x1C);
    }
    {
      void *p = *((void **) (((u8 *) this->owner) + 0x1C));
      i32 row = this->mapRow + 1;
      i32 base = *((i32 *) (((u8 *) p) + 0x18));
      i32 tiles = (base + (row << 6)) + ((this->mapCol + 2) << 1);
      func_0804EBDC(this->quantity, tiles, 0x24, 0, 0x20);
    }
    {
      void *p = *((void **) (((u8 *) this->owner) + 0x1C));
      i32 row = this->mapRow;
      i32 base = *((i32 *) (((u8 *) p) + 0x18));
      i32 tiles = (base + (row << 6)) + 0x32;
      i32 number = this->quantity * this->unitPrice;
      func_0804EB50(number, tiles, 0xA0, 0, 0x20);
    }
    window = *((void **) (((u8 *) this->owner) + 0x1C));
    w = *((i16 *) (((u8 *) window) + 0xC));
    func_08075824(window, w / 8, (w + 0x100) / 8);
    SoundManager_PlaySongById((void *) (((u8 *) this->owner) + 0x18), 0xCB);
  }
}
