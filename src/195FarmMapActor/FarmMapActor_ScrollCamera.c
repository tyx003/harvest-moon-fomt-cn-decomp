/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u32 w[8]; } EdgeFrame; /* 32-byte sprite frame record from resource vtable slot 4 */
typedef struct { void *resource; u16 *frameIds; u16 count; u16 pad8; u16 index; u16 timer; i16 speed; u8 changed; u8 pad13; } EdgeAnim;
typedef struct {u8 pad0[16];i32 scrollV,scrollH;u8 pad18[0x38];EdgeAnim edge[4];} FarmMapActor;
u16 *SceneContext_GetDisplayRegs(void*);
i32 SceneContext_GetResourceQueue(void*);
void func_0805E634(void*);
void func_080D314C(void*,void*,i32);
void func_08075744(void*,i32,void*,i32,i32);
static inline EdgeFrame *const AsFrame(void *b){return (EdgeFrame*)b;}
#define BUILD_FRAME(buf,k,ek) { void *ob=p->edge[k].resource; void **vt=*(void***)ob; u32 i=ek->index; u8 **tp=(u8**)&p->edge[k].frameIds; u32 o=i*4; u8 *t=*tp; *AsFrame(buf)=((EdgeFrame(*)(void*,u16))vt[4])(ob,*(u16*)(t+o)); }
#define DRAW_EDGE(buf,k,ek,a,b) { BUILD_FRAME(buf,k,ek) func_080D314C((EdgeFrame*)(buf),(EdgeFrame*)(buf),32); func_08075744((u8*)p+24,queue,(EdgeFrame*)(buf),a,b); }
/* Farm map viewer: scroll the map camera by (dh,dv) in 24.8 fixed point
 * (clamped to the map bounds), write the pixel scroll into the scene's
 * BG1/BG2/BG3 scroll registers, advance the four edge-arrow animations and
 * draw each arrow whose direction the camera can still scroll towards
 * (top when scrollV>0, bottom below 0xC000, left when scrollH>0, right below
 * 0x11000). The volatile stores and the func_080D314C self-copy are register-allocation
 * shape, not behavior. */
void func_0806EC1C(FarmMapActor *p,i32 dh,i32 dv) {
i32 v,h;u16 *dispRegs;u16 vofs,hofs;u8 frameBuf[36]; i32 queue; EdgeAnim *e0,*e1,*e2,*e3;
v=p->scrollV+dv;if(v<0)v=0;else if(v>0xC000)v=0xC000;
h=p->scrollH+dh;if(h<0)h=0;else if(h>0x11000)h=0x11000;
dispRegs=SceneContext_GetDisplayRegs(p);vofs=v/256;hofs=h/256;
*(volatile u16*)frameBuf=vofs;dispRegs[15]=vofs;*(volatile u16*)frameBuf=vofs;dispRegs[13]=vofs;*(volatile u16*)frameBuf=vofs;dispRegs[11]=vofs;
*(volatile u16*)frameBuf=hofs;dispRegs[14]=hofs;*(volatile u16*)frameBuf=hofs;dispRegs[12]=hofs;*(volatile u16*)frameBuf=hofs;dispRegs[10]=hofs;
e0=&p->edge[0];func_0805E634(e0);e1=&p->edge[1];func_0805E634(e1);e2=&p->edge[2];func_0805E634(e2);e3=&p->edge[3];func_0805E634(e3);
queue=SceneContext_GetResourceQueue(p);
if(v>0) { { void *ob=p->edge[0].resource; void **vt=*(void***)ob; u32 i=e0->index; u8 **tp=(u8**)&p->edge[0].frameIds; u32 o=i*4; u8 *t=*tp; u16 ix=*(u16*)(t+o); u32 k=(ix>>16)+4; *AsFrame(frameBuf+k)=((EdgeFrame(*)(void*,u16))vt[4])(ob,ix); } do { u8 *q=frameBuf+4; func_080D314C(q,q,32); func_08075744((u8*)p+24,queue,q,116,0); } while (0); }
if(v<0xC000) DRAW_EDGE(frameBuf,1,e1,116,152)
if(h<0x11000) DRAW_EDGE(frameBuf,2,e2,232,76)
if(h>0) DRAW_EDGE(frameBuf,3,e3,0,76)
p->scrollV=v;p->scrollH=h;
}
