/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetResourceQueue func_08008928
#define GameState_GetFlagBit0 func_08010E28
#define GameState_GetFlagBit1 func_08010E30
#define GameState_GetFlagBit2 func_08010E38
#include "prelude.h"
i32 func_08077E4C(void *, u32, u32, void *);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Moves the map sprite within bounds, then selects animation data for its current region. */
i32 SceneContext_GetResourceQueue(void*);i32 GameState_GetFlagBit0(void*);i32 GameState_GetFlagBit1(void*);i32 GameState_GetFlagBit2(void*);void func_08050B54(void*,void*,i32,i32);void func_0805E634(void*);void func_08075744(void*,i32,void*,i32,i32);u32 func_0809DEE4(void*);void func_080D336C(void*,void*,u16,i32);void func_080D314C(void*,void*,i32);
typedef struct AnimationRegion {void *a,*b;i32 c,d,e;} AnimationRegion;extern AnimationRegion D_080FC7E8[];extern u8 D_080FC7FC[],D_080FC810[],D_080FC5EC[],D_080FCCB8[];
typedef struct MapSpritePosition {u8 pad[140];i32 pixelX,pixelY;} MapSpritePosition;
typedef struct SpriteFrameRecord {i32 words[8];} SpriteFrameRecord;
void func_08077BCC(u8*sprite,i32 deltaX,i32 deltaY){
SpriteFrameRecord frame;i32 pixelX,pixelY,tileX,tileY,regionId,regionIndex,regionOffset,spriteId; i32 *unusedY;u8*animator;i32 firstRegion;i32 regionFlag;u32 frameIndex;i32 *vtable;void*controller;void*animationData;i32*regionSlot;
pixelX=((MapSpritePosition*)sprite)->pixelX+deltaX;if(pixelX>0xE800)pixelX=0xE800;else if(pixelX<0x800)pixelX=0x800;
pixelY=((MapSpritePosition*)sprite)->pixelY+deltaY;if(pixelY>0x6000)pixelY=0x6000;else if(pixelY<0x400)pixelY=0x400;
*(i32*)(sprite+140)=pixelX;((MapSpritePosition*)sprite)->pixelY=pixelY;tileX=pixelX/256;tileY=pixelY/256;
if(deltaX==0&&deltaY==0){animator=sprite+120;func_0805E634(animator);spriteId=SceneContext_GetResourceQueue(sprite);controller=*(void**)(sprite+120);vtable=*(i32**)controller;frameIndex=*(u16*)(animator+12);frameIndex*=4;frame=((SpriteFrameRecord(*)(void*,u16))vtable[4])(controller,*(u16*)(*(u8**)(sprite+124)+frameIndex));func_080D314C(&frame,&frame,32);func_08075744(sprite+32,spriteId,&frame,tileX,tileY);}
else func_08075744(sprite+32,SceneContext_GetResourceQueue(sprite),sprite+88,tileX,tileY);
regionId=*(i32*)(sprite+148);regionSlot=(i32*)(sprite+148);
if(deltaX!=0||deltaY!=0){regionId=40;
if((u8)GameState_GetFlagBit0(*(void**)(sprite+8))&&(u8)func_08077E4C(sprite,tileX,tileY,D_080FC7E8))regionId=0;
else if((u8)GameState_GetFlagBit1(*(void**)(sprite+8))&&(u8)func_08077E4C(sprite,tileX,tileY,D_080FC810))regionId=2;
else if((u8)GameState_GetFlagBit2(*(void**)(sprite+8))&&(u8)func_08077E4C(sprite,tileX,tileY,D_080FC7FC))regionId=1;
else {regionFlag=(i32)((u32)*(u8*)(*(u8**)(sprite+8)+0x2210)<<30);firstRegion=9;if(regionFlag<0)firstRegion=3;regionIndex=firstRegion;regionOffset=regionIndex*20;while(regionIndex<=39){if((u8)func_08077E4C(sprite,tileX,tileY,(u8*)D_080FC7E8+regionOffset)){regionId=regionIndex;break;}regionOffset+=20;regionIndex++;}}*regionSlot=regionId;}
switch(regionId){case 40:animationData=D_080FC5EC;break;case 29:if(sprite[20])animationData=sprite+280;else animationData=sprite+152;break;
case 10:if(sprite[20]&&func_0809DEE4(*(u8**)(sprite+8)+0x1E28)>4){animationData=D_080FCCB8;break;}
if(sprite[20])animationData=D_080FC7E8[10].b;else animationData=D_080FC7E8[10].a;break;
default:if(sprite[20])animationData=D_080FC7E8[regionId].b;else animationData=D_080FC7E8[regionId].a;break;}
if(!animationData)animationData=D_080FC5EC;if(animationData!=*(void**)(sprite+408)){func_08050B54(sprite+24,animationData,0,0);*(void**)(sprite+408)=animationData;}}
