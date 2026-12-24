/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#include "prelude.h"
#undef EC

extern void *func_080A40D0(i32);
extern void func_080D07E4(i32,i32);
extern void DmaTransfer_CopyMemoryDma3(void *,i32,i32);
extern u8 D_0845C4C4[],D_08420150[];
typedef struct {i32 a[7]; i32 slots[1];} ObjCF;
static inline i32 *getslots(ObjCF *p){return p->slots;}
void func_080CF3E0(ObjCF *p,i32 unused,i32 index){
i32 *slot; i32 v;
v=*(i32 *)((u8 *)func_080A40D0(p->a[1])+4);
index *= 4;
slot=(i32 *)((u8 *)getslots(p)+index);
func_080D07E4(v,*slot);
if(p->a[1]==62){
DmaTransfer_CopyMemoryDma3(D_0845C4C4,*slot+0x100,0x60);
DmaTransfer_CopyMemoryDma3(D_08420150,*slot+0x160,0x80);
}}
