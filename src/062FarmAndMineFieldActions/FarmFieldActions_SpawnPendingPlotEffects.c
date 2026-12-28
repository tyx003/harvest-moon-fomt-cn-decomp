/* HMcn semantic names: generated ABI aliases */
#define FarmFieldActions_SpawnPendingPlotEffects func_0801C174
#include "prelude.h"

typedef struct {u8 state:2;u8 effectFlags:2;u8 rest:4;} Flg;
typedef struct __attribute__((packed)) {u8 x;u8 empty[0];} OneB;
void *__builtin_new(i32);
void *_call_via_r1(void*,void*);
void *sub_080A4A30(void*,i32,i32,i32,i32,i32,OneB);
void _call_via_r2(void*,i32,void*);
void func_08032118(void*,i32,u8);
void FarmFieldActions_SpawnPendingPlotEffects(void *arg0){
Flg *flg;void **slotp;u32 i;i32 flag;void *tmp;void **sp;void *fresh;
flag=0;i=0;slotp=(void**)((u8*)arg0+0x1088);flg=(Flg*)((u8*)arg0+0x1081);
do {switch((u32)(*(u8*)flg)<<30>>30){case 2:
flg->state=1;flg->effectFlags=0;
tmp=__builtin_new(0x40);
fresh=sub_080A4A30(tmp,(i32)_call_via_r1(arg0,*(void**)(*(void**)arg0+0x68)),0x86F,(i32)arg0,3,0x1A,(OneB){0});
sp=slotp;tmp=fresh;if(tmp!=*sp&&*sp!=NULL){_call_via_r2(*sp,3,*(void**)((u8*)*(void**)((u8*)*sp+0x24)+8));}*sp=tmp;flag=1;break;}
slotp+=3;flg=(Flg*)((u8*)flg+12);i++;}while(i<=3);
if(flag)func_08032118(*(void**)((u8*)arg0+8),2,0);
}
