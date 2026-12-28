/* HMcn semantic names: generated ABI aliases */
#define FieldScriptCommands_ops2F_SetDialogueIndicator func_08012630
#include "prelude.h"

void D_08050BDC(void *, i32);
void FieldScriptCommands_ops2F_SetDialogueIndicator(u8 *p, i32 value) { u8 *q; void *a; q=*(u8 **)(p+4); a=*(void **)(q+0xAC); if(a && (i32)((u32)(*(u8 **)(q+0x8C))[0x2210]<<29)<0) D_08050BDC(a,value); }
