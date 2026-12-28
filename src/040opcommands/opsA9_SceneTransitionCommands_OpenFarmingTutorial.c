/* HMcn semantic names: generated ABI aliases */
#define SceneTransitionCommands_opsA9_OpenFarmingTutorial func_08013DCC
#include "prelude.h"

typedef struct {u32 a,b,c;} T12;
extern u32 D_080E5EC0[];
void *__builtin_new(u32);
void *D_0803B490(void*,void*,void*);
void _call_via_r2(void*,i32,void*);
void SceneTransitionCommands_opsA9_OpenFarmingTutorial(u8 *arg0,void *arg1){
struct {T12 v;void *volatile first;T12 w;} f;
u8 *slot,*p,*q,*owner,*obj,*node,*t,*head,*tp;u32 val;
owner=*(u8**)(arg0+4);f.v.a=0x2E;
obj=__builtin_new(0x14);p=owner;p+=0x8C;val=*(u32*)p;
f.w=f.v;*(u32*)obj=(u32)D_080E5EC0;*(u32*)(obj+4)=val;*(T12*)(obj+8)=f.w;
f.first=0;*(volatile u32*)&f.w=(u32)obj;
t=D_0803B490(__builtin_new(12),&f.w,arg1);
slot=owner;slot+=0xA4;node=t;head=*(u8**)slot;
if(node!=head&&head!=0)_call_via_r2(head,3,((void**)*(void**)head)[2]);
*(u8**)slot=node;q=owner;q+=0x9C;*(u32*)q=0x18;tp=f.first;
if(tp!=0)_call_via_r2(tp,3,((void**)*(void**)tp)[2]);}
