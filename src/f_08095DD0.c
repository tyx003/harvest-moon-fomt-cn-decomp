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
extern u8 D_080E4FC0[],D_081005D8[],D_08100948[],D_083ED9FC[];
void *func_080005D4(u32);
u8 *SceneContext_GetDisplayRegs(void*);
u8 *func_0800DFB4(void*);
void func_08050B54(void*,void*,i32,i32);
u32 func_08050C24(u8**,u32);
void func_08050B18(void*,void*);
void *TilePaletteManager_PalettePool_AllocHandle(void*);
void TilePaletteManager_PalettePool_ReleaseHandle(void*,void*);
void SceneContext_SetDisplayFlagAndWait(void*);
void SceneContext_UpdateFrame(void*);
void SceneContext_InputUpdateKeys(void*);
u32 SceneContext_InputGetRepeatKeys(void*);
u32 SceneContext_InputGetNewKeys(void*);
u8 *SceneContext_GetTaskQueue(void*);
void SoundManager_PlaySongById(void*,i32);
void ScreenFade_StateConstruct(void*,void*);
void ScreenFade_StartTowardZero(void*,i32,i32,i32);
void ScreenFade_StartTowardFull(void*,i32,i32,i32);
void func_080D30CC(void*,i32,void*);
u32 func_080D3330(void*);
void func_080D314C(void*,void*,u32);
void func_0800EFCC(void*);
u8 func_0800F04C(void*);
u8 func_0800F0FC(void*);
i32 func_0800F07C(void*);
void func_0800F084(void*,void*);
u8 func_0800F0C8(void*);
u8 *func_0800DC98(void*);
u8 *func_0800DF38(void*);
u8 *func_0800DDB4(void*);
u16 func_0800DCC0(void*);
u8 func_0800DF90(void*);
u16 func_0800DF64(void*);
i32 func_0800DC94(void*);
i32 func_0800DF34(void*);


void func_08099120(void*);
void func_08096644(void*);
void func_080969A4(void*,void*,i32,i32);
void func_08096A70(void*,void*);
void func_08096BD0(void*,void*);
void func_080CAB14(i32,i32,void*,u16,i32);
void func_080995B0(void*);
void func_080CD0B0(void*);
void func_080977F4(void*);
static inline u8 *makeMenu(u8 *p){u8 *created,*q;created=func_080005D4(16);q=SceneContext_GetDisplayRegs(p);*(u32*)created=0;*(u32*)(created+4)=0;*(void**)(created+8)=D_080E4FC0;ScreenFade_StateConstruct(created+12,q);return created;}
static inline void dispatch(u8 *p,u8 **slot) { u8 *vt; u8 *a; void *fn; vt=*(u8 **)(p+8); a=*slot; fn=*(void **)(vt+16); func_080D30CC(p,(i32)a,fn); }
static inline i32 busy(u32 *p) {u32 v;v=*p;return (i32)(-v | v);}
static inline void destroy2(u8 *o){if(o) func_080D30CC(o,3,*(void **)(*(u8 **)(o+8)+12));}
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct {u32 a,b;} Handle;
#define KAND2(x,k) ({u32 x_=(x); x_&=(k); x_;})
static inline void cpy2(u8 *dst,u8 *s1,u8 *src,u32 max,i32 z){u32 len=func_080D3330(s1);if(len>max)len=max;func_080D314C(dst,src,len);dst[len]=z;}
static inline void Fade(u8 *base,i32 key,i32 mode){ScreenFade_StartTowardFull(base+12,key,mode,1);}
static inline void FadeIn(u8 *base,i32 key,i32 mode){ScreenFade_StartTowardZero(base+12,key,mode,1);}
static inline void cpyn(u8 *dst,u8 *src,u32 max,i32 z){u32 len=func_080D3330(src);if(len>max)len=max;func_080D314C(dst,src,len);dst[len]=z;}
static inline void catn(u8 *dst,u8 *src){u32 n,len,l0;u8 *end;l0=func_080D3330(dst);end=dst+l0;n=127-l0;if(n){len=func_080D3330(src);if(len>n)len=n;func_080D314C(end,src,len);end[len]=0;}}
typedef struct {i32 v; struct{u8 q[3];} e_[0];} Item;
typedef struct {u8 x,y,z,w;} Pos;
extern const Pos D_08118A20[];
#define T D_08118A20
typedef struct {u8 pad[0x2ba4]; u8 v[3];} Bits;
typedef struct {u8 pad[0x2ba7]; u8 v[9];} Bits7;
typedef struct {u8 pad[0x34a]; u16 v[8];} Ids;
typedef struct {u8 pad[0x2bb0]; u32 v[8];} Slots;
#define F16(p,o) (((struct{u8 pad_[o]; u16 v_;}*)(p))->v_)
#define F8(p,o) (((struct{u8 pad_[o]; u8 v_;}*)(p))->v_)

