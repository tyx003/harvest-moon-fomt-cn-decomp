/* HMcn semantic names: generated ABI aliases */
#define FieldObjectPresentation_StartMapAnimation func_0801D9B8
#include "prelude.h"

typedef struct {u8 pad[60];u8 a,b,c,d;} FlagsDC;
void D_0805E5A4(void*,i32);
void *__builtin_new(i32);
typedef struct {u8 x;} __attribute__((packed)) ByteArg;
void *sub_080A4A30(void*,i32,i32,i32,i32,i32,ByteArg);
static __inline__ void assign_slot(u8 **slot,u8 *value){u8 *old=*slot;if(value!=old&&old){((void(*)(void*,i32))(*(void***)(old+36))[2])(old,3);}*slot=value;}
void FieldObjectPresentation_StartMapAnimation(u8 *object,i32 arg){
u8 **slot=(u8**)(object+0x1058);u8 *old=*slot;u8 *p;i32 v;ByteArg q; q.x=1;
if(old){D_0805E5A4(old+40,arg);((FlagsDC*)old)->a=1;((FlagsDC*)old)->c=0;((FlagsDC*)old)->d=1;}
else {old=__builtin_new(64);v=((i32(*)(void*))(*(void*** )object)[23])(object);assign_slot((u8**)(object+0x1058),sub_080A4A30(old,v,arg,(i32)object,3,27,q));}
}
