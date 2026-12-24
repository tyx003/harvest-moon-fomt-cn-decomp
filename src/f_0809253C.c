/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0800DC14(void*);
i32 func_0800DF90(void*);
i32 func_0800F04C(void*);
i32 func_0800F0FC(void*);
i32 func_0800F07C(void*);
i32 func_0800F0C8(void*);
i32 func_0800F1E4(void*);
i32 func_0800F238(void*);
i32 func_0800F368(void*);
void *func_0800FCBC(void*,i32);
void *func_0800FDF8(void*,i32);
void func_080D314C(void*,void*,i32);
i32 func_080CD994(void*,i32,i32);
void func_08050B54(void*,void*,i32,i32);
void func_08050BBC(void*,void*,void*,void*,i32,i32,i32);
void func_08050BDC(void*,i32);
void SoundManager_PlaySongById(void*,i32);
i32 func_0800F170(void*);
#define MSG_CANT_WRAP ((u8*)0x080FFD64) /* "Sorry, but I don't think\nI can wrap that!" */
#define MSG_HOW_IS_THIS ((u8*)0x080FFD9C) /* "How is this?" */
#define MSG_CHOICE_YES ((u8*)0x080FFDAC) /* "Yes" */
#define MSG_CHOICE_NO ((u8*)0x080FFDB4) /* "No" */
#define MSG_POOR_DOG ((u8*)0x080FFDBC) /* "But...your poor dog!" */
/* Gift-wrap menu selection handler: index 0 is the wrapping-paper stack
 * (selecting it while nonempty refuses with the cant-wrap message), 1..8 the
 * rucksack tool slots (tools refuse, empty slots just buzz), 9 the wrap box's
 * record (type 0 asks "How is this?" with Yes/No and sets state=1 at
 * menu+0x108; type 1 validates its item id via func_0800DF90 first; type 2 is
 * dog food -> the poor-dog message and buzz), and >=10 a rucksack item: empty
 * stacks buzz, func_0800F0FC records refuse, and items whose extra check
 * func_0800F07C is zero or whose id passes func_0800DF90 ask "How is this?"
 * (state=1) while the rest refuse (state=2). Every refusal shows the
 * cant-wrap message and the 0x43/0x45 func_08050BDC id; the buzzer song 0xC7
 * ends every buzz path. */
void func_0809253C(u8*menu,i32 index){
  u8 toolRec[4]; u8 itemRec[4]; u8 boxedId[1]; u8 itemId[1];
  i32 check;
  if(index==0){
    if((u8)func_0800DC14(*(void**)(menu+0xfc))) goto playBuzzer;
    {func_08050B54(menu+0x80,MSG_CANT_WRAP,0,0);func_08050BDC(menu+0x80,0x43);*(i32*)(menu+0x108)=2;goto playBuzzer;}
  }
  if(index<=8){
    void *rucksack=*(void**)(menu+0x104);
    do{do{do{func_080D314C(toolRec,func_0800FDF8(rucksack,func_080CD994(menu,index,0)),2);}while(0);}while(0);}while(0);
    if((u8)func_0800DC14(toolRec)) goto playBuzzer;
    {func_08050B54(menu+0x80,MSG_CANT_WRAP,0,0);func_08050BDC(menu+0x80,0x43);*(i32*)(menu+0x108)=2;goto playBuzzer;}
  }
  if(index==9){
    void **boxSlot=(void**)(menu+0x100);
    i32 kind;
    if((u8)func_0800F170(*boxSlot)) goto playBuzzer;
    kind=func_0800F1E4(*boxSlot);
    switch(kind){
    case 0:
      if((u8)func_0800F368(*boxSlot)){func_08050B54(menu+0x80,MSG_CANT_WRAP,0,0);func_08050BDC(menu+0x80,0x43);*(i32*)(menu+0x108)=2;goto playBuzzer;}
      func_08050BBC(menu+0x80,MSG_HOW_IS_THIS,MSG_CHOICE_YES,MSG_CHOICE_NO,kind,kind,kind);func_08050BDC(menu+0x80,0x43);*(i32*)(menu+0x108)=1;
      return;
    case 1:
      if((u8)func_0800F368(*boxSlot)){func_08050B54(menu+0x80,MSG_CANT_WRAP,0,0);func_08050BDC(menu+0x80,0x43);*(i32*)(menu+0x108)=2;goto playBuzzer;}
      boxedId[0]=func_0800F238(*boxSlot); check=(u8)(func_0800DF90(boxedId)^1);
      if(check) goto refuse;
      func_08050BBC(menu+0x80,MSG_HOW_IS_THIS,MSG_CHOICE_YES,MSG_CHOICE_NO,check,check,check);func_08050BDC(menu+0x80,0x43);*(i32*)(menu+0x108)=kind;
      return;
    case 2:
      func_08050B54(menu+0x80,MSG_POOR_DOG,0,0);func_08050BDC(menu+0x80,0x45);*(i32*)(menu+0x108)=kind;
      goto playBuzzer;
    default:
      goto refuse;
    }
  }
  {
    u32 *recPtr=(u32*)itemRec;
    void *rucksack=*(void**)(menu+0x104);
    *recPtr=*(u32*)func_0800FCBC(rucksack,func_080CD994(menu,index,0));
    if((u8)func_0800F04C(recPtr)) goto playBuzzer;
    if((u8)func_0800F0FC(recPtr)) goto refuse;
    check=func_0800F07C(recPtr);
    if(check==0) goto askConfirm;
    itemId[0]=func_0800F0C8(recPtr); check=(u8)(func_0800DF90(itemId)^1);
    if(check==0) goto askConfirm;
  }
  func_08050B54(menu+0x80,MSG_CANT_WRAP,0,0);func_08050BDC(menu+0x80,0x43);*(i32*)(menu+0x108)=2;
playBuzzer:
  SoundManager_PlaySongById(menu+12,0xc7);
  return;
askConfirm:
  func_08050BBC(menu+0x80,MSG_HOW_IS_THIS,MSG_CHOICE_YES,MSG_CHOICE_NO,check,check,check);func_08050BDC(menu+0x80,0x43);*(i32*)(menu+0x108)=1;
  return;
refuse:
  {func_08050B54(menu+0x80,MSG_CANT_WRAP,0,0);func_08050BDC(menu+0x80,0x43);*(i32*)(menu+0x108)=2;goto playBuzzer;}
}
