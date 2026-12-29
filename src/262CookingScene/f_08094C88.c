/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_InputGetRepeatKeys func_080088DC
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define SoundManager_PlaySongById func_08008B74
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)

extern u32 D_080E4FC0[];
void SceneContext_SetDisplayFlagAndWait(void *);
void TilePaletteManager_PalettePool_ReleaseHandle(void *,i32);
i32 TilePaletteManager_PalettePool_AllocHandle(void *);
void func_08097AC8(void *);
i32 SceneContext_GetDisplayRegs(i32 *);
void *func_080005D4(u32);
void *ScreenFade_StateConstruct(void **,void *);
void ScreenFade_StartTowardZero(void *,i16,i32,i32);
void ScreenFade_StartTowardFull(void *,i16,i32,i32);
void *SceneContext_GetTaskQueue(void *);
void func_080D30CC(void *,i32,void *);
void func_08095054(void *);
void SceneContext_UpdateFrame(void *);
void SceneContext_InputUpdateKeys(void *);
u32 SceneContext_InputGetRepeatKeys(void *);
u32 SceneContext_InputGetNewKeys(void *);
void SoundManager_PlaySongById(void *,i32);
void func_08097EB4(void *);
typedef struct __attribute__((aligned(4))) {u16 first;u16 name[8];u16 n:12;u16 valid:1;u16 rest:3;} SelRec;
void func_0809A3A8(void *,void *,i32);
static inline i32 Up(u8*p) {i32 yes=0;u32 k,m;if((u16)(SceneContext_InputGetRepeatKeys(p)&16)||(k=SceneContext_InputGetRepeatKeys(p)>>8,m=1,m&=k,m))yes=1;return yes;}
static inline i32 Down(u8*p) {i32 yes=0;u32 k,m;if((u16)(SceneContext_InputGetRepeatKeys(p)&32)||(k=SceneContext_InputGetRepeatKeys(p)>>8,m=2,m&=k,m))yes=1;return yes;}
static inline i32 Accept(u8*p) {i32 yes=0;if((u16)(SceneContext_InputGetNewKeys(p)&1)||(u16)(SceneContext_InputGetNewKeys(p)&8))yes=1;return yes;}
static inline i32 Busy(i32*p){i32 value=*p;return (-value|value)<0;}
static inline i32 Inc(u8*p,u8 *limit){i32 n=*p;u32 max=*limit;if(n<max){i32 r=n+1;*p=r;return r;}return 0;}
static inline i32 Dec(u8*p,i32 k){i32 n=p[k];if(n){n--;p[k]=n;return n;}return p[k+1];}
static inline void Attach(u8*p,i32 **slot){u8*o;void *vt;void *fn;i32 *obj;o=SceneContext_GetTaskQueue(p);vt=*(void **)(o+8);obj=*slot;fn=*(void **)((u8 *)vt+16);func_080D30CC(o,(i32)obj,fn);}
static inline void Rel(u8*a,i32 b,i32 c,i32 d){ScreenFade_StartTowardFull(a+12,b,c,d);} i32 func_08094C88(u8 *p) {
 struct {i16 val;i32 *own[1];SelRec rec;} local;
#define val local.val
#define own local.own
#define rec local.rec
 i32 result=0;
 i32 state=0;
 i32 done;
 i32 *obj;
 u8 *part;
 i32 i;
 i16 *cur;
 SceneContext_SetDisplayFlagAndWait(p);
 {i32 *slot=(i32*)(p+0x2e8);TilePaletteManager_PalettePool_ReleaseHandle(slot,slot[1]);slot[1]=TilePaletteManager_PalettePool_AllocHandle(slot);}
 {i32 *slot=(i32*)(p+0x308);TilePaletteManager_PalettePool_ReleaseHandle(slot,slot[1]);slot[1]=TilePaletteManager_PalettePool_AllocHandle(slot);}
 func_08097AC8(p);
 {i16 *q=(i16*)SceneContext_GetDisplayRegs((i32*)p);val=63;q[40]=63;}
 obj=func_080005D4(16);
 cur=(i16*)SceneContext_GetDisplayRegs((i32*)p);
 obj[0]=result;obj[1]=result;obj[2]=(i32)D_080E4FC0;part=(u8*)obj+12;
 ScreenFade_StateConstruct((void **)part,cur);own[0]=obj;
 ScreenFade_StartTowardZero(part,0x889,1,1);Attach(p,own);func_08095054(p);
 done=0;
 Loop:
 {
 SceneContext_UpdateFrame(p);SceneContext_InputUpdateKeys(p);
 switch((u8)state) {
 case 0: if(!Busy(own[0]))state=1;break;
 case 1: {u32 oldRow,oldCol;
 do{oldRow=p[0x366];oldCol=p[0x364];}while(0);
 if(Up(p)){p[0x366]=Inc(p+0x366,p+0x367);state=2;}
 else if(Down(p)){p[0x366]=Dec(p,0x366);state=2;}
 else if((u16)(SceneContext_InputGetRepeatKeys(p)&128)){p[0x364]=Inc(p+0x364,p+0x365);}
 else if((u16)(SceneContext_InputGetRepeatKeys(p)&64)){p[0x364]=Dec(p,0x364);}
 if(oldRow!=p[0x366])SoundManager_PlaySongById(p+0x94,202);
 else if(oldCol!=p[0x364])SoundManager_PlaySongById(p+0x94,203);
 if(Accept(p)){
 u8 *music;
 SelRec *r=&rec; SelRec *rr; u8 **h;
 r->first=0;r->n=0;r->valid=0;music=p+0x94;
 rr=(SelRec*)((u8*)r+HZ(p));
 {i32 i; h=(u8**)(p+0x8c); r=(SelRec*)((u8*)r+2); for(i=0;i<8;i++) ((i16*)r)[i]=0;}
 func_0809A3A8(*h+0x2214,rr,p[0x366]*8+p[0x364]);
 if(rr->valid){do{SoundManager_PlaySongById(music,197);}while(0);*(SelRec*)(p+0x334)=*rr;result=1;state=3;}
 else SoundManager_PlaySongById(music,199);
 } else if((u16)(SceneContext_InputGetNewKeys(p)&2)){SoundManager_PlaySongById(p+0x94,198);result=-1;state=3;}
 break;
 }case 2:func_08095054(p);state=1;break;
 case 3:Rel((u8*)own[0],0x889,1,1);Attach(p,own);state=4;break;
 case 4:if(!Busy(own[0]))done=1;break;
 }
 *(i16*)(p+0x360)=16;{i32 v=40+16*p[0x364];*(i16*)(p+0x362)=v;}func_08097EB4(p);
 }
 if(!done)goto Loop;
 {i32 *slot=(i32*)(p+0x2e8);TilePaletteManager_PalettePool_ReleaseHandle(slot,slot[1]);slot[1]=0;}
 {i32 *slot=(i32*)(p+0x308);TilePaletteManager_PalettePool_ReleaseHandle(slot,slot[1]);slot[1]=0;}
 {i32 ret=result; result=0; if(own[0])func_080D30CC(own[0],3,*(void **)(own[0][2]+12));
 return ret;}
}
