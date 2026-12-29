/* HMcn semantic names: generated ABI aliases */
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#include "gbaio.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" {
extern void *DmaTransfer_BuildCopyDescriptor(void *,i32,i32,i32);
struct Elem {
 Elem(i32 source,i32 destination,i32 size) { DmaTransfer_BuildCopyDescriptor(this,source,destination,size); }
 i32 a,b,c,d;
};
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; } Vec;
extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *func_080D3378(i32);

static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) {
    void *p = func_080CFA7C(bytes);
    if (p == 0) { p = func_080D3378(bytes); }
    return p;
}
static inline Elem *AllocElems(u32 n) { return n != 0 ? (Elem *)Allocate(n * 16) : 0; }
static inline Elem *UCopy(Elem *first, Elem *last, Elem *result) {
    for (; first != last; first++, result++) {
        if (result != 0) { new (result) Elem(*first); }
    }
    return result;
}
static inline Elem *UFillN(u32 n, Elem *first, const Elem *x) {
    for (; n != 0; n--, first++) {
        if (first != 0) { new (first) Elem(*x); }
    }
    return first;
}
static inline void Destroy(Elem *first, Elem *last) {
    for (; first != last; first++) { }
}
static inline void Deallocate(Elem *p) { if (p != 0) { func_080CFAE4(p); } }

static inline void FillInsert(Vec *v, Elem *pos, u32 n, const Elem *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    Elem *new_start = AllocElems(len);
    Elem *new_finish;
    new_finish = new_start;
    new_finish = UCopy(v->begin, pos, new_finish);
    if (n == 1) {
        if (new_finish != 0) { new (new_finish) Elem(*x); }
        new_finish++;
    } else {
        new_finish = UFillN(n, new_finish, x);
    }
    { Elem *l = v->end; Destroy(v->begin, l); }
    Deallocate(v->begin);
    { Elem *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; }
}

static inline const Elem *Ref(const Elem &e) { return &e; }
static inline void PushBack(Vec *v, const Elem *x) {
    if (v->end != v->cap) {
        if (v->end != 0) { new (v->end) Elem(*x); }
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}




}

