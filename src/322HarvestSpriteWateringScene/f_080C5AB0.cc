/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PaletteHandleSet_Init func_08007714
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define TilePaletteManager_TileHandleSet_Init func_08008364
#define TilePaletteManager_TileHandleSet_Destroy func_0800836C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetRepeatKeys func_080088DC
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008C40 func_08008C40
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#define DmaTransfer_BuildCopyDescriptor func_08008F14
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
 Elem(){}
 i32 a,b,c,d;
};
}
// Original STLport _vector.h VectorBase and _alloc.h allocator proxy.
template<class T> struct NativeAllocatorLayout {
 T*allocate(u32)const;
 void deallocate(T*,u32)const;
};
template<class T> struct NativeAllocProxy:NativeAllocatorLayout<T> {T*data;};
template<class T> struct NativeVectorBase {T*begin;T*end;NativeAllocProxy<T>storage;};
struct Vec:NativeVectorBase<Elem> {};
typedef char NativeVectorSize[sizeof(Vec)==16?1:-1];
typedef char NativeProxySize[sizeof(NativeAllocProxy<Elem>)==8?1:-1];
typedef char NativeVectorStart[((u32)&((Vec*)0)->begin)==0?1:-1];
typedef char NativeVectorFinish[((u32)&((Vec*)0)->end)==4?1:-1];
typedef char NativeVectorAllocator[((u32)&((Vec*)0)->storage)==8?1:-1];
typedef char NativeVectorCapacity[((u32)&((Vec*)0)->storage.data)==12?1:-1];
extern "C" {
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
        if (result != 0) { *result = *first; }
    }
    return result;
}
static inline Elem *UFillN(u32 n, Elem *first, const Elem *x) {
    for (; n != 0; n--, first++) {
        if (first != 0) { *first = *x; }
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
        if (new_finish != 0) { *new_finish = *x; }
        new_finish++;
    } else {
        new_finish = UFillN(n, new_finish, x);
    }
    { Elem *l = v->end; Destroy(v->begin, l); }
    Deallocate(v->begin);
    { Elem *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->storage.data = ec; }
}

static inline void PushBack(Vec *v, const Elem *x) {
    if (v->end != v->storage.data) {
        if (v->end != 0) { *v->end = *x; }
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}




}

#define F(p,T,o) (*(T*)((u8*)(p)+(o)))
namespace C60 {extern "C" {
 void *func_080005D4(u32);void func_08000608(void*);
 u32 TilePaletteManager_TilePool_ResolveHandle(void*,u32);Vec*SceneContext_GetTransferQueue(void*);
 void DmaTransfer_CopyMemoryDma3(const void*,u32,u32);void DmaTransfer_FillMemoryDma3(u32,void*,u32);
 void func_080C0EEC(void*);

 void func_0804E98C(u32,u8*,u32);

