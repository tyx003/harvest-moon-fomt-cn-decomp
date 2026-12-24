/* HMcn semantic names: generated ABI aliases */
#define DiaryMenu_LoadFadeOutEffect func_08003BCC
#define DiaryMenu_CursorSetActive func_08003EA0
#define DiaryMenu_SaveSlot func_08003FB4
#define DiaryMenu_LoadSlot func_080040B8
#define DiaryMenu_Run func_08004588
#define SceneContext_GetDisplayRegs func_08008920
#define SoundManager_Unresolved_08008B5C func_08008B5C
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_PlayerFadeOut func_08008C00
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
// 0x08004588-0x08004B70（1512 B）—— cn_fill_011 的汇编占位函数
//
// 来源：美版 sub_08004584.c（CN = US + 4），按 decompdecomp + Cyphco triage 的提示
// 逐个把美版调用/数据符号换成中文版地址（映射见文件内 func_/D_ 名称）。
//
// 验证：Cyphco dd.py judge（最小 decompdecomp 工程，编译器用本地 cpp->agbcc->as 包装）
//   -> MATCH 1512 B

#include "prelude.h"
#include "gbaio.h"

void D_0800872C(void*);
u16 *SceneContext_GetDisplayRegs(void*);
void DmaTransfer_CopyMemoryDma3(void*,void*,u32);
void D_080510AC(void*,i32,i32,i32,i32,i32,i32);
void D_08003C98(void*);void D_08050C24(void*,i32);void D_08050AF4(void*);void D_08003C40(void*);void D_08003F04(void*);
void D_0805E4D4(void*,void*,i32);
i32 ResolveTileSlot(void*,i32);i32 HandleToIndex(void*,i32);
void D_08003E08(void*,i32,i32,i32);void DiaryMenu_CursorSetActive(void*,i32,i32,i32);void D_08003B58(void*);
void UpdateSceneFrame(void*);void InputUpdateKeys(void*);u32 GetKeyFlags(void*);i32 UpdateAnimationPlayback(void*);
extern void func_080D314C(void*,void*,i32);
void SoundManager_PlaySongById(void*,i32);
void fn_08050BBC(void*,void*,void*,void*,i32,i32,i32);void fn_08050B54(void*,void*,i32,i32);
i32 fn_08050AC0(void*);i32 fn_08050B7C(void*);void DiaryMenu_SaveSlot(void*);u8 DiaryMenu_LoadSlot(void*);
void SoundManager_Unresolved_08008B5C(void*,i32);void SoundManager_PlayerFadeOut(void*,i32);void DiaryMenu_LoadFadeOutEffect(void*);
extern void *D_080F97D4,*D_080F97CC;extern u32 D_080F97D8,D_080F97D0;
extern u8 dat_080E7D48[],dat_080E7D6C[],dat_080E7D5C[],dat_080E7D64[],dat_080E7BBC[];
typedef struct {void *p;u16 n;} Part45;
typedef struct {Part45 a,b,c,d;} Blob45;
typedef struct {u8 bytes[3];u8 last;} __attribute__((aligned(4))) TargetFn;
extern i32 _call_via_r3(void *,void *,u16,TargetFn);
static inline void callF(Blob45 *out,void *m,u16 k,TargetFn *fn){_call_via_r3(out,m,k,*fn);}
static inline void GetF(Blob45 *t,u8 *o,u8 *a,u32 k){void *res=*(void**)a;u8 *vt=*(u8**)res;u32 idx=*(u16*)(a+0xc)*4;callF(t,res,*(u16*)(*(u8**)(o+k)+idx),(TargetFn*)(vt+16));}
#define Set798(r,v,n) (*(r)=(*(v)=(n)))
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define W(p,n) (*(i32*)((u8*)(p)+(n)))
typedef struct {u8 a,pad;u16 b:9;} __attribute__((packed,aligned(2))) Cell45;
typedef struct {i32 x,y;} Pos45;
typedef struct {u8 pad[132];u8 opt[6];} Obj45;
typedef struct {u8 b0:1,b1:1,b2:1,b3:1;} Flags45;
static inline void E9C45(u8 *p,i32 m,Pos45 *s){DiaryMenu_CursorSetActive(p,m,s->x,s->y);}
static inline void Cmd45(void *q){SoundManager_Unresolved_08008B5C(q,0);SoundManager_PlayerFadeOut(q,2);}
void *DiaryMenu_Run(u32 *out,u8 *p){
 struct {u16 tmp,pad;Blob45 bundle;} lc;Blob45 temp;u32 temp0;u32 temp1;
 u16 *display;i32 *statep;u32 key;u32 i;u32 one,two;u32 ka,kb;u32 z;u32 key2;
 D_0800872C(p);
 one=1;
 display=SceneContext_GetDisplayRegs(p);
 {u16 *t=&lc.tmp;*t=0x1C40;z=0;display[0]=*t;}
 DmaTransfer_CopyMemoryDma3(D_080F97D4,(void*)MEM_PALETTE,D_080F97D8);
 Set798(display+7,&lc.tmp,0x1E4C);
 DmaTransfer_CopyMemoryDma3(D_080F97CC,(void*)(MEM_VRAM + 0xC000),D_080F97D0);
 D_080510AC((void*)(MEM_VRAM + 0xF000),0,0,30,20,z,z);
 Set798(display+6,&lc.tmp,0x1D40);
 D_08003C98(p);
 D_08050C24(p+16,44);
 D_08050AF4(p+16);
 D_08003C40(p);
 display[4]|=0x40;
 D_08003F04(p);
 D_0805E4D4(&lc.bundle,p+28,0);
 {void *s=lc.bundle.b.p;u8 *q=p+76;DmaTransfer_CopyMemoryDma3(s,(void*)((ResolveTileSlot(q,W(q,4))<<5)+(MEM_VRAM + 0x10000)),128);}
 {void *s=lc.bundle.c.p;u8 *q=p+84;DmaTransfer_CopyMemoryDma3(s,(void*)((HandleToIndex(q,W(q,4))<<5)+(MEM_PALETTE + 0x200)),32);}
 for(i=0;i<=5;i++)D_08003E08(p,i,W(p,92),W(p,96));
 D_08003B58(p);
 statep=(i32*)(p+140);
 for(;;){
  UpdateSceneFrame(p);
  InputUpdateKeys(p);
  D_08003C40(p);
  key=GetKeyFlags(p);
  {i32 *st=statep;switch(*st){
  case 0:
   {u8 *q=p+100;
   if((UpdateAnimationPlayback(q)<<30)<0){
    Cell45 *c;Pos45 *src;
    GetF(&temp,p,q,104);
    func_080D314C(&temp,&temp,32);
    c=(Cell45*)(p+120);
    {Cell45 *e=temp.a.p;((Cell45*)(p+120))->a=e->a;((Cell45*)(p+120))->b=e->b;}
    D_08003E08(p,W(p,128),W(p,120),W(p,124));
    {i32 mm=W(p,128);i32 f=W(p,8);Pos45 *s=(Pos45*)(p+92);if(f)s=(Pos45*)(p+120);{i32 y=s->y;DiaryMenu_CursorSetActive(p,mm,s->x,y);}}
   }}
   two=2+HZ(key>>2);
   key2=(u8)(key&two);
   if(key2){
    if(W(p,8)){
     if(W(p,128)!=1)goto done;
     SoundManager_PlaySongById(p+24,0xC6);
     W(p,128)=0;
     D_08003F04(p);
     D_08003E08(p,1,W(p,92),W(p,96));
     D_08003E08(p,0,W(p,120),W(p,124));
     continue;
    }
    SoundManager_PlaySongById(p+24,0xC6);
    Cmd45(&temp0);
    goto done;
   }
   one=1+HZ(key>>1);
   if(key&1){
    i32 menu=W(p,128);
    if(menu==0){
     W(p,128)=1;
     D_08003E08(p,0,W(p,92),W(p,96));
     D_08003E08(p,1,W(p,120),W(p,124));
     D_08003F04(p);
     SoundManager_PlaySongById(p+24,0xC5);
     continue;
    }
    if(menu!=1)continue;
    {u8 index=p[133];u8 value=p[132];
    if(value){
     u8 *e=(u8*)(index*128+(u32)p)+152;if((*e==0)!=one){fn_08050BBC(p+16,dat_080E7D48,dat_080E7D5C,dat_080E7D64,key2,key2,key2);*statep=two;}
     else{fn_08050B54(p+16,dat_080E7BBC,0,0);*statep=3;SoundManager_PlaySongById(p+24,0xC7);}
     continue;
    }
    {u8 *e=(u8*)(index*128+(u32)p)+152;if((*e==0)==one){DiaryMenu_SaveSlot(p);continue;}}
    fn_08050BBC(p+16,dat_080E7D6C,dat_080E7D5C,dat_080E7D64,value,value,value);
    *statep=menu;
    continue;}
   }
   {u32 kk=key+HZ(key>>3);ka=kk<<27;kk<<=26;kb=kk;}if((ka>>31)!=(kb>>31)){
    i32 *m;u8 value;i32 f8;
    value=((Obj45*)p)->opt[W(p,128)];value^=one;((Obj45*)p)->opt[W(p,128)]=value;
    f8=W(p,8);m=(i32*)(p+128);if(f8){
     switch(*m){
     case 0:case 1:D_08003F04(p);break;
     case 2:{i32 b=W(p,8);u32 t=value!=0;((Flags45*)(b+0x2210))->b0=t;}break;
     case 3:{i32 b=W(p,8);u32 t=1;if(value)t=0;((Flags45*)(b+0x2210))->b1=t;}break;
     case 4:{i32 b=W(p,8);u32 t=1;if(value)t=0;((Flags45*)(b+0x2210))->b2=t;}break;
     case 5:{i32 b=W(p,8);u32 t=1;if(value)t=0;((Flags45*)(b+0x2210))->b3=t;}break;
     }
    }else{
     u8 *flag;
     D_08003F04(p);
     flag=(u8*)(p[133]*4+(u32)p);flag+=408;
     {u8 b;b=0;if((*(i32*)flag<<31)!=0){b=1;i=7;}((Obj45*)p)->opt[2]=b;}
     D_08003E08(p,2,W(p,92),W(p,96));
     {u32 v=(*flag>>1)^one;((Obj45*)p)->opt[3]=v&one;
     D_08003E08(p,3,W(p,92)+HZ(v),W(p,96));}
     {u32 v=(*flag>>2)^one;((Obj45*)p)->opt[4]=v&one;
     D_08003E08(p,4,W(p,92)+HZ(v),W(p,96));}
     {u32 v=(*flag>>3)^one;((Obj45*)p)->opt[5]=v&one;
     D_08003E08(p,5,W(p,92)+HZ(v),W(p,96));}
    }
    D_08003E08(p,*m,W(p,120),W(p,124));
   }else{
    i32 *m;i32 prior,next;
    if(!W(p,8))continue;
    ka=key<<24;kb=key<<25;if((ka>>31)==(kb>>31))continue;
    prior=W(p,128);
    next=0x80;next&=key;next=(u8)next;m=(i32*)(p+128);if(next){if(prior==0)next=two+HZ(key>>9);else next=prior==5?0:prior+1;}
    else{if(prior==2)next=0;else if(prior==1)next=5+HZ(key>>10);else next=prior==0?5:prior-1;}
    *m=next;
    D_08003E08(p,prior,W(p,92),W(p,96));
    D_08003E08(p,*m,W(p,120),W(p,124));
    DiaryMenu_CursorSetActive(p,*m,W(p,120),W(p,124));
    D_08003F04(p);
   }
   SoundManager_PlaySongById(p+24,0xCB);
   continue;
  case 1:
   {u8 *d=p+16;i32 v=fn_08050AC0(d);
   if(v!=3){if(v==6)continue;}
   if(fn_08050B7C(d)==1){DiaryMenu_SaveSlot(p);continue;}}
   goto fail;
  case 2:
   {u8 *d=p+16;i32 v=fn_08050AC0(d);
   if(v!=3){if(v==6)continue;}
   if(fn_08050B7C(d)==1){
    if(DiaryMenu_LoadSlot(p)){Cmd45(&temp1);goto done;}
    continue;
   }}
  fail:
   SoundManager_PlaySongById(p+24,0xC5);
   D_08003F04(p);
   *st=0;
   continue;
  case 3:
   if(fn_08050AC0(p+16)==5)continue;
   D_08003F04(p);
   *statep=0;
   continue;
  default:
   continue;
  }}
 }
 done:
 DiaryMenu_LoadFadeOutEffect(p);
 {u32 r=W(p,12);W(p,12)=0;*out=r;}
 return out;
}