i32 func_08095DD0(u8 *p) {
    u8 text[128];
    volatile u16 mask;
    u8 * volatile owner;
    Item item;
    u8 temp[4],temp2[4];
    u8 a,b,c,d,e;
    i32 result;
    i32 state; i32 sw; i32 ret;
    i32 col,row,saved,previous;
    i32 done;
    i32 i,n,k,valid,mode,j;
    u32 len,space;
    u8 *q,*name,*dest;
    Handle *h;
    u16 id;
    result=0;
    state=0;
    text[0]=result;
    SceneContext_SetDisplayFlagAndWait(p);
    {Handle *h=(Handle*)(p+0x2e8); TilePaletteManager_PalettePool_ReleaseHandle(h,(void*)h->b); h->b=(u32)TilePaletteManager_PalettePool_AllocHandle(h);}
    {Handle *h=(Handle*)(p+0x320); TilePaletteManager_PalettePool_ReleaseHandle(h,(void*)h->b); h->b=(u32)TilePaletteManager_PalettePool_AllocHandle(h);}
    {Handle *h=(Handle*)(p+0x308); TilePaletteManager_PalettePool_ReleaseHandle(h,(void*)h->b); h->b=(u32)TilePaletteManager_PalettePool_AllocHandle(h);}
    func_08099120(p);
    {u16 *regs=(u16*)SceneContext_GetDisplayRegs(p);*&mask=63;regs[40]=63;}
    owner=makeMenu(p);
    B(p,0x2b90)=result;
    func_08096644(p);
    col=0; row=1; saved=0; previous=-1;
    H(p,0x362)=200;
    {u8 *base=owner;i32 key=0x889;FadeIn(base,key,1);}
    dispatch(SceneContext_GetTaskQueue(p),(u8**)&owner);
    B(p,0x33d2)=2;
    done=0; ret=0;
    do {
        SceneContext_UpdateFrame(p);
        SceneContext_InputUpdateKeys(p);
        sw=state;
        switch(sw) {
        case 0:
            if(busy((u32*)owner)>=0) state=1;
            break;
        case 1:
            valid=0;
            do {
                mode=0;
                if(({ u32 kk = SceneContext_InputGetRepeatKeys(p)>>8; u32 r = 2; do { r &= kk; } while (0); r; }) || ({ u32 kk = SceneContext_InputGetRepeatKeys(p)>>8; u32 r = 1; do { r &= kk; } while (0); r; })) mode=1;
                if(mode) { col=col<=3?4:0; row=1; SoundManager_PlaySongById(p+0x94,203); }
                else if((u8)SceneContext_InputGetRepeatKeys(p)&16) { i32 t; if(col<=6){t=col+1;mode=1;} else t=0; col=t; saved=t; SoundManager_PlaySongById(p+0x94,203); }
                else if((u8)SceneContext_InputGetRepeatKeys(p)&32) { i32 t; if(col>0){t=col-1;mode=1;} else t=7; col=t; saved=t; SoundManager_PlaySongById(p+0x94,203); }
                else if((u8)SceneContext_InputGetRepeatKeys(p)&128) {
                    row++;
                    if(row>2) {
                        row=0;
                        if(col>3) {
                            F8(p,0x2b90)=B(p,0x2b90)<=7?++B(p,0x2b90):0;
                            func_08096644(p);
                            if(!B(p,0x2b90)){saved=col;col=4;}
                        }
                    } else if(!B(p,0x2b90)&&row==1) {
                        n=W(p,0x2ba0); col=saved;
                        if(n<=3&&n<=saved-4) col=n+3;
                    }
                    SoundManager_PlaySongById(p+0x94,203);
                }
                else if((u8)SceneContext_InputGetRepeatKeys(p)&64) {
                    row--;
                    if(row<0) {
                        row=2;
                        if(col>3) {
                            F8(p,0x2b90)=B(p,0x2b90)?--B(p,0x2b90):8;
                            func_08096644(p);
                            if(!B(p,0x2b90)) {
                                n=W(p,0x2ba0);col=saved;
                                if(n<=3&&n<=saved-4) col=n+3;
                            } else col=saved;
                        }
                    } else if(col>3&&!B(p,0x2b90)&&!row) {saved=col;col=4;}
                    SoundManager_PlaySongById(p+0x94,203);
                }
                if((((Bits*)p)->v[row]>>(7-col))&1) valid=1;
            } while(!valid);
            i=row?((row-1)*4+(col&3)+1):0;
            F16(p,0x360)=120*((col&4)>>2)+T[i].x;
            F16(p,0x362)=T[i].y;
            n=B(p,0x2b90)*8+row*3+col;
            if(previous!=n) {
                previous=n;
                if(row) {
                    func_0800EFCC(&item);
                    if(col>3) do{func_080969A4(p,&item,B(p,0x2b90),i-1);}while(0);
                    else item.v=W(p,0x2bac+i*4);
                    if(!(k=func_0800F04C(&item))) {
                        if(func_0800F0FC(&item)) {
                            if(!func_0800F07C(&item)) {
                                func_0800F084(temp,&item);{u8 *s=func_0800DC98(temp);name=s;cpy2(text,s,name,127,k);}
                            } else { a=func_0800F0C8(&item);{u8 *s=func_0800DF38(&a);name=s;cpy2(text,s,name,127,k);} }
                            catn(text,D_08100948);
                            name=text;
                        } else if(!func_0800F07C(&item)) {
                            func_0800F084(temp,&item);name=func_0800DDB4(temp);
                        } else { b=func_0800F0C8(&item);name=func_0800DFB4(&b); }
                    } else name=0;
                if(name) {func_08050C24((u8**)(p+0x80),4);func_08050B54(p+0x80,name,0,0);}
                else goto none;
                } else { none: func_08050B18(p+0x80,D_081005D8); }
            }
            if((u8)SceneContext_InputGetNewKeys(p)&1) {
                if(row) {
                i=(row-1)*4+(col&3);
                if(col>3) {
                    func_0800EFCC(&item);
                    func_080969A4(p,&item,B(p,0x2b90),i);
                    if(!((((Bits7*)p)->v[B(p,0x2b90)]>>i)&(1+HZ(i)))) {
                    for(i=0;i<=7;i++) {
                        if(func_0800F04C(p+(i*4+0x2bb0))) break;
                    }
                    if(i<=7) {
                    if(!func_0800F04C(&item)) {
                    if(!func_0800F0FC(&item)) {
                    if(!func_0800F07C(&item)){
                        func_0800F084(temp2,&item);id=func_0800DCC0(temp2);
                        W(p,0x2bb0+i*4)=item.v;
                        func_080CAB14(W(p,0x78),i,D_083ED9FC,id,1);
                        func_08096A70(p,&item);
                        SoundManager_PlaySongById(p+0x94,197);
                    }else{
                        c=func_0800F0C8(&item);
                        if(func_0800DF90(&c)) {
                        d=func_0800F0C8(&item);id=func_0800DF64(&d);
                        W(p,0x2bb0+i*4)=item.v;
                        func_080CAB14(W(p,0x78),i,D_083ED9FC,id,1);
                        func_08096A70(p,&item);
                        SoundManager_PlaySongById(p+0x94,197);
                        } else SoundManager_PlaySongById(p+0x94,199);
                    }
                    } else SoundManager_PlaySongById(p+0x94,199);
                    } else SoundManager_PlaySongById(p+0x94,199);
                    } else SoundManager_PlaySongById(p+0x94,199);
                    } else {
                        do{func_08096BD0(p,&item);}while(0);SoundManager_PlaySongById(p+0x94,197);
                    }
                }else{
                    q=p+(i*4+0x2bb0);
                    if(!func_0800F04C(q)) {
                    func_08096BD0(p,q);
                    func_08050B18(p+0x80,D_081005D8);
                    SoundManager_PlaySongById(p+0x94,197);
                    } else SoundManager_PlaySongById(p+0x94,199);
                }
                } else SoundManager_PlaySongById(p+0x94,199);
            } else if((u8)SceneContext_InputGetNewKeys(p)&2) {
                result=2;state=3;
                func_08050B18(p+0x80,D_081005D8);
                SoundManager_PlaySongById(p+0x94,198);
            } else if((u8)SceneContext_InputGetNewKeys(p)&8) {
                {i32 cnt;
                cnt=0;B(p,0x35c)=0;
                for(j=0;j<=7;j++){
                    q=p+j*4+0x2bb0;
                    if(!func_0800F04C(q)){
                        if(!func_0800F07C(q)){
                            func_0800F084(&item,q); ((Ids*)p)->v[cnt]=func_0800DC94(&item)+1;
                        } else {e=func_0800F0C8(q);((Ids*)p)->v[cnt]=func_0800DF34(&e)+172;}
                        B(p,0x35c)|=1<<cnt;
                        cnt++;
                    }
                }
                if(cnt) {
                    for(;cnt<=7;cnt++) H(p,0x34a+cnt*2)=0;
                    func_08050B18(p+0x80,D_081005D8);
                    result=1;state=3;
                    SoundManager_PlaySongById(p+0x94,197);
                }else{
                    {u16 *cnt=(u16*)(p+0x33d4); u32 zero=HZ(cnt); *cnt=10; p[0x33d2]=zero;}
                    SoundManager_PlaySongById(p+0x94,199);state=2;
                }}
            }
            break;
        case 2:
            if((i8)B(p,0x33d2)==2){previous=-1;state=1;}
            break;
        case 3:
            {u8 *base=owner;i32 key=0x889;Fade(base,key,1);}
            dispatch(SceneContext_GetTaskQueue(p),(u8**)&owner);
            state=4;
            break;
        case 4:
            if(busy((u32*)owner)>=0)done=1;
            break;
        }
        func_080995B0(p);func_080CD0B0(p);func_080977F4(p);
    }while(!done);
    {Handle *h=(Handle*)(p+0x2e8); TilePaletteManager_PalettePool_ReleaseHandle(h,(void*)h->b); h->b=0;}
    {Handle *h=(Handle*)(p+0x320); TilePaletteManager_PalettePool_ReleaseHandle(h,(void*)h->b); h->b=0;}
    {Handle *h=(Handle*)(p+0x308); TilePaletteManager_PalettePool_ReleaseHandle(h,(void*)h->b); h->b=0;}
    sw=0;
    ret=result;
    destroy2(owner);
    return ret;
}
