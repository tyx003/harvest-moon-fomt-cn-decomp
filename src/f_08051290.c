/* HMcn semantic names: generated ABI aliases */
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetHeldKeys func_080088CC
#define SceneContext_InputGetNewKeys func_080088D4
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

extern void *func_080005D4(i32);
extern void SceneContext_SetDisplayFlagAndWait(void*),SceneContext_UpdateFrame(void*),SceneContext_InputUpdateKeys(void*),func_0805147C(void*),func_08051B00(void*);
extern void ScreenFade_StateConstruct(void*,void*),ScreenFade_StartTowardZero(void*,i32,i32,i32),ScreenFade_StartTowardFull(void*,i32,i32,i32),SoundManager_PlaySongById(void*,i32);
extern void *SceneContext_GetDisplayRegs(),*SceneContext_GetTaskQueue();
extern int SceneContext_InputGetHeldKeys(),SceneContext_InputGetNewKeys();
extern u8 D_080E4FC0[];
typedef struct Obj515 {i32 a,b;u8 *vt;u32 member;} Obj515;
static inline void set515(u8 *q,u16 *tmp,u16 v,int off){*(volatile u16*)tmp=v;*(u16*)(q+off)=v;}
static inline void dispatch515(u8 *q,void *p){((void(*)(void*,void*))(*(void***)(q+8))[4])(q,p);}
/* func_08051290: runs the volume-adjust modal scene to completion and returns a null owner.
 * Setup: enter the scene (func_0800872C), display regs +80 := 63, allocate a 16-byte anim object
 * (vtable D_080E4FC0, anim handle at +12 bound via func_08009308), build the scene sprites
 * (func_0805147C), start anim/effect 2185 on it and attach it to the activity holder at
 * *(scene)+0x494 (vtable slot 4).
 * Loop (state at scene+0x8BC, one func_080087D0 frame + func_080088C0 per pass, func_08051B00
 * after each):
 *   0: wait until the anim object reports idle (its busy word t.obj->a == 0), then go to 1.
 *   1: slider: held 0x80 raises scene+0x8B8 by 4 (clamped to 32), held 0x40 lowers by 4
 *      (clamped to 0); B/START (pressed 2|8) plays song 198 on the scene song slot (scene+0x12)
 *      and goes to 2. The value at scene+0x8B8 is mirrored to *(u16*)(dispRegs+22) every frame.
 *   2: stop anim 2185 (func_08009380), detach it, go to 3.
 *   3: wait until the anim object reports idle again, then finish.
 * Tail: clears the owner transfer (t.tmp/t.ptr/aux) and destroys the leftover temporary (vtable
 * slot 2, arg 3) and the anim object (vtable slot 3, arg 3) if set. */
void *func_08051290(void **out,u8 *scene){
 struct {u16 value;Obj515 *obj;void *tmp;void **ptr;void *aux;} t;
 Obj515 *o;Obj515 *ownedAnim;struct {void **ptr;void *aux;} *moveRef;void **savedPtr;u16 *regTile;u8 *dtorObj;u8 heldBits;int finished,confirmPressed;
 SceneContext_SetDisplayFlagAndWait(scene);{u8 *regs;regs=SceneContext_GetDisplayRegs(scene);set515(regs,&t.value,63,80);}
 o=func_080005D4(16);{u8 *regs;regs=SceneContext_GetDisplayRegs(scene);o->a=0;o->b=0;o->vt=D_080E4FC0;ScreenFade_StateConstruct(&o->member,regs);}t.obj=o;
 func_0805147C(scene);{u32 id;Obj515 *cur;cur=t.obj;id=2185;ScreenFade_StartTowardZero(&cur->member,id,1,1);}
 {u8 *v;void **vt;v=SceneContext_GetTaskQueue(scene);vt=*(void***)(v+8);((void(*)(void*,void*))vt[4])(v,t.obj);}
 *(i32*)(scene+2236)=0;do{do{finished=0;}while(0);}while(0);do{savedPtr=&t.tmp;}while(0);moveRef=(void*)&t.ptr;
 do{
 SceneContext_UpdateFrame(scene);SceneContext_InputUpdateKeys(scene);
 switch(*(i32*)(scene+2236)){
 case 0:if((i32)(-t.obj->a|t.obj->a)>=0)*(i32*)(scene+2236)=1;break;
 case 1:
 heldBits=(u8)SceneContext_InputGetHeldKeys(scene)&128;
 if(heldBits){*(i16*)(scene+2232)+=4;if(*(i16*)(scene+2232)>32)*(i16*)(scene+2232)=32;}
 else if((u8)(SceneContext_InputGetHeldKeys(scene)&64)){*(i16*)(scene+2232)-=4;if(*(i16*)(scene+2232)<0)*(i16*)(scene+2232)=heldBits;}
 confirmPressed=0;if((u8)(SceneContext_InputGetNewKeys(scene)&2)||(u8)(SceneContext_InputGetNewKeys(scene)&8))confirmPressed=1;
 if(confirmPressed){SoundManager_PlaySongById(scene+12,198);*(i32*)(scene+2236)=2;}
 {u8 *regs;regs=SceneContext_GetDisplayRegs(scene);regTile=&t.value;*regTile=*(u16*)(scene+2232);*(u16*)(regs+22)=*regTile;}break;
 case 2:ScreenFade_StartTowardFull(&t.obj->member,2185,1,1);{u8 *v;void **vt;v=SceneContext_GetTaskQueue(scene);vt=*(void***)(v+8);((void(*)(void*,void*))vt[4])(v,t.obj);}*(i32*)(scene+2236)=3;break;
 case 3:if((i32)(-t.obj->a|t.obj->a)>=0)do{finished=1;}while(0);break;
 }
 func_08051B00(scene);
 }while(!finished);
 t.tmp=0;t.ptr=savedPtr;moveRef->aux=0;*savedPtr=0;do{*out=0;}while(0);
 if(t.tmp){dtorObj=t.tmp;((void(*)(void*,int))(*(void***)dtorObj)[2])(dtorObj,3);}
 if(t.obj){ownedAnim=t.obj;((void(*)(void*,int))((void**)ownedAnim->vt)[3])(ownedAnim,3);}
 return out;
}
