#include "prelude.h"
#undef EC
i32 IsRecordEmpty();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 func_0800F1E4(void*);
void sub_0800F220(void*,void*);
i32 func_0800F238(void*);
i32 GetFoodImageId(void*);
i32 func_0800DF34(void*);
i32 func_0800DF64(void*);
i32 func_0800F324(void*);
i32 sub_0800F374(void*);
i32 sub_0800F39C(void*);
i32 sub_08025B10(void*);
i32 sub_0809BB64(void*);
void *CoopGetChicken(void*,i32);
i32 GetGrowthStage__C7Chicken(void*);
void func_0805E594(void*,i32,i32);
static __inline__ i32 textA59(u8 *p,i32 slot) {
 void *q;u32 *vt;
 q=**(void***)p;vt=*(u32**)q;
 return ((i32(*)(void*))vt[slot])(q);
}
static __inline__ void Fl(u8 *d, u32 z, u32 one){*d=one;d+=2;*d=z;d++;*d=one;}
static __inline__ void Fl0(u8 *d, u32 z){d[200]=1;d[202]=z;d[203]=1;}
static __inline__ void showN(u8 *p,i32 text,i32 group,i32 zero) {
 i32 resource;
 resource=textA59(p,group);func_0805E594(p+180,resource,text);
 p[200]=1;p[202]=zero;p[203]=1;
}
static __inline__ void showA59(u8 *p,i32 text,i32 group) {
 i32 resource;
 resource=textA59(p,group);func_0805E594(p+180,resource,text);
 Fl(p+200,0,1);
}
static __inline__ void initA59(u8 *q,u32 z) {u32 color; u32 one;one=1;q[0]=one;q[1]=z;color=0x150000;*(u32*)(q+4)=z;*(u32*)(q+8)=z;*(u32*)(q+20)=color;}
/* Show the wrap box's contents in the gift-wrap preview: select the message id for
 * the record's kind (food, item, animal, chicken, feed) and pass it to the label,
 * or clear the label when the box is empty. */
void func_0802A31C(u8 *menu) {
 u8 foodRecord[4];u8 itemId,itemId2;u8 *record,*label,*labelPtr; i32 value;u32 empty;u8 active;
 do{do{do{do{do{do{record=*(u8**)(menu+56)+84;}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);
 empty=(u8)IsRecordEmpty(record);
 if(!empty) {
 initA59(menu+136,empty);
 labelPtr=*(u8**)(menu+16);
 if(!labelPtr)return;label=labelPtr;
 if((u8)sub_0800F39C(record)) {showN(label,352,25,empty);return;}
 switch(func_0800F1E4(record)) {
 case 0:sub_0800F220(&foodRecord,record);record=(u8*)GetFoodImageId(&foodRecord);record=(u8*)((u32)record<<16);record=(u8*)((u32)record>>16);showA59(label,(i32)record,25);return;
 case 1:itemId=func_0800F238(record);
 if(func_0800DF34(&itemId)==27) {
 value=(u8)sub_08025B10(menu);if(value) showA59(label,4,25);else showN(label,3,25,value);
 return;
 }
 itemId2=func_0800F238(record);value=func_0800DF64(&itemId2);value<<=16;value=(u32)value>>16;showA59(label,value,25);return;
 case 2:
 value=sub_0809BB64(*(u8**)(menu+52)+0x1c70);
 if(value==0)showN(label,986,26,value);else showA59(label,884,26);
 return;
 case 3:
 { i32 chickenId; chickenId=func_0800F324(record);value=GetGrowthStage__C7Chicken(CoopGetChicken(*(u8**)(menu+52)+1040,chickenId)); }
 if(value==0)showN(label,1853,26,value);else showA59(label,1844,26);
 return;
 case 4:showA59(label,53,25);return;
 case 5:value=sub_0800F374(record);goto normal;
 default:return;
 }
 normal:showA59(label,value,25);
 }else menu[136]=0;
}
