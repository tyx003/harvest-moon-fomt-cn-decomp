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

#define W(p,o) (*(i32*)((u8*)(p)+(o)))
#define H(p,o) (*(u16*)((u8*)(p)+(o)))
#define B(p,o) (*((u8*)(p)+(o)))
extern u8 D_080E4FC0[],D_081005D8[],D_081008FC[],D_0810090C[],D_08100BA0[];
void *func_080005D4(u32);
void *TilePaletteManager_PalettePool_AllocHandle(void*);
void TilePaletteManager_PalettePool_ReleaseHandle(void*,void*);
void SceneContext_SetDisplayFlagAndWait(void*);
void SceneContext_UpdateFrame(void*);
void SceneContext_InputUpdateKeys(void*);
u32 SceneContext_InputGetRepeatKeys(void*);
u32 SceneContext_InputGetNewKeys(void*);
u8 *SceneContext_GetDisplayRegs(void*);
u8 *SceneContext_GetTaskQueue(void*);
void SoundManager_PlaySongById(void*,i32);
void ScreenFade_StateConstruct(void*,void*);
void ScreenFade_StartTowardZero(void*,i32,i32,i32);
void ScreenFade_StartTowardFull(void*,i32,i32,i32);
void func_080D30CC(void*,i32,void*);
void func_08050C24(void*,i32);
void func_08050B54(void*,void*,i32,i32);
void func_08050B18(void*,void*);
void func_080987B0(void*,void*);
void func_08098AD8(void*,i32);
void func_08098C18(void*,u32,u32,i32);
void func_080CD0B0(void*);
static inline u8 *makeMenu(u8 *p,i32 z){u8 *created,*q;created=func_080005D4(16);q=SceneContext_GetDisplayRegs(p);*(u32*)created=z;*(u32*)(created+4)=z;*(void**)(created+8)=D_080E4FC0;ScreenFade_StateConstruct(created+12,q);return created;}
static inline void dispatch(u8 *p,u8 **slot) { u8 *vt; u8 *a; void *fn; vt=*(u8 **)(p+8); a=*slot; fn=*(void **)(vt+16); func_080D30CC(p,(i32)a,fn); }
static inline i32 busy(u32 *p) {u32 v;v=*p;return (i32)(-v | v);}
static inline void destroy2(u8 *o){if(o) func_080D30CC(o,3,*(void **)(*(u8 **)(o+8)+12));}
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct {u32 a,b;} Handle;
static inline void Fade(u8 *base,i32 key,i32 mode){ScreenFade_StartTowardFull(base+12,key,mode,1);}
static inline void FadeIn(u8 *base,i32 key,i32 mode){ScreenFade_StartTowardZero(base+12,key,mode,1);}
typedef struct {u8 x,y,z,w;} Pos;
extern const Pos D_08118A20[];
#define T D_08118A20
#define F16(p,o) (((struct{u8 pad_[o]; u16 v_;}*)(p))->v_)
typedef struct {u16 bits:12;u16 rest:4;} __attribute__((packed,aligned(2))) MenuBits;
#define MB(p) ((MenuBits*)((u8*)(p)+0x35A))