 void *func_080D314C(void*,const void*,u32);
}}
struct Sprite60 {u32 first,second;};
namespace C60 {extern "C" Sprite60 func_0804E8BC(i32,i32,i32,u32,u32,u32,u32);}
struct Part60 {const void*address;u16 count;u32 Size()const{return address?count:0;}};
struct Bundle60 {
 Part60 sprites,tiles,palette,other;
 Bundle60(const Bundle60&r){C60::func_080D314C(this,&r,sizeof(*this));}
};
struct Archive60 {virtual ~Archive60();virtual Part60 GetEntry(u32)const;virtual Bundle60 GetBundle(u32)const;};
struct Entry60 {u16 id,duration;};
struct Controller60 {
 Archive60*archive;Part60 sequence;u16 index,remaining;i16 step;u8 pending;
 Bundle60 GetFrame()const{return archive->GetBundle(*(const u16*)((const u8*)sequence.address+(index<<2)));}
};
namespace C60 {extern "C" {
 Controller60*func_0805E568(void*,void*,u32,u32);
 void func_0805E5A4(Controller60*,u32);
}}
struct Panel60 {
 i16 x,y;u16 palette,tile,priority;u32 effect;u8 flip,matrix;u32 mode;bool mosaic;
 Panel60():x(0),y(0),palette(0),tile(0),priority(0),effect(0),flip(0),matrix(0),mode(0),mosaic(false){}
};
typedef char PanelSize60[sizeof(Panel60)==28?1:-1];
typedef char ControllerSize60[sizeof(Controller60)==20?1:-1];
typedef char BundleSize60[sizeof(Bundle60)==32?1:-1];
struct Size60 {u16 w,h;Size60(u16 a,u16 b):w(a),h(b){}};
namespace C60 {extern "C" {
void func_0804E5C8(Size60,void*,u32);
void func_0804E780(Size60,void*,u32,u32,const u8*,u32,u32);
void TilePaletteManager_TileHandleSet_Init(void*),TilePaletteManager_TileHandleSet_Destroy(void*,i32),TilePaletteManager_PaletteHandleSet_Init(void*),TilePaletteManager_PaletteHandleSet_Destroy(void*,i32);
void *func_08050A4C(void*,i32,i32,i32,void*,void*,void*);void func_08050A98(void*,i32);
u32 func_08050AC0(void*),func_08050AC8(void*,void*,void*,void*,void*,void*,void*);void func_08050AE8(void*),func_08050B18(void*,const void*),func_08050B64(void*);
void *SceneContext_GetInput(void*),*SceneContext_GetResourceQueue(void*),*SceneContext_GetDisplayRegs(void*),*SceneContext_GetTaskQueue(void*),*SceneContext_GetEvents(void*);
void SoundManager_Unresolved_08008C40(void*,u32,u32),func_080C2780(void*),SceneContext_UpdateFrame(void*),SceneContext_InputUpdateKeys(void*);u32 SceneContext_InputGetRepeatKeys(void*);void SoundManager_PlaySongById(void*,u32);u32 func_080D3330(const u8*);
}}
struct Blk3{u8 q[3];};
struct ResourceOwner60 {void*value;Blk3 e[0];ResourceOwner60(){C60::TilePaletteManager_TileHandleSet_Init(this);}~ResourceOwner60(){C60::TilePaletteManager_TileHandleSet_Destroy(this,2);}};
struct TileInner60 {void*value;};
struct TileOwner60 {TileInner60 in;Blk3 e[0];TileOwner60(){C60::TilePaletteManager_PaletteHandleSet_Init(&in);}~TileOwner60(){C60::TilePaletteManager_PaletteHandleSet_Destroy(&in,2);}};
struct FourValues60 {i32 values[4];FourValues60(){}void Clear(){i32*v=values;for(i32 i=0;i<4;i++)v[i]=0;}FourValues60(const i32&a,const u8&b,const u8&c,const i32&d){i32 v[4];v[0]=a;v[1]=b;v[2]=c;v[3]=d;{i32*dp=values;i32*sp=v;lblM:C60::func_080D314C(dp,sp,16);}}FourValues60&operator=(const FourValues60&r){const i32*sp=r.values;C60::func_080D314C(this,sp,16);return *this;}i32&operator[](u32 i){return values[i];}const i32&operator[](u32 i)const{return values[i];}};
static inline void Own(void **slot,void *n){if(n!=*slot)C60::func_08000608(*slot);*slot=n;}
static inline Panel60 *init(void *q){Panel60*p=(Panel60*)q;u8 z=0;p->x=0;p->y=0;p->palette=0;p->tile=0;p->priority=0;p->effect=0;p->flip=z;p->matrix=z;p->mode=0;p->mosaic=z;return p;}
static inline void ResetDlg(void**h,void*created){void**slot=h;void*obj=created;if(obj!=*slot&&*slot!=0)C60::func_08050A98(*slot,3);*slot=obj;}
struct Own4{void*v;};
struct Own8{Own4 r,t;Blk3 e[0];};
static inline void NewDlg(u8*self){void*storage=C60::func_080005D4(4);Own8 o;Own4*tp;if(storage)tp=0;C60::TilePaletteManager_TileHandleSet_Init(&o.r);tp=(Own4*)((u8*)&o+((((u32)(u16)(u32)storage)>>16)+4));C60::TilePaletteManager_PaletteHandleSet_Init(tp);ResetDlg((void**)(self+0x51c),C60::func_08050A4C(storage,0,24,0,0,&o.r,tp));C60::TilePaletteManager_PaletteHandleSet_Destroy(tp,2);C60::TilePaletteManager_TileHandleSet_Destroy(&o.r,2);}
struct Reg16{u16 v;~Reg16(){}};
static inline void SetReg16(u16*r){Reg16 t;u16*tp=&t.v;*tp=0x1740;*r=*tp;}
static inline Elem *MakeUp(Elem *e,i32 a,i32 b,i32 c){DmaTransfer_BuildCopyDescriptor(e,a,b,c);return e;}
#define DialogStep60(self) ({void*dialog=F(self,void*,0x51c);void*input=C60::SceneContext_GetInput(self);void*sprites=C60::SceneContext_GetResourceQueue(self);void*display=C60::SceneContext_GetDisplayRegs(self);void*queue=C60::SceneContext_GetTaskQueue(self);void*events=C60::SceneContext_GetEvents(self);void*f=self+0x814;C60::func_08050AC8(dialog,input,sprites,display,queue,events,f);})
struct ArchiveTable60 {void*destructors[3];Part60(*GetEntry)(Archive60*,u32);Bundle60(*GetBundle)(Archive60*,u32);};
static inline Bundle60 GetB2(ArchiveTable60*t,Archive60*a,u32 id){return t->GetBundle(a,id);}
static inline Bundle60 GetB(Archive60*a,u32 id){return a->GetBundle(id);}
static inline void SetReg(u16*r,const u16&v){*r=v;}
static inline void PushC(Vec*v0,i32 p,u32 val,u32 n,i32 base){Elem e;Vec*v=v0;PushBack(v,MakeUp(&e,p,(val<<5)+base,n));}
static inline void PushE(Vec*v0,u8*t,i32 d){Elem r;Vec*v;i32 data=F(t,i32,0);i32 a;lblE:a=data;{u32 count=0;if(a)count=F(t,u16,4);v=v0;{Elem*e=MakeUp(&r,a,d,count);PushBack(v,e);}}}
#define NEWANIM(SRC) C60::func_0805E568(C60::func_080005D4(20),F(self,void*,SRC),0,256)
#define TILE(sl) C60::TilePaletteManager_TilePool_ResolveHandle((sl),F(sl,u32,4))
#define SA(K) F(self,Controller60*,K)
#define SB(K) F(self,Panel60*,K)
#define OWNA(K,SRC) Own((void**)(self+K),NEWANIM(SRC))
#define OWNR(K) Own((void**)(self+K),init(C60::func_080005D4(28)))
#define PUSHES(F1,SL,F2,PAL) {Vec*v1=C60::SceneContext_GetTransferQueue(self);u8*f1=self+F1;i32 p1=F(f1,i32,0);u8*sl=SL;u32 val=TILE(sl);PushC(v1,p1,val,F(f1,i32,0)?F(f1,u16,4):0,(MEM_VRAM + 0x10000));}\
 PushE(C60::SceneContext_GetTransferQueue(self),self+F2,PAL);
