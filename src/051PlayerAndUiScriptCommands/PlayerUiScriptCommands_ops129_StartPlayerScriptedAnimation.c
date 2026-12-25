/* HMcn semantic names: generated ABI aliases */
#define PlayerUiScriptCommands_ops129_StartPlayerScriptedAnimation func_08016CF4
#include "prelude.h"

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
void *_call_via_r2(void **,i32,i32);
i32 _call_via_r1(void *,i32);
void PlayerUiScriptCommands_ops129_StartPlayerScriptedAnimation(void *p) {
 void *base=F(p,void *,4); u32 i=0x2E; void ***slot=(void ***)((u8 *)base+0xA8);
 do {void **o=*slot; void **q=_call_via_r2(o,i,F(*o,i32,0x40));
 if(q) {i32 r=_call_via_r1(q,F(q[5],i32,0x5C));
 if((i8)r!=0) _call_via_r1(q,F(q[5],i32,0x7C));}
 i++;}while(i<=0x45);
}

i32 sub_0800C090(void *);
void sub_080A638C(void *);
void sub_0801DB6C(void *);
u8 sub_0800E06C(void *);
u8 sub_0800DF68(u8 *);
void __7ArticleUi(u8 *, i32);
i32 sub_0800BC04(void *, i32, void *);
u8 sub_0801DE68(void *p, i32 arg1);

void *GetMapHeader(void *);
void sub_0801A150(void *, i32, i32, i32);
void sub_08019BA4(void *p);

typedef struct { i16 x1, y1, x2, y2; } Rect;
Rect MakeRectAroundPosition(i16 *p);
