#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_08100974[],D_08100988[],D_0810099C[],D_081009B0[],D_08100988[],D_081009C8[],D_081009DC[],D_081009F4[],D_08100A10[],D_08100A24[],D_08100A50[],D_08100A64[],D_08100A84[],D_08100AEC[],D_08100AA0[],D_08100ABC[],D_08100AD0[],D_08100B08[],D_08100B24[];
i32 func_08050B7C(void*);
void func_08050B98(void*,void*,void*,void*,i32,i32,i32,i32);
void func_08050BBC(void*,void*,void*,void*,i32,i32,i32);
void func_08050C48(void*,i32);
void func_08050C24(void*,i32);
void func_08050B2C(void*,void*,void*);
void func_08050B54(void*,void*,i32,i32);
static inline void ShowDialogueText(u8 *p,void *text) { void *q; q=p+0x80; func_08050C48(q,4);func_08050B2C(q,text,p+0x33D8); }
static inline void ShowFinalDialogueText(u8 *p,void *text) { void *q; q=p+0x80;func_08050C24(q,4);func_08050B54(q,text,0,0); }
/* Advances the dialogue choice and message state for this screen. */
void func_080977F4(u8 *dialogue) {
i32 choice;
switch(*(u32*)(dialogue+0x88)) {
case 0:case 1:case 2:break;
case 3:
if(*(i8*)(dialogue+0x33D2)==0) *(i8*)(dialogue+0x33D2)=3;
else if(*(i8*)(dialogue+0x33D2)==5) *(i8*)(dialogue+0x33D2)=2;
else if(*(i8*)(dialogue+0x33D2)==4) {
choice=func_08050B7C(dialogue+0x80);
*(i8*)(dialogue+0x33D2)=3;
switch(*(u16*)(dialogue+0x33D4)) {
case 0:case 1:case 2:case 8:case 9:
if(choice==1) dialogue[0x33D3]=0;
else if(choice==2) dialogue[0x33D3]=1;
else if(choice==3) dialogue[0x33D3]=2;
dialogue[0x33D2]=5;
break;
}
} else if(*(i8*)(dialogue+0x33D2)==3) {
dialogue[0x33D2]=5;
switch(*(u16*)(dialogue+0x33D4)) {
case 0:func_08050B98(dialogue+0x80,D_08100974,D_08100988,D_0810099C,0,0,0,0);dialogue[0x33D2]=4;break;
case 1:func_08050BBC(dialogue+0x80,D_081009B0,D_08100988,D_0810099C,0,0,0);dialogue[0x33D2]=4;break;
case 2:func_08050B98(dialogue+0x80,D_081009C8,D_081009DC,D_081009F4,0,0,0,0);dialogue[0x33D2]=4;break;
case 3:ShowDialogueText(dialogue,D_08100A10);break;
case 4:ShowDialogueText(dialogue,D_08100A24);break;
case 5:ShowDialogueText(dialogue,D_08100A50);break;
case 6:ShowDialogueText(dialogue,D_08100A50);dialogue[0x33D2]=3;*(u16*)(dialogue+0x33D4)=7;break;
case 7:ShowDialogueText(dialogue,D_08100A64);break;
case 8:func_08050B98(dialogue+0x80,D_08100A84,D_08100AA0,D_08100ABC,0,0,0,0);dialogue[0x33D2]=4;break;
case 9:func_08050B98(dialogue+0x80,D_08100AD0,D_08100AEC,D_08100B08,0,0,0,0);dialogue[0x33D2]=4;break;
case 10:ShowFinalDialogueText(dialogue,D_08100B24);break;
}
}
break;
case 4:case 5:case 6:break;
}
}
