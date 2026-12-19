#include "prelude.h"

/* Ship an item: record it in the shipping ledger (103 four-byte item records
 * at scene-state +0x54; sub_0800B220 adds, sub_0800B154 reads an item's
 * running total) and fire script events when a milestone is crossed. The
 * first time an item's total reaches 10^4 .. 10^9, events 828..833 run with
 * the item id as their argument (_call_via_r3 = event dispatcher; its third
 * argument comes from scene base +0x140). Event 834 runs once when every
 * ledger record is filled (complete shipping list, sub_0800B170), guarded by
 * the 2-bit reward flag at state +0x2192 so it only fires the first time. */
i32 sub_0800B138(void*,i32); u32 sub_0800B154(void*,i32); i32 sub_0800B170(void*); void sub_0800B220(void*,i32); i32 sub_0800E1A8(i32); i32 _call_via_r3(void*,void*,i32,i32);
static inline void Set(i32*q,i32 a,i32 b){q[0]=a;q[1]=b;}
void func_0801F6B8(u8 *scene,i32 item){u8*ledger; i32 itemId; u32 oldTotal,newTotal; i32 rewardFlags;
ledger=*(u8**)(scene+0x1038)+0x54;itemId=sub_0800E1A8(item);if((u8)sub_0800B138(ledger,itemId))oldTotal=sub_0800B154(ledger,itemId);else oldTotal=0;
sub_0800B220(ledger,item);newTotal=sub_0800B154(ledger,itemId);
if(oldTotal<newTotal){switch(newTotal){case 10000:{i32 t[2];i32*q; i32*f; f=(i32*)(*(u32*)scene+0x140);q=t;Set(q,828,itemId);_call_via_r3(scene,q,1,*f);break;}case 100000:{i32 t[2];i32*q; i32*f; f=(i32*)(*(u32*)scene+0x140);q=t;Set(q,829,itemId);_call_via_r3(scene,q,1,*f);break;}case 1000000:{i32 t[2];i32*q; i32*f; f=(i32*)(*(u32*)scene+0x140);q=t;Set(q,830,itemId);_call_via_r3(scene,q,1,*f);break;}case 10000000:{i32 t[2];i32*q; i32*f; f=(i32*)(*(u32*)scene+0x140);q=t;Set(q,831,itemId);_call_via_r3(scene,q,1,*f);break;}case 100000000:{i32 t[2];i32*q; i32*f; f=(i32*)(*(u32*)scene+0x140);q=t;Set(q,832,itemId);_call_via_r3(scene,q,1,*f);break;}case 1000000000:{i32 t[2];i32*q; i32*f; f=(i32*)(*(u32*)scene+0x140);q=t;Set(q,833,itemId);_call_via_r3(scene,q,1,*f);break;}}}rewardFlags=(*(u8**)(scene+0x1038))[0x2192]&3;if(rewardFlags==0&&(u8)sub_0800B170(ledger)){i32 t[2];i32*q;i32*f;f=(i32*)(*(u32*)scene+0x140);q=t;Set(q,834,rewardFlags);_call_via_r3(scene,q,1,*f);}}
