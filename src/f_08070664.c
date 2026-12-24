/* HMcn semantic names: generated ABI aliases */
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetHeldKeys func_080088CC
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_GetDisplayRegs func_08008920
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void SceneContext_UpdateFrame(void *);   /* vblank wait */
void SceneContext_InputUpdateKeys(void *);
i32 SceneContext_InputGetHeldKeys(void *);
i32 SceneContext_InputGetNewKeys(void *);
u8 *SceneContext_GetDisplayRegs(void *);
void func_0805E634(void *);
void func_0806E6D4(void *);       /* map setup */
void func_0806E750(void *);       /* map teardown */
void func_0806E8F0(void *);
void func_0806EC1C(void *, i32, i32); /* ScrollMapCamera: scroll + edge arrows */
void func_0806FD9C(void *);       /* redraw map edge arrows */
void func_080D30CC(void *, i32, void *); /* virtual deleting dtor */
 typedef struct { void *volatile slot; i16 half; i16 pad; u32 flags; void *volatile *volatile ref; void *copy; void **out; } Frame70;
/* Farm-map viewer run loop: set DISPCNT 0x1E40 and the staggered BG scroll
 * offsets, load the map, then until B is pressed scroll the camera from the
 * held D-pad in 24.8 fixed point (R doubles the speed, L halves it, true
 * diagonals drop to the normalized 0x2D4), tick every edge-arrow animation in
 * the list at actor+0xD0, redraw the arrows unless A is held, and wait for
 * vblank.  On exit, tear the map down, hand the actor's owned child at +0xC
 * back through *outSlot and delete it.  The Frame70 scratch struct, the
 * (*halfp = v) halfword trick and the volatile ref dance are codegen shape. */
void **func_08070664(void **outSlot, u8 *ctx)
{
 Frame70 f;
 u8 *actor, *dispRegs, *anim, *animEnd;
 u32 heldKeys;
 i32 dx, dy, speed, diagonal;
 u8 keyHi[1], keyLo[1];
 void *owned, *slotv;
 void **framep;
 u8 *flagp, *fp2;
 u16 *halfp;
 i32 v;
 u32 shiftedA, shiftedB;
 f.out=outSlot;
 actor=*(u8 **)(ctx+4);
 dispRegs=SceneContext_GetDisplayRegs(actor);
 halfp=(u16 *)&f.half;
 *(u16 *)(dispRegs+0)=(*halfp=0x1E40);
 *(u16 *)(dispRegs+14)=(*halfp=0xDC40);
 *(u16 *)(dispRegs+12)=(*halfp=0xD840);
 *(u16 *)(dispRegs+10)=(*halfp=0xD440);
 func_0806E8F0(actor);
 func_0806E6D4(actor);
 do{framep=(void **)&f.ref;}while(0);
 while (1) {
   SceneContext_InputUpdateKeys(actor);
   if (((u8)SceneContext_InputGetNewKeys(actor) & 2)) break; /* B exits */
   heldKeys=SceneContext_InputGetHeldKeys(actor);
   f.flags=heldKeys;
   dx=0; dy=0; diagonal=0;
   shiftedA=heldKeys<<24; shiftedB=heldKeys<<25;
   if ((shiftedA>>31)!=(shiftedB>>31)) { /* exactly one of Down/Up */
      shiftedA=heldKeys<<26; shiftedB=heldKeys<<27;
      diagonal=(shiftedA>>31)^(shiftedB>>31); /* and exactly one of Left/Right */
   }
   speed=0x400;
   if (diagonal) speed=0x2D4; /* ~0x400/sqrt(2) */
   flagp=(u8 *)&f.flags;
   keyHi[0]=flagp[1];
   {u32 h1 = keyHi[0]&1; fp2=flagp; if (h1) speed<<=1;} /* R: double */
   if (keyHi[0]&2) speed/=2; /* L: half */
   keyLo[0]=flagp[0]; flagp=0;
   if (keyLo[0]&0x80) dy=speed;   /* Down */
   if (keyLo[0]&0x40) dy-=speed;  /* Up */
   if (keyLo[0]&0x20) dx=-speed;  /* Left */
   if (keyLo[0]&0x10) dx+=speed;  /* Right */
   func_0806EC1C(actor,dx,dy);
   {u8 **list=(u8 **)(actor+0xD0); anim=list[0]; animEnd=list[1];}
   while (anim!=animEnd) {func_0805E634(anim+8); anim+=0x1C;}
   if (!(fp2[0]&1)) func_0806FD9C(actor); /* skip arrow redraw while A held */
   SceneContext_UpdateFrame(actor);
 }
 func_0806E750(actor);
 do{do{do{do{owned=*(void **)(actor+12);}while(0);}while(0);}while(0);}while(0);
 *(void **)(actor+12)=0;
 f.slot=owned;
 f.ref=&f.slot;
 framep[1]=owned;
 *f.ref=0;
 *f.out=owned;
 slotv=f.slot;
 if (slotv) func_080D30CC(slotv,3,*(void **)(*(u8 **)slotv+8));
 return outSlot;
}
