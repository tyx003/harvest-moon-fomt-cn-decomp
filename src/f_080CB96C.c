/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#include "prelude.h"
#undef EC

typedef struct {u32 a,b,c;} CCTriple;
typedef struct {u32 a,b;} CCPair;
extern u8 D_080E79DC[];
void func_080CA5C4(void*,i32); void func_080CA480(void*);
void TilePaletteManager_TilePool_Construct(void*); void TilePaletteManager_PalettePool_Construct(void*);
void TilePaletteManager_TilePool_ReleaseHandle(void*,u32); u32 TilePaletteManager_TilePool_AllocHandle(void*,i32);
void TilePaletteManager_PalettePool_ReleaseHandle(void*,u32); u32 TilePaletteManager_PalettePool_AllocHandle(void*);
u32 func_080D3330(const char*); void func_080D314C(void*,const void*,u32);
typedef struct {u32 size;CCTriple data[8];} CCVec;
static inline void ccinit(CCVec *v,u32 n,const CCTriple *src){u32 count;CCTriple *dst;v->size=0;if(n<=8){count=n;dst=v->data;while(count){if(dst)*dst=*src;count--;dst++;}v->size=n;}}
/* Initialize the object, its name, entries, and pooled handles. */
void *func_080CB96C(u8 *object,i32 value,i32 baseValue,u32 entryCount,const char *name,u32 allocateExtra){
CCTriple emptyEntry; u32 count; CCTriple *dst; CCTriple *src; u32 nameLength; CCPair *pair; i32 i; u32 index; u32 *handleSlot; CCPair *largePool; CCPair *smallPool;
u8 extraFlag;u32 zero;u32 savedCount;u8 *nameBuffer;u8 *flagPtr;
extraFlag=*(u8*)&allocateExtra;
func_080CA5C4(object,baseValue);
*(void**)(object+0x210)=D_080E79DC;
func_080CA480(&emptyEntry);
{CCVec *entries;entries=(CCVec*)(object+0x214);savedCount=entryCount;ccinit(entries,savedCount,&emptyEntry);}
*(i32*)(object+0x278)=value;flagPtr=object+0x27c;zero=0;*flagPtr=extraFlag;
func_080CA480(object+0x280);
nameBuffer=object+0x28c;nameLength=func_080D3330(name);if(nameLength>8)nameLength=8;
func_080D314C(nameBuffer,name,nameLength);nameBuffer[nameLength]=zero;
*(u32*)(object+0x298)=entryCount;
pair=(CCPair*)(object+0x29c);TilePaletteManager_TilePool_Construct(pair);pair->b=zero;
pair=(CCPair*)(object+0x2a4);TilePaletteManager_PalettePool_Construct(pair);pair->b=zero;
{CCPair *pairPtr;i32 remaining;u32 zeroValue;pairPtr=(CCPair*)(object+0x2ac);remaining=7;zeroValue=0;do{TilePaletteManager_TilePool_Construct(pairPtr);pairPtr->b=zeroValue;pairPtr++;remaining--;}while(remaining!=-1);}
{CCPair *pairPtr;i32 remaining;u32 zeroValue;pairPtr=(CCPair*)(object+0x2ec);remaining=7;zeroValue=0;do{TilePaletteManager_PalettePool_Construct(pairPtr);pairPtr->b=zeroValue;pairPtr++;remaining--;}while(remaining!=-1);}
index=0;handleSlot=(u32*)(object+0x2b0);do{
largePool=(CCPair*)(index*8+(u32)object);largePool=(CCPair*)((u8*)largePool+0x2ac);TilePaletteManager_TilePool_ReleaseHandle(largePool,*handleSlot);*handleSlot=TilePaletteManager_TilePool_AllocHandle(largePool,2);
smallPool=(CCPair*)(index*8+(u32)object);smallPool=(CCPair*)((u8*)smallPool+0x2ec);TilePaletteManager_PalettePool_ReleaseHandle(smallPool,handleSlot[16]);handleSlot[16]=TilePaletteManager_PalettePool_AllocHandle(smallPool);handleSlot+=2;index++;
}while(index<=7);
if(extraFlag){pair=(CCPair*)(object+0x29c);TilePaletteManager_TilePool_ReleaseHandle(pair,pair->b);pair->b=TilePaletteManager_TilePool_AllocHandle(pair,2);pair=(CCPair*)(object+0x2a4);TilePaletteManager_PalettePool_ReleaseHandle(pair,pair->b);pair->b=TilePaletteManager_PalettePool_AllocHandle(pair);}
return object;
}
