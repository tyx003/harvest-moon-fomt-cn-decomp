#include "prelude.h"
/* ABI: func_0800DF64 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800DF64();
/* ABI: func_0800F084 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800F084();
/* ABI: func_0800F1EC full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 func_0800F1EC();
/* ABI: func_0800F274 full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 func_0800F274();
void func_080CC668(void *, i32, u16, u32);
void func_080CBF38(void *, i32, i32, u16, u32);
#undef EC
i32 func_0800F170();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Stores the article id and returns its icon tile. */
static inline int icon(u8 *p,int v){*p=v;return func_0800DF64(p);}
/* D_083ED9FC: goods/item icon sheet; (u8*)0x08311B84: animal icon sheet. */
extern u8 D_083ED9FC[],D_0858BA84[];
extern void *func_0800FCBC();
/* RucksackItem/food accessors: IsEmpty, GetKind (0 food / 1 article),
 * GetFood, IsWrapped; food->icon and article->icon mappings; the held
 * record's kind (0 food, 1 article, 2 pet, 3 chicken, 4 other, 5 none)
 * and its food / article / animal ids. func_0809B56C picks the pet sprite. */
extern int func_0800F04C(),func_0800F07C(),func_0800F0C8(),func_0800F0FC(),func_0800DCC0(),func_0800DF64(),func_0800F1E4(),func_0800F238(),func_0800F324(),func_0809B56C(),func_0809B6E4();
extern void *func_0800C874();
/* Refreshes this screen's rucksack icons: for the first count slots of the
 * item container at +0x104, draw each item's icon into the view at +0x7C
 * (food -> icon id, article -> icon id, wrapped item -> 352).  Then draw
 * the preview for the held record at +0x100: its food/article icon, the
 * pet sheet icon (986 or 884 by func_0809B56C on root+0x1C70), the chicken
 * icon (1844 grown / 1853 chick, via func_0800C874 on root+0x410), icon
 * 53 for kind 4, or nothing for kind 5. */
void func_0808B8E0(u8 *p,u32 count){
u32 i; u16 id; struct {u32 rec,item;u8 a,b;} t;
for(i=0;i<count;i++){u16 slotId;
t.rec=*(u32*)func_0800FCBC(*(void**)(p+260),i);
if(!(u8)func_0800F04C(&t.rec)){
slotId=0;
switch(func_0800F07C(&t.rec)){
case 0: func_0800F084(&t.item,&t.rec); slotId=func_0800DCC0(&t.item);break;
case 1:slotId=icon(&t.a,func_0800F0C8(&t.rec));break;
}
if((u8)func_0800F0FC(&t.rec))slotId=352;
func_080CBF38(*(void**)(p+124),i,(i32)D_083ED9FC,slotId,1);
}}
if(!(u8)func_0800F170(*(void**)(p+256))){
switch(func_0800F1E4(*(void**)(p+256))){
case 0:func_0800F1EC(&t.rec,*(void**)(p+256));id=func_0800DCC0(&t.rec);
func_0800F274(&t.rec,*(void**)(p+256));if((u8)func_0800F0FC(&t.rec))id=352;
func_080CC668(*(void**)(p+124),(i32)D_083ED9FC,id,1);break;
case 1:id=icon(&t.b,func_0800F238(*(void**)(p+256)));
func_0800F274(&t.rec,*(void**)(p+256));if((u8)func_0800F0FC(&t.rec))id=352;
func_080CC668(*(void**)(p+124),(i32)D_083ED9FC,id,1);break;
case 2:if(func_0809B56C(*(u8**)(p+8)+7280)==0)func_080CC668(*(void**)(p+124),(i32)(u8*)0x08311B84,986,1);
else func_080CC668(*(void**)(p+124),(i32)(u8*)0x08311B84,884,1);break;
case 3:{void *q;int kind;kind=func_0800F324(*(void**)(p+256));q=func_0800C874(*(u8**)(p+8)+1040,kind);
if(q){if(func_0809B6E4(q)==0)func_080CC668(*(void**)(p+124),(i32)(u8*)0x08311B84,1853,1);
else func_080CC668(*(void**)(p+124),(i32)(u8*)0x08311B84,1844,1);}break;}
case 4:func_080CC668(*(void**)(p+124),(i32)D_083ED9FC,53,1);break;
case 5:break;
}}}
