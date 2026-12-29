#include "prelude.h"

#define AnimatedFieldActor_DrawWithShadow func_08039D24
#include "gbaio.h"

/* AsZero: (u16)x >> 16 is always 0; this spelling steers agbcc's register
 * allocation, so keep it where the original used it. */
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct{u32 w[8];}Frame;
typedef struct{void*d,*c;}Pair;
typedef i32 (*DrawFn39)(void*,i32,i32,i32,i32,Frame*,u32,i32,void*);
void func_080A4244(void*,void*,void*);void func_080A437C(void*,void*,i32);
static inline u8*p12(u8*p){return p+12;}static inline u8*p16(u8*p){return p+16;}
static inline i32 draw(DrawFn39 fn,u8*p,Pair*pair,i32 x,i32 y,i32 color,i32 z,Frame*fr){
i32 r;void *a;u32 *words=(u32*)p;u32 b;u32 c;
a=pair->c;b=*words++;c=words[1];
if((i32)(-c|c)<0)r=fn(a,x,y,color,z,fr,b,*(u16*)p12(p),p16(p));else r=0;return r;
}
static inline u32 color(i32 h){u32 v=3&h;return v*4|v|v*16|v<<6;}
static inline i32 draw2(DrawFn39 fn,u8*p,i32 x,i32 y,i32 color,i32 z,Frame*fr,void*a){
i32 r;u32 *words=(u32*)p;u32 b;u32 c;
b=*words++;c=words[1];
if((i32)(-c|c)<0)r=fn(a,x,y,color,z,fr,b,*(u16*)p12(p),p16(p));else r=0;return r;
}
static inline void drawq(DrawFn39 fn,u8*q,Pair*pair,i32 x,i32 y,i32 h,i32 z){
Frame*fp;i32 ok;void*a;u8*fl;
{i32 col;do{col=color(h);}while(0);fp=(Frame*)(q+40);a=pair->c;ok=draw2(fn,q,x,y,col,z,fp,a);}
if(ok&&*(fl=q+72)){fl+=HZ(x)+HZ(pair);func_080A4244(q,pair->d,(u8*)fp+8);func_080A437C(q,(u8*)fp+16,1);*fl=HZ(a);}
}
static inline Frame getframe(u8*p){u8*owner;u32*vt;u32 idx;owner=*(u8**)(p+48);vt=*(u32**)owner;idx=*(u16*)(p+60);idx*=4;return ((Frame(*)(void*,u16))vt[4])(owner,*(u16*)(idx+*(u8**)(p+52)));}
/* func_08039D24 (DrawActorWithShadow): draws one actor for the scene.
 * camera's vtable getters +6/+7 turn worldX/worldY into screen coordinates;
 * the animation entity at actor+8 is rendered through the 0x030004DC sprite
 * renderer raised by |height| with a 2-bit BGR colour from colorParam and
 * OAM depth 0x8000-worldY. When its redraw flag (low byte of the frame
 * index at entity+60) is set, the frame's tiles are DMA-queued to VRAM
 * 0x06010000 and its palette uploaded (every draw if entity+61, once if
 * entity+62), then the flag is cleared. The shadow entity hanging off
 * entity+64 is drawn flat at ground screenY when height >= 0, uploading its
 * own cached frame (record at +40) when its dirty byte at +72 is set. */
void AnimatedFieldActor_DrawWithShadow(void*actor,void*camera,void*displayList,void*transferQueue,i32 worldX,i32 worldY,i32 height,i32 colorParam){
Frame fr;Pair pair;i32 screenX,screenY,depth,raisedY,col,drawn,absHeight;u8*anim,*shadow;Frame*frame; i32 signedHeight;DrawFn39 fn;
fn=(DrawFn39)(MEM_IWRAM + 0x4DC);
screenX=worldX-((i32(*)(void*))(*(void***)camera)[6])(camera);
screenY=worldY-((i32(*)(void*))(*(void***)camera)[7])(camera);
depth=0x8000-worldY;
{Pair *pp=&pair;pp->d=transferQueue;pp->c=displayList;}
signedHeight=height;absHeight=signedHeight;if(height<0)height=-height;raisedY=screenY-height;
anim=(u8*)actor+8;do{col=color(colorParam);}while(0);
fr=getframe(actor);
frame=&fr;drawn=draw(fn,anim,&pair,screenX,raisedY,col,depth,frame);
if(drawn){i32 active=anim[60];u8*dirty=anim+60;if(active){func_080A4244(anim,pair.d,(u8*)frame+8);if(anim[61])func_080A437C(anim,(u8*)frame+16,1);else if(!anim[62]){func_080A437C(anim,(u8*)frame+16,1);anim[62]=1;}if(HZ(anim)){anim[0]=screenX;anim[1]=screenY;anim[2]=depth;anim[3]=colorParam;}*dirty=0;}}
{u8*q0=*(u8**)((u8*)actor+72);if(q0&&signedHeight>=0){anim=q0;drawq(fn,anim,&pair,screenX,screenY,colorParam,depth);}}
}
