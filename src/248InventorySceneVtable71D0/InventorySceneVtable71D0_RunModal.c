/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Release func_0800718C
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_InputGetRepeatKeys func_080088DC
#define SceneContext_GetTransferQueue func_08008918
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
typedef struct __attribute__((packed)){u8 value;u8 empty[0];} Flag909;
typedef struct {u32 ptr; Flag909 flag;} CallArgs909;
#define P(p,o) (*(void **)((u8 *)(p)+(o)))
#define W(p,o) (*(i32 *)((u8 *)(p)+(o)))
#define B(p,o) (*(u8 *)((u8 *)(p)+(o)))
#define H(p,o) (*(i16 *)((u8 *)(p)+(o)))

extern void *func_080005D4(i32);                            
extern void func_08000608(void *);                             
extern void TilePaletteManager_PalettePool_Release(void *, i32);                        
extern void TilePaletteManager_PalettePool_ReleaseHandle(void *, i32);                        
extern void TilePaletteManager_Unresolved_080079F0(void *, i32);                        
extern void TilePaletteManager_TilePool_ReleaseHandle(void *, i32);                        
extern void SceneContext_SetDisplayFlagAndWait(void *);                                   
extern void SceneContext_UpdateFrame(void *);                             
extern void SceneContext_InputUpdateKeys(void *);                             
extern i32 SceneContext_InputGetNewKeys(void *);                           
extern u32 SceneContext_InputGetRepeatKeys(void *);                           
extern i32 SceneContext_GetTransferQueue(void *);                           
extern void *SceneContext_GetDisplayRegs(void *);                         
extern void *SceneContext_GetTaskQueue(void *);                         
extern void SoundManager_PlaySongById(void *, i32);                        
extern void ScreenFade_StateConstruct(void *, void *);                     
extern void ScreenFade_StartTowardZero(void *, i32, i32, i32);              
extern void ScreenFade_StartTowardFull(void *, i32, i32, i32);              
extern i32 func_0800F5D8(i32);                              
extern void func_0808E90C(void *, i32);                        
extern void func_0808E9DC(void *, i32);                        
extern void func_0808EA70(void *);                             
extern void func_0808EA8C(void *);                             
extern void func_0808EAA8(void *, i32);                        
extern i32 func_0808EBC0(void *, i32, i32);                 
extern i32 func_0808F2C4(void *, i32, i32);                 
extern void func_0809040C(void *, i32);                        
extern u8 *func_080CA7D4(u8 *, i32, i32, u32, i32, Flag909);  
extern void func_080CA8A0(void *);                             
extern u8 *func_080CB96C(u8 *, i32, i32, u32, i32, Flag909);  
extern void func_080CBB20(void *);                             
extern void *func_080CD1C0(void *, void *, i32);            
extern void func_080CD254(void *);                             
extern void func_080CD318(void *);                             
extern void func_080CD410(void *);                             
extern void func_080CD4E0(void *);                             
extern void func_080CD58C(void *);                             
extern void func_080CDAA4(void *);                             
extern void func_080CDAD4(void *);                             
extern void *func_080CDB0C(void *, void *);                   
extern void func_080CDBEC(void *, i32);                           
extern void func_080CDDA8(void *);                             
extern void *func_080CE410(void *, void *);                 
extern void func_080CE494(void *, i32, i32);                   
extern void func_080CE4E0(void *);                             
extern i32 func_080CE860(void *);                           
extern i32 func_080CE864(void *);                           
static inline void call909(void *p,i32 a,void *fn) { ((void (*)(void *,i32))fn)(p,a); }                

