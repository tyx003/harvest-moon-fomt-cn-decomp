/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define SceneContext_ConstructWithInputConfig func_080084E4
#define SoundManager_Unresolved_08008B5C func_08008B5C
#include "prelude.h"
void func_0804E5C8(u32 size, void *dest, u32 color);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Initializes a field UI with graphics resources, three sprite controllers and six pooled handles. */
extern u8 D_080E7000[],D_085270F0[],D_084AE370[];
extern u32 D_08107DAC[];
void *SceneContext_ConstructWithInputConfig(void *,void *);
void SoundManager_Unresolved_08008B5C(void *,i32);
void func_0805E410(void *,void *);
void *func_0805E568(u8 *,u8 *,i32,i32);
void TilePaletteManager_TilePool_Construct(void *);
u32 TilePaletteManager_TilePool_AllocHandle(void *,i32);
void TilePaletteManager_PalettePool_Construct(void *);
u32 TilePaletteManager_PalettePool_AllocHandle(void *);
typedef struct {u16 a,b;} HalfwordPair;
typedef struct {u16 a,b,c,d,e; u16 pad; u32 f; u8 g,h; u16 pad2; u32 i; u8 j;} SpriteRuntimeState;
static inline void InitHalfwordPair(HalfwordPair *p,u16 a,u16 b) {p->a=a;p->b=b;}
static inline void ResetSpriteRuntimeState(SpriteRuntimeState *p) {p->a=0;p->b=0;p->c=0;p->d=0;p->e=0;p->f=0;p->g=0;p->h=0;p->i=0;p->j=0;}
static inline void InitSpriteController(u8 *p,u8 *r,i32 n){func_0805E568(p,r,n,256);ResetSpriteRuntimeState((SpriteRuntimeState *)(p+20));p[48]=0;}
typedef struct {u32 a,b;} WordPair;
static inline void ClearWordPair(WordPair *p){p->a=0;p->b=0;}
static inline void ClearSecondWord(WordPair *p){p->b=0;}
void *func_080789C8(u8 *self,u32 resource,i32 mode) {
struct { u32 reserved; HalfwordPair a,b; } locals;
#define a locals.a
#define b locals.b
u8 *primaryGraphics,*secondaryGraphics,*handle;
InitHalfwordPair(&a,30,1);
SceneContext_ConstructWithInputConfig(self,&a);
*(void **)(self+4)=D_080E7000;
*(u32 *)(self+8)=resource;
SoundManager_Unresolved_08008B5C(self+12,1);
InitHalfwordPair(&b,28,2);
func_0804E5C8(*(u32 *)&b,self+20,0);
primaryGraphics=self+0x714;func_0805E410(primaryGraphics,(u8*)0x082AD1F0);
secondaryGraphics=self+0x744;func_0805E410(secondaryGraphics,D_084AE370);
InitSpriteController(self+0x774,primaryGraphics,0);
InitSpriteController(self+0x7A8,primaryGraphics,1);
InitSpriteController(self+0x7DC,secondaryGraphics,0);
handle=self+0x810;TilePaletteManager_TilePool_Construct(handle);*(u32 *)(handle+4)=TilePaletteManager_TilePool_AllocHandle(handle,4);
handle=self+0x818;TilePaletteManager_PalettePool_Construct(handle);*(u32 *)(handle+4)=TilePaletteManager_PalettePool_AllocHandle(handle);
handle=self+0x820;TilePaletteManager_TilePool_Construct(handle);*(u32 *)(handle+4)=TilePaletteManager_TilePool_AllocHandle(handle,6);
handle=self+0x828;TilePaletteManager_PalettePool_Construct(handle);*(u32 *)(handle+4)=TilePaletteManager_PalettePool_AllocHandle(handle);
handle=self+0x830;TilePaletteManager_TilePool_Construct(handle);*(u32 *)(handle+4)=TilePaletteManager_TilePool_AllocHandle(handle,2);
handle=self+0x838;TilePaletteManager_PalettePool_Construct(handle);*(u32 *)(handle+4)=TilePaletteManager_PalettePool_AllocHandle(handle);
ClearWordPair((WordPair *)(self+0xA60));ClearSecondWord((WordPair *)(self+0xA68));
*(u16 *)(self+0x840)=0;*(u16 *)(self+0x842)=0;*(u16 *)(self+0x856)=0;*(u32 *)(self+0x844)=0;*(u16 *)(self+0x84C)=0;*(u16 *)(self+0x84E)=0;
if(mode==0x1000) {
self[0xA56]=0;self[0xA57]=0;*(u32 *)(self+0xA58)=0;
} else if(mode==0x1001) {self[0xA56]=0;self[0xA57]=1;*(u32 *)(self+0xA58)=0;
} else if(mode==0x1002) {self[0xA56]=0;self[0xA57]=0;*(u32 *)(self+0xA58)=0;
} else {*(i16 *)(self+0xA70)=mode;*(u32 *)(self+0xA5C)=D_08107DAC[*(i16 *)(self+0xA70)];self[0xA56]=1;self[0xA57]=1;*(u32 *)(self+0xA58)=7;
}
return self;
}
