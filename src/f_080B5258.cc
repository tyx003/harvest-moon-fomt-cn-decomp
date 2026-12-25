/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetRepeatKeys func_080088DC
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#define DmaTransfer_BuildCopyDescriptor func_08008F14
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
 Elem(i32 source,i32 tile,i32 size,i32 k) { DmaTransfer_BuildCopyDescriptor(this,source,k+(tile<<5),size); }
 i32 a,b,c,d;
};
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; } Vec;
extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *sub_080D3C0C(i32);

static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) {
    void *p = func_080CFA7C(bytes);
    if (p == 0) { p = sub_080D3C0C(bytes); }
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
        if (first != 0) { lblN: *first = *x; }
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
        if (new_finish != 0) { lblF: *new_finish = *x; }
        new_finish++;
    } else {
        new_finish = UFillN(n, new_finish, x);
    }
    { Elem *l = v->end; Destroy(v->begin, l); }
    Deallocate(v->begin);
    { Elem *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; }
}

static inline void PushBack(Vec *v, const Elem *x) {
    if (v->end != v->cap) {
        if (v->end != 0) { lblV: *v->end = *x; }
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}


static inline Elem *UCopy2(Elem *first, Elem *last, Elem *result) {
    goto test; do{ if (result != 0) { new (result) Elem(*first); } do{do{do{first++;}while(0);}while(0);}while(0); result++; test:; }while(first!=last);
    return result;
}
static inline void FillInsert2(Vec *v, Elem *pos, u32 n, const Elem *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    Elem *new_start = AllocElems(len);
    Elem *new_finish;
    new_finish = new_start;
    new_finish = UCopy2(v->begin, pos, new_finish);
    if (n == 1) {
        if (new_finish != 0) { lblF2: *new_finish = *x; }
        new_finish++;
    } else {
        new_finish = UFillN(n, new_finish, x);
    }
    { Elem *l = v->end; Destroy(v->begin, l); }
    Deallocate(v->begin);
    { Elem *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; }
}

static inline void PushBack2(Vec *v, const Elem *x) {
    if (v->end != v->cap) {
        if (v->end != 0) { lblV2: *v->end = *x; }
        v->end++;
    } else {
        FillInsert2(v, v->end, 1, x);
    }
}


struct ResourcePart {
 ResourcePart() {}
 const u8 *GetData() const { return data; }
 u32 GetSize() const { return data?count:0; }
 ResourcePart(const u8 *bytes,u16 length):data(bytes),count(length) {}
 const u8 *data;u16 count;
};
extern void *sub_080D39E0(void *,const void *,u32);
struct ResourceBundle {
 ResourcePart section0,section1,section2,section3;
 ResourceBundle():section0(0,0),section1(0,0),section2(0,0),section3(0,0) {}
 ResourceBundle(const ResourceBundle &other) { sub_080D39E0(this,&other,sizeof(*this)); }
};

#define Field(p,T,o) (*(T*)((u8*)(p)+(o)))
extern void TilePaletteManager_TilePool_Construct(void*),TilePaletteManager_Unresolved_080079F0(void*,i32),TilePaletteManager_TilePool_ReleaseHandle(void*,u32);
extern u32 TilePaletteManager_TilePool_AllocHandle(void*,u32);extern i32 TilePaletteManager_TilePool_ResolveHandle(void*,u32);
struct TemporaryTiles {
 u32 manager,id;
 TemporaryTiles(){TilePaletteManager_TilePool_Construct(this);id=0;}
 ~TemporaryTiles(){TilePaletteManager_TilePool_ReleaseHandle(this,id);TilePaletteManager_Unresolved_080079F0(this,2);}
 i32 Acquire(u32 size){TilePaletteManager_TilePool_ReleaseHandle(this,id);id=TilePaletteManager_TilePool_AllocHandle(this,size);return TilePaletteManager_TilePool_ResolveHandle(this,id);}
};
struct ResourceArchive;
struct ArchiveMethods {void *reserved[3];ResourcePart(*GetEntry)(ResourceArchive*,u32);ResourceBundle(*GetBundle)(ResourceArchive*,u32);};
struct ResourceArchive {ArchiveMethods *vtable;};
struct Animation {
 ResourceArchive *archive;ResourcePart sequence;u16 index,remaining;i16 step;u8 pending;
};
extern void *func_080005D4(u32);
struct SpriteParameters {
 i16 x,y;u16 palette,tile,priority;u32 effect;u8 flip,matrix;u32 mode;u8 mosaic;
 static void *operator new(unsigned long n){return func_080005D4(n);}
 SpriteParameters():x(0),y(0),palette(0),tile(0),priority(0),effect(0),flip(0),matrix(0),mode(0),mosaic(0){}
};
struct SpriteAttributes {
 u16 y:8,affine:2,effect:2,mosaic:1,color:1,shape:2;
 u16 x:9,matrix:5,size:2;
 u16 tile:10,priority:2,palette:4;
 u16 parameter;
};
struct SpriteList {
 u8 count,flags[3];SpriteAttributes entries[128];
 void Append(const SpriteAttributes &sprite){u32 n=count;if(n<=127){SpriteAttributes *entry=entries+n;*(u32*)entry=*(const u32*)&sprite;*((u16*)entry+2)=*((const u16*)&sprite+2);count=n+1;}}
};
extern void func_08000608(void*);
extern Animation *func_0805E568(void*,ResourceArchive*,i32,i32);
extern void func_0805E5A4(Animation*,i32);
extern u32 func_0805E634(Animation*);
static inline u32 Changed(u32 v){union{u32 w;struct{u32 done:1,changed:1;}s;}u;u.w=v;return u.s.changed;}
extern void func_0805E6E0(SpriteList*,const u8*,i32,const SpriteParameters*);
extern void func_080B6FB0(void*),func_080B6B98(void*,i32);
extern void DmaTransfer_FillMemoryDma3(u32,void*,u32);
extern void SceneContext_UpdateFrame(void*),SceneContext_InputUpdateKeys(void*);extern u32 SceneContext_InputGetRepeatKeys(void*);
extern Vec *SceneContext_GetTransferQueue(void*);extern SpriteList *SceneContext_GetResourceQueue(void*);struct CommandQueue {u32 m0,m1;virtual void v0();virtual void v1();virtual void Push(void *command);};
extern CommandQueue *SceneContext_GetTaskQueue(void*);
extern void ScreenFade_StartTowardZero(void*,i16,i32,i32),ScreenFade_StartTowardFull(void*,i16,i32,i32);
extern u32 func_080D3330(const void*);
static inline void ReplaceOwned(void **slot,void *value){if(value!=*slot)func_08000608(*slot);*slot=value;}
#define MakeAnimation(owner,archiveOffset,animationOffset) ({Animation *a_=func_0805E568(func_080005D4(20),Field(owner,ResourceArchive*,archiveOffset),0,256);ReplaceOwned((void**)(owner+(animationOffset)),a_);a_;})
#define NewSprite(owner,offset) ({SpriteParameters *p_=new SpriteParameters;ReplaceOwned((void**)(owner+(offset)),p_);p_;})
static inline SpriteParameters *SetSprite(SpriteParameters *p,i32 x,i32 y,i32 tile,i32 palette){p->x=x;p->y=y;p->tile=(u16)tile;p->palette=palette;p->mosaic=1;return p;}
#define SetSpriteF(P,x_,y_,tile_,pal_) {(P)->x=x_;(P)->y=y_;(P)->tile=(u16)(tile_);(P)->palette=pal_;(P)->mosaic=1;}
#define MakeSprite(owner,offset,x,y,tile,palette) ({SpriteParameters *q_=NewSprite(owner,offset);SetSpriteF(q_,x,y,tile,palette);q_;})
static inline ResourceBundle CurrentBundle(Animation *animation){ResourceArchive *archive=animation->archive;return archive->vtable->GetBundle(archive,*(const u16*)(animation->sequence.data+(animation->index<<2)));}
static inline ResourceBundle ArchiveBundle(ResourceArchive *archive,u32 id){return archive->vtable->GetBundle(archive,id);}
static inline void Upload(Vec *queue,const u8 *data,u32 size,u32 destination){Elem value((i32)data,destination,size);Elem *vp=&value;PushBack(queue,vp);}
static inline void Upload2(Vec *queue,const u8 *data,u32 size,u32 destination){Elem value((i32)data,destination,size);Elem *vp=&value;PushBack2(queue,vp);}
#define UploadPart(owner,part,destination) Upload(SceneContext_GetTransferQueue(owner),(part).GetData(),(part).GetSize(),destination)
#define UploadPartD(owner,part,destination) Upload(SceneContext_GetTransferQueue(owner),(part).data,(part).data?(part).count:0,destination)
static inline ResourceBundle *At(u8*o,i32 off){return (ResourceBundle*)(o+off);}
#define UploadPartT(owner,part,tile) UploadT(SceneContext_GetTransferQueue(owner),(part).GetData(),(part).GetSize(),tile)
#define DrawPart(owner,part,parameters) {SpriteList *list=SceneContext_GetResourceQueue(owner);func_0805E6E0(list,(part).GetData(),(part).GetSize(),parameters);}
#define EnqueueFade(owner) {SceneContext_GetTaskQueue(owner)->Push(Field(owner,void*,0x7a0));}
static inline void FlipFirst(u8 *o){Field(o,SpriteParameters*,0x9e8)->flip=1;}
static inline void UploadT(Vec *queue,const u8 *data,u32 size,i32 tile){Elem value((i32)data,tile,size,(MEM_VRAM + 0x10000));Elem *vp=&value;PushBack(queue,vp);}
static inline u8 FlagA(u8 *f,u32 k){return f[k];}
static inline u8 FlagB(u32 k,u8 *f){return f[k];}
static inline u8 Busy(void *f){u8 r=*(i32*)f!=0;return r;}
void func_080B5258(u8 *const owner){
 SpriteAttributes text[6];
 i32 i;
 i32 pd0;
 i32 pd1;
 i32 pd2;
 i32 pd3;
 i32 pd4;
 i32 pd5;
 i32 pd6;
 i32 pd7;
 i32 pd8;
 i32 pd9;
 TemporaryTiles h0,h1,h2,h3,h4,h5;
 i32 t0=h0.Acquire(6),t1=h1.Acquire(5),t2=h2.Acquire(8),t3=h3.Acquire(3),t4=h4.Acquire(7),t5=h5.Acquire(6);
 func_080B6FB0(owner);func_080B6B98(owner,t0);
 for(i=0;i<6;++i)DmaTransfer_FillMemoryDma3(0,&text[i],8);
 for(i=0;i<6;++i){SpriteAttributes &s=text[i];s.size=2;s.shape=1;s.palette=0;s.tile=i*8+t0;s.mosaic=1;if(i<=2){{i32 base=56+i*32;s.x=base-(func_080D3330(owner+0x9e)>>1)*8;}s.y=48;}else{{i32 base=88+i*32;s.x=base-(func_080D3330(owner+0xde)>>1)*8;}s.y=136;}}
 Animation *a=MakeAnimation(owner,0x788,0x96c);SpriteParameters *p=NewSprite(owner,0x970);
 func_0805E5A4(Field(owner,Animation*,0x96c),Field(owner,i32,0xb18));SetSpriteF(Field(owner,SpriteParameters*,0x970),96,8,t1,1);
 ResourceBundle &first=Field(owner,ResourceBundle,0x974);first=CurrentBundle(Field(owner,Animation*,0x96c));UploadPart(owner,Field(owner,ResourcePart,0x97c),(MEM_VRAM + 0x10000)+(t1<<5));UploadPart(owner,Field(owner,ResourcePart,0x984),(MEM_PALETTE + 0x220));
 a=MakeAnimation(owner,0x78c,0x994);p=NewSprite(owner,0x998);func_0805E5A4(Field(owner,Animation*,0x994),0);SetSpriteF(Field(owner,SpriteParameters*,0x998),16,74,t2,2);
 ResourceBundle &second=Field(owner,ResourceBundle,0x99c);second=CurrentBundle(Field(owner,Animation*,0x994));UploadPart(owner,Field(owner,ResourcePart,0x9a4),(MEM_VRAM + 0x10000)+(t2<<5));UploadPart(owner,Field(owner,ResourcePart,0x9ac),(MEM_PALETTE + 0x240));
 SpriteParameters staticParameters;staticParameters.x=144;staticParameters.y=38;staticParameters.tile=(u16)(t2+110);staticParameters.palette=3;staticParameters.mosaic=1;
 ResourceArchive *staticArchive=Field(owner,ResourceArchive*,0x790);ResourceBundle staticBundle=staticArchive->vtable->GetBundle(staticArchive,0);UploadPart(owner,staticBundle.section1,(MEM_VRAM + 0x10DC0)+(t2<<5));
 a=MakeAnimation(owner,0x790,0x9bc);p=NewSprite(owner,0x9c0);func_0805E5A4(Field(owner,Animation*,0x9bc),FlagA(owner+0xb3d,Field(owner,u32,0xb18)));SetSpriteF(Field(owner,SpriteParameters*,0x9c0),144,38,t2+220,3);
 ResourceBundle &third=Field(owner,ResourceBundle,0x9c4);third=CurrentBundle(Field(owner,Animation*,0x9bc));UploadPart(owner,Field(owner,ResourcePart,0x9cc),(MEM_VRAM + 0x11B80)+(t2<<5));UploadPart(owner,Field(owner,ResourcePart,0x9d4),(MEM_PALETTE + 0x260));
 a=MakeAnimation(owner,0x794,0x9e4);func_0805E5A4(a,0);
 u32 zs=0;for(i=0;i<2;++i){i32 tile=t3+i*4;{SpriteParameters *q_=(SpriteParameters*)func_080005D4(28);{i16 *h=(i16*)q_;u8 *b=(u8*)q_;h[0]=0;h[1]=0;h[2]=0;h[3]=0;h[4]=0;*(u32*)(b+12)=zs;b[16]=0;b[17]=0;*(u32*)(b+20)=zs;b[24]=0;}void **slot=(void**)(owner+(0x9e8+i*4));if(q_!=*slot)func_08000608(*slot);*slot=q_;SetSpriteF(q_,40+i*158,14,tile,4);}if(i==0)FlipFirst(owner);*At(owner,0x9f0+i*32)=CurrentBundle(Field(owner,Animation*,0x9e4));UploadT(SceneContext_GetTransferQueue(owner),At(owner,0x9f0+i*32)->section1.data,At(owner,0x9f0+i*32)->section1.data?At(owner,0x9f0+i*32)->section1.count:0,tile);UploadPart(owner,Field(owner+i*32,ResourceBundle,0x9f0).section2,(MEM_PALETTE + 0x280));}
 a=MakeAnimation(owner,0x798,0xa30);func_0805E5A4(a,0);Field(owner,Animation*,0xa30)->step=144;
 for(i=0;i<2;++i){i32 yy=i*36;MakeSprite(owner,0xa34+i*4,16+(i<<7),74-yy,t4,5);}
 a=MakeAnimation(owner,0x79c,0xa7c);func_0805E5A4(a,0);MakeSprite(owner,0xa80,96,72,t5,6);
 bool firstFrame=true,finishing=false;
 if(!Field(owner,u32,0xb14))do{void **fade=&Field(owner,void*,0x7a0);
  SceneContext_UpdateFrame(owner);SceneContext_InputUpdateKeys(owner);u32 pressed=SceneContext_InputGetRepeatKeys(owner);
  if(firstFrame){ScreenFade_StartTowardZero((u8*)*fade+12,0x889,1,1);SceneContext_GetTaskQueue(owner)->Push(*fade);firstFrame=false;}
  if(finishing){if(!Busy(*fade))Field(owner,u32,0xb14)=1;}
  else{pressed&=1;if(pressed){u32 k=((u32)(u16)pressed>>16)+0x700;k+=0xa0;void **f2=(void**)((u32)owner+k);if(!Busy(*f2)){finishing=true;ScreenFade_StartTowardFull((u8*)*f2+12,0x889,1,1);SceneContext_GetTaskQueue(owner)->Push(*f2);}}}
  for(i=0;i<6;++i)SceneContext_GetResourceQueue(owner)->Append(text[i]);a=(Animation*)fade;
  DrawPart(owner,Field(owner,ResourceBundle,0x974).section0,Field(owner,SpriteParameters*,0x970));
  DrawPart(owner,Field(owner,ResourceBundle,0x99c).section0,Field(owner,SpriteParameters*,0x998));
  if(FlagA(owner+0xb3d,Field(owner,u32,0xb18)))DrawPart(owner,Field(owner,ResourceBundle,0x9c4).section0,Field(owner,SpriteParameters*,0x9c0));
  DrawPart(owner,staticBundle.section0,&staticParameters);
  {i=0;ResourceBundle *b=&Field(owner,ResourceBundle,0x9f0);dl:do{DrawPart(owner,b->section0,Field(owner+i*4,SpriteParameters*,0x9e8));b++;i++;}while(0);if(i<=1)goto dl;}
  {for(i=0;i<2;++i){const ResourcePart *sp;Animation **slot=&Field(owner,Animation*,0xa30);if(Changed(func_0805E634(*slot))){ResourceBundle &copy=Field(owner+i*32,ResourceBundle,0xa3c);copy=CurrentBundle(*slot);UploadT(SceneContext_GetTransferQueue(owner),(sp=&Field(owner+i*32,ResourceBundle,0xa3c).section1)->GetData(),sp->GetSize(),t4);Upload2(SceneContext_GetTransferQueue(owner),Field(owner+i*32,ResourceBundle,0xa3c).section2.GetData(),Field(owner+i*32,ResourceBundle,0xa3c).section2.GetSize(),(MEM_PALETTE + 0x2A0));}{SpriteList *list=SceneContext_GetResourceQueue(owner);func_0805E6E0(list,Field(owner+i*32,ResourceBundle,0xa3c).section0.GetData(),(sp=(const ResourcePart*)(owner+i*32),sp=(const ResourcePart*)((const u8*)sp+0xa3c),sp->data?sp->count:0),Field(owner+i*4,SpriteParameters*,0xa34));}a=(Animation*)slot;}}
  if(Changed(func_0805E634(Field(owner,Animation*,0xa7c)))){Field(owner,ResourceBundle,0xa84)=CurrentBundle(Field(owner,Animation*,0xa7c));UploadPartT(owner,Field(owner,ResourcePart,0xa8c),t5);UploadPart(owner,Field(owner,ResourcePart,0xa94),(MEM_PALETTE + 0x2C0));}
  DrawPart(owner,Field(owner,ResourceBundle,0xa84).section0,Field(owner,SpriteParameters*,0xa80));
 }while(!Field(owner,u32,0xb14));
 i=100;
 i=101;
 i=102;
 i=103;
 i=104;
 i=105;
 i=106;
 i=107;
 i=108;
 i=109;
 i=110;
 i=111;
 i=112;
 i=113;
 i=114;
 i=115;
 i=116;
 i=117;
 i=118;
 i=119;
 i=120;
 i=121;
 i=122;
 i=123;
 i=124;
 i=125;
 i=126;
 i=127;
 i=128;
 i=129;
 i=130;
 i=131;
 i=132;
 i=133;
 i=134;
 i=135;
 i=136;
 i=137;
 i=138;
 i=139;
 i=140;
 i=141;
 i=142;
 i=143;
 i=144;
 i=145;
 i=146;
 i=147;
 i=148;
 i=149;
 i=150;
 i=151;
 i=152;
 i=153;
 i=154;
 i=155;
 i=156;
 i=157;
 i=158;
 i=159;
 i=160;
 i=161;
 i=162;
 i=163;
 i=164;
 i=165;
 i=166;
 i=167;
 i=168;
 i=169;
 i=170;
 i=171;
 i=172;
 i=173;
 i=174;
 i=175;
 i=176;
 i=177;
 i=178;
 i=179;
 i=180;
 i=181;
 i=182;
 i=183;
 i=184;
 i=185;
 i=186;
 i=187;
 i=188;
 i=189;
 i=190;
 i=191;
 i=192;
 i=193;
 i=194;
 i=195;
 i=196;
 i=197;
 i=198;
 i=199;
 i=200;
 i=201;
 i=202;
 i=203;
 i=204;
 i=205;
 i=206;
 i=207;
 i=208;
 i=209;
 i=210;
 i=211;
 i=212;
 i=213;
 i=214;
 i=215;
 i=216;
 i=217;
 i=218;
 i=219;
 i=220;
 i=221;
 i=222;
 i=223;
 i=224;
 i=225;
 i=226;
 i=227;
 i=228;
 i=229;
 i=230;
 i=231;
 i=232;
 i=233;
 i=234;
 i=235;
 i=236;
 i=237;
 i=238;
 i=239;
 i=240;
 i=241;
 i=242;
 i=243;
 i=244;
 i=245;
 i=246;
 i=247;
 i=248;
 i=249;
 i=250;
 i=251;
 i=252;
 i=253;
 i=254;
 i=255;
}
}
