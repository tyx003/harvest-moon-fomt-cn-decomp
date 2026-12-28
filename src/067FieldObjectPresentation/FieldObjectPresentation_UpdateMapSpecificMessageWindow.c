/* HMcn semantic names: generated ABI aliases */
#define FieldObjectPresentation_UpdateMapSpecificMessageWindow func_0801F2AC
#include "prelude.h"

typedef struct __attribute__((packed)){u8 v;} ByteF52;
i32 D_0800BFA4(void *p);
void sub_0800C270(void *p);
i32 __builtin_new(i32 size);
i32 _call_via_r1(void *object, i32 value);
void _call_via_r2(void *object, i32 a, void *b);
void *sub_080A4A30(void *a,i32 b,i32 c,void*d,i32 e,i32 f,ByteF52 g);
void FieldObjectPresentation_UpdateMapSpecificMessageWindow(void *arg0,i32 arg1){
u8 *p; i32 a,b; void *res,*old; u32 zero;
switch(arg1){
case 0x1D:{u8 *q;q=(u8*)arg0+0x1038;if((u8)D_0800BFA4(*(u8**)q+0x1F4)==0)sub_0800C270(*(u8**)q+0x1F4);}break;
case 0x12:*(u8*)(*(u8**)((u8*)arg0+0x1038)+3)|=0x80;break;
case 0x27:*(u8*)(*(u8**)((u8*)arg0+0x1038)+4)|=1;break;
default:return;}
if(_call_via_r1(arg0,*(i32*)(*(u8**)arg0+0x14))!=arg1)return;
{u8 *flag=(u8*)arg0+0x1060;
zero=0;
*flag=1;}
a=__builtin_new(0x40);
b=_call_via_r1(arg0,*(i32*)(*(u8**)arg0+0x60));
res=sub_080A4A30((void*)a,b,2,arg0,2,0x1B,(ByteF52){({zero;})});
p=(u8*)arg0+0x105C;arg1=(i32)res;old=*(void**)p;
if((void*)arg1!=old&&old!=NULL)_call_via_r2(old,3,*(void**)(*(u8**)((u8*)old+0x24)+8));
*(void**)p=(void*)arg1;}
