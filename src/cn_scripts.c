#include "prelude.h"

// Slot zero is null. Event labels are zero-based; script IDs start at 1.
#define EVENT(n) extern const u8 evt_##n[];
#include "data/cn/events.inc"
#undef EVENT

const void *const gScriptTable[1329] SECTION(".cn_scripts") = {
    0,
#define EVENT(n) evt_##n,
#include "data/cn/events.inc"
#undef EVENT
};
