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
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
void func_0804E5C8(u32 size, void *dest, u32 color);
#undef EC

#define CF(p,t,o) (*(t *)((u8 *)(p)+(o)))
typedef struct {u32 w[4];} EntryCS;
typedef struct {u32 w[8];} BlockCS;
typedef struct {EntryCS *begin,*end,*unused,*cap;} VecCS;
typedef struct { i16 a,b,c,d,e; i32 f; u8 g,h; i32 i; u8 j; } Rec;
typedef struct {u16 x,y;} Size;
typedef struct {u32 w[2];} RetCC;
void *func_080005D4(u32);
void func_08000608(void *);
void *func_0805E568(void *,i32,i32,i32);
i32 SceneContext_GetTransferQueue(i32 *);
u32 TilePaletteManager_TilePool_ResolveHandle(i32,u32);
void *DmaTransfer_BuildCopyDescriptor(void *,i32,i32,i32);
void *func_080D314C(void *,const void *,u32);
void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void *);
void func_0804E780(u32,void *,i32,i32,void *,i32,i32);
RetCC func_0804E8BC(u32,u32,i32,i32,i32,i32,i32);
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) { void *p = func_080CFA7C(bytes); if (p == 0) { p = func_080D3378(bytes); } return p; }
static inline EntryCS *AllocElems(u32 n) { return n != 0 ? (EntryCS *)Allocate(n * sizeof(EntryCS)) : 0; }
static inline EntryCS *UCopy(EntryCS *first, EntryCS *last, EntryCS *result) { for (; first != last; first++, result++) { if (result != 0) { *result = *first; } } return result; }
static inline EntryCS *UFillN(u32 n, EntryCS *first, const EntryCS *x) { for (; n != 0; n--, first++) { if (first != 0) { *first = *x; } } return first; }
static inline void Destroy(EntryCS *first, EntryCS *last) { for (; first != last; first++) { } }
static inline void Deallocate(EntryCS *p) { if (p != 0) { func_080CFAE4(p); } }
static inline void FillInsert(VecCS *v, EntryCS *pos, u32 n, const EntryCS *x) { u32 old_size = v->end - v->begin; u32 len = old_size + *Max(&old_size, &n); EntryCS *new_start = AllocElems(len); EntryCS *new_finish; new_finish = new_start; new_finish = UCopy(v->begin, pos, new_finish); if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; } else { new_finish = UFillN(n, new_finish, x); } { EntryCS *l = v->end; Destroy(v->begin, l); } Deallocate(v->begin); { EntryCS *ec = (EntryCS *)(len * sizeof(EntryCS) + (u32)new_start); v->begin = new_start; v->end = new_finish; v->cap = ec; } }
static inline EntryCS *MakeUp(EntryCS *e,i32 a,i32 b,i32 c){DmaTransfer_BuildCopyDescriptor(e,a,b,c);return e;}
static inline void PushBack(VecCS *v, const EntryCS *x) { if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; } else { FillInsert(v, v->end, 1, x); } }
typedef struct {u8 b[32];} Raw;
typedef union {BlockCS block;EntryCS ent;Raw raw;} TmpU;
void func_0805E5A4(void *,i32);
void DmaTransfer_FillMemoryDma3(i32,void *,i32);

