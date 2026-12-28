#include "prelude.h"
#define PlayerActor_CheckMineCollectionEvents func_0802ADE8
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 D_080F0A1C[],D_080F0A40[]; /* 9-item and 14-item completion sets */
i32 func_0800B104(void*,i32); /* has item? */
i32 func_0800DF34(void*); /* read item id byte */
u32 func_0800F1E4(void*);i32 func_0800F238(void*);
i32 func_0809D9E4(void*);i32 func_0809DA64(void*);i32 func_0809DBAC(void*);i32 func_0809DBBC(void*);i32 func_0809DBCC(void*);i32 func_0809DBDC(void*);i32 func_0809BD64(void*);
typedef struct {i32 id,argument;} Notification;
/* Dispatch an 8-byte {id, argument} notification through the owner's vtable. */
#define SendNotification(p,m,ID,Z) do{void *q;void **fn;q=*(void**)(p);do{fn=(void**)((u8*)*(void**)q+320);}while(0);{Notification *mp=(m);i32 idVal=(ID),argVal=(Z);mp->id=idVal;mp->argument=argVal;((void(*)(void*,void*,i32))*fn)(q,mp,0);}}while(0)
/* Check mine collection events: the two jewel exchanges require nine jewels
 * and the matching held article. The completion checks use shipping-display
 * flags plus mine discoveries; the lake-mine check also requires all cursed
 * tools to have been found. Keep the CN event IDs as encoded below. */
void PlayerActor_CheckMineCollectionEvents(u8*p){
 struct {u8 itemId;Notification msgA;u8 itemId2;Notification msgB,msgC,msgD;} msg;
 i32 mask,allOwned;u32 i;i32 *ids;
 if((u8)func_0809D9E4(*(u8**)(p+52)+0x2e58)==9){
 do{do{mask=(*(u8**)(p+52))[0x2189]&0x30;}while(0);}while(0);
 if(mask==0&&func_0800F1E4(*(u8**)(p+56)+84)==1){
 do{do{msg.itemId=func_0800F238(*(u8**)(p+56)+84);}while(0);}while(0);
 if(func_0800DF34(&msg.itemId)==37)SendNotification(p,&msg.msgA,0x330,mask);
 }}
 if((u8)func_0809DA64(*(u8**)(p+52)+0x2e58)==9){
 do{do{mask=(*(u8**)(p+52))[0x218b]&0x18;}while(0);}while(0);
 if(mask==0&&func_0800F1E4(*(u8**)(p+56)+84)==1){
 {u8 v_=func_0800F238(*(u8**)(p+56)+84);u8 *ip=&msg.itemId2;*ip=v_;}
 if(func_0800DF34(&msg.itemId2)==38)SendNotification(p,&msg.msgB,0x332,mask);
 }}
 if(!((*(u8**)(p+52))[0x2194]&0xc0)){
 allOwned=1;i=0;ids=D_080F0A1C;
 while(i<=8){if(!(u8)func_0800B104(*(u8**)(p+52)+84,*ids)){allOwned=0;break;}ids++;i++;}
 if(allOwned&&(u8)func_0809DBBC(*(u8**)(p+52)+0x2e58)&&(u8)func_0809DBCC(*(u8**)(p+52)+0x2e58)&&(u8)func_0809D9E4(*(u8**)(p+52)+0x2e58)&&(u8)func_0809DBDC(*(u8**)(p+52)+0x2e58))SendNotification(p,&msg.msgC,0x34d,0);
 }
 if(!((*(u8**)(p+52))[0x2195]&3)){
 allOwned=1;i=0;ids=D_080F0A40;
 while(i<=13){if(!(u8)func_0800B104(*(u8**)(p+52)+84,*ids)){allOwned=0;break;}ids++;i++;}
 if(allOwned&&(u8)func_0809BD64(*(u8**)(p+52)+0x3480)&&(u8)func_0809DBAC(*(u8**)(p+52)+0x2e58)&&(u8)func_0809DA64(*(u8**)(p+52)+0x2e58))SendNotification(p,&msg.msgD,0x34e,0);
 }
}
