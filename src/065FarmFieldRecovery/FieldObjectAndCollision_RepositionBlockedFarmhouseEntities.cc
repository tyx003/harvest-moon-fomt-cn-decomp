#include "prelude.h"
#define FieldObjectAndCollision_RepositionBlockedFarmhouseEntities func_0801E410
extern "C" int rand(void);
extern "C" int func_080D099C(void);

extern i16 D_080EFF64[][2],D_080EFF78[][2],D_080EFF90[][2];
extern "C" void *GetMapHeader(i32);
extern "C" u8 D_080ABAA8(void *,void *);

extern "C" u32 func_080D0706(u32,u32);
/* SetObjectStateAndPos: sets the object's state id (u16 +4) and its x/y
 * position. */
extern "C" void D_0801FC0C(void *,i32,i32,i32);
/* Records a removal in the list at *(map+0x1038)+0x410 (slot index). */
extern "C" void D_0800C998(void *,i32);
#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
typedef struct {u32 a,b;u16 x,y;} Region;
typedef struct {u32 a,b;} Pos;
/* Spawn tables for field kinds 41/42/43: candidate (x, y) positions. */
static inline void randomize(void *obj,i16 (*table)[2],i32 count) {
 i32 i;i16 *entry;if(obj){i=func_080D0706(func_080D099C(),count);entry=(i16 *)((u32)table+(u32)(i*4));D_0801FC0C(obj,29,entry[0],entry[1]);}
}
extern "C" void FieldObjectAndCollision_RepositionBlockedFarmhouseEntities(u8 *p) {
 Region area;
 i16 (*table)[2];i32 count,i,j,valid,kind;
 u8 *data,*obj,*meta;Region *ap;u16 x,y;
 kind=F(F(p,u8 *,4),i32,4);
 switch(kind){
 case 41:table=D_080EFF64;count=5;break;
 case 42:table=D_080EFF78;count=6;break;
 case 43:table=D_080EFF90;count=6;break;
 default:return;
 }
 meta=(u8*)GetMapHeader(kind);x=F(meta,u16,32);y=F(meta,u16,34);
 data=F(p,u8 *,4);GetMapHeader(F(data,i32,4));
 {u32 zero=0;u32 value;value=F(data,u32,44);ap=&area;ap->a=value;ap->b=zero;ap->x=x;ap->y=y;}
 for(i=0;i<=99;i++){
 j=i;
 obj=(u8*)((void *(*)(void *,i32))F(F(p,void *,0),void *,64))(p,i);
 if(obj){
 valid=0;
 switch(i){
 case 43:case 46:case 47:case 48:case 49:case 50:case 51:case 52:case 53:
 case 74:case 75:case 76:case 77:case 78:case 79:case 80:case 81:case 82:case 83:
 goto Check;
 default:goto AfterCheck;
 }
 Check:if(F(obj,u16,4)==29){
 Pos pos=((Pos (*)(void *))F(F(obj,void *,20),void *,12))(obj);
 if(D_080ABAA8(&area,&pos))valid=1;
 }
 AfterCheck:
 if(valid){
 switch(j){
 case 43:case 46:case 47:case 48:case 49:case 50:case 51:case 52:case 53:case 74:case 75:
 goto Random;
 case 76:case 77:case 78:case 79:case 80:case 81:case 82:case 83:
 goto Remove;
 default:goto Random;
 }
 Random:randomize(obj,table,count);goto Done;
 Remove:if(obj){((void (*)(void *,i32))F(F(p,void *,0),void *,60))(p,j);
 D_0800C998(F(p,u8 *,0x1038)+0x410,j-76);}
 Done:;
 }
 }
 }
}