void func_0804E98C(i32,u8 *,i32);
u32 func_080D3330(const u8 *);
void TilePaletteManager_TileHandleSet_Init(void*);void TilePaletteManager_TileHandleSet_Destroy(void*,i32);void TilePaletteManager_PaletteHandleSet_Init(void*);void TilePaletteManager_PaletteHandleSet_Destroy(void*,i32);
void *func_08050A4C(void*,i32,i32,i32,void*,void*,void*);void func_08050A98(void*,i32);
u32 func_08050AC0(void*);u32 func_08050AC8(void*,void*,void*,void*,void*,void*,void*);
void func_08050AE8(void*);void func_08050B18(void*,const void*);void func_08050B64(void*);
void *SceneContext_GetInput(void*);void *SceneContext_GetResourceQueue(void*);void *SceneContext_GetDisplayRegs(void*);void *SceneContext_GetTaskQueue(void*);void *SceneContext_GetEvents(void*);
void SoundManager_Unresolved_08008C40(void*,u32,u32);void func_080BD974(void*);void SceneContext_UpdateFrame(void*);void SceneContext_InputUpdateKeys(void*);u32 SceneContext_InputGetRepeatKeys(void*);void SoundManager_PlaySongById(void*,u32);
static inline Rec *init(Rec *p){u8 z=0;p->a=0;p->b=0;p->c=0;p->d=0;p->e=0;p->f=0;p->g=z;p->h=z;p->i=0;p->j=z;return p;}
static inline Size *mkSize(Size *p,u16 x,u16 y){p->x=x;p->y=y;return p;}
static inline void Own(void **slot,void *n){if(n!=*slot)func_08000608(*slot);*slot=n;}
typedef struct {u8 q[3];} Blk3;
typedef struct {i32 values[3];} Three;
static inline void Mk3(Three *t,const u8 *a,const u8 *b,const i32 *c){i32 v[3];v[0]=*a;v[1]=*b;v[2]=*c;{i32*dp=t->values;i32*sp=v;lblM:func_080D314C(dp,sp,12);}}
static inline void Cp3(Three *t,const Three *r){const i32*sp=r->values;func_080D314C(t,sp,12);}
static inline void ResetDlg(void**h,void*created){void**slot=h;void*obj=created;if(obj!=*slot&&*slot!=0)func_08050A98(*slot,3);*slot=obj;}
typedef struct {void*v;} Own4;
typedef struct {Own4 r,t;Blk3 e[0];} Own8;
static inline void NewDlg(u8*self){void*storage=func_080005D4(4);Own8 o;Own4*tp,*t2;TilePaletteManager_TileHandleSet_Init(&o.r);tp=&o.t;TilePaletteManager_PaletteHandleSet_Init(tp);t2=tp;ResetDlg((void**)(self+0x418),func_08050A4C(storage,0,24,0,0,&o.r,tp));TilePaletteManager_PaletteHandleSet_Destroy(t2,2);TilePaletteManager_TileHandleSet_Destroy(&o.r,2);}
typedef struct {u16 v;Blk3 e[0];} Reg16;
static inline void SetReg16(u16*r){Reg16 t;u16*tp=&t.v;*tp=0x1740;*r=*tp;}
static inline void PushC(VecCS*v0,i32 p,u32 val,u32 n,i32 base){EntryCS e;VecCS*v=v0;PushBack(v,MakeUp(&e,p,(val<<5)+base,n));}
static inline void PushE(VecCS*v0,u8*t,i32 d){EntryCS r;VecCS*v;i32 data=CF(t,i32,0);i32 a;lblE:a=data;{u32 count=0;if(a)count=CF(t,u16,4);v=v0;{EntryCS*e=MakeUp(&r,a,d,count);PushBack(v,e);}}}
#define DialogStep(self) ({void*dialog=CF(self,void*,0x418);void*input=SceneContext_GetInput(self);void*sprites=SceneContext_GetResourceQueue(self);void*display=SceneContext_GetDisplayRegs(self);void*queue=SceneContext_GetTaskQueue(self);void*events=SceneContext_GetEvents(self);void*f=self+0x57c;func_08050AC8(dialog,input,sprites,display,queue,events,f);})
#define NEWANIM(SRC) func_0805E568(func_080005D4(20),CF(p,i32,SRC),0,256)
#define TILE(sl) TilePaletteManager_TilePool_ResolveHandle((i32)(sl),CF(sl,i32,4))
#define VCALL(AN,OUTEXPR) {TmpU T;void *root,*vt;u32 idx;u8 *frames;{void*an=AN;root=CF(an,void *,0);vt=CF(root,void *,0);idx=CF(an,u16,12)*4;frames=CF(an,u8*,4);}\
 T=((TmpU (*)(void *,i32))CF(vt,void *,16))(root,CF(frames,u16,idx));func_080D314C(&T,&T,32);OUTEXPR=T.block;}
