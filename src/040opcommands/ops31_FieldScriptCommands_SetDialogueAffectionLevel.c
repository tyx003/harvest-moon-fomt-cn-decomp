/* HMcn semantic names: generated ABI aliases */
#define FieldScriptCommands_ops31_SetDialogueAffectionLevel func_08012670
#include "prelude.h"

i32 D_080A02B0(void *, i32);
u32 D_0809DED0(void);
void D_08050C0C(i32, i32);

void FieldScriptCommands_ops31_SetDialogueAffectionLevel(void *arg0, i32 arg1) {
    u8 *base = *(u8 **)((u8 *)arg0 + 4);
    u8 *obj;
    u32 v;
    i32 lv;

    if (*(i32 *)(base + 0xAC) != 0) {
        obj = *(u8 **)(base + 0x8C);
        if (((i32)(*(u8 *)(obj + 0x2210) << 29) < 0)
            && (arg1 != 0x1F)
            && (D_080A02B0(obj + 0x1CD4, arg1) != 0)) {
            v = D_0809DED0();
            if (v > 0xEA5F) {
                lv = 6;
            } else if (v > 0xC34F) {
                lv = 5;
            } else if (v > 0x9C3F) {
                lv = 4;
            } else if (v > 0x752F) {
                lv = 3;
            } else if (v > 0x4E1F) {
                lv = 2;
            } else if (v > 0x270F) {
                lv = 1;
            } else {
                lv = 0;
            }
            D_08050C0C(*(i32 *)(base + 0xAC), lv);
        }
    }
}