static inline void replace909(void **slot, void *value) {
void *old;
old=*slot;
if(value!=old && old) call909(old,3,P(P(old,0x210),8));
*slot=value;
}
static inline void **replace94(void **p,void *n,void **volatile *save) { void *o=*p;*save=p;if(n!=o&&o)func_080CDBEC(o,3);*p=n;return p; }
typedef struct {void *p; struct{u8 q[3];} e[0];} Hold909;
static inline void repl94(void **p,void *n) { void *o=*p;if(n!=o&&o)func_080CDBEC(o,3);*p=n; }
static inline void repl8C(void **slot,void *value) {
    void *old=*slot;
    if (value!=old && old) {
        void *a;
        W(old,0x24) = 0x080E4E68;
        a = old + 0x1C;
        TilePaletteManager_PalettePool_ReleaseHandle(a, W(a,0x4));
        TilePaletteManager_PalettePool_Release(a, 2);
        a = a - 8;
        TilePaletteManager_TilePool_ReleaseHandle(a, W(a,0x4));
        TilePaletteManager_Unresolved_080079F0(a, 2);
        func_08000608(old);
    }
    *slot=value;
}
static inline void repl90(void **slot,void *value) {
    void *old=*slot;
    if (value!=old && old) {
        void *a;
        a = old + 0x74;
        TilePaletteManager_PalettePool_ReleaseHandle(a, W(a,0x4));
        TilePaletteManager_PalettePool_Release(a, 2);
        a = a - 8;
        TilePaletteManager_TilePool_ReleaseHandle(a, W(a,0x4));
        TilePaletteManager_Unresolved_080079F0(a, 2);
        W(old,0x4) = 0x080E4E68;
        func_08000608(old);
    }
    *slot=value;
}
static inline void setmask909(void *p,i16 *v) { H(p,0x50)=*v; }
void func_080904A0(void *arg0) {
    struct {i16 v; struct{u8 q[3];} e[0];} sp8;
    void *temp_r0_3;
    i32 temp_r0_8;
    i32 temp_r0_9;
    i32 temp_r1_4;
    i32 temp_r1_5;
    i32 temp_r1_7;
    i32 temp_r4;
    i32 temp_r4_7;
    i32 temp_r4_8;
    i32 temp_r4_9;
    i32 temp_r5;
    void *temp_r5_3;
    i32 temp_r5_7;
    i32 temp_r8;
    i32 var_r4;
    i32 var_r8;
    void *temp_r0;
    void *temp_r0_10;
    void *temp_r0_2;
    void *temp_r0_4;
    void *temp_r0_5;
    void *temp_r0_6;
    void *temp_r0_7;
    void *temp_r1;
    void *temp_r1_2;
    void *temp_r1_3;
    void *temp_r1_6;
    void *temp_r2;
    void *temp_r2_2;
    void *temp_r3;
    void *temp_r4_2;
    void *temp_r4_3;
    void *temp_r4_4;
    void *temp_r4_5;
    void *temp_r4_6;
    void *temp_r5_2;
    void *temp_r5_4;
    void *temp_r5_5;
    void *temp_r5_6;
    void *temp_r6;

    SceneContext_SetDisplayFlagAndWait(arg0);
    func_080CDAA4(arg0);
    temp_r8 = func_0800F5D8(W(arg0,0x100));
    temp_r6 = func_080005D4(0x29C);
    temp_r5 = SceneContext_GetTransferQueue(arg0);
    temp_r2 = SceneContext_GetTaskQueue(arg0);
    replace909((void **)(arg0+0x78),func_080CA7D4(temp_r6, temp_r5, (i32)temp_r2, temp_r8, 0x080FFAC4, (Flag909){1}));
    func_080CA8A0(P(arg0,0x78));
    func_0808E90C(arg0, temp_r8);
    temp_r5_2 = func_080005D4(0x32C);
    temp_r4 = SceneContext_GetTransferQueue(arg0);
    temp_r2_2 = SceneContext_GetTaskQueue(arg0);
    replace909((void **)(arg0+0x7C),func_080CB96C(temp_r5_2, temp_r4, (i32)temp_r2_2, 8, 0x080FFACC, (Flag909){0}));
    func_080CBB20(P(arg0,0x7C));
    repl94((void **)(arg0+0x94),func_080CDB0C(func_080005D4(0xC8), arg0));
    func_0808E9DC(arg0, W(P(arg0,0x94),0xBC));
    func_080CDDA8(P(arg0,0x94));
    repl8C((void **)(arg0+0x8C),func_080CD1C0(func_080005D4(0x8C), arg0, 1));
    repl90((void **)(arg0+0x90),func_080CE410(func_080005D4(0x88), arg0));
    func_0808EAA8(arg0, W(P(arg0,0x8C),0x4));
    {u16 *r = SceneContext_GetDisplayRegs(arg0); i16 *t = &sp8.v; *t = 0x3F; r[40] = 0x3F;}
    {
    Hold909 hold;
    temp_r4_6 = func_080005D4(0x10);
    temp_r1_3 = SceneContext_GetDisplayRegs(arg0);
    W(temp_r4_6,0x0) = 0;
    W(temp_r4_6,0x4) = 0;
    P(temp_r4_6,0x8) = (void *)(0x080E4FC0);
    temp_r5_6 = temp_r4_6 + 0xC;
    ScreenFade_StateConstruct(temp_r5_6, temp_r1_3);
    hold.p = temp_r4_6;
    ScreenFade_StartTowardZero(temp_r5_6, 0x889, 1, 1);
    temp_r0_7 = SceneContext_GetTaskQueue(arg0);
    call909(temp_r0_7, (i32)hold.p, P(P(temp_r0_7,0x8),0x10));
    var_r8 = 0;
    for(;;){
    SceneContext_UpdateFrame(arg0);
    SceneContext_InputUpdateKeys(arg0);
    func_080CDAD4(arg0);
    temp_r1_4 = W(hold.p,0x0);
    if ((i32) ((0 - temp_r1_4) | temp_r1_4) < 0) {
        continue;
    }
    if (var_r8 == 0) {
        temp_r5_7 = W(P(arg0,0x8C),0x4);
        temp_r0_8 = W(arg0,0x108);
        switch (temp_r0_8) {                        
        case 0:
            if ((u16)(SceneContext_InputGetRepeatKeys(arg0) & 0x40)) {
                temp_r0_9 = W(P(arg0,0x8C),0x4);
                if (temp_r0_9 > 9) {
                    if (temp_r0_9 <= 0xD) func_0808EA8C(arg0);
                }
                func_080CD254(P(arg0,0x8C));
                goto block_41;
            }
            if ((u16)(SceneContext_InputGetRepeatKeys(arg0) & 0x80)) {
                if ((i32) W(P(arg0,0x8C),0x4) > 0xD) {
                    func_0808EA70(arg0);
                }
                func_080CD318(P(arg0,0x8C));
                goto block_41;
            }
            if ((u16)(SceneContext_InputGetRepeatKeys(arg0) & 0x10)) {
                func_080CD4E0(P(arg0,0x8C));
                goto block_41;
            }
            if ((u16)(SceneContext_InputGetRepeatKeys(arg0) & 0x20)) {
                func_080CD410(P(arg0,0x8C));
                goto block_41;
            }
            var_r4 = 0;
            {u32 k, m; if ((k = SceneContext_InputGetRepeatKeys(arg0) >> 8, m = 1, m &= k) || (k = SceneContext_InputGetRepeatKeys(arg0) >> 8, m = 2, m &= k)) {
                var_r4 = 1;
            }}
            if (var_r4 != 0) {
                func_080CD58C(P(arg0,0x8C));
block_41:
                SoundManager_PlaySongById(arg0 + 0xC, 0xCB);
            } else if ((u16)(SceneContext_InputGetNewKeys(arg0) & 1)) {
                temp_r3 = P(arg0,0x90);
                if (B(temp_r3,0x84) == 0) {
                    temp_r1_5 = W(P(arg0,0x8C),0x4);
                    if (temp_r1_5 <= 8) {
                        func_080CE494(temp_r3, temp_r1_5, 0);
                    } else {
                        func_080CE494(temp_r3, temp_r1_5, W(P(arg0,0x94),0xBC));
                    }
                } else {
                    temp_r4_7 = W(P(arg0,0x8C),0x4);
                    if (temp_r4_7 == func_080CE860(temp_r3)) {
                        if ((func_080CE860(P(arg0,0x90)) > 9) && (temp_r4_8 = W(P(arg0,0x94),0xBC), (temp_r4_8 != func_080CE864(P(arg0,0x90))))) {
                            if ((func_0808F2C4(arg0, func_080CE860(P(arg0,0x90)), W(P(arg0,0x8C),0x4)) << 0x18) != 0) {
                                func_0808EAA8(arg0, W(P(arg0,0x8C),0x4));
                                SoundManager_PlaySongById(arg0 + 0xC, 0xC5);
                                ((i32(*)(void*))func_080CE4E0)(P(arg0,0x90));
                            } else {
                                goto block_56;
                            }
                        } else {
                            temp_r4_9 = func_080CE860(P(arg0,0x90));
                            if ((func_0808EBC0(arg0, temp_r4_9, func_080CE864(P(arg0,0x90))) << 0x18) != 0) {
                                goto block_55;
                            }
                            {u32 z=HZ(var_r8); if(z){var_r8=0;}}
                            goto block_56;
                        }
                    } else if ((func_0808F2C4(arg0, func_080CE860(P(arg0,0x90)), W(P(arg0,0x8C),0x4)) << 0x18) != 0) {
block_55:
                        func_0808EAA8(arg0, W(P(arg0,0x8C),0x4));
                        SoundManager_PlaySongById(arg0 + 0xC, 0xC5);
                        func_080CE4E0(P(arg0,0x90));
                    } else {
block_56:
                        SoundManager_PlaySongById(arg0 + 0xC, 0xC7);
                    }
                }
            } else if ((u16)(SceneContext_InputGetNewKeys(arg0) & 2)) {
                temp_r1_6 = P(arg0,0x90);
                if (B(temp_r1_6,0x84) != 0) {
                    func_080CE4E0(temp_r1_6);
                } else {
                    temp_r1_7 = W(hold.p,0x0);
                    if ((i32) ((0 - temp_r1_7) | temp_r1_7) >= 0) {
                        var_r8 = 1;
                        ScreenFade_StartTowardFull(hold.p + 0xC, 0x889, 1, 1);
                        temp_r0_10 = SceneContext_GetTaskQueue(arg0);
                        call909(temp_r0_10, (i32)hold.p, P(P(temp_r0_10,0x8),0x10));
                    }
                }
            } else if ((u16)(SceneContext_InputGetNewKeys(arg0) & 8)) {
                func_0809040C(arg0, W(P(arg0,0x8C),0x4));
            }
            if (temp_r5_7 == W(P(arg0,0x8C),0x4)) {

            } else {
                func_0808EAA8(arg0, W(P(arg0,0x8C),0x4));
            }
            break;
        case 1:
            if (W(arg0,0x88) != 3) {

            } else {
                func_0808EAA8(arg0, temp_r5_7);
                W(arg0,0x108) = var_r8;
            }
            break;
        }
        continue;
    }
    call909(hold.p, 3, P(P(hold.p,0x8),0xC));
    break;
    }
    }
}
