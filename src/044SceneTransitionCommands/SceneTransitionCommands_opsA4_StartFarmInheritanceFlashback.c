/* HMcn semantic names: generated ABI aliases */
#define SceneTransitionCommands_opsA4_StartFarmInheritanceFlashback func_08013AB0
#include "prelude.h"

typedef struct {u32 a,b,c;} T12;
extern u32 D_080E5084[], D_080E5EC0[];
void *__builtin_new(u32);
void _call_via_r2(void*,i32,void*);
void SceneTransitionCommands_opsA4_StartFarmInheritanceFlashback(u8 *arg0){
struct {T12 v;void *volatile first;T12 w;} f;
u8 *slot,*p,*q,*owner,*obj,*t,*b1,*head,*node,*tp;
u32 val,val2,k;
owner=*(u8**)(arg0+4);f.v.a=0x28;
obj=__builtin_new(0x14);p=owner;p+=0x8C;val=*(u32*)p;
f.w=f.v;*(u32*)obj=(u32)D_080E5EC0;*(u32*)(obj+4)=val;*(T12*)(obj+8)=f.w;f.first=obj;
t=__builtin_new(0x0C);b1=f.first;f.first=0;*(volatile u32*)&f.w=(u32)b1;
val2=*(u32*)p;*(u32*)t=(u32)D_080E5084;*(volatile u32*)&f.w=0;
*(u32*)(t+4)=(u32)b1;*(u32*)(t+8)=val2;
p+=0x18;slot=p;node=t;head=*(u8**)slot;
if(node!=head&&head!=0)_call_via_r2(head,3,((void**)*(void**)head)[2]);
*(u8**)slot=node;q=owner;q+=0x9C;*(u32*)q=0x18;tp=f.first;
if(tp!=0)_call_via_r2(tp,3,((void**)*(void**)tp)[2]);}
