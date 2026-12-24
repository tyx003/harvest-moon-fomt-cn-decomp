/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008B90 func_08008B90
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define F47(p,T,o) (*(T*)((u8*)(p)+(o)))
namespace N47 {extern "C" {
i32 TilePaletteManager_PalettePool_HandleToIndex(void*,u32);u32 TilePaletteManager_TilePool_ResolveHandle(void*,u32);
void SoundManager_PlaySongById(void*,u32);void SoundManager_Unresolved_08008B90(void*,u32);u8 SoundManager_Unresolved_08008CD8(void*);
void*DmaTransfer_BuildCopyDescriptor(void*,const void*,u32,u32);
i32 func_080505F4(u32,u32,u16);u32 func_0805055C(u32,u32);
void func_0805E594(void*,void*,u32);u32 func_0805E634(void*);
void func_0805E6E0(void*,const void*,u16,void*);
void*func_080AD740(void*,void*);i32 func_080AD7B0(void*,void*,void*);
i32 func_080D0692(i32,i32);
extern u8 D_080E6CD8[],D_080E6D20[];
}}
#define NZ47(p,o) ((i32)((0 - F47(p,i32,o)) | F47(p,i32,o)) < 0)
#define NZO47(p,o) ({u8*n_=(p)+(o);NZ47(n_,4);})
struct Flags550_47 { u8 f:6; u8 g:2; } __attribute__((packed));
struct Oam47{u32 y:8;u32 objMode:2;u32 gfx:2;u32 mosaic:1;u32 color:1;u32 shape:2;u32 x:9;u32 mat:5;u32 size:2;u32 tile:10;u32 pri:2;u32 pal:4;u32 pad:16;};
union OamU47{Oam47 f;struct{u32 a;u16 b;u16 c;}w;u64 d;};
union St47{u32 w;struct{u32 b0:1;u32 b1:1;}s;};
#define FL550(p) (((struct Flags550_47*)((u8*)(p)+0x550))->f)
struct Input47 {void*vtable;u32 keys;u8 automatic;Input47(u32 k,u8 a):vtable(N47::D_080E6CD8),keys(k),automatic(a){}~Input47(){vtable=N47::D_080E6D20;}};
struct Part47 {const void*data;u16 count;u32 Size()const{return data?count:0;}const void*Data()const{return data;}};
struct Bundle47 {Part47 sprites,tiles,palette,other;};
struct Archive47;struct V47 {void*reserved[4];Bundle47(*GetBundle)(Archive47*,u16);};
struct Archive47 {V47*vtable;};
struct Sequence47 {Archive47*archive;Part47 entries;u16 index,remaining;i16 step;u8 pending;Bundle47 Frame()const{return archive->vtable->GetBundle(archive,((const u16*)entries.data)[index*2]);}};
struct Command47 {const void*source;u32 destination,size,control;Command47(){}Command47(const void*s,u32 d,u32 n){N47::DmaTransfer_BuildCopyDescriptor(this,s,d,n);}};
struct Queue47 {u32 count;Command47 commands[8];void Push(const Command47&c){if(count<=7){Command47*p=commands+count;if(p)*p=c;++count;}}};
struct Sprite47 {u32 first,second;Sprite47():first(0),second(0){}void X(u32 x){first=(first&0xFE00FFFF)|((x&511)<<16);}u32 X()const{return(first>>16)&511;}void Y(u32 y){first=(first&0xFFFFFF00)|(u8)y;}void Tile(u32 t){second=(second&0xFFFFFC00)|(t&1023);}void Palette(u32 p){second=(second&0xFFFF0FFF)|((p&15)<<12);}};
struct Sprites47 {u8 count;Sprite47 entries[128];void Push(const Sprite47&s){u32 n=count;if(n<=127){u8*p=(u8*)(entries+n);F47(p,u32,0)=s.first;F47(p,u16,4)=s.second;count=n+1;}}};
struct Blk47{u8 q[3];} __attribute__((packed));struct R16_47 {u16 v;Blk47 e[0];R16_47(){}R16_47(u16 x):v(x){}R16_47& operator=(const R16_47&o){*(u16*)this=*(const u16*)&o;return *this;}} __attribute__((packed,aligned(2)));typedef char R16Size47[sizeof(R16_47)==2?1:-1];
#define WR47(off,val) ({R16_47 t_;*(u16*)&t_=(val);F47(display,R16_47,off)=t_;})
struct Hdr47{u16 layer:2;u16 base:5;u16 pri:2;u16 rest:7;} __attribute__((packed,aligned(2)));
#define WP47(ptr,val) ({R16_47 t_;*(u16*)&t_=(val);*(R16_47*)(ptr)=t_;})
struct XT47{u16 lo;u16 x:9;u16 xr:7;u16 tile:10;u16 tr:6;} __attribute__((packed,aligned(2)));
#define HDR47(p) ((Hdr47*)(p))
struct Hdr8_47{u8 layer:2;u8 base:5;u8 r:1;} __attribute__((packed));
#define H8_47(p) ((Hdr8_47*)(p))
#define FW47(p,o) ({St47 f_;f_.w=F47(p,u8,o);f_;})
struct Fl47{u8 b0:1;u8 b1:1;u8 r:6;} __attribute__((packed));
#define FL47(p,o) ((Fl47*)((u8*)(p)+(o)))
struct Panel47 {i16 x,y;u16 palette,tile,priority;u32 effect;u8 flip,matrix;u32 mode;u8 mosaic;Panel47():x(0),y(0),palette(0),tile(0),priority(0),effect(0),flip(0),matrix(0),mode(0),mosaic(0){}};
typedef char InputSize47[sizeof(Input47)==12?1:-1];typedef char SequenceSize47[sizeof(Sequence47)==20?1:-1];typedef char BundleSize47[sizeof(Bundle47)==32?1:-1];typedef char SpriteSize47[sizeof(Sprite47)==8?1:-1];typedef char PanelSize47[sizeof(Panel47)==28?1:-1];
typedef void(*Fn47)(void*,void*);
#define QueueCall47(q,slot,arg) ({u8*vt_=F47(q,u8*,8);(*(Fn47*)(vt_+(slot)))((q),(arg));})
#define Tile47(s,o) ({u8*tp_=(s)+(o);N47::TilePaletteManager_TilePool_ResolveHandle(tp_,F47(tp_,u32,4));})
#define Palette47(s,o) ({u8*pp_=(s)+(o);N47::TilePaletteManager_PalettePool_HandleToIndex(pp_,F47(pp_,u32,4));})
static inline void UploadQ47(Queue47*q,const void*data,u32 dest,u32 count){Command47 c;N47::DmaTransfer_BuildCopyDescriptor(&c,data,dest,count);u32 n=q->count;const Command47*src=&c;if(n<=7){Command47*p=q->commands+n;if(p)*p=*src;++q->count;}}
static inline Queue47*Mk47(Queue47*q,Command47*c,const void*d,u32 a,u32 n){N47::DmaTransfer_BuildCopyDescriptor(c,d,a,n);return q;}
#define Upload47(s,d,a,n) ({Command47 c_;Queue47*q_=Mk47(&F47(s,Queue47,0x3C),&c_,d,a,n);u32 n_=q_->count;const Command47*src_=&c_;if(n_<=7){Command47*p_=q_->commands+n_;if(p_)*p_=*src_;++q_->count;}})
#define Upload47P(s,d,a,n) ({Command47 c_;Queue47*q_=Mk47(&F47(s,Queue47,0x3C),&c_,d,a,n);u32 n_=q_->count;const Command47*src_=&c_;if(n_<=7){Command47*p_;do{p_=q_->commands+n_;}while(0);if(p_)*p_=*src_;++F47(s,u32,0x3C);}})
static inline u8 Busy47(u8*o){return o[0x1A];}
static inline i32 Sel47(u8*p){return F47(p,i32,0xEC);}
static inline u8*At47(u8*p,u32 o){return p+o;}
static inline Bundle47 FRAME47(u8*o,u8*a,u32 t){Archive47*res=*(Archive47**)a;V47*vt=res->vtable;u32 ix=*(u16*)(a+0xC);u8**pp=(u8**)(o+t);u32 sh=ix*4;return vt->GetBundle(res,*(u16*)(*pp+sh));}
#define FRM47(o,a,t) ((*(Archive47**)(a))->vtable->GetBundle(*(Archive47**)(a),*(u16*)(*(u8**)((o)+(t))+*(u16*)((a)+0xC)*4)))
static inline bool Empty47(u8*v){return F47(v,u8*,0xC)==v+0x10;}
static inline u32 Clamp47(u32 a,u32 b){if(a>b)a=b;return a;}
extern "C" u32 func_0804F530(u8*self,u8*input,Sprites47*sprites,u8*display,void*queue,void*events,void*sound){using namespace N47;
 struct{u32 a;u32 b;} base;u16 pressed=F47(input,u16,4),held=F47(input,u16,8);Input47 control(pressed,F47(self,u8,0xD));
 switch(F47(self,u32,8)){
 case 0:case 3:break;
 case 1:if(F47(self,u8,0xC)>8){switch(Sel47(self)){case 0:F47(self,u32,8)=3;break;case 1:F47(self,u32,8)=4;break;case 2:F47(self,u32,8)=5;break;}}
 else{++F47(self,u8,0xC);if(NZ47(self,0x148)&&({u32 k_=FL550(self);k_&1;})&&sound&&!SoundManager_Unresolved_08008CD8(sound))SoundManager_PlaySongById(sound,0xC8);}break;
 case 2:if(!F47(self,u8,0xC))F47(self,u32,8)=0;else --F47(self,u8,0xC);break;
 case 4:case 5:{i32 s=func_080AD7B0(self+0xEC,self+0xD0,&control);switch(s){case 0:F47(self,u32,8)=3;break;case 1:F47(self,u32,8)=4;break;case 2:if(F47(self,u32,8)!=5){func_0805E594(self+0x1C0,self+0x190,0);F47(self,u32,8)=5;}break;}
 if(F47(self,u8,0xEB)){if(({u32 k_=FL550(self);k_&4;})&&sound)SoundManager_Unresolved_08008B90(sound,0xC9);F47(self,u8,0xEB)=0;}break;}
 case 6:if(!Busy47(self+0xD0)){if(pressed&1){F47(self,u32,8)=3;if(({u32 k_=FL550(self);k_&32;})&&sound)SoundManager_PlaySongById(sound,0xC5);}
 else{u32 b7=((u32)held<<24)>>31;u32 b6=((u32)held<<25)>>31;u32 b5=((u32)held<<26)>>31;u32 b4=((u32)held<<27)>>31;if((b7^b6)!=(b5^b4)){u32 old=F47(self,u32,0x158);u32 value=func_080505F4(F47(self,u32,0x15C),old,held);F47(self,u32,0x158)=value;if(value!=old&&({u32 k_=FL550(self);k_&16;})&&sound)SoundManager_PlaySongById(sound,0xCB);}}}break;
 }
 {u8*v=self+0x20;if(!Empty47(v))QueueCall47(queue,0x1C,v);}
 if(F47(self,u32,8)!=0){
 if(F47(self,u32,8)==6||(F47(self,u32,8)==5&&F47(self,u8,0xD))){
  u8*sq=self+0x1C0;St47 st;st.w=func_0805E634(sq);Bundle47 frame=FRAME47(self,sq,0x1C4);
  if(((i32)(st.w<<30)<0)){const void*data=frame.tiles.Data();u32 tile=Tile47(self,0x18);Upload47(self,data,(MEM_VRAM + 0x10000)+tile*32,frame.tiles.Size());}
  OamU47 sprite;sprite.d=*(const u64*)frame.sprites.data;
  if(F47(self,u32,8)==6){u32 pos=func_0805055C(F47(self,u32,0x15C),F47(self,u32,0x158));u32 y=sprite.f.y+0x73;sprite.f.y=y+((pos<<30)>>30)*17;{u32 x=sprite.f.x+8;x+=((pos<<25)>>27)<<3;sprite.f.x=x;}}
  else{sprite.f.x=sprite.f.x+236;sprite.f.y=sprite.f.y+160;if(!(st.w<<31)&&(i32)(st.w<<30)<0&&({u32 k_=FL550(self);k_&8;})&&sound)SoundManager_PlaySongById(sound,0xCA);}
  sprite.f.pal=(u16)Palette47(self,0x10);
  sprite.f.tile=(Tile47(self,0x18)<<22)>>22;
  sprite.f.mosaic=1;
  {u8*sp8=(u8*)&sprite;u8*list=(u8*)sprites;u32 count=*(u8*)sprites;if(count<=127){u8*q=list+((count<<3)+4);*(u32*)q=sprite.w.a;*(u16*)(q+4)=*(u16*)(sp8+4);*list=count+1;}}
  {u32 da=(u32)&base,db=(u32)self+1;da+=db;db+=da;}
 }
 u16 v=0;
 u32 layer=H8_47(self)->layer;
 F47(display,u16,0)|=(0x100<<layer)|0x6000;
 {u32 l2=layer*2;u32 l4=layer*4;R16_47*bg=(R16_47*)At47(display,l2+8);WP47(bg,({u32 k_=*(u16*)bg;k_&0x73;})|((H8_47(self)->base<<8)|(HDR47(self)->pri*4)));
 WP47(At47(display,l4+0x10),v);WP47(At47(display,l4+0x12),0xFFB0);}
 WR47(0x48,0x3F);WR47(0x4A,0x3F&~(1<<layer));
 u32 progress=F47(self,u8,0xC);
 if(progress>8){
  {u8*obj=self+0xD0;i32 idx=TilePaletteManager_PalettePool_HandleToIndex(F47(obj,void*,4),F47(F47(obj,u8*,4),i32,4));
  if(idx>=0){
   struct{u32 a;u32 b;} sprite;
   i32 i,j,k,x,v,id,nexti,ish,nextid,i2;u32 count,flag;u8*p,*q,*sptr;
   i=0;id=0x6b;
   do{
    ish=idx<<4;k=i+obj[0x18];if(k>2)k-=3;
    p=F47(obj+8,u8*,k*4);x=8;nexti=i+1;nextid=id+0x11;i2=nextid;sptr=(u8*)&sprite;
    {u8*pp4=p+4;u8*ppe=p;j=6;
     do{
      *(u64*)&base=0;flag=0x1000;base.a=((((base.a|flag)&0xffff3fff)|0x4000)&0x3fffffff)|0x80000000;
      v=F47(ppe,i32,8);
      if(((0-v)|v)<0){u32 tile=(TilePaletteManager_TilePool_ResolveHandle(pp4,v)<<22)>>22;u32 m=0xfffffc00;base.b=(base.b&m)|tile;}
      else{u32 m=0xfffffcff;m&=base.a;base.a=m|0x200;}
      *(u64*)&sprite=*(u64*)&base;
      {u32 yb;u32 m;i2=id;yb=(u8)i2;m=0xffffff00;sprite.a=(sprite.a&m)|yb;}
      ((struct{u16 lo;u16 x:9;}*)sptr)->x=x;
      sptr[5]=(sptr[5]&15)|ish;
      count=*(u8*)sprites;
      if(count<=127){q=(u8*)sprites+((count<<3)+4);*(u32*)q=sprite.a;*(u16*)(q+4)=*(u16*)((u8*)&sprite+4);*(u8*)sprites=count+1;}
      pp4+=16;ppe+=16;j--;x+=32;
     }while(j>=0);
    }
    i=nexti;do{id=nextid;}while(0);i2=0;
   }while(i<=2);
  }}
  QueueCall47(queue,0x10,self+0x120);WR47(0x40,0xF0);WR47(0x44,0x68A0);
  if((F47(self,u8,0x1DC)<<31)){if(NZO47(self,0x1D4)&&NZO47(self,0x1E8)){
   if(F47(self,u8,0x500)&&NZO47(self,0x548)){
    u8*sq=self+0x534;St47 st;st.w=func_0805E634(sq);Bundle47 frame=FRAME47(self,sq,0x538);
    if(((i32)(st.w<<30)<0)){const Part47*pt=&frame.tiles;const void*data=pt->data;u32 n=pt->Size();if(n>256)n=256;u32 tile=Tile47(self,0x1D4);Upload47(self,data,(MEM_VRAM + 0x10F00)+tile*32,n);const Part47*pp=&frame.palette;const void*pdata=pp->data;n=pp->Size();if(n>32)n=32;i32 p=Palette47(self,0x548);Upload47P(self,pdata,(MEM_PALETTE + 0x200)+p*32,n);}
    Panel47 panel;panel.x=52;panel.y=92;panel.tile=Tile47(self,0x1D4)+120;panel.palette=Palette47(self,0x548);panel.mosaic=1;func_0805E6E0(sprites,frame.sprites.Data(),frame.sprites.Size(),&panel);
   }
   Bundle47 frame;func_080AD740(&frame,self+0x1E4);
   if(((i32)(F47(self,u8,0x1DC)<<30)<0)){const Part47*pt=&frame.tiles;const void*data=pt->data;u32 n=pt->Size();if(n>3072)n=3072;u32 tile=Tile47(self,0x1D4);Upload47(self,data,(MEM_VRAM + 0x10000)+tile*32,n);const Part47*pp=&frame.palette;const void*pdata=pp->data;n=pp->Size();if(n>32)n=32;i32 p=Palette47(self,0x1E8);Upload47P(self,pdata,(MEM_PALETTE + 0x200)+p*32,n);FL47(self,0x1DC)->b1=0;}
   Panel47 panel;panel.x=40;panel.y=104;panel.tile=Tile47(self,0x1D4);panel.palette=Palette47(self,0x1E8);panel.mosaic=1;func_0805E6E0(sprites,frame.sprites.Data(),frame.sprites.Size(),&panel);
  }}
  St47 fl;fl.w=F47(self,u8,0x1F0);if((fl.w<<31)&&NZO47(self,0x1D4)){
   F47(display,u16,0x48)|=0x3F00;F47(display,u16,0x4A)|=(0x3F&~(1<<H8_47(self)->layer))<<8;WR47(0x42,0x80F0);WR47(0x46,0x5068);
   if(((i32)(fl.w<<30)<0)){u32 tile=Tile47(self,0x1D4);u32 i=0;Queue47*qu=&F47(self,Queue47,0x3C);u32 destination=(MEM_VRAM + 0x10C00)+tile*32;u8*source=self+0x1F8;do{Command47 c(source,destination,256);if(F47(self,u32,0x3C)<=7){Command47*p;do{do{do{do{do{p=qu->commands+F47(self,u32,0x3C);}while(0);}while(0);}while(0);}while(0);}while(0);if(p)*p=c;++F47(self,u32,0x3C);}destination+=256;source+=0x104;i++;}while(i<=2);FL47(self,0x1F0)->b1=0;}
   {OamU47 s;s.d=0;s.f.y=0x54;s.f.x=0x88;s.f.shape=1;s.f.size=2;s.f.tile=((Tile47(self,0x1D4)+0x60)<<22)>>22;s.f.pal=(u16)Palette47(self,0x10);s.f.mosaic=1;u8*sp8=(u8*)&s;u32 i;XT47*xt;for(i=0,xt=(XT47*)&s;i<=2;++i){u32 count=*(u8*)sprites;if(count<=127){u8*q=(u8*)sprites+((count<<3)+4);*(u32*)q=s.w.a;*(u16*)(q+4)=*(volatile u16*)((u8*)&s+4);*(u8*)sprites=count+1;}xt->x+=32;xt->tile+=8;}}
  }
  else{WR47(0x42,0xF0F0);WR47(0x46,0xA0A0);}
 }
 else{i32 h=func_080D0692(progress*56,9);i32 y=132-h/2;i32 w=func_080D0692(progress*240,9);i32 x=120-w/2;WR47(0x40,(x<<8)|(x+w));WR47(0x44,(y<<8)|(y+h));WR47(0x42,0xF0F0);WR47(0x46,0xA0A0);}
 if(F47(self,u32,4)==2){F47(display,u16,0x48)|=0x2020;F47(display,u32,0x50)=(1<<H8_47(self)->layer)|0x08083F40;}
 else if(F47(self,u32,4)==1&&NZ47(self,0x130)==0)QueueCall47(events,0x10,self+0x130);
 QueueCall47(queue,0x10,self+0xC0);
 }else{u32 layer=H8_47(self)->layer;F47(display,u16,0)&=~((0x100<<layer)|0x6000);if(F47(self,u32,4)==1&&NZ47(self,0x130))QueueCall47(events,0x14,self+0x130);}
 return F47(self,u32,8);
}