i32 func_08095860(u8 *p) {
    volatile u16 mask;
    u8 * volatile owner;
    i32 result;
    i32 state; i32 sw; i32 ret;
    i32 x,y,subsel,mode,last;
    i32 done;
    i32 i;
    result=0;
    state=0;
    SceneContext_SetDisplayFlagAndWait(p);
    {Handle *h=(Handle*)(p+0x320); TilePaletteManager_PalettePool_ReleaseHandle(h,(void*)h->b); h->b=(u32)TilePaletteManager_PalettePool_AllocHandle(h);}
    {Handle *h=(Handle*)(p+0x308); TilePaletteManager_PalettePool_ReleaseHandle(h,(void*)h->b); h->b=(u32)TilePaletteManager_PalettePool_AllocHandle(h);}
    func_080987B0(p,p+0x348);
    {u16 *regs=(u16*)SceneContext_GetDisplayRegs(p);*&mask=63;regs[40]=63;}
    {u8 *c=makeMenu(p,result);owner=c;{u8 *base=c;i32 key=0x889;FadeIn(base,key,1);}}
    dispatch(SceneContext_GetTaskQueue(p),(u8**)&owner);
    x=0; y=0; subsel=0; mode=0; last=-1;
    H(p,0x362)=200;
    done=0; ret=0;
    do {
        SceneContext_UpdateFrame(p);
        SceneContext_InputUpdateKeys(p);
        sw=state;
        switch(sw) {
        case 0:
            if(busy((u32*)owner)>=0) state=1;
            break;
        case 1: {
            i32 ox=x,oy=y;
            if((u8)SceneContext_InputGetRepeatKeys(p)&16) { i32 t; if(x<3){t=x;t++;} else t=0; x=t; }
            else if((u8)SceneContext_InputGetRepeatKeys(p)&32) { i32 t; if(x>0){t=x;t--;} else t=3; x=t; }
            else {
                i32 toggle=0;
                if(((u8)SceneContext_InputGetRepeatKeys(p)&128)||((u8)SceneContext_InputGetRepeatKeys(p)&64)) toggle=1;
                if(toggle) y^=1;
            }
            if(ox!=x||oy!=y) SoundManager_PlaySongById(p+0x94,203);
            i=y*4+x;
            F16(p,0x360)=T[i+1].x;
            F16(p,0x362)=T[i+1].y;
            if(last!=i) {
                last=i;
                if((H(p,0x330)>>i)&1) {
                    if(i!=7){u8 *str=D_08100BA0+i*11;func_08050C24(p+0x80,4);func_08050B54(p+0x80,str,0,0);}
                    else {u8 *str=D_081008FC;func_08050C24(p+0x80,4);func_08050B54(p+0x80,str,0,0);}
                } else func_08050B18(p+0x80,D_081005D8);
            }
            if((u8)SceneContext_InputGetNewKeys(p)&1) {
                { if((H(p,0x330)>>i)&1) {
                    if(i!=7) {u32 b=MB(p)->bits; u32 m=1; m<<=i; MB(p)->bits=b^m;}
                    else {mode=1;state=2;}
                    SoundManager_PlaySongById(p+0x94,197);
                } else SoundManager_PlaySongById(p+0x94,199);}
            } else if((u8)SceneContext_InputGetNewKeys(p)&2) {
                if(MB(p)->bits) {
                    if(i!=7) {
                        {u32 b=MB(p)->bits; u32 m=1; m<<=i; if(b&m) MB(p)->bits=b&~m;
                        else MB(p)->bits=0;}
                        SoundManager_PlaySongById(p+0x94,197);
                    } else SoundManager_PlaySongById(p+0x94,199);
                } else {
                    SoundManager_PlaySongById(p+0x94,198);
                    result=2;state=5;
                    func_08050B18(p+0x80,D_081005D8);
                }
            } else if((u8)SceneContext_InputGetNewKeys(p)&8) {
                SoundManager_PlaySongById(p+0x94,197);
                state=3;
            }
            break;
        }
        case 2: {
            i32 old=subsel;
            if((u8)SceneContext_InputGetRepeatKeys(p)&128) { i32 t; if(subsel<4){t=subsel;t++;} else t=0; subsel=t; }
            else if((u8)SceneContext_InputGetRepeatKeys(p)&64) { i32 t; if(subsel>0){t=subsel;t--;} else t=4; subsel=t; }
            else if((u8)SceneContext_InputGetRepeatKeys(p)&16) { subsel+=2; if(subsel>4) subsel-=5; }
            else if((u8)SceneContext_InputGetRepeatKeys(p)&32) { subsel-=2; if(subsel<0) subsel+=5; }
            if(old!=subsel) SoundManager_PlaySongById(p+0x94,203);
            F16(p,0x360)=144;
            F16(p,0x362)=subsel*16+24;
            if((u8)SceneContext_InputGetNewKeys(p)&1) { {u32 b=MB(p)->bits; i32 sh=subsel+7; u32 m=1; m<<=sh; MB(p)->bits=b^m;} SoundManager_PlaySongById(p+0x94,197); }
            if((u8)SceneContext_InputGetNewKeys(p)&2) { mode=0; state=1; SoundManager_PlaySongById(p+0x94,198); }
            break;
        }
        case 3:
            {u8 *str=D_0810090C;func_08050C24(p+0x80,4);func_08050B54(p+0x80,str,0,0);}
            state=4;
            break;
        case 4: {
            i32 pressed=0;
            if(((u8)SceneContext_InputGetNewKeys(p)&1)||((u8)SceneContext_InputGetNewKeys(p)&2)) pressed=1;
            if(pressed) {
                SoundManager_PlaySongById(p+0x94,197);
                func_08050B18(p+0x80,D_081005D8);
                result=1;state=5;
            }
            break;
        }
        case 5:
            {u8 *base=owner;i32 key=0x889;Fade(base,key,1);}
            dispatch(SceneContext_GetTaskQueue(p),(u8**)&owner);
            state=6;
            break;
        case 6:
            if(busy((u32*)owner)>=0)done=1;
            break;
        }
        ret=mode; func_08098AD8(p,ret);
        func_08098C18(p,MB(p)->bits,0,ret);
        func_080CD0B0(p);
    }while(!done);
    {Handle *h=(Handle*)(p+0x320); TilePaletteManager_PalettePool_ReleaseHandle(h,(void*)h->b); h->b=0;}
    {Handle *h=(Handle*)(p+0x308); TilePaletteManager_PalettePool_ReleaseHandle(h,(void*)h->b); h->b=0;}
    sw=0;
    ret=result;
    destroy2(owner);
    return ret;
}
