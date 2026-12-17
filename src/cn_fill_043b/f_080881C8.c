#include "prelude.h"
#undef EC
i32 func_0800F170();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u32 a,b,c;} TransferRect;
typedef struct {
 union {TransferRect rect;u32 item;} source;
 u32 oldValue, extracted;
 TransferRect dest;
 u32 saved;


} TransferFrame;
extern u8 D_083ED9FC[];
extern u8 D_080FF9B4[];
i32 func_080CD994(void *,i32,i32);
TransferRect *func_080CAAF8(void *,i32);
TransferRect *func_080CAB0C(void *);
void func_080CB5E4(void *,u32,u32,i32);
void func_080CB270(void *,i32);
void func_080CAE4C(void *,i32,u32,u32,i32);
void func_080CB300(void *,void *,u32,i32);
void func_080CB8C4(void *);
void func_080CBF38(void *,i32,void *,u32,i32);
void func_080CC558(void *,i32,i32);
void func_080CC5FC(void *,i32);
void func_080D314C(void *,void *,i32);
void *func_0800B7EC(void *,i32);
u8 func_0800DEBC(void *);
void func_0800DE98(void *,void *);
u32 func_0800DED0(void *);
void func_0800DF14(void *,i32);
void func_0800DE60(void *,u32,i32);
i32 func_0800DC94(void *);
i32 func_0800DCC0(void *);
i32 func_0800F1E4(void *);
void func_0800F1EC(void *,void *);
void func_0800F274(void *,void *);
u8 func_0800F368(void *);
void func_0800F370(void *);
void func_0800F390(void *,u32);
void func_0800F3F8(void *,u32);
void func_0800FCC4(void *,void *,i32);
u32 *func_0800FCBC(void *,i32);
void func_08050B54(void *,void *,i32,i32);
static inline i32 EmptyTransfer(TransferRect *r){u8 empty;empty=0;if(!r->b || !r->c)empty=1;return empty;}
static inline void ApplyHeldTransfer(void *p,u32 *value,u32 *temp){*temp=*value;func_0800F3F8(p,*temp);}
static inline void ApplyHeldTransferVoid(void *p,u32 *value,u32 *temp){*temp=*value;func_0800F3F8(p,*temp);}
static inline i32 DifferentTransfer(i32 a,i32 b){return a!=b;}
static inline u32 PackTriple(void *p){u8 *b=p;u32 a; u32 y,z;u8 *c,*d;a=*b;c=b+1;y=*c<<8;y|=a;d=b+2;z=*d<<16;z|=y;return z; }
typedef struct { u8 v; } __attribute__((packed)) RetB;
typedef union { u32 w; RetB b; } ResU;
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define DB(x) {u32 z=HZ(x);if(z){result.w=0;}}
RetB func_080881C8(u8 *p,i32 index,i32 page)
{
 TransferFrame f; ResU result;
 void **held;void **heldLarge;void **heldTemp;i32 empty;
 void **items;
 void *ref; void *heldRecord;
 void *container0; void *container1; void *container2; void *container3; void *container4; void *container5; void *container6; void *container7; void *container8; void *container9; void *container10; void *container11; void *container12; void *container13; void *container14; void *container15;
 void *slot; void *recordTemp1; void *recordTemp; void *copyTemp;
 void *manager;void *manager2;void *otherManager;
 u32 *outFirst,*outSecond;
 TransferRect *dest;

 i32 pos;
 i32 at0; i32 at1; i32 at2; i32 at3; i32 at4; i32 at5;
 
 result.w=1;
 if(index==0)goto done;
 if(index<=8){
 heldTemp=(void **)(p+0xFC);
 empty=(u8)func_0800F170(*heldTemp);held=heldTemp;
 if(empty){
 container0=*(void **)(p+0x78);
 f.source.rect=*func_080CAAF8(container0,func_080CD994(p,index,0));
 if(EmptyTransfer(&f.source.rect))goto done;
 func_080CB5E4(*(void **)(p+0x78),f.source.rect.b,f.source.rect.c,1);
 container1=*(void **)(p+0x78);
 func_080CB270(container1,func_080CD994(p,index,0));
 outFirst=&f.oldValue;
 container2=*(void **)(p+0x100);
 func_0800FCC4(outFirst,container2,func_080CD994(p,index,0));
 ApplyHeldTransfer(*held,&f.oldValue,&f.extracted);
 goto done;
 }
 switch(func_0800F1E4(*held)){
 case 0:case 1:
 container3=*(void **)(p+0x78);
 f.source.rect=*func_080CAAF8(container3,func_080CD994(p,index,0));
 dest=&f.dest;
 *dest=*func_080CAB0C(*(void **)(p+0x78));
 if(!EmptyTransfer(&f.source.rect)){
 func_080CB5E4(*(void **)(p+0x78),f.source.rect.b,f.source.rect.c,1);
 container4=*(void **)(p+0x78);func_080CAE4C(container4,func_080CD994(p,index,0),f.dest.b,f.dest.c,1);
 func_0800F274(&f.oldValue,*held);
 func_0800F370(*held);
 outSecond=&f.extracted;
 items=(void **)(p+0x100);
 container5=*items;func_0800FCC4(outSecond,container5,func_080CD994(p,index,0));
 container6=*items;*func_0800FCBC(container6,func_080CD994(p,index,0))=f.oldValue;
 ApplyHeldTransferVoid(*held,&f.extracted,&f.saved);
 }else{
 func_080CB8C4(*(void **)(p+0x78));
 container7=*(void **)(p+0x78);func_080CAE4C(container7,func_080CD994(p,index,0),f.dest.b,f.dest.c,1);
 func_0800F274(&f.saved,*held);func_0800F370(*held);
 container8=*(void **)(p+0x100);*func_0800FCBC(container8,func_080CD994(p,index,0))=f.saved;
 }
 break;
 case 2:case 3:case 4:goto fail;
 case 5:break;
 }
 goto done;
 }
 pos=func_080CD994(p,index,page);DB(pos)
 ref=(void **)(p+0x104);
 f.source.item=*(u32 *)func_0800B7EC(*(void **)ref,pos);
 heldLarge=(void **)(p+0xFC);
 if((u8)func_0800F170(*heldLarge)){
 if(func_0800DEBC(&f.source.item))goto done;
 container14=*heldLarge;recordTemp1=&f.source.rect.b;func_0800DE98(recordTemp1,&f.source.item);
 func_0800F390(container14,PackTriple(recordTemp1));
 func_0800DF14(func_0800B7EC(*(void **)ref,pos),1);
 container10=*(void **)(p+0x78);manager=D_083ED9FC;
 func_0800DE98(recordTemp1,&f.source.item);
 func_080CB300(container10,manager,(u16)func_0800DCC0(recordTemp1),1);
 if(*(i32 *)(*(u8 **)(p+0x94)+0xBC)!=page)goto done;
 if(func_0800DEBC(func_0800B7EC(*(void **)ref,pos))){
 container11=*(void **)(p+0x7C);func_080CC5FC(container11,func_080CD994(p,index,0));
 }else{
 otherManager=*(void **)(p+0x7C);at1=func_080CD994(p,index,0);
 func_080CC558(otherManager,at1,func_0800DED0(func_0800B7EC(*(void **)ref,pos)));
 }
 goto done;
 }
 switch(func_0800F1E4(*heldLarge)){case 0:break;case 1:case 2:case 3:case 4:goto fail0;case 5:goto done;default:goto done;}
 {
 heldRecord=&f.source.rect.b;func_0800F1EC(heldRecord,*heldLarge);
 if(func_0800DEBC(&f.source.item))goto emptySlot;
 if(func_0800DED0(&f.source.item)>1)goto fail1;DB(p)
 if(!func_0800F368(*heldLarge)){
 func_0800F370(*heldLarge);
 container12=*heldLarge;recordTemp=&f.source.rect.c;func_0800DE98(recordTemp,&f.source.item);func_0800F390(container12,PackTriple(recordTemp));
 slot=func_0800B7EC(*(void **)ref,pos);
 recordTemp=&f.source.rect.c;copyTemp=&f.oldValue;
 func_080D314C(copyTemp,heldRecord,3);
 func_0800DE60(recordTemp,PackTriple(copyTemp),1);
 *(u32 *)slot=f.source.rect.c;
 container13=*(void **)(p+0x78);manager2=D_083ED9FC;
 func_0800DE98(&f.source.rect.c,&f.source.item);
 func_080CB300(container13,manager2,(u16)func_0800DCC0(&f.source.rect.c),1);
 if(*(i32 *)(*(u8 **)(p+0x94)+0xBC)!=page)goto done;
 container14=*(void **)(p+0x7C);at3=func_080CD994(p,index,0);
 func_080CBF38(container14,at3,manager2,(u16)func_0800DCC0(heldRecord),result.w);
 }else{
 at4=func_0800DC94(heldRecord);
 func_0800DE98(&f.source.rect.c,&f.source.item);
 if(DifferentTransfer(at4,func_0800DC94(&f.source.rect.c))){
 func_08050B54(p+0x80,D_080FF9B4,0,0);
 *(i32 *)(p+0x108)=result.w;
 }
 fail:result.w=0;
 }
 goto done;
 emptySlot:
 if(!func_0800F368(*heldLarge)){
 func_0800F370(*heldLarge);
 slot=func_0800B7EC(*(void **)ref,pos);
 recordTemp=&f.source.rect.c;copyTemp=&f.oldValue;
 func_080D314C(copyTemp,heldRecord,3);
 func_0800DE60(recordTemp,PackTriple(copyTemp),1);
 *(u32 *)slot=f.source.rect.c;
 func_080CB8C4(*(void **)(p+0x78));
 if(*(i32 *)(*(u8 **)(p+0x94)+0xBC)!=page)goto done;
 container15=*(void **)(p+0x7C);at5=func_080CD994(p,index,0);
 func_080CBF38(container15,at5,D_083ED9FC,(u16)func_0800DCC0(heldRecord),result.w);
 }else{
 func_08050B54(p+0x80,D_080FF9B4,0,0);
 *(i32 *)(p+0x108)=result.w;fail1:result.w=0;
 }
 }
 goto done;
 fail0:result.w=0;
 done:return result.b;
}
