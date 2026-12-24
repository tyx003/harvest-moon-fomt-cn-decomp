/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PaletteHandleSet_Init func_08007714
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_TileHandleSet_Init func_08008364
#define TilePaletteManager_TileHandleSet_Destroy func_0800836C
#define SceneContext_Construct func_0800844C
#include "prelude.h"
/* ABI: func_0800BF14 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800BF14();
#undef EC
i32 func_0809AB4C(i32 *dst, void *src);
i32 func_0800F170();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
extern u8 D_080E6FE4[],D_080E6FF0[],D_080FBE92[],D_080FBE9C[],D_080FBEA4[],D_080FBEB8[],D_084AE370[],D_0875382C[];
void *func_080005D4(i32);
void TilePaletteManager_PaletteHandleSet_Init(void*); void TilePaletteManager_PaletteHandleSet_Destroy(void*,i32);
void TilePaletteManager_TileHandleSet_Init(void*); void TilePaletteManager_TileHandleSet_Destroy(void*,i32); void SceneContext_Construct(void*);
u8 *func_08009AFC(void*); i32 func_0800BA24(void*,i32);
i32 func_0800DF34(void*); void func_0800E904(void*,void*);
i32 func_0800E914(void*); i32 func_0800E920(void*); i32 func_0800F1E4(void*); i32 func_0800F238(void*);
i32 func_0800F6F4(void*,i32); void func_0800FFC0(void*,void*); void func_0803C344(void*);
void func_08050A4C(void*,i32,i32,i32,i32,void*,void*);
void func_0805E410(void*,void*); void func_0805E4A4(void*,void*,u16); void func_0805E4D4(void*,void*,u32);
void func_0805E568(void*,void*,i32,i32); void func_0807530C(void*); void func_08075444(void*,void*); void func_08077E74(void*,void*,i32);
void *func_080CFA7C(i32); void *func_080D3378(i32); void func_080D30CC(void*,i32,void*);
void func_080D314C(void*,void*,u32); u32 func_080D3330(void*);
typedef struct {u16 *ptr; u16 n,pad;} List786;
static inline u8 *append786(u8 *dst,u8 *src) {
u32 len,space,n; u8 *end; u8 *original; 
original=dst;len=func_080D3330(dst); end=dst+len; space=127-len;
if(space){ n=func_080D3330(src); if(n>space)n=space;func_080D314C(end,src,n);end[n]=0;}
return original;
}
static inline u8 *append786b(u8 *dst,u8 *src) {
u32 len,space,n; u8 *end; u8 *original; u8 *s2;
original=dst;s2=src+HZ(src);len=func_080D3330(dst); end=dst+len; space=127-len;
if(space){ n=func_080D3330(s2); if(n>space)n=space;func_080D314C(end,src,n);end[n]=0;}
return original;
}
static inline u8*appendName786(u8*dst,void*base){u8 *src=func_08009AFC((u8*)base+20);return append786b(dst,src);}
static inline void destroy786(void *p) {if(p)func_080D30CC(p,3,(*(void***)p)[2]);}
typedef struct {u16 a:10,b:6;u16 c:10,d:6;u16 e:10;} Rec86;
static inline void rec86(u16*r0){Rec86*r=(Rec86*)r0;u32 v=HZ(r0)+29;r->a=v;r->b=0;r->c=0;r->d=0;r->e=0;}
#define RECX(z) ((u32*)((u8*)&f+(z+32)))
#define HZ8(x) (((u32)(u8)(u32)(x))>>8)
void *func_080781E4(u32 *out,void *base,void **owner,i32 arg) {
struct { void *owned; u32 a; u8 b[16]; union {u8 frame[32];u16 ids[4];struct {u32 pad[2];u32 record[2];}r;}t;u8 frame2[32];List786 list; volatile List786 copy;u8 id;} f; u8 *p;
u8 *res,*res2,*text,*text2,*root,*root2,*farm,*entry; u32 i,n,j,count,k; u32 volatile *tree; void *node; u8 *allocated; u8 *name; u32 *ap; u8 *bp; u16 *ids; u8 *tx2; List786 *lp; u8 *tx; volatile List786 *cp,*cq; u8 *rs2;
out[0]=(u32)D_080E6FF0;
allocated=func_080005D4(0x1ec);node=*owner;*owner=0;f.owned=node;
ap=&f.a;p=allocated; SceneContext_Construct(p);*(u32*)(p+4)=(u32)D_080E6FE4;*(void**)(p+8)=base;
node=f.owned;f.owned=0;*(void**)(p+12)=node;*(i32*)(p+16)=arg;p[20]=0;
TilePaletteManager_TileHandleSet_Init(ap);{u32 og=HZ(ap)+8;TilePaletteManager_PaletteHandleSet_Init((u8*)&f+og);}bp=f.b;
func_08050A4C(p+24,0,31,15,0,ap,bp);
TilePaletteManager_PaletteHandleSet_Destroy(bp,2);TilePaletteManager_TileHandleSet_Destroy(ap,2);
func_0803C344(p+28);func_0807530C(p+32);
res=p+40;func_0805E410(res,D_084AE370);
func_0805E4D4(p+88,res,0);func_0805E568(p+120,res+HZ8(p),HZ(res),HZ8(res)+256);
*(u32*)(p+140)=0;*(u32*)(p+144)=0;*(u32*)(p+148)=40;
text=p+152;*text=0;text2=p+280;*text2=0;*(u32*)(p+408)=0;
res2=p+412;func_0805E410(res2,(u8*)0x084D977C);
{ struct Pair786 {u32 a,b;}; struct Pair786 *q; q=(struct Pair786*)(p+460);q->a=0;q->b=0;q=(struct Pair786*)(p+468);q->b=0; }
tree=(u32*)(p+476);tree[1]=0;node=func_080CFA7C(24);if(!node)node=func_080D3378(24);
tree[1]=(u32)node;tree[2]=0;tree[3]=0;*(u8*)node=0;((u32*)node)[1]=0;
node=(void*)tree[1];((void**)node)[2]=node;node=(void*)tree[1];((void**)node)[3]=node;
i=0;n=*(u16*)(res+34);tx=p+152;tx2=p+280;rs2=p+412;ids=(u16*)(f.t.frame+HZ(n));lp=&f.list;cp=&f.copy;

while(i<n){u32 oa=HZ(i)+24;u32 ob;func_0805E4D4((u8*)&f+oa,p+40,i);ob=HZ8(i)+24;func_08075444(p+(HZ(ob)+32),(u8*)&f+ob);i++;}
{u8*src=D_080FBE92+HZ8(n);u32 oc=HZ(n)+24;func_080D314C((u8*)&f+oc,src,8);}
k=0;cq=cp;do {
func_0805E4A4(lp,rs2,({u32 kk=k*2;*(u16*)((u8*)ids+kk);}));f.copy=f.list;j=0;{u16*pt=f.copy.ptr;u32 c=0;if(pt)c=((List786*)cp)->n;count=c;}
k+=1+HZ(count);
while(j<count){{u16 id2=({u32 jj;do{do{do{do{do{do{jj=j*4;}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);*(u16*)((u8*)cq->ptr+jj);});u32 oe=HZ(j)+56;u32 of;func_0805E4D4((u8*)&f+oe,rs2,id2);of=HZ8(j)+56;func_08075444(p+(HZ(of)+32),(u8*)&f+of);}j++;}
}while(k<=3);
append786(append786(appendName786(tx,*(u8**)(p+8)),D_080FBE9C),D_080FBEA4);
append786(appendName786(tx2,*(u8**)(p+8)),D_080FBEB8);
root=*(u8**)(p+8);farm=root+0x1bd8;
func_0800E904(RECX(HZ(farm)),farm);func_08077E74(p+HZ(farm+1),RECX(HZ8(farm)),0);
root2=*(u8**)(p+8);
if((i32)((u32)root2[0x219c]<<27)>=0){{u8*a1=root2+0x1c70;func_0809AB4C((i32*)RECX(HZ(a1)),a1);}func_08077E74(p+HZ(root+1),RECX(HZ8(root)),1);}
if((u8)func_0800E914(farm)) {
root+=0x1c2c;
if((u8)func_0800F170(root)||func_0800F1E4(root)!=4){{u8*a2=*(u8**)(p+8)+0x1ca0;func_0800FFC0(RECX(HZ(a2)),a2);}func_08077E74(p+HZ(root+1),RECX(HZ8(root)),3);}
}
if((u8)func_0800E920(farm)) {
entry=farm+0x54;
if(!(u8)func_0800F170(entry)&&func_0800F1E4(entry)==1){f.id=func_0800F238(entry);if(func_0800DF34(&f.id)==53)goto done;}
if(func_0800F6F4(farm+0x60,53)<0){
node=(void *)(func_0800BF14(*(u8**)(p+8)+500));
if(!node||func_0800BA24(node,53)<0)func_08077E74(p,*(u8**)(p+8)+0x1ccc,2);
else{
{u32*rr=RECX(HZ(p));rec86((u16*)rr);

func_08077E74(p,rr,2);}
}
}
}
done:destroy786(f.owned);out[1]=(u32)p;destroy786(*owner);return out;
}
