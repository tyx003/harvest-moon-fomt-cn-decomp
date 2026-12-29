#include "prelude.h"

#define AnimatedTilemapWindow_ConstructState func_0803B660
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080E5C00[],D_080E5C24[],D_080E6BA8[],D_080E6B98[];
extern u32 D_080F97D0,D_080F97CC;
typedef struct {i16 x,y;u16 w,h;u8 a:2;u8 b:5;u16 c:2;u32 d:10;u8 e:4;u16 f:8;u8 g:1;u8 h2:7;u8 h3:1;u8 i:8;u8 pad[2];u32 rest[21];} B8Obj;
typedef struct {u32 a,b;void *vt;u32 c,d,e,f;u8 pal:5;u16 tile:10;u32 kind:4;u32 other:13;} B8Node;
static inline void Init44(B8Node *n,u32 z,u32 c,u32 d,u8 size,u8 flag){n->a=z;n->b=z;n->vt=D_080E6BA8;n->c=c;n->d=d;*((u8*)n+20)=size;*((u8*)n+21)=flag;}
static inline void Init68(B8Node *n,u32 z,i32 xx,i32 yy,u32 ww,u32 hh,u8 pal,u32 tile,u32 kind){n->a=z;n->b=z;n->vt=D_080E6B98;n->c=xx;n->d=yy;n->e=ww;n->f=hh;n->pal=pal;n->tile=tile;n->kind=kind;}
void *AnimatedTilemapWindow_ConstructState(B8Obj *p,i32 x,i32 y,i32 w,i32 h,i32 a,u32 b,i32 c,i32 d){
 B8Node *n,*m;u32 wd,tile,bank,size;u8 flag;i32 yy,xx;u32 ww,hh,pal,kind;u32 z;u16 zh[1];u32 idx,bk;
 z=0;zh[0]=0;
 p->x=x;p->y=y;p->w=w;p->h=h;
 {u32 m3; u32 k; u8 o; {u32 k3=3;m3=a&k3;k3=0;} o=*((u8*)p+8); k=-4; pal=k; pal&=o; pal|=m3; {u32 bb=(b&31)<<2; pal&=k-121; pal|=bb;} *((u8*)p+8)=pal;}
 {u32 v=((b>>3)&3)<<7; {u32 o=*(u16*)((u8*)p+8); bank=0xFFFFFE7F; bank&=o; bank|=v;} *(u16*)((u8*)p+8)=bank;}
 {u32 v=((((b&7)<<6)+20)&0x3ff)<<9; size=*(u32*)((u8*)p+8)&0xFFF801FF; size|=v; *(u32*)((u8*)p+8)=size;}
 {u32 k15=15; u32 v=(c&k15)<<3; u8 o=*((u8*)p+10); kind=-121; kind&=o; kind|=v; *((u8*)p+10)=kind; k15=0;}
 p->f=d;p->g=0;p->h2=0;p->i=zh[0];
 n=(B8Node*)((u8*)p+16);n->a=z;n->b=z;n->vt=D_080E5C00;
 m=(B8Node*)((u8*)n+16);n->c=(u32)m;m->b=z;m->vt=D_080E5C24;n->d=(u32)((u8*)p+28);n->e=(u32)m;
 bk=(bank<<23)>>30;do{size<<=13;tile=size>>22;}while(0);idx=(bk<<9)+tile;size=D_080F97D0>>5;flag=0;if(d==1)flag=1;
 {B8Node*n4=(B8Node*)((u8*)p+44); u32 c4=D_080F97CC; u32 d4=MEM_VRAM+(idx<<5); Init44(n4,z,c4,d4,size,flag);*((u8*)n4+22)=zh[0];}
 {i32 xa=p->x/8;i32 ya=p->y/8;ww=p->w>>3;hh=p->h>>3;
 {u8 pp=(pal<<25)>>27;u32 kk=(kind<<25)>>28;Init68((B8Node*)((u8*)p+68),z,xa,ya,ww,hh,pp,tile,kk);}}
 return p;
}
