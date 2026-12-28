#define EntitySpriteController_Draw func_08032424
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct ContextPair326 {i32 v[2];} ContextPair326;
static inline void context326(ContextPair326 *out,u8 *b){i32 a,c;a=*(i32*)b;c=*(i32*)(b+8);out->v[0]=a;out->v[1]=c;}
typedef struct RenderResult326 { u32 v[8]; } RenderResult326;
extern i16 D_080F1374[][2];
typedef i32 (*DrawFn326)(i32,i32,i32,i32,i32,void*,i32,i32,void*);
void func_080A4244(void*,i32,void*);
void func_080A437C(void*,void*,i32);
void sub_0803AE6C(i32,i32,i32,i32,i32);
static __inline__ RenderResult326 frame326(u8 *a,i32 off) {
 void *q;u32 *vt;u32 idx;u8 *anim;
 anim=a+off;q=*(void**)anim;vt=*(u32**)q;idx=*(u16*)(anim+12);idx*=4;
 return ((RenderResult326(*)(void*,u16))vt[4])(q,*(u16*)(*(u8**)(a+off+4)+idx));
}
static __inline__ void update326(u8 *p,ContextPair326 *c,RenderResult326 *r) {
 if(p[60]) {
 func_080A4244(p,c->v[0],(u8*)r+8);
 if(p[61]) func_080A437C(p,(u8*)r+16,1);
 else if(!p[62]) {func_080A437C(p,(u8*)r+16,1);p[62]=1;}
 p[60]=0;
 }
}
static __inline__ u8 *p4(u8 *p){return p+4;}
static __inline__ u8 *p8(u8 *p){return p4(p)+4;}
static __inline__ u8 *p22(u8 *p){return p+12;}
static __inline__ u8 *p26(u8 *p){return p+16;}
static __inline__ i32 draw326(DrawFn326 fn,u8 *p,i32 ctx,i32 x,i32 y,i32 col,i32 z,RenderResult326 *r) {
i32 resource;u32 active;
resource=*(i32*)p;active=*(u32*)p8(p);
if((i32)(-active|active)<0) {i32 size=*(u16*)(p+12);return fn(ctx,x,y,col,z,r,resource,size,p26(p));}
return 0;
}
/* Draw one field effect: compute its screen position, depth and palette, fetch its
 * frame record through the object's vtable, render it with the shared scene renderer,
 * then forward any pending context updates. */
void EntitySpriteController_Draw(u8 *fx,u8 *camera) {
 DrawFn326 drawFn;
 RenderResult326 result; RenderResult326 *rp; ContextPair326 contexts; void *root; i32 drawX,drawY,depth; u8 *entity; u8 *part; i32 worldX,worldY,offsetX,offsetY; i32 palette; i32 drawn; ContextPair326 *cp,*cp2; i32 mode; i16 *offsets; u32 kind,raw,group,index;
 drawFn=(DrawFn326)(MEM_IWRAM + 0x4DC);
 entity=*(u8**)fx; root=*(void**)entity;
 drawX=*(i16*)(entity+10)-*(i16*)(camera+12); drawY=*(i16*)(entity+14)-*(i16*)(camera+14); depth=0x8000-*(i16*)(entity+14);
 context326(&contexts,camera);cp=&contexts;
 raw=fx[138];kind=(u32)(raw<<30)>>30;
 switch((i32)kind) {case 0:break; case 1:case 2:
 index=entity[32];group=raw>>2;group<<=4;index<<=2;offsets=(i16*)(index+(u32)D_080F1374);group+=(u32)offsets;offsets=(i16*)group;
 offsetX=offsets[0];offsetY=offsets[1];part=fx+72;worldX=drawX+offsetX;worldY=drawY+offsetY;
 result=frame326(fx,112);rp=&result;
 drawn=draw326(drawFn,part,contexts.v[1],worldX,worldY,85,depth,rp);
 if(drawn) update326(part,cp,rp);
 break;}
 switch(fx[139]) {case 0:default:{i32 bits=entity[33];bits&=3;palette=(bits*4)|bits|(bits*16)|(bits<<6);}break;case 1:palette=25;break;case 2:palette=26;break;}
 part=fx+8;entity=(u8*)&contexts;
 result=frame326(fx,48);rp=&result;
 drawn=draw326(drawFn,part,((ContextPair326*)entity)->v[1],drawX,drawY,palette,depth,rp);
 if(drawn){if(((u32)(u16)(u32)part)>>16){*(u32*)part=*(u32*)drawX;*(u32*)part=*(u32*)drawY;*(u32*)part=*(u32*)root;} update326(part,(ContextPair326*)entity,rp);}
 switch(fx[136]) {case 3:return;case 0:mode=0;break;default:case 1:mode=1;break;case 2:mode=2;break;}
 sub_0803AE6C(((i32(*)(void*))(*(u32**)root)[22])(root),*(i32*)(camera+8),drawX,drawY+*(i8*)(fx+137),mode);
}
