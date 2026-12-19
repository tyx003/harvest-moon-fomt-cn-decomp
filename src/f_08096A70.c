#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0800DC94(void*);i32 func_0800DF34(void*);void func_0800EFCC(void*);i32 func_0800F04C(void*);i32 func_0800F07C(void*);void func_0800F084(void*,void*);i32 func_0800F0C8(void*);void func_080969A4(void*,void*,i32,i32);
static inline i32 byteid(i32 v,i8*p){*p=v;return func_0800DF34(p);} /* byte item id -> id */
static inline i32 eq(i32 a,i32 b){return a==b;}
static inline u16 first(i16 a,i32 b){return a==-1?(u16)b:(u16)a;} /* keep lowest slot seen */
static inline void setbit(u8*p,i32 j,i32 b){u8*base=p+0x2ba7;u8*q=base+j;*q|=1<<b;} /* mark match bit for pocket row j, slot b */
/* Scan the rucksack for slots holding the same item as `item` and mark each
 * hit in the bitmask at rucksack+0x2BA7 (one bit per slot: row 0 is the
 * 8-slot item row checked for every kind, rows 1..8 are only searched for
 * food).  Food (kind 0) is compared by food id, everything else by its byte
 * item id.  Returns the lowest matching slot index 0..71, or 0xFFFF. */
i16 func_08096A70(u8*rucksack,i32*item){
struct{i32 slotItem,copyItem;i8 idByteA,idByteB;}f;
u16 result;
i32 kind,id,k,slotId,i,j,bit;
func_0800EFCC(&f.slotItem);result=65535;
kind=func_0800F07C(item);
if(kind==0){func_0800F084(&f.copyItem,item);id=func_0800DC94(&f.copyItem);}else{id=byteid(func_0800F0C8(item),&f.idByteA);}
for(k=0;k<8;k++){
func_080969A4(rucksack,&f.slotItem,0,k);
if(!(u8)func_0800F04C(&f.slotItem)&&func_0800F07C(&f.slotItem)==kind){ /* occupied, same kind */
if(kind==0){func_0800F084(&f.copyItem,&f.slotItem);slotId=func_0800DC94(&f.copyItem);}else{slotId=byteid(func_0800F0C8(&f.slotItem),&f.idByteB);}
if(slotId==id){rucksack[0x2ba7]|=1<<k;result=first(result,k);}
}}
if(kind==0){for(i=8;i<72;i++){j=i/8;bit=i-j*8;func_080969A4(rucksack,&f.slotItem,j,bit);if(!(u8)func_0800F04C(&f.slotItem)){func_0800F084(&f.copyItem,&f.slotItem);if(eq(id,func_0800DC94(&f.copyItem))){setbit(rucksack,j,bit);result=first(result,i);}}}}
return result;}
