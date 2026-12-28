/* HMcn semantic names: generated ABI aliases */
#define ShippingLedger_SettleShippingAndQueueReport func_0801DA68
#include "prelude.h"

i32 sub_080146A0(void *);
i32 D_0800B100(void *);
void sub_08011420(void *);
i32 sub_0800BBB8(i32,u8 *);
i32 sub_0800C090(void *);
u8 sub_0800DF68(u8 *);
u8 sub_0800E06C(void *);
void sub_0801DB6C(void *);
void sub_080A6330(void *);
i32 sub_0801DB58(u8 *p);
static inline void destroyOwned(void *p){if(p)((void (*)(void *,i32))(*(void ***)((u8 *)p+0x24))[2])(p,3);}
void sub_0801DCBC(u8 *p);
void ShippingLedger_SettleShippingAndQueueReport(u8 *p){i32 args[2];u8 **state=(u8 **)(p+0x1038);i32 n=D_0800B100(*state+0x54);sub_08011420(*state);{void **cb=(*(void ***)p)+0x140/4;args[0]=0x3DB;args[1]=n;((void (*)(void *,void *,i32))*cb)(p,args,1);}}
u32 sub_0801DD98(void *arg);
