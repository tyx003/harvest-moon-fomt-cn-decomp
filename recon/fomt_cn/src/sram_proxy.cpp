// ============================================================
//  SRAM save proxy
//    our ROM : 0x080002E0 - 0x080004C2  (file 0x0002E0 - 0x0004C2)
//    Stan    : 0x080002E0 - 0x080004C2  (asm/sram_proxy_1.s)
//    delta   : 0  (this module is byte-identical in layout)
//
//  The lower-level accessors live at:
//    0x080006E4  SRAM_Read (ctx, dst, offset, size)
//    0x080006A4  SRAM_Write(ctx, offset, src, size)
// ============================================================
#include <stdint.h>
#include <string.h>

typedef uint8_t  u8;
typedef uint16_t u16;
typedef uint32_t u32;

struct SRAMHandle;                  // opaque; state owned by 0x080006xx

void SRAM_Read (SRAMHandle* h, void* dst, u32 offset, u32 size);        // 0x080006E4
void SRAM_Write(SRAMHandle* h, u32 offset, const void* src, u32 size);  // 0x080006A4

extern volatile u16 gSRAMStatus;    // 0x03000400  (u16 error/status flag)
extern const u8     gSaveMagic[0x20]; // 0x080E7A5C

static const u32 SRAM_HEADER_SIZE = 0x20;
static const u32 SRAM_FLAGS_OFS   = 0x20;
static const u32 SRAM_SLOT_OFS    = 0x24;
static const u32 SRAM_SLOT_SIZE   = 0x3FEC;

// ------------------------------------------------------------
// 0x080003DC
//   The automatic splitter missed this one (no prologue, no push):
//       ldr  r0, =0x3FEC
//       muls r0, r1, r0
//       adds r0, #0x28
//       bx   lr
//   -> slot base address of save slot `index`
// ------------------------------------------------------------
u32 SRAM_SlotBase(u32 index)
{
    return index * SRAM_SLOT_SIZE + 0x28;
}

// ------------------------------------------------------------
// 0x080002E0
//   read header + flags + slot, then validate:
//     header == gSaveMagic[0x20]
//     (flags & 3) == flags
//     slot <= 1
// ------------------------------------------------------------
bool SRAM_CheckSave(SRAMHandle* h)
{
    u8  header[SRAM_HEADER_SIZE];
    u32 flags = 0;
    u32 slot  = 0;

    SRAM_Read(h, header, 0, SRAM_HEADER_SIZE);
    if (gSRAMStatus) return false;

    SRAM_Read(h, &flags, SRAM_FLAGS_OFS, 4);
    if (gSRAMStatus) return false;

    SRAM_Read(h, &slot, SRAM_SLOT_OFS, 4);
    if (gSRAMStatus) return false;

    if (memcmp(header, gSaveMagic, SRAM_HEADER_SIZE) != 0) return false;
    if ((flags & 3) != flags) return false;
    if (slot > 1) return false;

    return true;
}

// ------------------------------------------------------------
// 0x08000358
//   write the magic header, then zero flags and slot
// ------------------------------------------------------------
void SRAM_InitSave(SRAMHandle* h)
{
    u32 zero = 0;

    SRAM_Write(h, 0, gSaveMagic, SRAM_HEADER_SIZE);
    if (gSRAMStatus) return;

    SRAM_Write(h, SRAM_FLAGS_OFS, &zero, 4);
    if (gSRAMStatus) return;

    SRAM_Write(h, SRAM_SLOT_OFS, &zero, 4);
}

// ------------------------------------------------------------
// 0x080003A0
// ------------------------------------------------------------
u32 SRAM_GetFlags(SRAMHandle* h)
{
    u32 v = 0;

    if (!SRAM_CheckSave(h)) return 0;

    SRAM_Read(h, &v, SRAM_FLAGS_OFS, 4);
    if (gSRAMStatus) return 0;

    return v;
}

// ------------------------------------------------------------
// 0x080003E8
// ------------------------------------------------------------
void SRAM_SetFlag(SRAMHandle* h, u32 bit)
{
    u32 v = 0;

    if (gSRAMStatus) return;

    SRAM_Read(h, &v, SRAM_FLAGS_OFS, 4);
    if (gSRAMStatus) return;

    v |= 1u << bit;
    SRAM_Write(h, SRAM_FLAGS_OFS, &v, 4);
}

// ------------------------------------------------------------
// 0x08000470
// ------------------------------------------------------------
void SRAM_SetSlot(SRAMHandle* h, u32 slot)
{
    SRAM_Write(h, SRAM_SLOT_OFS, &slot, 4);
}

// ------------------------------------------------------------
// 0x08000488
// ------------------------------------------------------------
u32 SRAM_GetSlot(SRAMHandle* h)
{
    u32 v = 0;

    if (!SRAM_CheckSave(h)) return 0;

    SRAM_Read(h, &v, SRAM_SLOT_OFS, 4);
    if (gSRAMStatus) return 0;

    return v;
}

// ---- flat symbols expected by the rest of the ROM ----
extern "C" {
bool func_080002E0(SRAMHandle* h) { return SRAM_CheckSave(h); }
void func_08000358(SRAMHandle* h) { SRAM_InitSave(h); }
u32  func_080003A0(SRAMHandle* h) { return SRAM_GetFlags(h); }
void func_080003E8(SRAMHandle* h, u32 bit) { SRAM_SetFlag(h, bit); }
void func_08000470(SRAMHandle* h, u32 slot) { SRAM_SetSlot(h, slot); }
u32  func_08000488(SRAMHandle* h) { return SRAM_GetSlot(h); }
u32  func_080003DC(u32 index) { return SRAM_SlotBase(index); }
}
