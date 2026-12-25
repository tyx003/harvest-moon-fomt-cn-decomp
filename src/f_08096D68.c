/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define SoundManager_PlaySongById func_08008B74
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef volatile u16 vu16;
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080E4FC0[],D_08100B18[];
void *func_080005D4(u32);
void TilePaletteManager_PalettePool_ReleaseHandle(void*,void*);
void *TilePaletteManager_PalettePool_AllocHandle(void*);
void SceneContext_SetDisplayFlagAndWait(void*); void SceneContext_UpdateFrame(void*); void SceneContext_InputUpdateKeys(void*);
u8 *SceneContext_GetDisplayRegs(void*); u8 *SceneContext_GetTaskQueue(void*);
void SoundManager_PlaySongById(void*,i32); void ScreenFade_StateConstruct(void*,void*);
void ScreenFade_StartTowardZero(void*,i32,i32,i32); void ScreenFade_StartTowardFull(void*,i32,i32,i32);
void func_08050B18(void*,void*); i16 func_080970B0(void*);
void func_080977F4(void*); void func_080984A4(void*,void*);
void func_08098C18(void*,i32,i32,i32); void func_080CD0B0(void*);
void func_080D30CC(void*,i32,void*);
static inline u8 *makeMenu(u8 *p){u8 *created,*q;created=func_080005D4(16);q=SceneContext_GetDisplayRegs(p);*(u32*)created=0;*(u32*)(created+4)=0;*(void**)(created+8)=D_080E4FC0;ScreenFade_StateConstruct(created+12,q);return created;}
static inline u16 *valueptr(volatile u16 *v){return (u16*)v;}
static inline void dispatch(u8 *p,u8 **slot) { u8 *vt; u8 *a; void *fn; vt=*(u8 **)(p+8); a=*slot; fn=*(void **)(vt+16); func_080D30CC(p,(i32)a,fn); }
/* ABI: obj is volatile; the explicit (u8 **) casts at dispatch call sites preserve this inline helper ABI. */
static inline void destroy(u8 *p) { if(p) func_080D30CC(p,3,*(void **)(*(u8 **)(p+0x210)+8)); }
static inline void clear(u8 **slot) { u8 *z=0; if(z!=*slot) destroy(*slot); *slot=z; }
static inline i32 busy(u32 *p) {u32 v;v=*p;return (i32)(-v | v);}
typedef struct {u32 v:16;} __attribute__((packed)) Value972;
static inline void Fade972(u8 *base,i32 key,i32 mode){ScreenFade_StartTowardFull(base+12,key,mode,1);}
static inline void FadeIn972(u8 *base,i32 key,i32 mode){ScreenFade_StartTowardZero(base+12,key,mode,1);}
static inline void destroy2(u8 *o){if(o) func_080D30CC(o,3,*(void **)(*(u8 **)(o+8)+12));}
i32 func_08096D68(u8 *p)
{
 i32 result=0; i32 ret; i8 state=0;  i16 timer; i32 done;
 volatile u16 value; u8 * volatile obj;i32 active; u8 *q;
 u8 *field; u8 *created; i32 choice; struct {u32 a,b;} *handle;
 active=1;timer=0;
 SceneContext_SetDisplayFlagAndWait(p);
 handle=(void*)(p+0x320); TilePaletteManager_PalettePool_ReleaseHandle(handle,(void*)handle->b);
 handle->b=(u32)TilePaletteManager_PalettePool_AllocHandle(handle);
 func_080984A4(p,p+0x348);
 {u16 *regs=(u16*)SceneContext_GetDisplayRegs(p);*&value=63;regs[40]=63;}
 {u8 *c=makeMenu(p);obj=c;field=c+12;}
 ScreenFade_StartTowardZero(field,0x889,1,1); dispatch(SceneContext_GetTaskQueue(p),(u8 **)&obj);
 p[0x33d2]=2; done=0; ret=0;
 do {
 SceneContext_UpdateFrame(p); SceneContext_InputUpdateKeys(p);
 switch(state) {
 case 0: if(busy((u32*)obj)>=0) { u16 *count=(u16*)(p+0x33d4);u32 zero=0; *count=2; p[0x33d2]=zero; state=1; } break;
 case 1: if((i8)p[0x33d2]==2) { choice=(i8)p[0x33d3]; if(choice==0) state=2; else if(choice>=0) {if(choice > 2) goto choiceDone; result=choice;state=7;} choiceDone: func_08050B18(p+0x80,(u8*)0x081005D8); } break;
 case 2: {u8 *base=obj;i32 key=0x889;Fade972(base,key,2);} dispatch(SceneContext_GetTaskQueue(p),(u8 **)&obj); state=3; break;
 case 3: if(busy((u32*)obj)>=0) { SoundManager_PlaySongById(p+0x94,0xad); timer=120; state=4; } break;
 case 4: timer--; if((i16)timer<0) { {u16 *temp;q=SceneContext_GetDisplayRegs(p);temp=(u16*)&value;*temp=0x1040;*(u16*)q=*temp;} clear((u8**)(p+0x7c)); clear((u8**)(p+0x78)); *(vu16*)MEM_PALETTE=0; active=0; {u8 *base=obj;i32 key=0x889;FadeIn972(base,key,2);} dispatch(SceneContext_GetTaskQueue(p),(u8 **)&obj); state=5; } break;
 case 5: if(busy((u32*)obj)>=0) { choice=func_080970B0(p);result=4; if(choice!=3) result=3; state=6; } break;
 case 6: if((i8)p[0x33d2]==2) { func_08050B18(p+0x80,(u8*)0x081005D8); state=7; } break;
 case 7: {u8 *base=obj;i32 key=0x889;Fade972(base,key,1);} dispatch(SceneContext_GetTaskQueue(p),(u8 **)&obj); state=8; break;
 case 8: if(busy((u32*)obj)>=0) done=1; break;
 }
 if(active) func_08098C18(p,((u32)*(u16*)(p+0x35a)<<20)>>20,p[0x35c],0);
 func_080CD0B0(p); func_080977F4(p);
 }while(!done);
 handle=(void*)(p+0x320); TilePaletteManager_PalettePool_ReleaseHandle(handle,(void*)handle->b); handle->b=0;
 ret=result;
 destroy2(obj);
 return ret;
}
