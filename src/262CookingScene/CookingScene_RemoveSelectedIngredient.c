#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0800DC94(void *);          /* food id of a RucksackItem converted to Food */
i32 func_0800DF34(void *);           /* article byte -> item id */
void func_0800EFCC(void *);      /* RucksackItem::RucksackItem() -> empty record */
i32 func_0800F04C(void *);           /* record-id out-of-range predicate (0 = valid item) */
i32 func_0800F07C(void *);           /* bit0 of byte0: 0 = food, 1 = article */
void func_0800F084(void *, void *);  /* build Food from a RucksackItem */
i32 func_0800F0C8(void *);           /* article byte of a rucksack item's id */
void func_080969A4(void *, void *, i32, i32); /* item at (row, slot) of the ingredient list */
i32 func_080CB270(i32, i32);         /* redraw item slot icon (screen+0x78 grid, index) */

static inline i32 equalId(i32 a,i32 b){return a==b;}
static inline i32 byteid(i32 value,i8 *ptr){*ptr=value;return func_0800DF34(ptr);}
static inline void clearbit(u8*p,i32 j,i32 bit){u8 *base=p+0x2ba7;u8 *q=base+j;*q&=~(1<<bit);}

/* Cooking screen (func_080970B0 family): forget an item everywhere it is
 * tracked. The screen lists the rucksack (row 0) and eight food-shelf rows
 * (rows 1..8, read through func_080969A4); the byte bitmap at screen+0x2BA7
 * marks which listed items are selected as ingredients, and the eight
 * 4-byte slots at screen+0x2BB0 hold the currently picked ingredients.
 * Every mark whose list entry is the same item (same kind bit and, for
 * food, the same food id; the shelf scan only applies to food) is cleared,
 * and every matching held-ingredient slot is reset to an empty RucksackItem
 * with its icon redrawn (func_080CB270 through the icon grid at +0x78). */
void func_08096BD0(u8*screen,i32*item){
 struct {i32 record,food,emptyRecord;i8 articleIn,articleList,articleSlot;} f;
 i32 kind,itemId,i,row,bit,slotId; i32 k; i32 *heldSlot;
 func_0800EFCC(&f.record);
 kind=func_0800F07C(item);
 if(kind==0){func_0800F084(&f.food,item);itemId=func_0800DC94(&f.food);}else{itemId=byteid(func_0800F0C8(item),&f.articleIn);}
 for(k=0;k<8;k++){
 func_080969A4(screen,&f.record,0,k);
 if(!(u8)func_0800F04C(&f.record)&&func_0800F07C(&f.record)==kind){
 if(kind==0){func_0800F084(&f.food,&f.record);slotId=func_0800DC94(&f.food);}else{slotId=byteid(func_0800F0C8(&f.record),&f.articleList);}
 if(slotId==itemId)screen[0x2ba7]&=~(1<<k);
 }
 }
 if(kind==0){
 for(i=8;i<72;i++){
 row=i/8;bit=i-row*8;
 func_080969A4(screen,&f.record,row,bit);
 if(!(u8)func_0800F04C(&f.record)){
 func_0800F084(&f.food,&f.record);
 if(equalId(itemId,func_0800DC94(&f.food)))clearbit(screen,row,bit);
 }
 }
 }
 i=0;heldSlot=(i32*)(screen+0x2bb0);
 for(;i<8;heldSlot++,i++){
 f.record=*heldSlot;
 if(!(u8)func_0800F04C(&f.record)&&func_0800F07C(&f.record)==kind){
 if(kind==0){func_0800F084(&f.food,&f.record);slotId=func_0800DC94(&f.food);}else{slotId=byteid(func_0800F0C8(&f.record),&f.articleSlot);}
 if(slotId==itemId){func_0800EFCC(&f.emptyRecord);*heldSlot=f.emptyRecord;func_080CB270(*(i32*)(screen+0x78),i);}
 }
 }
}