#define UP(AN,OUT,F1,SLO,F2,PAL) {Bundle60 *out=(Bundle60*)(self+OUT);*out=SA(AN)->GetFrame();} PUSHES(F1,self+SLO,F2,PAL)
static inline u8 *Row(u8*self,u32 index){return (u8*)(index*0x104+(u32)self);}
static inline u8 *RowZ(u8*self,u32 index,u32 z){return (u8*)(index*0x104+((u32)self+z));}
static inline u8 *Buf(u8*self,u32 index){u8*b=(u8*)(index*0x104+(u32)self);b+=0x110;return b;}
static inline void DrawNumber60(u8*self,u32 index,i32 number,u8*text){
 C60::func_0804E98C(number,text,0);
 {u8*b=Row(self,index);C60::func_0804E5C8(Size60(4,2),b+=0x110,0);}
 if(index!=2){u32 x=32-C60::func_080D3330(text)*8;u8*b=RowZ(self,index,((u32)(u16)x)>>16);i32 color=5;C60::func_0804E780(Size60(4,2),b+=0x110,x,0,text,0,color);}
 else{u32 x=32-C60::func_080D3330(text)*8;i32 color=7;C60::func_0804E780(Size60(4,index),self+0x318,x,0,text,0,color);}
 {Vec*v1=C60::SceneContext_GetTransferQueue(self);u8*b=Buf(self,index);u32 c=0x88c;u8*sl;lblS:sl=self+c;u32 val=index*8+TILE(sl);u32 n=256;PushC(v1,(i32)b,val,n,(MEM_VRAM + 0x10000));}
}