#define PUSHC(F1,SL) {VecCS*v1=(VecCS *)SceneContext_GetTransferQueue((i32 *)p);u8*f1=p+F1;i32 p1=CF(f1,i32,0);u8*sl=SL;u32 val=TILE(sl);PushC(v1,p1,val,CF(f1,i32,0)?CF(f1,u16,4):0,(MEM_VRAM + 0x10000));}
#define PUSHES(F1,SL,F2,PAL) PUSHC(F1,SL) PushE((VecCS *)SceneContext_GetTransferQueue((i32 *)p),p+F2,PAL);
#define UP(AN,OUT,F1,SLO,F2,PAL) {BlockCS *out=(BlockCS*)(p+OUT);VCALL(CF(p,void*,AN),*out)} PUSHES(F1,p+SLO,F2,PAL)
static inline TmpU *const AsU(void *q){return (TmpU*)q;}
#define VCALLH(AN,OUTEXPR) {TmpU T;void *root,*vt;u32 idx;u8 *frames;{void*an=AN;root=CF(an,void *,0);vt=CF(root,void *,0);idx=CF(an,u16,12)*4;frames=CF(an,u8*,4);} {u16 ix=CF(frames,u16,idx);u32 hk=(ix>>16)+32;*AsU((u8*)&T-32+hk)=((TmpU (*)(void *,i32))CF(vt,void *,16))(root,ix);}func_080D314C(&T,&T,32);OUTEXPR=T.block;}
#define UPH(AN,OUT,F1,SLO,F2,PAL) {BlockCS *out=(BlockCS*)(p+OUT);VCALLH(CF(p,void*,AN),*out)} PUSHES(F1,p+SLO,F2,PAL)
#define SA(K) CF(p,void*,K)
#define SB(K) CF(p,Rec*,K)
#define OWNA(K,SRC) Own((void**)(p+K),NEWANIM(SRC))
#define OWNR(K) Own((void**)(p+K),init(func_080005D4(28)))
static inline u8 *Row(u8*self,u32 index){return (u8*)(index*0x104+(u32)self);}
static inline u8 *Buf(u8*self,u32 index){u8*b=(u8*)(index*0x104+(u32)self);b+=0x110;return b;}
static inline void DrawNumberS(u8*self,u32 index,i32 number,u8*text,u8*sl){
 Size s1,s2,s3;
 func_0804E98C(number,text,0);
 {u8*b=(u8*)(index*0x104+(u32)self);func_0804E5C8(*(u32*)mkSize(&s1,4,2),b+=0x110,0);}
 if(index!=1){u32 x=32-func_080D3330(text)*8;u8*b=(u8*)(index*0x104+(u32)self);i32 color=5;func_0804E780(*(u32*)mkSize(&s2,4,2),b+=0x110,x,0,text,0,color);}
 else{u32 x=32-func_080D3330(text)*8;i32 color=7;func_0804E780(*(u32*)mkSize(&s3,4,2),self+0x214,x,0,text,0,color);}
 {VecCS*v1=(VecCS*)SceneContext_GetTransferQueue((i32*)self);u8*b=Buf(self,index);u32 val=index*8+TILE(sl);u32 n=256;PushC(v1,(i32)b,val,n,(MEM_VRAM + 0x10000));}
}
static inline void DrawNumber(u8*self,u32 index,i32 number,u8*text){
 Size s1,s2,s3;
 func_0804E98C(number,text,0);
 {u8*b=(u8*)(index*0x104+(u32)self);func_0804E5C8(*(u32*)mkSize(&s1,4,2),b+=0x110,0);}
 if(index!=1){u32 x=32-func_080D3330(text)*8;u8*b=(u8*)(index*0x104+(u32)self);i32 color=5;func_0804E780(*(u32*)mkSize(&s2,4,2),b+=0x110,x,0,text,0,color);}
 else{u32 x=32-func_080D3330(text)*8;i32 color=7;func_0804E780(*(u32*)mkSize(&s3,4,2),self+0x214,x,0,text,0,color);}
 {VecCS*v1=(VecCS*)SceneContext_GetTransferQueue((i32*)self);u8*b=Buf(self,index);u8*sl=self+((u16)index>>16)+0x5c8;u32 val=index*8+TILE(sl);u32 n=256;PushC(v1,(i32)b,val,n,(MEM_VRAM + 0x10000));}
}
static inline void DrawNumberC(u8*self,u32 index,i32 number,u8*text){
 Size s1,s2,s3;
 func_0804E98C(number,text,0);
 {u8*b=(u8*)(index*0x104+(u32)self);func_0804E5C8(*(u32*)mkSize(&s1,4,2),b+=0x110,0);}
 if(index!=1){u32 x=32-func_080D3330(text)*8;u8*b=(u8*)(index*0x104+(u32)self);i32 color=5;func_0804E780(*(u32*)mkSize(&s2,4,2),b+=0x110,x,0,text,0,color);}
 else{u32 x=32-func_080D3330(text)*8;i32 color=7;func_0804E780(*(u32*)mkSize(&s3,4,2),self+0x214,x,0,text,0,color);}
 {VecCS*v1=(VecCS*)SceneContext_GetTransferQueue((i32*)self);u8*b=Buf(self,index);u8*sl=self+((u16)index>>16)+0x5c8;u32 val=index*8+TILE(sl);u32 n=((u16)index>>16)+256;PushC(v1,(i32)b,val,n,(MEM_VRAM + 0x10000));}
}
void func_080BF190(u8 *p){
 Three target;Three snapshot;
 i32 pd0,pd1,pd2,pd3,pd4,pd5,pd6,pd7,pd8,pd9,pd10,pd11,pd12,pd13,pd14,pd15,pd16,pd17,pd18,pd19,pd20,pd21,pd22,pd23,pd24,pd25,pd26,pd27,pd28,pd29,pd30,pd31,pd32,pd33,pd34,pd35,pd36,pd37,pd38;
 i32 i;
 i32 incrementDelay;
 CF(p,i32,0x604)=CF(p,u8,0x5fe)-CF(p,u8,0x5ff);
 if(CF(p,i32,0x604)<0)CF(p,i32,0x604)=0;
 Mk3(&snapshot,p+0x5fe,p+0x5ff,&CF(p,i32,0x604));Cp3(&target,&snapshot);
 incrementDelay=0;
 SetReg16((u16*)SceneContext_GetDisplayRegs(p));
 ResetDlg((void**)(p+0x418),0);
 NewDlg(p);
 DialogStep(p);
 {void *anim=NEWANIM(0x424);Rec *rec;u8 *sl;
 Own((void**)(p+0x488),anim);
 func_0805E5A4(anim,0x1c9);
 rec=init(func_080005D4(28));Own((void**)(p+0x48c),rec);
 rec->a=96;rec->b=117;
 sl=p+0x5c0;rec->d=TILE(sl);
 SB(0x48c)->c=4;SB(0x48c)->j=1;
 }
 UPH(0x488,0x490,0x498,0x5c0,0x4a0,(MEM_PALETTE + 0x280))
 SB(0x52c)->a=88;SB(0x52c)->b=125;
 {Rec *r=SB(0x52c);u8 *sl=p+0x5d8;r->d=TILE(sl);}
 SB(0x52c)->j=1;
 {BlockCS *out=(BlockCS*)(p+0x530);VCALL(CF(p,void*,0x528),*out)} PUSHC(0x538,p+0x5d8)
 {u8 text[8];
 for(i=0;i<=2;i++){
  u8*sl;
  DmaTransfer_FillMemoryDma3(0,p+0x448+i*8,8);
  sl=p+0x5c8;
  DrawNumberS(p,i,0,text,sl);
  {u32 *dst;
  if(i!=2){RetCC r;dst=(u32*)(p+i*8);dst=(u32*)((u8*)dst+0x448);r=func_0804E8BC(104,109+i*16,TILE(sl)+i*8,2,0,2,1);*(RetCC*)dst=r;}
  else{RetCC r;dst=(u32*)(p+0x458);r=func_0804E8BC(184,141,TILE(sl)+i*8,2,0,2,1);*(RetCC*)dst=r;}}
 }
 if(CF(p,i32,0x604)<CF(p,u8,0x600))OWNA(0x550,0x438);else{OWNA(0x550,0x434);CF(p,u8,0x610)=1;}
 OWNR(0x554);
 func_0805E5A4(SA(0x550),0);
 SB(0x554)->a=64;SB(0x554)->b=64;
 {Rec *r=SB(0x554);u8 *sl=p+0x5e0;r->d=TILE(sl);}
 SB(0x554)->c=7;SB(0x554)->j=1;
 UPH(0x550,0x558,0x560,0x5e0,0x568,(MEM_PALETTE + 0x2E0))
 SoundManager_Unresolved_08008C40(p+0x578,0xcd,0xffff);func_080BD974(p);
 {i32 initialDelay=0,resultDelay=0;Three shown;i32 current;
 {i32*v=shown.values;for(i=0;i<3;i++)v[i]=0;}
 current=0;
 while(CF(p,u32,0x5a0)==4){
  SceneContext_UpdateFrame(p);SceneContext_InputUpdateKeys(p);
  if(CF(p,u32,0x5a8)==0){if(++initialDelay==120){initialDelay=0;CF(p,u32,0x5a8)=1;}}
  else{
   u32 keys=SceneContext_InputGetRepeatKeys(p);u32 previous=func_08050AC0(CF(p,void*,0x418));
   switch(DialogStep(p)){
   case 0:func_08050AE8(CF(p,void*,0x418));break;
   case 3:if(previous==1){func_08050B18(CF(p,void*,0x418),(void*)0x08107A7C);func_08050B64(CF(p,void*,0x418));CF(p,u8,0x60b)=previous;}break;
   case 1:case 2:case 4:case 5:case 6:break;
   }
   switch(CF(p,i32,0x5a8)){
   case 1:
    if(CF(p,u8,0x60b)){
     if(++incrementDelay==20){
      incrementDelay=0;++shown.values[current];
      SoundManager_PlaySongById(p+0x580,106);
      DrawNumberC(p,current,shown.values[current],text);
     }
     if(shown.values[current]==target.values[current])++current;
     if(keys&9){for(i=0;i<=2;++i){shown.values[i]=target.values[i];DrawNumber(p,i,shown.values[i],text);}}
     {i32*sv=shown.values;if(shown.values[0]==target.values[0]&&sv[1]==target.values[1]&&sv[2]==target.values[2])CF(p,u32,0x5a8)=2;}
    }
    break;
   case 2:
    if(++resultDelay==60){CF(p,u8,0x60c)=1;if(CF(p,u8,0x610)==0)SoundManager_PlaySongById(p+0x580,0xb7);else SoundManager_PlaySongById(p+0x580,0xb6);}
    if(resultDelay==240){resultDelay=0;CF(p,u32,0x5a8)=3;}
    break;
   case 3:
    ++resultDelay;if((keys&9)||resultDelay==600)CF(p,u32,0x5a0)=5;
    break;
   }
  }
  func_080BD974(p);
 }
 }
 }
}
