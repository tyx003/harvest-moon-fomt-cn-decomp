/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#ifdef __cplusplus
extern "C" {
#undef NULL
#define NULL 0
#endif
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define F253(p,o) (*(u32*)((u8*)(p)+(o)))
typedef struct {u32 a,b,c;} Map253;
typedef struct {u16 x1,y1,x2,y2;} Rect253;
void SoundManager_PlaySongById(i32, i32);
i32 SoundManager_Unresolved_08008CD8(i32);
u32 func_08024F90(void *,void*,void*,i32,i32);
u32 func_08024FDC(void *,void*,void*,i32,i32);
u8 func_08025028(void *,void*,i32,void*);
u8 func_080ABAA8(void *,void *);
void func_080ABB5C(void*,void*,i32*,i32*,i32*,i32*);
i32 func_080D0680(i32, i32);
void sub_080D3964(void *, u32 **, i32, void *);

static inline u32 *Min253(u32 *a,u32 *b){return *a>*b ? b:a;}
static inline void DivStore253(u32 *dst,i32 v){*dst=func_080D0680(v,12);}
static inline void OffsetX253(Rect253 *p,i32 d){p->x1+=d;p->x2+=d;}
static inline void OffsetY253(Rect253 *p,i32 d){p->y1+=d;p->y2+=d;}
static inline void SetMoved253(i32 a,i32 b,i32 c,i32 d,i32 dx,i32 dy,Rect253 *out){out->x1=dx+a;out->y1=dy+b;out->x2=dx+c;out->y2=dy+d;}
#define Move253(out,in,dx,dy) ({Rect253 *ip=(in); SetMoved253((i16)ip->x1,(i16)ip->y1,(i16)ip->x2,(i16)ip->y2,(dx),(dy),(out));})
void func_08025100(void *arg0, i32 arg1, i32 arg2) {
    Map253 *map;
    i32 sp1C;
    Rect253 sp20;
    Rect253 sp28;
    Rect253 sp30;
    Rect253 sp38;
    Rect253 sp40;
    u32 sp48;
    i32 sp4C;
    i32 sp50;
    i32 sp54;
    i32 sp58;
    i32 var_r0;
    i32 var_r5;
    i32 *var_r4;
    i32 temp_r2;
    i32 temp_r2_2;
    u32 *temp_r5;
    i32 var_r0_2;
    i32 var_r0_3;
    i32 var_r1;
    i32 var_r3;
    i32 var_r7;
    u32 *var_r2;
    u32 temp_r0;
    u32 temp_r0_2;
    u32 temp_r0_3;
    u32 temp_r0_4;
    u32 temp_r0_8;
    u8 temp_r0_7;
    u32 **temp_r0_5;
    u32 **temp_r1;
    void *temp_r0_6;
    Rect253 *pp;

    sp4C = arg2;
    sp50 = (i32) (*(u16*)((u8*)arg0+0x4));
    temp_r1 = (*(u32***)((u8*)arg0+0x0));
    {
    Map253 sp8 = ((Map253(*)(void*,i32))F253(*temp_r1,0x34))(temp_r1,sp50);
    map=&sp8;
    sp54 = (i32) (*(i16*)((u8*)arg0+0xA));
    sp58 = (i32) (*(i16*)((u8*)arg0+0xE));
    {
    Rect253 sp14 = ((Rect253(*)(void*))F253(F253(arg0,0x14),0xC))(arg0);
    switch(arg1) {
    case 0:
        sp1C=sp4C;
        func_080ABB5C(map,&sp14,&sp1C, NULL, (i32*)arg1, (i32*)arg1);
        if(sp1C != 0) {
            i32 delta = sp1C;
            sp58 += delta;
            sp14.y1 += delta;
            sp14.y2 += delta;
            var_r1=sp1C;
            if(var_r1 < 0) var_r1=-var_r1;
            sp4C -= var_r1;
        }
        break;
    case 1:
        sp1C=0 - sp4C;
        func_080ABB5C(map,&sp14,NULL, &sp1C, NULL, NULL);
        if(sp1C != 0) {
            i32 delta = sp1C;
            sp58 += delta;
            sp14.y1 += delta;
            sp14.y2 += delta;
            var_r1=sp1C;
            if(var_r1 < 0) var_r1=-var_r1;
            sp4C -= var_r1;
        }
        break;
    case 2:
        sp1C=0 - sp4C;
        func_080ABB5C(map,&sp14,NULL, NULL, &sp1C, NULL);
        if(sp1C != 0) {
            i32 delta = sp1C;
            sp54 += delta;
            sp14.x1 += delta;
            sp14.x2 += delta;
            var_r1=sp1C;
            if(var_r1 < 0) var_r1=-var_r1;
            sp4C -= var_r1;
        }
        break;
    case 3:
        sp1C=sp4C;
        func_080ABB5C(map,&sp14,NULL, NULL, NULL, &sp1C);
        if(sp1C != 0) {
            i32 delta = sp1C;
            sp54 += delta;
            sp14.x1 += delta;
            sp14.x2 += delta;
            var_r1=sp1C;
            if(var_r1 < 0) var_r1=-var_r1;
            sp4C -= var_r1;
        }
        break;
    default: return;
    }
block_19:
        if (sp4C == 0) {

        } else {
            var_r7 = arg1;
            sp48 = 0;
            sp20 = sp14;

            switch(var_r7) {
            case 0: pp=&sp20; pp->y1=pp->y1+1; pp->y2=pp->y2+1; break;
            case 1: pp=&sp20; pp->y1=pp->y1-1; pp->y2=pp->y2-1; break;
            case 2: OffsetX253(&sp20,-1); break;
            case 3: pp=&sp20; pp->x1=pp->x1+1; pp->x2=pp->x2+1; break;
            }
            switch (arg1) {
            case 0:
            case 1:
                temp_r0_3=func_08024F90(arg0,map,&sp20,-1,8);
                sp48=temp_r0_3;
                if(temp_r0_3<=8U) {
                  temp_r2_2=-temp_r0_3;
                  do{do{do{do{do{Move253(&sp30,&sp14,temp_r2_2,0);}while(0);}while(0);}while(0);}while(0);}while(0);
                  if(((func_080ABAA8(map,&sp30)^1)<<24)) {var_r7=2;break;}
                }
                temp_r0_4=func_08024F90(arg0,map,&sp20,1,8);
                sp48=temp_r0_4;
                if(temp_r0_4<=8U) {
                  do{do{do{do{do{Move253(&sp38,&sp14,sp48,0);}while(0);}while(0);}while(0);}while(0);}while(0);
                  if(((func_080ABAA8(map,&sp38)^1)<<24)) var_r7=3;
                }
                break;
            case 2:
            case 3:
                temp_r0 = func_08024FDC(arg0,map,&sp20,-1,8);
                sp48=temp_r0;
                if(temp_r0<=8U) {
                  temp_r2 = -temp_r0;
                  do{do{do{do{do{Move253(&sp28,&sp14,0,temp_r2);}while(0);}while(0);}while(0);}while(0);}while(0);
                  if(((func_080ABAA8(map,&sp28)^1)<<24)) {var_r7=1;break;}
                }
                temp_r0_2=func_08024FDC(arg0,map,&sp20,1,8);
                sp48=temp_r0_2;
                if(temp_r0_2<=8U) {
                  do{do{do{do{do{Move253(&sp40,&sp14,0,sp48);}while(0);}while(0);}while(0);}while(0);}while(0);
                  if(((func_080ABAA8(map,&sp40)^1)<<24)) var_r7=0;
                }
                break;
            }
            if (((var_r7 == arg1) || (sp48 > 3U)) && (sp50 == 2) && ((*(u8*)((u8*)arg0+0x3E)) == 2) && ((func_08025028(arg0, map, arg1, &sp14) << 0x18) != 0)) {
                temp_r0_5 = (*(u32***)((u8*)arg0+0x0));
                temp_r0_6 = ((void*(*)(void*))F253(*temp_r0_5,0x14C))(temp_r0_5);
                var_r4 = (*(i32**)((u8*)temp_r0_6+0x0));
                temp_r5 = (*(u32**)((u8*)temp_r0_6+0x4));
                if ((u32*)var_r4 != temp_r5) {
                    do {
                        if (!(u8)SoundManager_Unresolved_08008CD8(*var_r4)) { var_r0_2 = *var_r4; goto song_ready; }
                        ++var_r4;
                    } while ((u32*)var_r4 != temp_r5);
                }
                var_r0_2=((i32*)temp_r5)[-1];
song_ready:
                SoundManager_PlaySongById(var_r0_2, 0x69);
                var_r3 = 0;
                var_r5 = 0;
                switch(arg1) {
                case 0:
                    var_r3=(i16)sp14.y2-(i16)sp14.y1+16;
                    var_r5=sp58+var_r3;
                    break;
                case 1:
                    var_r3=-((i16)sp14.y2-(i16)sp14.y1+16);
                    var_r5=sp58+var_r3;
                    break;
                case 2:
                    var_r3=-((i16)sp14.x2-(i16)sp14.x1+16);
                    var_r5=sp54+var_r3;
                    break;
                case 3:
                    var_r3=(i16)sp14.x2-(i16)sp14.x1+16;
                    var_r5=sp54+var_r3;
                    break;
                }
                temp_r0_7 = (*(u8*)((u8*)arg0+0x3C));
                if (temp_r0_7 == 0) {
                    (*(u8*)((u8*)arg0+0x3C)) = 0x2CU;
                    (*(u32*)((u8*)arg0+0x80)) = (i32) (var_r3 << 0xC);
                    goto block_78;
                }
                if (temp_r0_7 == 7) {
                    (*(u8*)((u8*)arg0+0x3C)) = 0x2DU;
                    {u32 *dst=(u32*)((u8*)arg0+0x80); *dst=func_080D0680(var_r3<<16,12);}
block_78:
                    (*(u16*)((u8*)arg0+0x84)) = var_r5;
                }
            } else if (var_r7 != arg1) {
                var_r2=Min253(&sp48,(u32*)&sp4C);
                temp_r0_8 = *var_r2;
                switch (var_r7) {
                case 0:
                    sp58 += temp_r0_8;
                    break;
                case 1:
                    sp58 -= temp_r0_8;
                    break;
                case 2:
                    sp54 -= temp_r0_8;
                    break;
                case 3:
                    sp54 += temp_r0_8;
                    break;
                }
            }
        }
        (*(u32*)((u8*)arg0+0x8)) = (i32) (sp54 << 0x10);
        (*(u32*)((u8*)arg0+0xC)) = (i32) (sp58 << 0x10);
        return;
    }
    }
}

#ifdef __cplusplus
}
#endif
