/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008B90 func_08008B90
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void SoundManager_PlaySongById(void*, int);
void SoundManager_Unresolved_08008B90(void*, int);
void func_08050B70(void*);
void func_0805E5A4(void*, int);
i32 func_080B8E98(void*,u32,u32);
typedef struct { i32 state; u8 pad4[0x1a]; u16 x,y; u8 pad22[0x40-0x22]; } PartB;
typedef struct BActor {
u8 pad0[0x6c]; union { PartB part[2]; struct {
i32 state0; u8 pad70[4]; i32 mode0; u8 pad78[12];
i32 centerDelta; u8 counter0; u8 pad89; u16 x0,y0; u8 pad8e[7]; u8 variant0; u8 pad96[22];
i32 state1; u8 padb0[4]; i32 mode1; u8 padb8[23]; u8 extra1; u8 padd0[27]; u8 flag1;
} a; } u;
u8 padec[0x70c-0xec]; u8 music[12]; void *dialogCtl; u8 pad71c[0x920-0x71c]; void *animator;
u8 pad924[0xb3b-0x924]; u8 timer,step; u8 padb3d[3]; i32 pattern,show;
u8 padb48[0x1c]; u16 fb64;
} BActor;
static inline void SetPartPos(PartB *q, u32 x,u32 i){u32 y; q->x=x; y=0x3A00+i*0x1800; q->y=y;}
/* Per-step controller of the dialog-driven minigame scene (the driver func_080B9CF8
 * advances scene step +0xB3C and its message windows; the prompts are "Do you
 * understand?", "Go!", "Stop!" and "<name> wins!"). For each step 1..6 it poses the
 * scene's two sprite parts, plays the step's song on the scene music slot and raises
 * the message-advance flag (+0xD) on the dialog controller at the transition points.
 * Part0 carries the action: func_080B8E98 checks its 8.8 position against the target
 * zone at screen center (+ = near center, 0 = on the zone edge -> advance the message,
 * - = outside -> land: pose 0, step timer capped, variant 2 when low, y sinks 3 px). */
void func_080B4D4C(BActor *p) {
 u32 i; u32 y;
 if(p->step>6) return;
 switch(p->step) {
 case 1: p->pattern=0; p->show=1; break;
 case 2:
 p->u.a.state0=0; p->u.a.mode0=2; p->timer=0; p->u.a.counter0=0;
 p->pattern=1; p->show=1; SoundManager_Unresolved_08008B90(p->music,0xCC); break;
 case 3:
 if(p->timer==1) { SoundManager_PlaySongById(p->music,0xA6); func_0805E5A4(p->animator,2); p->u.a.flag1=1; }
 if(p->timer<60) { p->pattern=2; p->u.a.counter0++; p->u.a.state0=5; p->u.a.state1=3; }
 else if(p->timer<180) { p->pattern=1; p->u.a.state0=1; p->u.a.state1=1; p->u.a.extra1=p->fb64; p->u.a.mode1=2; }
 else { p->u.a.flag1=0; p->u.a.state0=0; p->u.a.state1=0; p->timer=180; } break;
 case 4:
 SoundManager_Unresolved_08008B90(p->music,0xCC); p->timer=0; p->u.a.counter0=0; p->u.a.state1=2; p->u.a.mode1=1; p->u.a.mode0=3;
 p->u.a.centerDelta=func_080B8E98(p,p->u.a.x0,p->u.a.y0);
 if(p->u.a.centerDelta>0) p->u.a.state0=1;
 else if(p->u.a.centerDelta==0) { p->u.a.state0=0; func_08050B70(p->dialogCtl); } break;
 case 5:
 p->u.a.state1=2; p->u.a.mode1=1;
 if(p->timer==1) SoundManager_PlaySongById(p->music,0xA6);
 if(p->timer<60) { p->pattern=2; p->u.a.counter0++; p->u.a.state0=5; }
 else if(p->timer<180) { p->u.a.state0=1; p->pattern=1; }
 else p->timer=180;
 if(p->u.a.centerDelta>=0) {
 p->u.a.centerDelta=func_080B8E98(p,p->u.a.x0,p->u.a.y0);
 if(p->u.a.centerDelta<0) {
 func_08050B70(p->dialogCtl); p->timer=180; p->u.a.state0=0;
 if((p->u.a.y0>>11)<=9) p->u.a.variant0=2;
 p->u.a.y0+=0x300;
 } } break;
 case 6:
 p->u.a.counter0=0; p->timer=0; p->u.a.variant0=1;
 i=0; for(;i<2;i++) { p->u.part[i].state=2; SetPartPos(&p->u.part[i],0x7800,i); }
 p->u.a.mode0=2; p->u.a.mode1=0; p->pattern=0; break;
 }
 p->timer++;
}
