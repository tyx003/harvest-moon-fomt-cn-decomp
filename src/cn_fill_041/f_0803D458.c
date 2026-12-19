#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u16 kind; u16 pad2; void **v; } EntryPosRec;
typedef struct { i32 key; i32 pad; EntryPosRec **tbl; } PosSrc0803D69C;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Refills the farm's 32 position records (arg0 = farm+0x1CD4, its position
 * set) from the weather/festival-keyed ROM tables, passing the farm itself
 * as each table's lookup key (each table's key fn distils farm date/weather
 * into an entry index, cf. func_0803D8D8). If the set header flags an inline
 * payload (byte +3 bit 1), a 33rd record is loaded from table 080F2A0C into
 * the payload at set+4. */
extern PosSrc0803D69C D_080F2068[], D_080F12DC[], D_080F181C[], D_080F7ED4[],
    D_080F7A18[], D_080F7058[], D_080F6AF0[], D_080F5BCC[], D_080F5F20[],
    D_080F421C[], D_080F4D9C[], D_080F45D0[], D_080F5228[], D_080F63A8[],
    D_080F2C14[], D_080F5A58[], D_080F2C64[], D_080F3834[], D_080F2E40[],
    D_080F286C[], D_080F55F0[], D_080F6644[], D_080F2354[], D_080F3B4C[],
    D_080F3C38[], D_080F6854[], D_080F739C[], D_080F261C[], D_080F51D8[],
    D_080F636C[], D_080F41D0[], D_080F221C[];
void func_0803D2FC(void *dst, PosSrc0803D69C *table, u8 *farm);
void *func_080A043C(u8 *set);

void func_0803D458(u8 *set, u8 *farm) {
    void *payload;

    func_0803D2FC(set + 0x70,  D_080F2068, farm);
    func_0803D2FC(set + 0x84,  D_080F12DC, farm);
    func_0803D2FC(set + 0x98,  D_080F181C, farm);
    func_0803D2FC(set + 0xB0,  D_080F7ED4, farm);
    func_0803D2FC(set + 0xC4,  D_080F7A18, farm);
    func_0803D2FC(set + 0xD8,  D_080F7058, farm);
    func_0803D2FC(set + 0xF0,  D_080F6AF0, farm);
    func_0803D2FC(set + 0x104, D_080F5BCC, farm);
    func_0803D2FC(set + 0x118, D_080F5F20, farm);
    func_0803D2FC(set + 0x12C, D_080F421C, farm);
    func_0803D2FC(set + 0x140, D_080F4D9C, farm);
    func_0803D2FC(set + 0x154, D_080F45D0, farm);
    func_0803D2FC(set + 0x16C, D_080F5228, farm);
    func_0803D2FC(set + 0x180, D_080F63A8, farm);
    func_0803D2FC(set + 0x194, D_080F2C14, farm);
    func_0803D2FC(set + 0x1A8, D_080F5A58, farm);
    func_0803D2FC(set + 0x1BC, D_080F2C64, farm);
    func_0803D2FC(set + 0x1D0, D_080F3834, farm);
    func_0803D2FC(set + 0x1E4, D_080F2E40, farm);
    func_0803D2FC(set + 0x1FC, D_080F286C, farm);
    func_0803D2FC(set + 0x210, D_080F55F0, farm);
    func_0803D2FC(set + 0x228, D_080F6644, farm);
    func_0803D2FC(set + 0x23C, D_080F2354, farm);
    func_0803D2FC(set + 0x250, D_080F3B4C, farm);
    func_0803D2FC(set + 0x264, D_080F3C38, farm);
    func_0803D2FC(set + 0x27C, D_080F6854, farm);
    func_0803D2FC(set + 0x290, D_080F739C, farm);
    func_0803D2FC(set + 0x2A8, D_080F261C, farm);
    func_0803D2FC(set + 0x2BC, D_080F51D8, farm);
    func_0803D2FC(set + 0x310, D_080F636C, farm);
    func_0803D2FC(set + 0x328, D_080F41D0, farm);
    payload = func_080A043C(set);
    if (payload != 0) {
        func_0803D2FC(payload, D_080F221C, farm);
    }
}