extern "C" void func_080C5AB0(u8*const self){
 i32 difference=F(self,u8,0x96e)-F(self,u8,0x978);
 F(self,i32,0x974)=difference+F(self,u8,0x970)-F(self,u8,0x978);
 if(F(self,i32,0x974)<0)F(self,i32,0x974)=0;
 if(F(self,i32,0x974)>=F(self,u8,0x97c))F(self,u8,0x96a)=1;
 FourValues60 target;FourValues60 snapshot(difference,F(self,u8,0x970),F(self,u8,0x978),F(self,i32,0x974));target=snapshot;
 SetReg16((u16*)C60::SceneContext_GetDisplayRegs(self));
 ResetDlg((void**)(self+0x51c),0);
 NewDlg(self);
 DialogStep60(self);
 if(F(self,u8,0x96a)==0)OWNA(0x750,0x540);else OWNA(0x750,0x53c);
 OWNR(0x754);
 Controller60**an=&SA(0x750);
 C60::func_0805E5A4(*an,0);
 SB(0x754)->x=64;SB(0x754)->y=64;
 {Panel60*r=SB(0x754);u8*sl=self+0x874;r->tile=TILE(sl);}
 SB(0x754)->palette=9;SB(0x754)->mosaic=1;
 {Bundle60 *out=(Bundle60*)(self+0x758);*out=(*an)->GetFrame();} PUSHES(0x760,self+0x874,0x768,(MEM_PALETTE + 0x320))
 u8 text[8];
 i32 pa0; i32 pa1; i32 pa2; i32 pa3; i32 pa4; i32 pa5; i32 pa6; i32 pa7; i32 pa8; i32 pa9; i32 pa10; i32 pa11; i32 pa12; i32 pa13; i32 pa14; i32 pa15; i32 pa16; i32 pa17; i32 pa18; i32 pa19; i32 pa20; i32 pa21; i32 pa22; i32 pa23; i32 pa24; i32 pa25; i32 pa26; i32 pa27; i32 pa28; i32 pa29; i32 pa30; i32 pa31; i32 pa32; i32 pa33; i32 pa34; i32 pa35; i32 pa36; i32 pa37; i32 pa38; i32 pa39; i32 pa40; i32 pa41; i32 pa42; i32 pa43; i32 pa44; i32 pa45; i32 pa46; i32 pa47; i32 pa48; i32 pa49; i32 pa50; i32 pa51; i32 pa52; i32 pa53; i32 pa54; i32 pa55; i32 pa56; i32 pa57; i32 pa58; i32 pa59; i32 pa60; i32 pa61; i32 pa62; i32 pa63; i32 pa64; i32 pa65; i32 pa66; i32 pa67; i32 pa68; i32 pa69; i32 pa70; i32 pa71; i32 pa72; i32 pa73; i32 pa74; i32 pa75; i32 pa76; i32 pa77; i32 pa78; i32 pa79; i32 pa80; i32 pa81; i32 pa82; i32 pa83; i32 pa84; i32 pa85; i32 pa86; i32 pa87; i32 pa88; i32 pa89; i32 pa90; i32 pa91; i32 pa92; i32 pa93; i32 pa94; i32 pa95; i32 pa96; i32 pa97; i32 pa98; i32 pa99; i32 pa100; i32 pa101; i32 pa102; i32 pa103; i32 pa104; i32 pa105; i32 pa106; i32 pa107; i32 pa108; i32 pa109; i32 pa110; i32 pa111; i32 pa112; i32 pa113; i32 pa114; i32 pa115; i32 pa116; i32 pa117; i32 pa118; i32 pa119; i32 pa120; i32 pa121; i32 pa122; i32 pa123; i32 pa124; i32 pa125; i32 pa126; i32 pa127; i32 pa128; i32 pa129; i32 pa130; i32 pa131; i32 pa132; i32 pa133; i32 pa134; i32 pa135; i32 pa136; i32 pa137; i32 pa138; i32 pa139; i32 pa140; i32 pa141; i32 pa142; i32 pa143; i32 pa144; i32 pa145; i32 pa146; i32 pa147; i32 pa148; i32 pa149; i32 pa150; i32 pa151; i32 pa152; i32 pa153; i32 pa154; i32 pa155; i32 pa156; i32 pa157; i32 pa158; i32 pa159; i32 pa160; i32 pa161; i32 pa162; i32 pa163; i32 pa164; i32 pa165; i32 pa166; i32 pa167; i32 pa168; i32 pa169; i32 pa170; i32 pa171; i32 pa172; i32 pa173; i32 pa174; i32 pa175; i32 pa176; i32 pa177; i32 pa178; i32 pa179; i32 pa180; i32 pa181; i32 pa182; i32 pa183; i32 pa184; i32 pa185; i32 pa186; i32 pa187; i32 pa188; i32 pa189; i32 pa190; i32 pa191; i32 pa192; i32 pa193; i32 pa194; i32 pa195; i32 pa196; i32 pa197; i32 pa198; i32 pa199; i32 pa200; i32 pa201; i32 pa202; i32 pa203; i32 pa204; i32 pa205; i32 pa206; i32 pa207; i32 pa208; i32 pa209; i32 pa210; i32 pa211; i32 pa212; i32 pa213; i32 pa214; i32 pa215; i32 pa216; i32 pa217; i32 pa218; i32 pa219; i32 pa220; i32 pa221; i32 pa222; i32 pa223; i32 pa224; i32 pa225; i32 pa226; i32 pa227; i32 pa228; i32 pa229; i32 pa230; i32 pa231; i32 pa232; i32 pa233; i32 pa234; i32 pa235; i32 pa236; i32 pa237; i32 pa238; i32 pa239; i32 pa240; i32 pa241; i32 pa242; i32 pa243; i32 pa244; i32 pa245; i32 pa246; i32 pa247; i32 pa248; i32 pa249; i32 pa250; i32 pa251; i32 pa252; i32 pa253; i32 pa254; i32 pa255; i32 pa256; i32 pa257; i32 pa258; i32 pa259; i32 pa260; i32 pa261; i32 pa262; i32 pa263; i32 pa264; i32 pa265; i32 pa266; i32 pa267; i32 pa268; i32 pa269; i32 pa270; i32 pa271; i32 pa272; i32 pa273; i32 pa274; i32 pa275; i32 pa276; i32 pa277; i32 pa278; i32 pa279; i32 pa280; i32 pa281; i32 pa282; i32 pa283; i32 pa284; i32 pa285; i32 pa286; i32 pa287; i32 pa288; i32 pa289; i32 pa290; i32 pa291; i32 pa292; i32 pa293; i32 pa294; i32 pa295; i32 pa296; i32 pa297; i32 pa298; i32 pa299; i32 pa300; i32 pa301; i32 pa302; i32 pa303; i32 pa304; i32 pa305; i32 pa306; i32 pa307; i32 pa308; i32 pa309; i32 pa310; i32 pa311; i32 pa312; i32 pa313; i32 pa314; i32 pa315; i32 pa316; i32 pa317; i32 pa318; i32 pa319; i32 pa320; i32 pa321; i32 pa322; i32 pa323; i32 pa324; i32 pa325; i32 pa326; i32 pa327; i32 pa328; i32 pa329; i32 pa330; i32 pa331; i32 pa332; i32 pa333; i32 pa334; i32 pa335; i32 pa336; i32 pa337; i32 pa338; i32 pa339; i32 pa340; i32 pa341; i32 pa342; i32 pa343; i32 pa344; i32 pa345; i32 pa346; i32 pa347; i32 pa348; i32 pa349; i32 pa350; i32 pa351; i32 pa352; i32 pa353; i32 pa354; i32 pa355; i32 pa356; i32 pa357; i32 pa358; i32 pa359; i32 pa360; i32 pa361; i32 pa362; i32 pa363; i32 pa364; i32 pa365; i32 pa366; i32 pa367; i32 pa368; i32 pa369; i32 pa370; i32 pa371; i32 pa372; i32 pa373; i32 pa374; i32 pa375; i32 pa376; i32 pa377; i32 pa378; i32 pa379; i32 pa380; i32 pa381; i32 pa382; i32 pa383; i32 pa384; i32 pa385; i32 pa386; i32 pa387; i32 pa388; i32 pa389; i32 pa390; i32 pa391; i32 pa392; i32 pa393; i32 pa394; i32 pa395; i32 pa396; i32 pa397; i32 pa398; i32 pa399; i32 pa400; i32 pa401; i32 pa402; i32 pa403; i32 pa404; i32 pa405; i32 pa406; i32 pa407; i32 pa408; i32 pa409; i32 pa410; i32 pa411; i32 pa412; i32 pa413; i32 pa414; i32 pa415; i32 pa416; i32 pa417; i32 pa418; i32 pa419; i32 pa420; i32 pa421; i32 pa422; i32 pa423; i32 pa424; i32 pa425; i32 pa426; i32 pa427; i32 pa428; i32 pa429; i32 pa430; i32 pa431; i32 pa432; i32 pa433; i32 pa434; i32 pa435; i32 pa436; i32 pa437; i32 pa438; i32 pa439; i32 pa440; i32 pa441; i32 pa442; i32 pa443; i32 pa444; i32 pa445; i32 pa446; i32 pa447; i32 pa448; i32 pa449; i32 pa450; i32 pa451; i32 pa452; i32 pa453; i32 pa454; i32 pa455; i32 pa456; i32 pa457; i32 pa458; i32 pa459; i32 pa460; i32 pa461; i32 pa462; i32 pa463; i32 pa464; i32 pa465; i32 pa466; i32 pa467; i32 pa468; i32 pa469; i32 pa470; i32 pa471; i32 pa472; i32 pa473; i32 pa474; i32 pa475; i32 pa476; i32 pa477; i32 pa478; i32 pa479; i32 pa480; i32 pa481; i32 pa482; i32 pa483; i32 pa484; i32 pa485; i32 pa486; i32 pa487; i32 pa488; i32 pa489; i32 pa490; i32 pa491; i32 pa492; i32 pa493; i32 pa494; i32 pa495; i32 pa496; i32 pa497; i32 pa498; i32 pa499; i32 pa500; i32 pa501; i32 pa502; i32 pa503; i32 pa504; i32 pa505; i32 pa506; i32 pa507; i32 pa508; i32 pa509; i32 pa510; i32 pa511; i32 pa512; i32 pa513; i32 pa514; i32 pa515; i32 pa516; i32 pa517; i32 pa518; i32 pa519; i32 pa520; i32 pa521; i32 pa522; i32 pa523; i32 pa524; i32 pa525; i32 pa526; i32 pa527; i32 pa528; i32 pa529; i32 pa530; i32 pa531; i32 pa532; i32 pa533; i32 pa534; i32 pa535; i32 pa536; i32 pa537; i32 pa538; i32 pa539; i32 pa540; i32 pa541; i32 pa542; i32 pa543; i32 pa544; i32 pa545; i32 pa546; i32 pa547; i32 pa548; i32 pa549; i32 pa550; i32 pa551; i32 pa552; i32 pa553; i32 pa554; i32 pa555; i32 pa556; i32 pa557; i32 pa558; i32 pa559; i32 pa560; i32 pa561; i32 pa562; i32 pa563; i32 pa564; i32 pa565; i32 pa566; i32 pa567; i32 pa568; i32 pa569; i32 pa570; i32 pa571; i32 pa572; i32 pa573; i32 pa574; i32 pa575; i32 pa576; i32 pa577; i32 pa578; i32 pa579; i32 pa580; i32 pa581; i32 pa582; i32 pa583; i32 pa584; i32 pa585; i32 pa586; i32 pa587; i32 pa588; i32 pa589; i32 pa590; i32 pa591; i32 pa592; i32 pa593; i32 pa594; i32 pa595; i32 pa596; i32 pa597; i32 pa598; i32 pa599; i32 pa600; i32 pa601; i32 pa602; i32 pa603; i32 pa604; i32 pa605; i32 pa606; i32 pa607; i32 pa608; i32 pa609; i32 pa610; i32 pa611; i32 pa612; i32 pa613; i32 pa614; i32 pa615; i32 pa616; i32 pa617; i32 pa618; i32 pa619; i32 pa620; i32 pa621; i32 pa622; i32 pa623; i32 pa624; i32 pa625; i32 pa626; i32 pa627; i32 pa628; i32 pa629; i32 pa630; i32 pa631; i32 pa632; i32 pa633; i32 pa634; i32 pa635; i32 pa636; i32 pa637; i32 pa638; i32 pa639; i32 pa640; i32 pa641; i32 pa642; i32 pa643; i32 pa644; i32 pa645; i32 pa646; i32 pa647; i32 pa648; i32 pa649; i32 pa650; i32 pa651; i32 pa652; i32 pa653; i32 pa654; i32 pa655; i32 pa656; i32 pa657; i32 pa658; i32 pa659; i32 pa660; i32 pa661; i32 pa662; i32 pa663; i32 pa664; i32 pa665; i32 pa666; i32 pa667; i32 pa668; i32 pa669; i32 pa670; i32 pa671; i32 pa672; i32 pa673; i32 pa674; i32 pa675; i32 pa676; i32 pa677; i32 pa678; i32 pa679; i32 pa680; i32 pa681; i32 pa682; i32 pa683; i32 pa684; i32 pa685; i32 pa686; i32 pa687; i32 pa688; i32 pa689; i32 pa690; i32 pa691; i32 pa692; i32 pa693; i32 pa694; i32 pa695; i32 pa696; i32 pa697; i32 pa698; i32 pa699; i32 pa700; i32 pa701; i32 pa702; i32 pa703; i32 pa704; i32 pa705; i32 pa706; i32 pa707; i32 pa708; i32 pa709; i32 pa710; i32 pa711; i32 pa712; i32 pa713; i32 pa714; i32 pa715; i32 pa716; i32 pa717; i32 pa718; i32 pa719; i32 pa720; i32 pa721; i32 pa722; i32 pa723; i32 pa724; i32 pa725; i32 pa726; i32 pa727; i32 pa728; i32 pa729; i32 pa730; i32 pa731; i32 pa732; i32 pa733; i32 pa734; i32 pa735; i32 pa736; i32 pa737; i32 pa738; i32 pa739; i32 pa740; i32 pa741; i32 pa742; i32 pa743; i32 pa744; i32 pa745; i32 pa746; i32 pa747; i32 pa748; i32 pa749; i32 pa750; i32 pa751; i32 pa752; i32 pa753; i32 pa754; i32 pa755; i32 pa756; i32 pa757; i32 pa758; i32 pa759; i32 pa760; i32 pa761; i32 pa762; i32 pa763; i32 pa764; i32 pa765; i32 pa766; i32 pa767; i32 pa768; i32 pa769; i32 pa770; i32 pa771; i32 pa772; i32 pa773; i32 pa774; i32 pa775; i32 pa776; i32 pa777; i32 pa778; i32 pa779; i32 pa780; i32 pa781; i32 pa782; i32 pa783; i32 pa784; i32 pa785; i32 pa786; i32 pa787; i32 pa788; i32 pa789; i32 pa790; i32 pa791; i32 pa792; i32 pa793; i32 pa794; i32 pa795; i32 pa796; i32 pa797; i32 pa798; i32 pa799; i32 pa800; i32 pa801; i32 pa802; i32 pa803; i32 pa804; i32 pa805; i32 pa806; i32 pa807; i32 pa808; i32 pa809; i32 pa810; i32 pa811; i32 pa812; i32 pa813; i32 pa814; i32 pa815; i32 pa816; i32 pa817; i32 pa818; i32 pa819; i32 pa820; i32 pa821; i32 pa822; i32 pa823; i32 pa824; i32 pa825; i32 pa826; i32 pa827; i32 pa828; i32 pa829; i32 pa830; i32 pa831; i32 pa832; i32 pa833; i32 pa834; i32 pa835; i32 pa836; i32 pa837; i32 pa838; i32 pa839; i32 pa840; i32 pa841; i32 pa842; i32 pa843; i32 pa844; i32 pa845; i32 pa846; i32 pa847; i32 pa848; i32 pa849; i32 pa850; i32 pa851; i32 pa852; i32 pa853; i32 pa854; i32 pa855; i32 pa856; i32 pa857; i32 pa858; i32 pa859; i32 pa860; i32 pa861; i32 pa862; i32 pa863; i32 pa864; i32 pa865; i32 pa866; i32 pa867; i32 pa868; i32 pa869; i32 pa870; i32 pa871; i32 pa872; i32 pa873; i32 pa874; i32 pa875; i32 pa876; i32 pa877; i32 pa878; i32 pa879; i32 pa880; i32 pa881; i32 pa882; i32 pa883; i32 pa884; i32 pa885; i32 pa886; i32 pa887; i32 pa888; i32 pa889; i32 pa890; i32 pa891; i32 pa892; i32 pa893; i32 pa894; i32 pa895; i32 pa896; i32 pa897; i32 pa898; i32 pa899; i32 pa900; i32 pa901; i32 pa902; i32 pa903; i32 pa904; i32 pa905; i32 pa906; i32 pa907; i32 pa908; i32 pa909; i32 pa910; i32 pa911; i32 pa912; i32 pa913; i32 pa914; i32 pa915; i32 pa916; i32 pa917; i32 pa918; i32 pa919; i32 pa920; i32 pa921; i32 pa922; i32 pa923; i32 pa924; i32 pa925; i32 pa926; i32 pa927; i32 pa928; i32 pa929; i32 pa930; i32 pa931; i32 pa932; i32 pa933; i32 pa934; i32 pa935; i32 pa936; i32 pa937; i32 pa938; i32 pa939; i32 pa940; i32 pa941; i32 pa942; i32 pa943; i32 pa944; i32 pa945; i32 pa946; i32 pa947; i32 pa948; i32 pa949;
 i32 i;
 for(i=0;i<=3;++i){
  C60::DmaTransfer_FillMemoryDma3(0,self+0x778+i*8,8);
  DrawNumber60(self,i,0,text);
  if(i!=3){u8*sl=self+0x88c;F(self,Sprite60,0x778+i*8)=C60::func_0804E8BC(120,109+i*16,TILE(sl)+i*8,2,0,2,1);}
  else{u8*sl=self+0x88c;F(self,Sprite60,0x790)=C60::func_0804E8BC(200,141,TILE(sl)+i*8,2,0,2,1);}
 }
 OWNA(0x798,0x52c);OWNR(0x79c);
 C60::func_0805E5A4(SA(0x798),F(self,i32,0x980)*84+0x42c);
 SB(0x79c)->x=112;SB(0x79c)->y=133;
 {Panel60*r=SB(0x79c);u8*sl=self+0x894;r->tile=TILE(sl);}
 SB(0x79c)->palette=4;SB(0x79c)->mosaic=1;
 UP(0x798,0x7a0,0x7a8,0x894,0x7b0,(MEM_PALETTE + 0x280))
 OWNA(0x7c0,0x534);
 {Panel60*rec=init(C60::func_080005D4(28));Own((void**)(self+0x7c4),rec);
 rec->x=104;rec->y=125;
 {u8*sl=self+0x854;rec->tile=TILE(sl);}
 }
 SB(0x7c4)->palette=5;SB(0x7c4)->mosaic=1;
 UP(0x7c0,0x7c8,0x7d0,0x854,0x7d8,(MEM_PALETTE + 0x2A0))
 {Panel60*rec=init(C60::func_080005D4(28));Own((void**)(self+0x7ec),rec);
 rec->x=104;rec->y=141;
 u8*sl4=self+0x86c;rec->tile=TILE(sl4);
 SB(0x7ec)->palette=8;SB(0x7ec)->mosaic=1;
 {Bundle60 *out=(Bundle60*)(self+0x7f0);Archive60*archive=F(self,Archive60*,0x538);ArchiveTable60*table=*(ArchiveTable60**)archive;Part60 sequence=table->GetEntry(archive,6);*out=GetB2(table,archive,((const Entry60*)sequence.address)[3].id);}
 PUSHES(0x7f8,sl4,0x800,(MEM_PALETTE + 0x300))
 }
 C60::SoundManager_Unresolved_08008C40(self+0x810,0xcd,0xffff);C60::func_080C2780(self);
 i32 pb0; i32 pb1; i32 pb2; i32 pb3; i32 pb4; i32 pb5; i32 pb6; i32 pb7; i32 pb8; i32 pb9; i32 pb10; i32 pb11; i32 pb12; i32 pb13; i32 pb14; i32 pb15; i32 pb16; i32 pb17; i32 pb18; i32 pb19; i32 pb20; i32 pb21; i32 pb22; i32 pb23; i32 pb24; i32 pb25; i32 pb26; i32 pb27; i32 pb28; i32 pb29; i32 pb30; i32 pb31; i32 pb32; i32 pb33; i32 pb34; i32 pb35; i32 pb36; i32 pb37; i32 pb38; i32 pb39; i32 pb40; i32 pb41; i32 pb42; i32 pb43; i32 pb44; i32 pb45; i32 pb46; i32 pb47; i32 pb48; i32 pb49; i32 pb50; i32 pb51; i32 pb52; i32 pb53; i32 pb54; i32 pb55; i32 pb56; i32 pb57; i32 pb58; i32 pb59; i32 pb60; i32 pb61; i32 pb62; i32 pb63; i32 pb64; i32 pb65; i32 pb66; i32 pb67; i32 pb68; i32 pb69; i32 pb70; i32 pb71; i32 pb72; i32 pb73; i32 pb74; i32 pb75; i32 pb76; i32 pb77; i32 pb78; i32 pb79; i32 pb80; i32 pb81; i32 pb82; i32 pb83; i32 pb84; i32 pb85; i32 pb86; i32 pb87; i32 pb88; i32 pb89; i32 pb90; i32 pb91; i32 pb92; i32 pb93; i32 pb94; i32 pb95; i32 pb96; i32 pb97; i32 pb98; i32 pb99; i32 pb100; i32 pb101; i32 pb102; i32 pb103; i32 pb104; i32 pb105; i32 pb106; i32 pb107; i32 pb108; i32 pb109; i32 pb110; i32 pb111; i32 pb112; i32 pb113; i32 pb114; i32 pb115; i32 pb116; i32 pb117; i32 pb118; i32 pb119; i32 pb120; i32 pb121; i32 pb122; i32 pb123; i32 pb124; i32 pb125; i32 pb126; i32 pb127; i32 pb128; i32 pb129; i32 pb130; i32 pb131; i32 pb132; i32 pb133; i32 pb134; i32 pb135; i32 pb136; i32 pb137; i32 pb138; i32 pb139; i32 pb140; i32 pb141; i32 pb142; i32 pb143; i32 pb144; i32 pb145; i32 pb146; i32 pb147; i32 pb148; i32 pb149; i32 pb150; i32 pb151; i32 pb152; i32 pb153; i32 pb154; i32 pb155; i32 pb156; i32 pb157; i32 pb158; i32 pb159; i32 pb160; i32 pb161; i32 pb162; i32 pb163; i32 pb164; i32 pb165; i32 pb166; i32 pb167; i32 pb168; i32 pb169; i32 pb170; i32 pb171; i32 pb172; i32 pb173; i32 pb174; i32 pb175; i32 pb176; i32 pb177; i32 pb178; i32 pb179; i32 pb180; i32 pb181; i32 pb182; i32 pb183; i32 pb184; i32 pb185; i32 pb186; i32 pb187; i32 pb188; i32 pb189; i32 pb190; i32 pb191; i32 pb192; i32 pb193; i32 pb194; i32 pb195; i32 pb196; i32 pb197; i32 pb198; i32 pb199; i32 pb200; i32 pb201; i32 pb202; i32 pb203; i32 pb204; i32 pb205; i32 pb206; i32 pb207; i32 pb208; i32 pb209; i32 pb210; i32 pb211; i32 pb212; i32 pb213; i32 pb214; i32 pb215; i32 pb216; i32 pb217; i32 pb218; i32 pb219; i32 pb220; i32 pb221; i32 pb222; i32 pb223; i32 pb224; i32 pb225; i32 pb226; i32 pb227; i32 pb228; i32 pb229; i32 pb230; i32 pb231; i32 pb232; i32 pb233; i32 pb234; i32 pb235; i32 pb236; i32 pb237; i32 pb238; i32 pb239; i32 pb240; i32 pb241; i32 pb242; i32 pb243; i32 pb244; i32 pb245; i32 pb246; i32 pb247; i32 pb248; i32 pb249; i32 pb250; i32 pb251; i32 pb252; i32 pb253; i32 pb254; i32 pb255; i32 pb256; i32 pb257; i32 pb258; i32 pb259; i32 pb260; i32 pb261; i32 pb262; i32 pb263; i32 pb264; i32 pb265; i32 pb266; i32 pb267; i32 pb268; i32 pb269; i32 pb270; i32 pb271; i32 pb272; i32 pb273; i32 pb274; i32 pb275; i32 pb276; i32 pb277; i32 pb278; i32 pb279; i32 pb280; i32 pb281; i32 pb282; i32 pb283; i32 pb284; i32 pb285; i32 pb286; i32 pb287; i32 pb288; i32 pb289; i32 pb290; i32 pb291; i32 pb292; i32 pb293; i32 pb294; i32 pb295; i32 pb296; i32 pb297; i32 pb298; i32 pb299; i32 pb300; i32 pb301; i32 pb302; i32 pb303; i32 pb304; i32 pb305; i32 pb306; i32 pb307; i32 pb308; i32 pb309; i32 pb310; i32 pb311; i32 pb312; i32 pb313; i32 pb314; i32 pb315; i32 pb316; i32 pb317; i32 pb318; i32 pb319; i32 pb320; i32 pb321; i32 pb322; i32 pb323; i32 pb324; i32 pb325; i32 pb326; i32 pb327; i32 pb328; i32 pb329; i32 pb330; i32 pb331; i32 pb332; i32 pb333; i32 pb334; i32 pb335; i32 pb336; i32 pb337; i32 pb338; i32 pb339; i32 pb340; i32 pb341; i32 pb342; i32 pb343; i32 pb344; i32 pb345; i32 pb346; i32 pb347; i32 pb348; i32 pb349;
 i32 initialDelay=0,resultDelay=0;FourValues60 shown;shown.Clear();i32 current=0,incrementDelay=0;
 while(F(self,u32,0x89c)==6){
  C60::SceneContext_UpdateFrame(self);C60::SceneContext_InputUpdateKeys(self);
  if(F(self,u32,0x8a8)==0){if(++initialDelay==120){initialDelay=0;F(self,u32,0x8a8)=1;}}
  else{
   u32 keys=C60::SceneContext_InputGetRepeatKeys(self);u32 previous=C60::func_08050AC0(F(self,void*,0x51c));
   switch(DialogStep60(self)){
   case 0:C60::func_08050AE8(F(self,void*,0x51c));break;
   case 3:if(previous==1){C60::func_08050B18(F(self,void*,0x51c),(void*)0x08107D58);C60::func_08050B64(F(self,void*,0x51c));F(self,u8,0x96b)=previous;}break;
   case 1:case 2:case 4:case 5:case 6:break;
   }
   switch(F(self,i32,0x8a8)){
   case 1:
    if(F(self,u8,0x96b)){
     if(++incrementDelay==20){
      incrementDelay=0;++shown[current];
      if(current!=2)C60::SoundManager_PlaySongById(self+0x820,0xbf);else C60::SoundManager_PlaySongById(self+0x820,0xc0);
      DrawNumber60(self,current,shown[current],text);
     }
     if(shown[current]==target[current])++current;
     if(keys&9){for(i=0;i<=3;++i){shown[i]=target[i];DrawNumber60(self,i,shown[i],text);}}
     {i32*sv=shown.values;if(shown[0]==target[0]&&sv[1]==target[1]&&sv[2]==target[2]&&sv[3]==target[3])F(self,u32,0x8a8)=2;}
    }
    break;
   case 2:
    if(++resultDelay==60){F(self,u8,0x96d)=1;if(F(self,u8,0x96a)==0)C60::SoundManager_PlaySongById(self+0x818,0xb7);else C60::SoundManager_PlaySongById(self+0x818,0xb6);}
    if(resultDelay==240){resultDelay=0;F(self,u32,0x8a8)=3;}
    break;
   case 3:
    ++resultDelay;if((keys&9)||resultDelay==600)F(self,u32,0x89c)=7;
    break;
   }
  }
  C60::func_080C2780(self);
 }
}