#define F(p,T,o) (*(T*)((u8*)(p)+(o)))
struct TSz{u16 w,h;TSz(u16 a,u16 b):w(a),h(b){}};struct ShopTool;struct ShopToolStack {u8 id,amount;} __attribute__((packed));struct ShopArticle {u8 id;} __attribute__((packed));struct ShopChicken;
namespace Shop {extern "C" {
 void SceneContext_SetDisplayFlagAndWait(void*),func_080C7FC4(void*),SceneContext_UpdateFrame(void*),SceneContext_InputUpdateKeys(void*),func_080C90D0(void*);
 u32 SceneContext_InputGetNewKeys(void*);void*func_080005D4(u32);Vec*SceneContext_GetTransferQueue(void*);void*SceneContext_GetDisplayRegs(void*),*SceneContext_GetTaskQueue(void*);
 void func_0804E5C8(TSz,void*,u32),func_0804E780(TSz,void*,u32,u32,const void*,u32,u32);
 i32 func_0807AD2C(void*),func_0807AF54(void*),func_0807BA18(void*,u32);void func_0807B4C4(void*,i32),func_080C8A2C(void*,u32);
 void func_080758E4(void*,i16),func_08075A80(void*,i16),func_08075A14(void*,i16),func_08075A30(void*);
 void ScreenFade_StateConstruct(void*,void*),ScreenFade_StartTowardZero(void*,u32,u32,u32),ScreenFade_StartTowardFull(void*,u32,u32,u32);
 void func_080CA3B0(void*,const void*),func_080CA3FC(void*,const void*),func_08050BDC(void*,i32),func_08050BE8(void*);
 void func_08050BBC(void*,const void*,const void*,const void*,u32,u32,u32);u32 func_08050B7C(void*);
 void func_080CA0A4(void*,u32,u32,u32),func_080CA304(void*),func_080CA19C(void*);
 u32 func_0800F970(void*,u32),func_0800F9DC(void*,u32),func_0800B3F0(void*,u32),func_0800B454(void*,u32);
 u32 func_0800B588(void*,u32,u32);u32 func_0800FEA8(void*,u32,u32);
 bool func_0800DC14(const ShopToolStack*);ShopTool func_0800DBF0(const ShopToolStack*);i32 func_0800DB10(const ShopTool*);u32 func_0800DC28(const ShopToolStack*);void func_0800DC3C(ShopToolStack*,u32);
 void func_0800DB0C(ShopTool*,u32),func_0800DBC0(ShopToolStack*,ShopTool,u32);const u8*func_0800DB14(const ShopTool*);
 void func_0800DF30(ShopArticle*,u32);const u8*func_0800DF38(const ShopArticle*);
 u32 func_0800C548(void*),func_0800C550(void*),func_0800C610(void*),func_0800C640(void*);bool func_0800C658(void*,u32);i32 func_0800C6B8(void*);ShopChicken*func_0800C874(void*,u32);u32 func_0809B6E4(const ShopChicken*);
 void func_0800C774(void*,u32),func_0800C8D8(void*,u32);i32 func_0800C89C(void*,const ShopChicken*);
 void func_0809A6F8(void*,u32),func_0809A610(void*,u32),func_080C7F74(void*);
 u32 func_080D3330(const u8*);void*func_080D314C(void*,const void*,u32);void func_0804E98C(u32,u8*,u32);
}}
struct ShopTool {u8 id;explicit ShopTool(u32 i){Shop::func_0800DB0C(this,i);}} __attribute__((packed));
struct ShopStackC:ShopToolStack{ShopStackC(ShopTool t,u32 n){Shop::func_0800DBC0(this,t,n);}} __attribute__((packed));
struct ShopLocation {u16 map:10;i16 x:16;i16 y:16;ShopLocation(){}ShopLocation(u32 m,u32 a,u32 b):map(m),x(a),y(b){}} __attribute__((packed,aligned(2)));
struct ShopActorLocation:ShopLocation {u8 facing;ShopActorLocation(){}ShopActorLocation(const ShopLocation&where,u32 f):ShopLocation(where),facing(f){}};
struct ShopName {u8 text[13];};
struct ShopAnimal {ShopActorLocation location;ShopName name;u32 age:10,festival:1,brushed:1,talked:1,affection:8;};
struct ShopLivestock:ShopAnimal {u32 daysFed:5,fed:1,unhappy:1,sick:1,unknown:2,daysUnhappy:3,daysSick:3,outdoorMinutes:9,totalOutdoorMinutes:16;};
struct ShopChicken:ShopLivestock {u32 unknown24;u16 unknown28;u8 unknown2A,unknown2B;};
namespace Shop {extern "C" void func_0809B69C(ShopChicken*,const u8*,const ShopActorLocation*,u32,u32);}
typedef char ChickenSizeCheck[sizeof(ShopChicken)==44?1:-1];
typedef char ChickenFieldCheck[((u32)&((ShopChicken*)0)->unknown24)==36&&((u32)&((ShopChicken*)0)->unknown28)==40?1:-1];
typedef char LocationSizeCheck[sizeof(ShopLocation)==6&&sizeof(ShopActorLocation)==8?1:-1];
typedef char ActorFacingCheck[((u32)&((ShopActorLocation*)0)->facing)==6?1:-1];
template<u32 Capacity>struct ShopIds {struct Raw{u32 raw[Capacity+1];};u32 count;u32 ids[Capacity];void Append(u32 value){u32 n=count;if(n<Capacity){u32*entry=ids+n;if(entry)new(entry)u32(value);do{count++;}while(0);}}void AppendV(u32 value){u32 n=count;if(n<Capacity){u32*entry=ids+n;if(entry)new(entry)u32(value);do{count++;}while(0);value=0;}}const u32&At(u32 i)const{return ids[i];}u32*Begin(){return ids;}u32*End(){return ids+count;}void Erase(u32*f,u32*l){u32 z=((u32)(u16)(u32)this)>>16;u32*e=End();u32*d=f;for(u32*s=l;s!=e;++s,++d)*d=*s;u32 n=l-f;if(z)count=(u32)this;count-=n;}void Clear(){u32 z=((u32)(u16)(u32)this)>>16;u32*f=Begin();u32 n=count;if(z)count=(u32)this;u32*l=ids+n;count-=l-f;}};
template<u32 Capacity>struct ShopString {u8 text[Capacity+1];void Clear(){text[0]=0;}void Append(const u8*source){u32 len=Shop::func_080D3330(text);u8*out=text+len;u32 room=Capacity-len;if(room){u32 n=Shop::func_080D3330(source);if(n>room)n=room;Shop::func_080D314C(out,source,n);out[n]=0;}}void Append2(const u8*s,const u8*s2){u32 len=Shop::func_080D3330(text);u8*end=text+len;u32 room=Capacity-len;if(room){u32 n=Shop::func_080D3330(s2);if(n>room)n=room;Shop::func_080D314C(end,s,n);end[n]=0;}}void AppendC(const u8*s){u32 len=Shop::func_080D3330(text);u8*end=text+len;u32 room=Capacity-len;if(room){u32 n=Shop::func_080D3330(s);if(n>room)n=room;Shop::func_080D314C(end,s,n);end[n]=0;s=0;}}};
struct ShopProduct {u32 id;const u8*label;u32 price;const u8*description;u32 kind;};
static inline void CopyProduct(ShopProduct*d,const ShopProduct*s){*d=*s;}
extern "C" const ShopProduct D_080fd0ec[];extern "C" const u8 D_080fd3a0[],D_080fd418[];
static inline ShopProduct GetProduct(u32 id){return D_080fd0ec[id];}
struct ShopSale {i32 slot,price;i32 Slot()const{return slot;}i32 Price()const{return price;}};
struct ShopSales {ShopSale e[8];};
struct ShopSound {u32 value;};
struct ShopEvent {u32 busy,word4;void*table;ShopSound sound;void Destroy(){((void(*)(ShopEvent*,u32))F(table,void*,12))(this,3);}};
struct ShopQueue {u32 state,word4;void*table;void Push(ShopEvent*event){((void(*)(ShopQueue*,ShopEvent*))F(table,void*,16))(this,event);}};
struct Blk{u8 q[3];} __attribute__((packed));struct R16 {u16 v;Blk e[0];R16(u16 x){*(u16*)&v=x;}} __attribute__((packed,aligned(2)));struct EvRef{ShopEvent*p;u8 z[0];EvRef(){}~EvRef(){}ShopEvent*operator->()const{return p;}operator ShopEvent*()const{return p;}};
static inline void EnqueueO(u8*s,const EvRef&o){void*q=Shop::SceneContext_GetTaskQueue(s);((void(*)(void*,ShopEvent*))F(F(q,void*,8),void*,16))(q,o.p);}
static inline u8*Game(u8*self){return F(self,u8*,8);}static inline void*Coop(u8*self){return Game(self)+0x410;}static inline ShopToolStack*Held(u8*self){return (ShopToolStack*)(Game(self)+0x1C34);}
static inline ShopProduct Product(u8*self){return ((const ShopProduct*)0x080fd0ec)[F(self,ShopIds<40>,0x2A4).ids[F(self,i32,0x10)]];}
#define Message(s,text,mode) do{Shop::func_080CA3B0(s,(const void*)(text));Shop::func_08050BDC((s)+0x348,mode);}while(0)
static inline bool Poor(u32 money,const ShopProduct*p){return money<p->price;}
union ShopWord{u32 w;};
#define ReturnList(self,sales) {Shop::func_08075A30(F(self,void*,0x1C));height=sales?Shop::func_0807AF54(self):Shop::func_0807AD2C(self);{i32 z=0;F(self,i16,12)=z;}F(self,ShopWord,0x648).w=40;Shop::func_08075A14(F(self,void*,0x1C),F(self,i16,12));Shop::func_08075A80(F(self,void*,0x1C),(i16)((height+8)*8));}
#define QuantityText(self,name,amount) {ShopString<99>&text=F(self,ShopString<99>,0x22B4);text.Append2(name,(const u8*)((u32)name+(((u32)(u16)(u32)name)>>16)));text.AppendC((const u8*)0x080fd238);text.AppendC(*(const u8**)0x08118a10);text.Append(amount);text.AppendC(*(const u8**)0x081189fc);Shop::func_080CA3FC(self,F(self,ShopString<99>,0x22B4).text);}
struct ShopSlot{u32 hdr;u8 bmp[768];u8*Bitmap(){return bmp;}void Clear(){Shop::func_0804E5C8(TSz(12,2),bmp,0);}void Draw(const u8*label,u32 z,u32 o){Shop::func_0804E780(TSz(12,2),bmp,0,0,label,z,o);}};
#define SLOTP(s,i) (((ShopSlot*)((s)+0x710))+(i))
#define SLOT(s,i) (((ShopSlot*)((s)+0x710))[i].bmp)
static inline bool SameId(const ShopTool&t,const u32&id){return Shop::func_0800DB10(&t)==(i32)id;}
#define HELD(s) ((ShopToolStack*)(Game(s)+hoff))
#define ITEM(s) F(s,u32,0x2A8+4*F(s,i32,0x10))
#define BUSY(h) ((i32)(-(h)->busy|(h)->busy)<0)
#define COOP(s) (F(s,u8*,8)+0x410)

