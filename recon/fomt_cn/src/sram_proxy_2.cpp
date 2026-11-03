// ============================================================
//  SRAM low-level proxy
//    our ROM : 0x0800063C - 0x080007E6  (file 0x00063C - 0x0007E6)
//    Stan    : 0x0800063C - 0x08000640 / 0x080006A4 / 0x080006E4 /
//              0x08000728 are labeled in asm/sram_proxy_2.s, but
//              0x08000664 and 0x08000714 are still .byte blobs there.
//    delta   : 0
//
//  SRAM is mapped at 0x0E000000 (32 KiB).
//  Low-level copy helpers:
//    0x080D379C  copy from SRAM   (dst, src, size)
//    0x080D38D4  copy to   SRAM   (dst, src, size), retries, 0 = ok
// ============================================================
#include <stdint.h>
#include <string.h>

typedef uint8_t  u8;
typedef uint16_t u16;
typedef uint32_t u32;

struct SRAMHandle {
    u8  unk00[4];
    u8  mode;               // +0x04: low 2 bits pick handler slot
};

extern "C" {
void SRAM_CopyFrom(void* dst, const void* src, u32 size);   // 0x080D379C
u32  SRAM_CopyTo  (void* dst, const void* src, u32 size);   // 0x080D38D4
u32  SetSystemHandler(u32 id, u32 fn);                      // 0x080D100C
}

extern volatile u16 gSRAMStatus;    // 0x03000400
extern volatile u8  gSRAMReady;     // 0x03000402

static const u32 SRAM_BASE = 0x0E000000;
static const u32 SRAM_SIZE = 0x8000;

bool SRAM_Write(SRAMHandle* h, u32 offset, const void* src, u32 size);
void SRAM_SetStatus(SRAMHandle* h, u16 bits);

// ------------------------------------------------------------
// 0x0800063C
// ------------------------------------------------------------
void SRAM_Nop(void)
{
}

// ------------------------------------------------------------
// 0x08000640
//   first call clears the status flag
// ------------------------------------------------------------
SRAMHandle* SRAM_Init(SRAMHandle* h)
{
    if (!gSRAMReady) {
        gSRAMReady  = 1;
        gSRAMStatus = 0;
    }
    return h;
}

// ------------------------------------------------------------
// 0x08000664
//   fill the whole 32 KiB with 0xFF, 8 bytes at a time
// ------------------------------------------------------------
bool SRAM_Erase(SRAMHandle* h)
{
    u8 ff[8];
    memset(ff, 0xFF, sizeof(ff));

    for (u32 offset = 0; offset < SRAM_SIZE; offset += 8)
        SRAM_Write(h, offset, ff, sizeof(ff));

    return true;
}

// ------------------------------------------------------------
// 0x080006A4
//   returns true on success; on failure gSRAMStatus |= 0x100
// ------------------------------------------------------------
bool SRAM_Write(SRAMHandle* h, u32 offset, const void* src, u32 size)
{
    gSRAMStatus = 0;

    if (size == 0)
        return false;

    if (SRAM_CopyTo((void*)(uintptr_t)(SRAM_BASE | offset), src, size) == 0)
        return true;

    SRAM_SetStatus(h, 0x100);
    return false;
}

// ------------------------------------------------------------
// 0x080006E4
// ------------------------------------------------------------
bool SRAM_Read(SRAMHandle* h, void* dst, u32 offset, u32 size)
{
    gSRAMStatus = 0;

    if (size == 0)
        return false;

    SRAM_CopyFrom(dst, (const void*)(uintptr_t)(SRAM_BASE | offset), size);
    return true;
}

// ------------------------------------------------------------
// 0x08000714
//   selects a handler slot from the handle's mode byte
// ------------------------------------------------------------
void SRAM_SetHandler(SRAMHandle* h, u32 fn)
{
    u32 id = (h->mode & 3) + 3;
    SetSystemHandler(id, fn);
}

// ------------------------------------------------------------
// 0x08000728
//   OR one known status bit into gSRAMStatus
// ------------------------------------------------------------
void SRAM_SetStatus(SRAMHandle* h, u16 bits)
{
    switch (bits) {
    case 0x001:
    case 0x002:
    case 0x004:
    case 0x008:
    case 0x010:
    case 0x020:
    case 0x040:
    case 0x080:
    case 0x100:
    case 0x200:
        gSRAMStatus |= bits;
        break;
    default:
        break;
    }
}

// ---- flat symbols expected by the rest of the ROM ----
extern "C" {
void func_0800063C(void) { SRAM_Nop(); }
SRAMHandle* func_08000640(SRAMHandle* h) { return SRAM_Init(h); }
bool func_08000664(SRAMHandle* h) { return SRAM_Erase(h); }
bool func_080006A4(SRAMHandle* h, u32 offset, const void* src, u32 size) { return SRAM_Write(h, offset, src, size); }
bool func_080006E4(SRAMHandle* h, void* dst, u32 offset, u32 size) { return SRAM_Read(h, dst, offset, size); }
void func_08000714(SRAMHandle* h, u32 fn) { SRAM_SetHandler(h, fn); }
void func_08000728(SRAMHandle* h, u16 bits) { SRAM_SetStatus(h, bits); }
}
