/* HMcn semantic names: generated ABI aliases */
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define F72(p,T,o) (*(T*)((u8*)(p)+(o)))
struct __attribute__((packed)) Tool72 {Tool72(u32);u8 id;};
struct __attribute__((packed)) Stack72:Tool72 {Stack72(Tool72,u32);u8 amount;};
struct Part72 {const void*data;u16 count;Part72():data(0),count(0){}};
namespace A72 {extern "C" {void*func_080D314C(void*,const void*,u32);}}
struct Bundle72 {Part72 sprites,tiles,palette,other;Bundle72(){}Bundle72(const Bundle72&r){A72::func_080D314C(this,&r,32);}};
struct Archive72;struct ArchiveV72 {void*destructors[3];Part72(*entry)(const Archive72*,u32);Bundle72(*bundle)(const Archive72*,u32);};
struct Archive72 {ArchiveV72*table;};
namespace A72 {extern "C" {
void*func_0805E410(void*,const void*);void*func_0805E568(void*,void*,u32,u32);void func_0805E5A4(void*,u32);
void SceneContext_SetDisplayFlagAndWait(void*),func_080C7FC4(void*),SceneContext_UpdateFrame(void*),SceneContext_InputUpdateKeys(void*),func_080C90D0(void*);u32 SceneContext_InputGetNewKeys(void*);
u8*SceneContext_GetDisplayRegs(void*);void*SceneContext_GetTaskQueue(void*);void*func_080005D4(u32);void ScreenFade_StateConstruct(void*,void*),ScreenFade_StartTowardZero(void*,u32,u32,u32),ScreenFade_StartTowardFull(void*,u32,u32,u32);
u8 func_0800B104(void*,u32);u32 func_0800B120(void*,u32);
u16 func_0800DB40(const Tool72*);const u8*func_0800DB14(const Tool72*);Tool72 func_0800DBF0(const Stack72*);i32 func_0800DB10(const Tool72*);u8 func_0800DC14(const Stack72*);u32 func_0800DC28(const Stack72*);void func_0800DC3C(Stack72*,u32);
u32 func_0800F970(void*,u32),func_0800B3F0(void*,u32),func_0800F9DC(void*,u32),func_0800B454(void*,u32);u32 func_0800FEA8(void*,u32,u32),func_0800B588(void*,u32,u32);
void func_0804E81C(void*,u16,u32,u32,u16,i32);void func_0804E98C(u32,u8*,u32);void func_0804EB50(u32,void*,u32,i32,i32);
void func_080758E4(void*,i16),func_08075A80(void*,i16),func_0807CD44(void*,u32),func_080CA3B0(void*,const void*),func_08050BDC(void*,u32),func_08050BE8(void*),func_080CA0A4(void*,u32,u32,u32),func_080CA304(void*),func_080CA19C(void*),func_080CA3FC(void*,const void*),func_080C8A2C(void*,u32),func_0809A6F8(void*,u32),func_080C7F74(void*);
u32 func_080D3330(const u8*);
}}
using namespace A72;
struct ArchiveData72:Archive72 {const void*sequences,*bundles,*sprites,*tiles,*palettes,*other,*sequenceEntries;u16 sequenceCount,bundleCount,spriteCount,tileCount,paletteCount,otherCount,entryCount;ArchiveData72(){func_0805E410(this,(const void*)0x083ED9FC);}~ArchiveData72(){table=(ArchiveV72*)0x080E4E68;}};
struct RawPart72{const void*data;u16 count;};
struct Controller72 {Archive72*archive;RawPart72 sequence;u16 index,remaining;i16 step;u8 pending;Controller72(Archive72*a){func_0805E568(this,a,0,256);}Bundle72 Frame()const;};
static inline Bundle72 GetB72(ArchiveV72*t,Archive72*a,u32 id){return t->bundle(a,id);}
inline Bundle72 Controller72::Frame()const{ArchiveV72*t=archive->table;u32 o=index*4;return GetB72(t,archive,*(const u16*)((const u8*)sequence.data+o));}
struct Panel72 {i16 x,y;u16 palette,tile,priority;u32 effect;u8 flip,matrix;u32 mode;bool mosaic;Panel72():x(0),y(0),palette(0),tile(0),priority(0),effect(0),flip(0),matrix(0),mode(0),mosaic(false){}};
struct Preview72 {i16 x,y;Controller72 animation;Panel72 panel;u8 dirty;Bundle72 frame;Preview72(Archive72*a):x(0),y(0),animation(a),dirty(0){}};
struct IconRow72 {i16 row;i32 column;const void*tiles,*palette;IconRow72(){}};
template<class T,u32 N>struct List72 {u32 count;T entries[N];u32 Count()const{return count;}const T&At(u32 i)const{return entries[i];}T Get(u32 i)const{return entries[i];}void Append(const T&v){if(count<N){int d1;{int d2;{int d3;{T*p=entries+count;if(p)new(p)T(v);}}}++count;}}};
typedef List72<u32,40> MenuList72;typedef List72<IconRow72,40> RowList72;
struct __attribute__((packed)) Date72{u8 season:2;};
struct Product72 {u32 id,price;};extern "C" const Product72 D_080FD560[];
struct Event72 {u32 active,state;void*table;void*fade;bool Busy()const{return active!=0;}void Destroy(){((void(*)(Event72*,u32))F72(table,void*,12))(this,3);}};
struct Owner72 {Event72*p;u8 z[0];explicit Owner72(Event72*q):p(q){}Event72*operator->()const{return p;}~Owner72(){if(p)p->Destroy();}};
struct Text72 {u8 data[100];void Clear(){data[0]=0;}void Append(const u8*s){u32 len=func_080D3330(data);u8*end=data+len;u32 room=99-len;if(room){u32 n=func_080D3330(s);if(n>room)n=room;func_080D314C(end,s,n);end[n]=0;}}void Append2(const u8*s,const u8*s2){u32 len=func_080D3330(data);u8*end=data+len;u32 room=99-len;if(room){u32 n=func_080D3330(s2);if(n>room)n=room;func_080D314C(end,s,n);end[n]=0;}}void AppendC(const u8*s){u32 len=func_080D3330(data);u8*end=data+len;u32 room=99-len;if(room){u32 n=func_080D3330(s);if(n>room)n=room;func_080D314C(end,s,n);end[n]=0;s=0;}}};
typedef char ArchiveSize72[sizeof(ArchiveData72)==48?1:-1];typedef char PreviewSize72[sizeof(Preview72)==88?1:-1];typedef char RowSize72[sizeof(IconRow72)==16?1:-1];
struct Blk72{u8 q[3];} __attribute__((packed));struct R16_72 {u16 v;Blk72 e[0];R16_72(u16 x){x=x;*(u16*)&v=x;}} __attribute__((packed,aligned(2)));
static inline u8*Game72(u8*s){return F72(s,u8*,8);}static inline Stack72*Held72(u8*s){return (Stack72*)(Game72(s)+0x1C34);}
static inline void Enqueue72(u8*s,Event72*event){void*q=SceneContext_GetTaskQueue(s);((void(*)(void*,Event72*))F72(F72(q,void*,8),void*,16))(q,event);}
static inline Product72 ProductAt72(u8*s,u32 i){return D_080FD560[F72(s,MenuList72,0x2A4).entries[i]];}
static inline void EnqueueO72(u8*s,const Owner72&o){void*q=SceneContext_GetTaskQueue(s);((void(*)(void*,Event72*))F72(F72(q,void*,8),void*,16))(q,o.p);}
static inline Product72 Selected72(u8*s){return D_080FD560[F72(s,MenuList72,0x2A4).At(F72(s,u32,0x10))];}
#define Message72(s,text,sound) do{func_080CA3B0(s,(const void*)(text));func_08050BDC((s)+0x348,sound);}while(0)
static inline bool SameIdR72(const Tool72&t,const u32&id){return func_0800DB10(&t)==id;}
static inline bool SameId72(const Tool72&t,u32 id){return func_0800DB10(&t)==id;}
static inline bool CanAfford72(u32 money,const u32&price){return money>=price;}
static inline void SetReg72(u8*d,const u16&v){F72(d,u16,0x50)=v;}
static inline Product72 ProductAtE72(u32 e){return D_080FD560[e];}
extern "C" void func_0807CD80(u8*self){
 do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{SceneContext_SetDisplayFlagAndWait(self);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);func_080C7FC4(self);u8*stats=Game72(self)+0x54;
 switch(((Date72*)(Game72(self)+0x11))->season){
 case 0:{
 F72(self,MenuList72,0x2A4).Append(0);
 F72(self,MenuList72,0x2A4).Append(1);
 F72(self,MenuList72,0x2A4).Append(2);
 u32 count=0;
 if(func_0800B104(stats,0)&&func_0800B120(stats,0)>99)count=1;
 if(func_0800B104(stats,1)&&func_0800B120(stats,1)>99)++count;
 if(func_0800B104(stats,2)&&func_0800B120(stats,2)>99)++count;
 if(count==3)F72(self,MenuList72,0x2A4).Append(3);
 F72(self,MenuList72,0x2A4).Append(12);break;}
 case 1:{
 F72(self,MenuList72,0x2A4).Append(4);
 F72(self,MenuList72,0x2A4).Append(5);
 F72(self,MenuList72,0x2A4).Append(6);
 u32 count=0;
 if(func_0800B104(stats,5)&&func_0800B120(stats,5)>99)count=1;
 if(func_0800B104(stats,6)&&func_0800B120(stats,6)>99)++count;
 if(func_0800B104(stats,7)&&func_0800B120(stats,7)>99)++count;
 if(count==3)F72(self,MenuList72,0x2A4).Append(7);
 F72(self,MenuList72,0x2A4).Append(12);break;}
 case 2:{
 F72(self,MenuList72,0x2A4).Append(8);
 F72(self,MenuList72,0x2A4).Append(9);
 F72(self,MenuList72,0x2A4).Append(10);
 u32 count=0;
 if(func_0800B104(stats,10)&&func_0800B120(stats,10)>99)count=1;
 if(func_0800B104(stats,11)&&func_0800B120(stats,11)>99)++count;
 if(func_0800B104(stats,12)&&func_0800B120(stats,12)>99)++count;
 if(count==3)F72(self,MenuList72,0x2A4).Append(11);
 F72(self,MenuList72,0x2A4).Append(12);break;}
 }
 IconRow72 icon;Product72 product;icon.column=16;i32 row=4;union AB72{u32 w[12];} abuf;ArchiveData72*ap=(ArchiveData72*)&abuf;func_0805E410(ap,(const void*)0x083ED9FC);Preview72 preview(ap);
 for(u32 i=0;i<F72(self,MenuList72,0x2A4).Count();++i){icon.row=row*8;product=ProductAtE72(F72(self,MenuList72,0x2A4).At(i));Tool72 tool(product.id);u16 seq=func_0800DB40(&tool);func_0805E5A4(&preview.animation,seq);preview.frame=preview.animation.Frame();icon.tiles=(&preview.frame.tiles)->data;icon.palette=(&preview.frame.palette)->data;F72(self,RowList72,0x20).Append(icon);{u8*dst=F72(F72(self,void*,0x1C),u8*,0x18);dst+=row*64;dst+=0x32;func_0804EB50(product.price,dst,160,0,32);}func_0804E81C(F72(F72(self,void*,0x1C),u8*,0x18)+row*64+0x34,32,2,2,0,32);row+=2;}
 func_080758E4(F72(self,void*,0x1C),F72(self,i16,12));func_08075A80(F72(self,void*,0x1C),(i16)((row+8)*8));func_0807CD44(self,F72(self,u32,0x10));u8*regs=SceneContext_GetDisplayRegs(self);F72(regs,R16_72,0x50)=R16_72(63);
 {Event72*event=(Event72*)func_080005D4(16);void*display=SceneContext_GetDisplayRegs(self);event->active=0;event->state=0;event->table=(void*)0x080E4FC0;ScreenFade_StateConstruct(&event->fade,display);Owner72 owner(event);ScreenFade_StartTowardZero(&owner.p->fade,0x889,1,1);EnqueueO72(self,owner);bool done=false;
 for(;;){SceneContext_UpdateFrame(self);SceneContext_InputUpdateKeys(self);if(owner.p->Busy()){func_080C90D0(self);continue;}if(done)goto out;
 switch(F72(self,u32,0x708)){
 case 0:{if(F72(self,u32,0x14)!=F72(self,u32,0x10))func_0807CD44(self,F72(self,u32,0x10));
 if(self[0x6A1]){const u32 hoff=0x1C34;product=Selected72(self);u32 price=product.price;u32 capacity=func_0800F970(Game72(self)+0x1C38,product.id);capacity+=func_0800B3F0(Game72(self)+0x380,product.id);if(func_0800DC14(((Stack72*)(Game72(self)+hoff))))capacity+=99;else{Tool72 held=func_0800DBF0(((Stack72*)(Game72(self)+hoff)));if(SameIdR72(held,product.id))capacity+=99-func_0800DC28(((Stack72*)(Game72(self)+hoff)));}
 u32 bag=func_0800F9DC(Game72(self)+0x1C38,product.id);u32 heldCount=0;u32 storage=func_0800B454(Game72(self)+0x380,product.id);if(!func_0800DC14(((Stack72*)(Game72(self)+hoff)))){Tool72 held=func_0800DBF0(((Stack72*)(Game72(self)+hoff)));if(SameIdR72(held,product.id))heldCount=func_0800DC28(((Stack72*)(Game72(self)+hoff)));}u8 number[8];func_0804E98C(bag+heldCount+storage,number,7);
 if(CanAfford72(F72(Game72(self),u32,0x1AA8),product.price)){if(!capacity){func_080CA3B0(self,(const void*)0x080FD5C8);F72(self,u32,0x708)=2;}else{func_080CA0A4(self+0x684,price,capacity,5);F72(self,u32,0x708)=3;Tool72 tool(product.id);F72(self,Text72,0x6A4).Clear();const u8*name=func_0800DB14(&tool);Text72&text=F72(self,Text72,0x6A4);text.Append2(name,(const u8*)((u32)name+(((u32)(u16)(u32)name)>>16)));text.AppendC((const u8*)0x080FD5F0);text.AppendC(*(const u8**)0x08118A10);text.Append(number);text.AppendC(*(const u8**)0x081189FC);func_080CA3FC(self,F72(self,Text72,0x6A4).data);}}else{Message72(self,0x080FD5F8,0x46);F72(self,u32,0x708)=2;}}
 else{if((u16)SceneContext_InputGetNewKeys(self)&2){if(self[0x70C])Message72(self,0x080FD620,0x43);else Message72(self,0x080FD63C,0x46);F72(self,u32,0x708)=4;}}
 F72(self,u32,0x14)=F72(self,u32,0x10);func_080C8A2C(self,F72(self,MenuList72,0x2A4).count);break;}
 case 1:if(F72(self,u32,0x350)==3){Message72(self,0x080FD650,0x43);F72(self,u32,0x708)=2;}break;
 case 2:if(F72(self,u32,0x350)==3){func_08050BE8(self+0x348);F72(self,u32,0x708)=0;F72(self,u32,0x14)=0xFFFFFFFFU;}break;
 case 3:if(SceneContext_InputGetNewKeys(self)&1){const u32 hoff=0x1C34;u8*box=self+0x684;u32 amount=F72(box,u32,0x14);bool allInStorage=true;func_080CA304(box);func_0807CD44(self,F72(self,u32,0x10));product=Selected72(self);func_0809A6F8(Game72(self)+0x1AA8,product.price*amount);func_080C7F74(self);bool heldEmpty=func_0800DC14(((Stack72*)(Game72(self)+hoff)));if(heldEmpty){Stack72*held=((Stack72*)(Game72(self)+hoff));*held=Stack72(Tool72(product.id),amount);goto none;}else{{Tool72 held=func_0800DBF0(((Stack72*)(Game72(self)+hoff)));if(SameIdR72(held,product.id)){u32 room=99-func_0800DC28(((Stack72*)(Game72(self)+hoff)));if(amount>room){func_0800DC3C(((Stack72*)(Game72(self)+hoff)),room);amount-=room;if(room)allInStorage=false;}else{func_0800DC3C(((Stack72*)(Game72(self)+hoff)),amount);amount=0;}}}if(amount){u32 left=func_0800FEA8(Game72(self)+0x1C38,product.id,amount);if(amount>left)allInStorage=false;if(left){func_0800B588(Game72(self)+0x380,product.id,left);if(allInStorage)func_080CA3B0(self,(const void*)0x080FD664);else func_080CA3B0(self,(const void*)0x080FD6B0);}else goto none;}else none:func_080CA3B0(self,(const void*)0x080FD620);}func_08050BDC(self+0x348,0x44);F72(self,u32,0x708)=1;self[0x70C]=1;}
 else if((u16)SceneContext_InputGetNewKeys(self)&2){func_080CA304(self+0x684);F72(self,u32,0x708)=0;func_0807CD44(self,F72(self,u32,0x10));}else{u8*box=self+0x684;if(box[8])func_080CA19C(box);}break;
 case 4:if(F72(self,u32,0x350)==3&&!owner.p->Busy()){done=true;{u32 id=0x889;ScreenFade_StartTowardFull(&owner.p->fade,id,1,1);}EnqueueO72(self,owner);}break;
 }func_080C90D0(self);}
}out:;((ArchiveData72*)&abuf)->~ArchiveData72();}
extern "C" {void*__6Tool72Ui() __attribute__((alias("func_0800DB0C")));void*__7Stack72G6Tool72Ui() __attribute__((alias("func_0800DBC0")));}
