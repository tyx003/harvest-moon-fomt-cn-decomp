// ============================================================
//  Interrupt / BIOS wrappers
//    our ROM : 0x080004C4 - 0x08000580  (file 0x0004C4 - 0x000580)
//    Stan    : 0x080004C4 / 0x080004F4 / 0x0800050C / 0x08000528 /
//              0x08000540 / 0x08000568
//    delta   : 0
//
//  IWRAM helper 0x03000A1C is ARM code (loaded by crt0 DMA,
//  image at ROM 0x0877F610).
// ============================================================
#include <stdint.h>

typedef uint8_t  u8;
typedef uint16_t u16;
typedef uint32_t u32;

extern "C" {
u32 SetHandler32(u32 id, u32 fn);        // 0x080D100C  gUnk_03000450[id] = fn
u16 SetHandler16(u32 id, u16 value);     // 0x080D101C  gUnk_03000430[id] = value
void IntrWait(u32 discard, u16 flags);   // 0x080D2F0C  svc #4
void IWRAM_IrqDispatch(u16 mask);        // 0x03000A1C  (IWRAM, ARM)
}

u16 Intr_SetMask(u16 mask);
u16 Intr_Ack(u16 mask);

static const u32 REG_IF     = 0x04000202;
static const u32 IRQ_VECTOR = 0x03007FFC;

// ------------------------------------------------------------
// 0x080004C4
// ------------------------------------------------------------
void Intr_Init(void)
{
    Intr_SetMask(0xFFFF);

    *(volatile u32*)IRQ_VECTOR = 0x03000958;

    for (u32 id = 0; id <= 0x0D; id++)
        SetHandler32(id, 0);
}

// ------------------------------------------------------------
// 0x080004F4
//   u16 argument, passed through to the IWRAM routine
// ------------------------------------------------------------
u16 Intr_Ack(u16 mask)
{
    IWRAM_IrqDispatch(mask);
    return mask;
}

// ------------------------------------------------------------
// 0x0800050C
//   write IF (write-1-to-clear), then dispatch
// ------------------------------------------------------------
u16 Intr_Acknowledge(u16 flags)
{
    *(volatile u16*)REG_IF = flags;
    return Intr_Ack(flags);
}

// ------------------------------------------------------------
// 0x08000528
//   same IWRAM routine, but the argument is masked before the call
// ------------------------------------------------------------
u16 Intr_SetMask(u16 mask)
{
    IWRAM_IrqDispatch((u16)mask);
    return (u16)mask;
}

// ------------------------------------------------------------
// 0x08000540
// ------------------------------------------------------------
u16 Intr_SetHandler16(u32 id, u16 value)
{
    return SetHandler16(id, (u16)value);
}

// ------------------------------------------------------------
// 0x08000554
// ------------------------------------------------------------
void Intr_WaitDiscard(u16 flags)
{
    IntrWait(0, (u16)flags);
}

// ------------------------------------------------------------
// 0x08000568
// ------------------------------------------------------------
void Intr_WaitKeep(u16 flags)
{
    IntrWait(1, (u16)flags);
}

// ---- flat symbols expected by the rest of the ROM ----
extern "C" {
void func_080004C4(void) { Intr_Init(); }
u16  func_080004F4(u16 mask) { return Intr_Ack(mask); }
u16  func_0800050C(u16 flags) { return Intr_Acknowledge(flags); }
u16  func_08000528(u16 mask) { return Intr_SetMask(mask); }
u16  func_08000540(u32 id, u16 value) { return Intr_SetHandler16(id, value); }
void sub_08000554(u16 flags) { Intr_WaitDiscard(flags); }
void func_08000568(u16 flags) { Intr_WaitKeep(flags); }
}
