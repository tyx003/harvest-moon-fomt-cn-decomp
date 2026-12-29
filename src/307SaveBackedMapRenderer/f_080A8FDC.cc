/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#include "prelude.h"
#include "gbaio.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
extern u8 D_080E4E68[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ95(x) (((u32)(u16)(u32)(x))>>16)
#define AT95(p,T,o) (*(T*)((u8*)(p)+(o)))
extern "C" {
void *sub_080D39E0(void*,const void*,u32);
void *func_0805E410(void*,const void*);
void DmaTransfer_CopyMemoryDma3(const void*,void*,u32);
void func_080D07E4(const void*,void*);
u32 GameDate_GetEffectiveSeason(void*);
u8 *func_080A40D0(u32);
void func_080A9CA8(void*,i32,i32);
u16 func_080AA960(i32,u8);
extern u8 D_080E4E68[];
extern u8 D_08106DA4[],D_08106E54[],D_08106D78[],D_08106D4C[],D_08106DFC[],D_08106DD0[],D_08106E28[];
}
struct Part95 {const u8 *data;u16 size;Part95(){} Part95(const u8*p,u16 n):data(p),size(n){} u32 Size()const{return data?size:0;}};
struct Bundle95 {Part95 a,b,c,d;Bundle95():a(0,0),b(0,0),c(0,0),d(0,0){} Bundle95(const Bundle95&o){sub_080D39E0(this,&o,sizeof(*this));}};
struct Archive95;
struct ArchiveV95 {void*reserved[3];Part95(*Entry)(Archive95*,u16);Bundle95(*Bundle)(Archive95*,u16);};
struct Archive95 {ArchiveV95*v;u8 *p4,*p8,*pC,*p10,*p14,*p18,*p1C;u16 n20,n22,n24,n26,n28,n2A,n2C;
 ~Archive95(){v=(ArchiveV95*)D_080E4E68;}
 Bundle95 Get(u16 id){ArchiveV95*table=v;Part95 entry=table->Entry(this,id);return table->Bundle(this,*(const u16*)entry.data);}
};
struct Node95 {u32 flags;Node95*parent,*left,*right;i32 kind;u16 tile;};
struct Iterator95 {Node95*node;bool operator!=(const Iterator95&o)const{return node!=o.node;}Iterator95&operator++();};
extern "C" {Iterator95 func_080AA948(void*);Iterator95 func_080AA954(void*);Node95*func_080E22C8(Node95*);}
inline Iterator95&Iterator95::operator++(){node=func_080E22C8(node);return *this;}
struct Blend95 {u8 a:5;u16 b:5;void Set(u8 x,u16 y){a=x;b=y;}};
static inline void BlendRow95(void*a,const void*b,void*c,const Blend95&w){((void(*)(void*,const void*,void*,Blend95))(MEM_IWRAM + 0xC2C))(a,b,c,w);}
template<class T>static inline void Fill95(T*first,T*last,const u32&value){for(;first!=last;++first)*first=value;}
static inline void BlendRows95(u8*base,const Blend95&w,u16*colors,u32 first,u32 last){u32 color=0x14A5;Fill95(colors,colors+16,color);u32 i=first;u8*row=base+i*32;void(*f)(void*,const void*,void*,u32)=(void(*)(void*,const void*,void*,u32))(MEM_IWRAM + 0xC2C);for(;i<last;row+=32,i++)f(row,colors,row,*(const u32*)&w);}
typedef char ArchiveSize95[sizeof(Archive95)==48?1:-1];
typedef char BundleSize95[sizeof(Bundle95)==32?1:-1];
typedef char PartSize95[sizeof(Part95)==8?1:-1];
typedef char BlendSize95[sizeof(Blend95)==4?1:-1];
struct Dst95{u8 pad[0x1C];u8*dst[4];};
#define Destination95(self,index) (((Dst95*)(self))->dst[index])
#define Upload95(source,self,index,offset,size) ({const void*s_=(source);DmaTransfer_CopyMemoryDma3(s_,Destination95(self,index)+(offset),size);})
static inline Bundle95*GetInto95(Bundle95*result,Archive95&a,u16 id){ArchiveV95*table=a.v;Part95 entry=table->Entry(&a,id);((void(*)(Bundle95*,Archive95*,u16))table->Bundle)(result,&a,*(const u16*)entry.data);return result;}
static inline void Put95(Bundle95&bundle,u8*self,i32 index,u32 offset){DmaTransfer_CopyMemoryDma3(bundle.c.data,Destination95(self,index)+offset,bundle.c.Size());}
#define Graphic95(archive,bundle,id,self,index,offset) ({bundle=archive.Get(id);Put95(bundle,self,index,offset);})
static inline void PutL95(Bundle95&bundle,u8*self,i32 index,const u8*info){DmaTransfer_CopyMemoryDma3(bundle.c.data,Destination95(self,index)+(info[2]<<5),bundle.c.Size());}
static inline void PutH95(Bundle95&bundle,u8*self,i32 index,u32 offset){const u8*d=bundle.c.data+HZ95(index);DmaTransfer_CopyMemoryDma3(d,Destination95(self,index)+offset,d?bundle.c.size:0);}
static inline void PutG95(Bundle95&bundle,u8*self,i32 index,u32 offset){const u8*d=bundle.c.data+HZ95(index);DmaTransfer_CopyMemoryDma3(d,Destination95(self,index)+offset,bundle.c.Size());}
struct Desc95{u8 pad[0x20];const void*src[2];u8 first;u8 count;};
#define OverlayV95(self,index,mode,raw) ({const Desc95*d_=(const Desc95*)(raw);if(d_->src[mode==3?1:0]){u32 n_=d_->count<<8;DmaTransfer_CopyMemoryDma3(d_->src[mode==3?1:0],Destination95(self,index)+((d_->first-1)<<5),n_>>3);}})
#define OverlayN95(self,index,raw) ({const Desc95*d_=(raw);if(d_->src[0]){u8 c_=d_->count;DmaTransfer_CopyMemoryDma3(d_->src[0],Destination95(self,index)+((d_->first-1)<<5),c_<<5);}})
extern "C" void func_080A8FDC(u8*self,i32 mode,i32 index){
 u8*flags=AT95(self,u8*,0x94)+0x214C;
 u8*definition=func_080A40D0(AT95(self,u32,4));
 i32 season=GameDate_GetEffectiveSeason(AT95(self,u8*,0x94)+0x10);
 i32 variant=AT95(AT95(self,u8*,0x94),i32,8);
 Archive95 archive;func_0805E410(&archive,(const void*)0x083ED9FC);
 switch(AT95(self,i32,0)){case 45:case 46:season=1;mode=1;variant=0;break;case 47:season=3;mode=1;variant=4;break;case 44:default:break;}
 switch(AT95(self,u32,4)){
 case 16:
  switch(mode){case 0:case 1:case 2:if(!variant)func_080D07E4(AT95(definition,const void*,4),Destination95(self,index));else func_080D07E4((const void*)0x0849AB8C,Destination95(self,index));break;
  case 3:if(!variant)func_080D07E4(AT95(definition,const void*,8),Destination95(self,index));else func_080D07E4((const void*)0x0849ACBC,Destination95(self,index));break;}
  break;
 case 17:
  if(((u32)flags[0x5D]<<28>>30)==1){func_080D07E4((const void*)0x0849AD48,Destination95(self,index));break;}
  switch(mode){case 0:case 1:case 2:if(!variant)func_080D07E4(AT95(definition,const void*,4),Destination95(self,index));else func_080D07E4((const void*)0x0849D0E0,Destination95(self,index));break;
  case 3:if(!variant)func_080D07E4(AT95(definition,const void*,8),Destination95(self,index));else func_080D07E4((const void*)0x0849D214,Destination95(self,index));break;}
  break;
 default:
  switch(mode){case 0:case 1:case 2:func_080D07E4(AT95(definition,const void*,4),Destination95(self,index));break;
  case 3:func_080D07E4(AT95(definition,const void*,8),Destination95(self,index));break;}
  break;
 }
 switch(AT95(self,u32,4)){
 case 0:{
  if(mode!=3)Upload95((const void*)0x0845C4C4,self,index,0x100,0x60);else Upload95((const void*)0x0845C6A4,self,index,0x100,0x60);
  switch(season){case 0:Upload95((const void*)0x08420150,self,index,0x160,0x80);break;case 1:Upload95((const void*)0x084213E0,self,index,0x160,0x80);break;case 2:Upload95((const void*)0x0841EC5C,self,index,0x160,0x80);break;}
  if(mode==3){u8**dst=({u8**a_=((Dst95*)self)->dst;a_+index;});u16 colors[16];u16 spare[16];Blend95 weights;Blend95*p=&weights;{u32 a_=10;p->a=a_;}{u32 b_=20;p->b=b_;}BlendRows95(*dst,weights,colors,9,15);
  }break;}
 case 1:{Upload95((const void*)0x0845D654,self,index,0x100,0x60);
  if(mode==3){u8**dst=({u8**a_=((Dst95*)self)->dst;a_+index;});u16 colors[16];u16 spare[16];Blend95 weights;Blend95*p=&weights;{u32 a_=10;p->a=a_;}{u32 b_=20;p->b=b_;}BlendRows95(*dst,weights,colors,8,15);
  }break;}
 case 12:
  if(mode!=3){switch(season){case 0:Upload95((const void*)0x08470E40,self,index,0xC0,0x20);break;case 2:Upload95((const void*)0x08470E80,self,index,0xC0,0x20);break;}}
  else{switch(season){case 0:Upload95((const void*)0x08470E60,self,index,0xC0,0x20);break;case 2:Upload95((const void*)0x08470EA0,self,index,0xC0,0x20);break;}}break;
 case 51:{Bundle95 bundle;switch(season){case 0:Graphic95(archive,bundle,0x12F,self,index,0x160);break;case 1:Graphic95(archive,bundle,0x151,self,index,0x160);break;case 2:Graphic95(archive,bundle,0x110,self,index,0x160);break;}break;}
 case 4:case 6:{Bundle95 bundle;switch(season){case 0:Graphic95(archive,bundle,({u16 i_=0x130;if(mode!=3)i_--;i_;}),self,index,0x160);break;case 1:Graphic95(archive,bundle,({u16 i_=0x152;if(mode!=3)i_--;i_;}),self,index,0x160);break;case 2:Graphic95(archive,bundle,({u16 i_=0x111;if(mode!=3)i_--;i_;}),self,index,0x160);break;}break;}
 case 42:case 43:{Bundle95 bundle;bundle=archive.Get(0x109);PutG95(bundle,self,index,0x140);Graphic95(archive,bundle,0x147,self,index,0x160);Graphic95(archive,bundle,0x40,self,index,0x180);Graphic95(archive,bundle,0x190,self,index,0x1A0);break;}
 }
 if(AT95(self,i32,0)==6){
  if(((u32)flags[0x5D]<<30>>30)==1)OverlayV95(self,index,mode,(const void*)0x08106DA4);
  if(((u32)flags[0x54]<<30>>30)==1)OverlayN95(self,index,(const Desc95*)D_08106E54);
  if((((u32)AT95(flags,u16,0x4E)<<23)>>30)==1)OverlayN95(self,index,(const Desc95*)D_08106D78);
  if((((u32)flags[0x4F]<<26)>>30)==1)OverlayN95(self,index,(const Desc95*)D_08106D78);
  if((((u32)flags[0x4E]<<28)>>30)==1){OverlayN95(self,index,(const Desc95*)D_08106D4C);OverlayN95(self,index,(const Desc95*)D_08106DFC);}
  if((((u32)flags[0x51]<<27)>>30)==1)OverlayN95(self,index,(const Desc95*)D_08106DD0);
  if((((u32)flags[0x52]<<29)>>30)==1)OverlayN95(self,index,(const Desc95*)D_08106D4C);
  if((((u32)flags[0x55]<<27)>>30)==1){OverlayN95(self,index,(const Desc95*)D_08106D4C);OverlayN95(self,index,(const Desc95*)D_08106DFC);}
  if((((u32)flags[0x56]<<29)>>30)==1)OverlayN95(self,index,(const Desc95*)D_08106D4C);
  if((flags[0x4C]>>6)==1){OverlayV95(self,index,mode,(const void*)0x08106E28);OverlayV95(self,index,mode,(const void*)0x08106D78);}
 }
 Iterator95 it=func_080AA948(self+0x9C),end=func_080AA954(self+0x9C);
 for(;it!=end;++it){i32 kind=it.node->kind;const u8*info=(const u8*)it.node+20;u16 id=func_080AA960(kind,mode==3);Bundle95 bundle=archive.Get(id);PutL95(bundle,self,index,info);}
 func_080A9CA8(self,mode,index);
}