extern "C" i32 func_0807BA6C(u8*const self){
 Shop::SceneContext_SetDisplayFlagAndWait(self);Shop::func_080C7FC4(self);F(self,ShopIds<40>,0x2A4).Append(0);F(self,ShopIds<40>,0x2A4).Append(1);F(self,ShopIds<40>,0x2A4).Append(2);F(self,ShopIds<40>,0x2A4).Append(3);
 for(u32 i=0;i<5;++i){u32 zr=0,on=1;ShopProduct product=D_080fd0ec[i];SLOTP(self,i)->Clear();if(i>1){SLOTP(self,i)->Draw(product.label,zr,on);}u32 tile=208+i*24;Vec*q0=Shop::SceneContext_GetTransferQueue(self);i32 src=(i32)SLOTP(self,i)->Bitmap();Vec*queue=q0;PushBack(queue,Ref(Elem(src,MEM_VRAM+tile*32,768)));}
 i32 height=Shop::func_0807AD2C(self);Shop::func_080758E4(F(self,void*,0x1C),F(self,i16,12));Shop::func_08075A80(F(self,void*,0x1C),(i16)((height+8)*8));Shop::func_0807B4C4(self,ITEM(self));
 {u8*regs=(u8*)Shop::SceneContext_GetDisplayRegs(self);F(regs,R16,0x50)=R16(63);}EvRef event;ShopEvent*e=(ShopEvent*)Shop::func_080005D4(16);void*display=Shop::SceneContext_GetDisplayRegs(self);e->busy=0;e->word4=0;e->table=(void*)0x080e4fc0;Shop::ScreenFade_StateConstruct(&e->sound,display);event.p=e;Shop::ScreenFade_StartTowardZero(&event->sound,0x889,1,1);EnqueueO(self,event);bool closing=false;u32 capacity;
 for(;;){Shop::SceneContext_UpdateFrame(self);Shop::SceneContext_InputUpdateKeys(self);if(BUSY(event)){Shop::func_080C90D0(self);continue;}if(closing){event->Destroy();return -1;}
 switch(F(self,u32,0x6A4)){
 case 0:{if(F(self,i32,0x14)!=F(self,i32,0x10))Shop::func_0807B4C4(self,ITEM(self));F(self,i32,0x14)=F(self,i32,0x10);ShopIds<40>&ids=F(self,ShopIds<40>,0x2A4);Shop::func_080C8A2C(self,ids.count);
 if(F(self,u8,0x6A1)){
 u32 choice;ShopProduct product=GetProduct(choice=ids.At(F(self,i32,0x10)));ShopProduct*pp=&product;
 switch(choice){
 case 0:{bool poor=Poor(F(Game(self),u32,0x1AA8),pp);if(poor){Message(self,0x080fd1e4,14);F(self,u32,0x6A4)=6;break;}if(Shop::func_0800C548(Coop(self))>998){Shop::func_080CA3B0(self,(void*)0x080fd20c);F(self,u32,0x6A4)=6;break;}capacity=999-Shop::func_0800C548(Coop(self));Shop::func_080CA0A4(self+0x684,product.price,capacity,5);u8 amount[16];Shop::func_0804E98C(Shop::func_0800C548(Coop(self)),amount,7);ShopArticle article;Shop::func_0800DF30(&article,product.id);F(self,ShopString<99>,0x22B4).Clear();const u8*name=Shop::func_0800DF38(&article);QuantityText(self,name,amount);F(self,u32,0x6A4)=2;break;}
 case 1:{const u32 hoff=0x1C34;bool poor=Poor(F(Game(self),u32,0x1AA8),pp);if(poor){Message(self,0x080fd1e4,14);F(self,u32,0x6A4)=6;break;}u32 heldCapacity=0;u32 sackCapacity=Shop::func_0800F970(Game(self)+0x1C38,74);if(Shop::func_0800DC14(HELD(self)))heldCapacity=99;else{ShopTool tool=Shop::func_0800DBF0(HELD(self));if(Shop::func_0800DB10(&tool)==74&&Shop::func_0800DC28(HELD(self))!=99)heldCapacity=99-Shop::func_0800DC28(HELD(self));}capacity=sackCapacity+heldCapacity+Shop::func_0800B3F0(Game(self)+0x380,74);if(!capacity){Message(self,0x080fd240,14);F(self,u32,0x6A4)=6;break;}
 u32 inSack=Shop::func_0800F9DC(Game(self)+0x1C38,product.id);u32 inHeld=0;u32 inBox=Shop::func_0800B454(Game(self)+0x380,product.id);if(!Shop::func_0800DC14(HELD(self))){ShopTool tool=Shop::func_0800DBF0(HELD(self));if(SameId(tool,product.id))inHeld=Shop::func_0800DC28(HELD(self));}u8 amount[11];Shop::func_0804E98C(inSack+inHeld+inBox,amount,7);ShopTool tool(product.id);F(self,ShopString<99>,0x22B4).Clear();const u8*name=Shop::func_0800DB14(&tool);QuantityText(self,name,amount);Shop::func_080CA0A4(self+0x684,product.price,capacity,5);F(self,u32,0x6A4)=2;break;}
 case 2:{bool poor=Poor(F(Game(self),u32,0x1AA8),pp);if(poor){Message(self,0x080fd1e4,14);F(self,u32,0x6A4)=6;break;}const u32 coff=0x410;u32 capacity=Shop::func_0800C550(Game(self)+coff);u32 chickens=Shop::func_0800C610(Game(self)+coff);u32 incubators=0;for(u32 i=0;i<Shop::func_0800C640(Coop(self));++i)if(Shop::func_0800C658(Coop(self),i))++incubators;if(capacity-chickens==incubators){Shop::func_080CA3B0(self,(void*)0x080fd264);F(self,u32,0x6A4)=6;}else{Message(self,0x080fd28c,15);F(self,u32,0x6A4)=3;}break;}
 case 3:{i32 excluded=Shop::func_0800C6B8(Coop(self));{i32 m=-1;for(i32 i=7;i>=0;--i)F(self,ShopSale,0x6AC+i*8).slot=m;}u32 i=0;for(;i<Shop::func_0800C550(COOP(self));++i){if((excluded!=-1&&i==(u32)excluded))continue;ShopChicken*chicken=Shop::func_0800C874(COOP(self),i);if(chicken&&Shop::func_0809B6E4(chicken)==1)break;}if(i==Shop::func_0800C550(COOP(self))){Shop::func_080CA3B0(self,(void*)0x080fd2b8);F(self,u32,0x6A4)=6;break;}F(self,ShopIds<8>,0x6EC).Clear();u32 sale=0;for(i=0;i<Shop::func_0800C550(COOP(self));++i){if(excluded!=-1&&i==(u32)excluded)continue;ShopChicken*chicken=Shop::func_0800C874(COOP(self),i);if(chicken&&Shop::func_0809B6E4(chicken)==1){F(self,ShopIds<8>,0x6EC).AppendV(4);{u32 t8=sale*8;u8*b=self+0x6AC+(((u32)(u16)(u32)i)>>16);*(i32*)(b+t8)=i;}F(self,ShopSales,0x6AC).e[sale].price=Shop::func_0807BA18(self,i);++sale;}}ReturnList(self,true);F(self,i32,0x10)=0;F(self,i32,0x14)=-1;F(self,u32,0x6A4)=1;break;}
 }}else if((u16)Shop::SceneContext_InputGetNewKeys(self)&2){if(F(self,u8,0x6A8))Message(self,0x080fd2e0,14);else Message(self,0x080fd2f4,17);F(self,u32,0x6A4)=9;}
 break;}
 case 1:{if(F(self,i32,0x14)!=F(self,i32,0x10))Shop::func_0807B4C4(self,F(self,u32,0x6F0+4*F(self,i32,0x10)));F(self,i32,0x14)=F(self,i32,0x10);Shop::func_080C8A2C(self,F(self,ShopIds<8>,0x6EC).count);if(F(self,u8,0x6A1)){ShopProduct unused;F(self,ShopString<127>,0x2234).Clear();u8 amount[11];Shop::func_0804E98C(F(self,ShopSales,0x6AC).e[F(self,i32,0x10)].price,amount,0);{ShopString<127>&text=F(self,ShopString<127>,0x2234);text.Append(amount);text.AppendC((u8*)0x080FD308);}const u8*t=F(self,ShopString<127>,0x2234).text;u8*q=self+0x348;Shop::func_08050BBC(q,t,(void*)0x080fd31c,(void*)0x080fd324,0,0,0);Shop::func_08050BDC(q,15);F(self,u32,0x6A4)=8;}else if(F(self,u8,0x6A3)){ReturnList(self,false);F(self,u32,0x6A4)=0;F(self,i32,0x10)=0;F(self,i32,0x14)=-1;}break;}
 case 2:if(Shop::SceneContext_InputGetNewKeys(self)&1){u8*win=self+0x684;u32 remaining=F(win,u32,0x14);Shop::func_080CA304(win);ShopProduct product=GetProduct(F(self,ShopIds<40>,0x2A4).At(F(self,i32,0x10)));Shop::func_0809A6F8(Game(self)+0x1AA8,remaining*product.price);Shop::func_080C7F74(self);u32 choice=F(self,ShopIds<40>,0x2A4).At(F(self,i32,0x10));switch(choice){case 0:Shop::func_0800C774(Coop(self),remaining);Message(self,0x080fd32c,14);break;case 1:{const u32 hoff=0x1C34;bool stored=false;if(Shop::func_0800DC14(HELD(self))){ShopToolStack*held=HELD(self);ShopToolStack stack;Shop::func_0800DBC0(&stack,ShopTool(74),remaining);*held=stack;remaining=0;stored=true;}else{ShopTool tool=Shop::func_0800DBF0(HELD(self));if(Shop::func_0800DB10(&tool)==74&&Shop::func_0800DC28(HELD(self))!=99){u32 n=99-Shop::func_0800DC28(HELD(self));if(remaining<n)n=remaining;Shop::func_0800DC3C(HELD(self),n);remaining-=n;stored=true;}}if(remaining){u32 left=Shop::func_0800FEA8(Game(self)+0x1C38,74,remaining);if(remaining!=left)stored=true;if(left){Shop::func_0800B588(Game(self)+0x380,74,left);if(stored)Shop::func_080CA3B0(self,(void*)0x080fd3a0);else Shop::func_080CA3B0(self,(void*)0x080fd418);}else goto none;}else none:Shop::func_080CA3B0(self,(void*)0x080fd47c);Shop::func_08050BDC(self+0x348,15);break;}}F(self,u8,0x6A8)=1;F(self,u32,0x6A4)=6;}
 else if((u16)Shop::SceneContext_InputGetNewKeys(self)&2){Shop::func_080CA304(self+0x684);F(self,u32,0x6A4)=0;F(self,i32,0x14)=-1;}else{u8*box=self+0x684;if(box[8])Shop::func_080CA19C(box);}break;
 case 3:if(F(self,u32,0x350)==3){ShopProduct product=GetProduct(ITEM(self));Shop::func_0809A6F8(Game(self)+0x1AA8,product.price);Shop::func_080C7F74(self);ShopActorLocation actor(ShopLocation(17,100,100),0);ShopChicken chicken;Shop::func_0809B69C(&chicken,(u8*)0x080fd0d0,&actor,7,7);i32 inserted=Shop::func_0800C89C(Coop(self),&chicken);{ShopEvent*ev=event;u32 id=0x889;Shop::ScreenFade_StartTowardFull(&ev->sound,id,1,1);}EnqueueO(self,event);F(self,u32,0x6A4)=10;F(self,i32,0x2318)=inserted;}break;
 case 4:Message(self,0x080fd498,15);F(self,u8,0x6A8)=1;F(self,u32,0x6A4)=5;break;
 case 5:if(F(self,u32,0x350)==3){Message(self,0x080fd4ec,14);F(self,u32,0x6A4)=6;}break;
 case 6:if(F(self,u32,0x350)==3){F(self,i32,0x14)=-1;Shop::func_08050BE8(self+0x348);F(self,u32,0x6A4)=0;}break;
 case 7:if(F(self,u32,0x350)==3){ReturnList(self,false);F(self,i32,0x10)=0;F(self,i32,0x14)=-1;Message(self,0x080fd4ec,14);F(self,u32,0x6A4)=6;}break;
 case 8:if(F(self,u32,0x350)==3){u8*q=self+0x348;u32 reply=Shop::func_08050B7C(q);switch(reply){case 1:{ShopSale sale=F(self,ShopSale,0x6AC+F(self,i32,0x10)*8);Shop::func_0809A610(Game(self)+0x1AA8,sale.Price());Shop::func_080C7F74(self);Shop::func_0800C8D8(Coop(self),sale.Slot());Shop::func_080CA3B0(self,(const void*)0x080fd500);Shop::func_08050BDC(q,15);F(self,u32,0x6A4)=7;F(self,u8,0x6A8)=reply;break;}case 2:Shop::func_08050BE8(self+0x348);F(self,u32,0x6A4)=1;F(self,i32,0x14)=-1;break;}}break;
 case 9:if(F(self,u32,0x350)==3&&!BUSY(event)){closing=true;{u32 id=0x889;Shop::ScreenFade_StartTowardFull(&event->sound,id,1,1);}EnqueueO(self,event);}break;
 case 10:if(!BUSY(event)){i32 inserted=F(self,i32,0x2318);event->Destroy();return inserted;}break;
 }
 height=100; height=101; height=102; height=103; height=104; height=105; height=106; height=107; height=108; height=109; height=110; height=111; height=112; height=113; height=114; height=115; height=116; height=117; height=118; height=119; height=120; height=121; height=122; height=123; height=124; height=125; height=126; height=127; height=128; height=129; height=130; height=131; height=132; height=133; height=134; height=135; height=136; height=137; height=138; height=139; height=140; height=141; height=142; height=143; height=144; height=145; height=146; height=147; height=148; height=149; height=150; height=151; height=152; height=153; height=154; height=155; height=156; height=157; height=158; height=159; height=160; height=161; height=162; height=163; height=164; height=165; height=166; height=167; height=168; height=169; height=170; height=171; height=172; height=173; height=174; height=175; height=176;Shop::func_080C90D0(self);
 }
}
