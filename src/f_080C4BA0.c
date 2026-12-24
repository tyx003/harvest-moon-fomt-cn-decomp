/* HMcn semantic names: generated ABI aliases */
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void SceneContext_UpdateFrame(void*);
void *SceneContext_GetInput(void*);
u16 *SceneContext_GetDisplayRegs(void*);
void *SceneContext_GetResourceQueue(void*);
void *SceneContext_GetTaskQueue(void*);
void *SceneContext_GetEvents(void*);
void func_0804E98C(i32,void*,i32);
i32 func_08050AC0(void*);
u32 func_08050AC8(void*,void*,void*,void*,void*,void*,void*);
void func_08050AE8(void*);
void func_08050B00(void*);
void func_08050B18(void*,void*);
void func_08050B64(void*);
void func_08050B70(void*);
void func_08050BE8(void*);
void func_080C2780(void*);
void func_080D314C(void*,void*,u32);
void func_080D3294(void*,void*);
typedef struct TextTen {u32 a;u32 b;u16 c;} TextTen;
/* control-code prefix, " Cleared with ", " points." in the game's text encoding */
extern u32 D_08107D38[];
extern u32 D_08107D44[];
static inline void CopyTen(TextTen *d,TextTen *s){*d=*s;}
static inline void SetReg(u16 *r,u16 *t,u16 v){*t=v;*r=*t;}
/* Run the scene's message window for one frame. */
static inline u32 UpdateWindow(u8 *p){void *m,*a,*b,*c,*d,*e;m=*(void**)(p+0x51c);a=SceneContext_GetInput(p);b=SceneContext_GetResourceQueue(p);c=SceneContext_GetDisplayRegs(p);d=SceneContext_GetTaskQueue(p);e=SceneContext_GetEvents(p);return func_08050AC8(m,a,b,c,d,e,p+0x814);}
static inline void DA0(void *m,u8 *t){func_08050B18(m,t);}
/* Minigame-results message state (runs while scene+0x89C == 1): builds
 * "<control codes> Cleared with <score> points." from the byte at scene+0x97C,
 * shows it in the message window, and ends the state once the window closes
 * (by button press, or automatically 120 frames after the text appears). */
void func_080C4BA0(u8 *p){
u8 number[8];u8 headCopy[10];u8 midCopy[18];u32 text[9];u16 temp;i32 frames,textPending;
u8 *clearPtr;i32 i,prevState;i32 clearZero;u8 unusedZero;u16 *tileValuePtr;u8 *updatePayload;
func_0804E98C(p[0x97c],number,0);
func_080D314C(headCopy,D_08107D38,10);
func_080D314C(midCopy,D_08107D44,18);
memcpy(text,D_08107D38,10);
memcpy(text,D_08107D38,10);
func_080D3294((u8 *)text,number);
func_080D3294((u8 *)text,D_08107D44);
frames=0;tileValuePtr=&temp;clearZero=0;
clearPtr=p+0x904;
for(i=24;i>=0;i--){clearPtr[0]=clearZero;clearPtr[1]=clearZero;clearPtr+=4;}
textPending=1;
{u16 *r=SceneContext_GetDisplayRegs(p);*tileValuePtr=0x1740;*r=*tileValuePtr;}
func_08050BE8(*(void**)(p+0x51c));
{void *m,*a,*b,*c,*d,*e;m=*(void**)(p+0x51c);a=SceneContext_GetInput(p);b=SceneContext_GetResourceQueue(p);c=SceneContext_GetDisplayRegs(p);d=SceneContext_GetTaskQueue(p);e=SceneContext_GetEvents(p);updatePayload=p+0x814;func_08050AC8(m,a,b,c,d,e,updatePayload);}
func_080C2780(p);
if(*(i32*)(p+0x89c)==1)do{
SceneContext_UpdateFrame(p);
prevState=func_08050AC0(*(void**)(p+0x51c));
{void *m,*a,*b,*c,*d,*e;u32 v;m=*(void**)(p+0x51c);a=SceneContext_GetInput(p);b=SceneContext_GetResourceQueue(p);c=SceneContext_GetDisplayRegs(p);d=SceneContext_GetTaskQueue(p);e=SceneContext_GetEvents(p);updatePayload=p+0x814;v=func_08050AC8(m,a,b,c,d,e,updatePayload);switch(v){
case 0:if(textPending==0)*(i32*)(p+0x89c)=2;else func_08050AE8(*(void**)(p+0x51c));break;
case 3:if(prevState==1){DA0(*(void**)(p+0x51c),(void *)text);func_08050B64(*(void**)(p+0x51c));textPending=0;}
case 1:case 2:case 4:case 5:case 6:
frames++;
if(frames>120){func_08050B70(*(void**)(p+0x51c));func_08050B00(*(void**)(p+0x51c));}
break;
}
}
func_080C2780(p);
}while(*(i32*)(p+0x89c)==1);
}
