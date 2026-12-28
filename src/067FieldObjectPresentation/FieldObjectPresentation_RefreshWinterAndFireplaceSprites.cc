#include "prelude.h"
#define FieldObjectPresentation_RefreshWinterAndFireplaceSprites func_0801F510

extern "C" {
void *__builtin_new(u32);
i32 GetSeason(void*);
u8 D_0800BFA4(void*);
typedef struct __attribute__((packed)) {u8 value;} SmallF790;
void *sub_080A4A30(void*,void*,i32,void*,i32,i32,bool);
void _call_via_r2(void*,i32,void*);
static inline void replaceF790(void **slot,void *p){
 if(p!=*slot){if(*slot){void *o=*slot;_call_via_r2(o,3,*(void**)((u8*)*(void**)((u8*)o+0x24)+8));}}*slot=p;
}
static inline void *createF790(u8 *p){
 void *mem=__builtin_new(64);{SmallF790 zero;return sub_080A4A30(mem,p+0xf04,2,p,2,31,false);}
}
void FieldObjectPresentation_RefreshWinterAndFireplaceSprites(u8 *p){
 i32 kind;
 replaceF790((void**)(p+0x1074),0);
 replaceF790((void**)(p+0x1078),0);
 kind=((i32(*)(void*))(*(void**)(*(u8**)p+20)))(p);
 switch(kind){
 case 7:
 if((u32)(*(u8**)(p+0x1038))[4]<<31)replaceF790((void**)(p+0x1078),createF790(p));
 if(GetSeason(*(u8**)(p+0x1038)+16)==3)replaceF790((void**)(p+0x1074),createF790(p));
 break;
 case 3:
 if(GetSeason(*(u8**)(p+0x1038)+16)==3)replaceF790((void**)(p+0x1074),createF790(p));
 break;
 case 0:
 if((*(u8**)(p+0x1038))[3]>>7)replaceF790((void**)(p+0x1074),createF790(p));
 break;
 case 2:
 if(D_0800BFA4(*(u8**)(p+0x1038)+500))replaceF790((void**)(p+0x1074),createF790(p));
 break;
 }
}
}
