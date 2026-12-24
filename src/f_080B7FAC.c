/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetDisplayRegs func_08008920
#include "prelude.h"
#undef EC

i16 *SceneContext_GetDisplayRegs(void*);
void func_080B8828(void*,i32);
u32 func_080D099C(void);
#define WordAt(p,o) (*(u32*)((p)+(o)))
static inline void SetWordAt(u8 *o,u32 base,u32 off,u32 v){*(u32*)(o+base+off)=v;}
static inline void SetRoll(u8*o,u8 v){o[0xce]=v;}
static inline void StoreHalfAt(u8*b,u32 off,i32 v){*(u16*)(b+off)=v;}
static inline void StoreByteAt(u8*b,u32 off,u8 v){b[off]=v;}
static inline void StoreHalfPtr(u16*d,i32 v){*d=v;}
static inline void SetWordThree(u8 *o,u32 base,u32 off){*(u32*)(o+base+off)=3;}

/* Sets up a minigame round in object o: display registers, the two slot
   entries and their sprites, then a random roll (0xCE) scaled by the round mode (0xB18). */
void func_080B7FAC(u8 *o) {
 volatile u16 regValue;
 u8 slot;
 u8 *entry;
 u32 zero;
 u32 entryOff;
 u32 roll,scale;
 u32 *state;
 SceneContext_GetDisplayRegs(o)[0]=(regValue=0x1e40);
 SceneContext_GetDisplayRegs(o)[5]=(regValue=0x1f45);
 SceneContext_GetDisplayRegs(o)[6]=(regValue=0x1e43);
 SceneContext_GetDisplayRegs(o)[7]=(regValue=0x1d46); slot=0;zero=0;
 do {
  entryOff=slot<<6;entry=o+entryOff;
  entry[0x98]=zero;entry[0x88]=zero;entry[0x89]=zero;entry[0x99]=zero;entry[0x9a]=zero;
  StoreHalfPtr((u16*)(entry+0x8a),0x7800);StoreHalfAt(entry,0x8c,0x3a00+slot*0x1800);
  StoreByteAt(entry,0x8f,o[0xb5e]);entry[0x9b]=zero;
  SetWordAt(o,0x6c,entryOff,2);SetWordAt(o,0x70,entryOff,2);
  entry[0x9d]=1;
  SetWordThree(o,0x7c,entryOff);SetWordAt(o,0x80,entryOff,zero);
  entry[0x90]=zero;entry[0x9c]=1;entry[0x91]=zero;entry[0x92]=zero;
  StoreByteAt(entry,0x93,o[0xb5b]);entry[0x94]=2;entry[0x95]=1;entry[0xab]=zero;
  slot++;
 }while(slot<=1);
 WordAt(o,0x74)=2;WordAt(o,0x78)=3;WordAt(o,0xb4)=0;WordAt(o,0xb8)=1;
 func_080B8828(o,0);func_080B8828(o,1);
 state=(u32*)(o+0xb40);WordAt(o,0xb44)=1;*state=1;WordAt(o,0xb50)=0;
 switch((i32)WordAt(o,0xb18)) {
 case 0:if(o[0xb2c]==0){scale=0x56;roll=func_080D099C()&0xffff;SetRoll(o,(roll*scale)>>16);}else SetRoll(o,(func_080D099C()&0xffff)>>9);break;
 case 1:if(o[0xb2c]==0){scale=0xab;roll=func_080D099C()&0xffff;SetRoll(o,(roll*scale)>>16);}else SetRoll(o,(func_080D099C()&0xffff)>>8);break;
 case 2:if(o[0xb2c]==0)SetRoll(o,(func_080D099C()&0xffff)>>8);else {scale=0x55;roll=func_080D099C()&0xffff;{u32 scaled=roll*scale; o[0xce]=(scaled>>16)+0xab;}}break;
 }
 {u8 mode=o[0xb2d];u8 *dst=o+0x8e;u8 zeroByte=0;*dst=mode;o[0xb3a]=zeroByte;}
}
