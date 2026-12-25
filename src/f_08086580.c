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
/* ABI: func_0800D21C is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800D21C();
/* ABI: func_0800D4A0 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800D4A0();
/* ABI: func_0800DB0C is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800DB0C();
/* ABI: func_0800DBC0 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800DBC0();
/* ABI: func_0800DBF0 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800DBF0();
/* ABI: func_0800DC14 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800DC14();
/* ABI: func_0800DC3C is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800DC3C();
/* ABI: func_0800DF30 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800DF30();
/* ABI: func_08050BDC is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_08050BDC();
/* ABI: func_08050BE8 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_08050BE8();
/* ABI: func_0809B2E8 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0809B2E8();
/* ABI: func_0809B780 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0809B780();
/* ABI: func_0809B8CC is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0809B8CC();
/* ABI: func_080C7FC4 full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 func_080C7FC4();
/* ABI: func_080088D4's C definition returns u16, but the original callers used
   implicit int ABI without truncating r0; keep i32 to preserve codegen. */
i32 SceneContext_InputGetNewKeys(void *);
void ScreenFade_StartTowardFull(void *, i16, i32, i32);
void ScreenFade_StartTowardZero(void *, i16, i32, i32);
void * ScreenFade_StateConstruct(void *, void *);
void func_0809A610(void *, u32);
void func_080CA19C(void *);
void func_080CA304(void *);
void func_08050BBC(void *, i32, i32, i32, i32, i32, i32);
void func_080CA0A4(void *, i32, u32, i32);
void func_080C7F74(void *);
i32 func_0809A6F8(void *, u32);
void func_080C8A2C(void *, u32);
void SceneContext_InputUpdateKeys(void *);
void SceneContext_UpdateFrame(void *);
void SceneContext_SetDisplayFlagAndWait(void *);
void func_080C90D0(void *);
void func_080CA3FC(i32 a, i32 b);
#undef EC
typedef struct { u32 f0 : 10; u32 f1 : 6; u32 f2 : 10; u32 f3 : 6; u32 f4 : 10; u32 f5 : 6; } AnimDesc0809;
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u32 count; u32 values[40]; } MenuList;
typedef struct { i32 id; u8 *name; u32 price; u8 *text; i32 kind; } Entry86;
typedef struct { u32 a,b; void *vt; u32 payload; } MenuHandle;
typedef struct { i16 a; i32 b, c, d; } UploadRec;
typedef struct { UploadRec *begin; UploadRec *end; i32 pad; UploadRec *cap; } Vec;
typedef struct {u16 x,y;} Size;
typedef struct { u32 index; u32 price; } Row86;
typedef struct { u8 v; } __attribute__((packed)) Byte86;
typedef struct { MenuHandle *p; struct{u8 q[3];} e[0]; } Hold86;
typedef struct { u8 b[2]; struct{u8 q[3];} e[0]; } Stack86;
typedef struct { AnimDesc0809 d; struct{u8 q[3];} e[0]; } Desc86;
typedef struct { u8 b[7]; } Anim86;
typedef struct { u8 b[56]; } Animal86;
#define W(p,n) (*(u32 *)((u8 *)(p)+(n)))
#define B(p) ((u8 *)W(p,8))
#define STATE W(o,0x6A4)
#define ID W(o,0x10)
#define LIST ((MenuList *)(o+0x2A4))
#define LIST2 ((MenuList *)(o+0x72C))
#define ITEM W(o,0x2A8+4*ID)
#define MSG(a) func_080CA3B0(o,a)
#define MSGV(a) ((void(*)(void*,void*))func_080CA3B0)(o,a)
#define SHOW(a) func_08050BDC(o+0x348,a)
extern Entry86 D_080FF53C[];
extern u8 D_080FF810[],D_080E4FC0[],D_080FF508[],D_080FF6C4[],D_080FF6E4[],D_080FF70C[],D_080FF714[],D_080FF740[],D_080FF758[],D_080FF788[],D_080FF7A4[],D_080FF7C0[],D_080FF7FC[],D_080FFEF0[],D_080FFEFC[],D_080FF820[],D_080FF828[],D_080FF830[],D_080FF870[],D_080FF8BC[],D_080FF900[],D_080FF910[],D_080FF944[],D_080FF960[],D_080FF974[];
extern u8 *D_08118A10,*D_081189FC;
i32 func_080CA3B0();
void *func_080CFA7C(i32);
void func_080CFAE4(void *);
void *func_080D3378(i32);
void *DmaTransfer_BuildCopyDescriptor(void *, i32, i32, i32);
void *SceneContext_GetTransferQueue(void*);
void *func_080005D4(u32);
u8 *SceneContext_GetDisplayRegs(void *);
u8 *SceneContext_GetTaskQueue(void *);
u32 func_080D3330(void *);
void func_080D314C(void *,void *,u32);
void func_0804E780(u32,void*,i32,i32,void*,i32,i32);
void func_0804E5C8(u32,void*,u32);
void func_0804E98C(i32,void*,i32);
i32 func_0800F90C(void*,i32);
i32 func_0800B524(void*,i32);
i32 func_0800DB10(void*);
i32 func_080851B8(void*);
i32 func_080853E4(void*,i32);
void func_080758E4(void*,i32);
void func_08075A14(void*,i32);
void func_08075A80(void*,i32);
void func_08075A30(void*);
void func_08085A80(void*,i32);
u32 func_0800CE4C(void*);
u32 func_0800CE54(void*);
u32 func_0800D004(void*);
i32 func_0800D038(void*);
i32 func_08086518(void*);
void *func_0800D3B0(void*,i32);
void *func_0800D3D8(void*,i32);
i32 func_0809B7C8(void*);
i32 func_0809B914(void*);
i32 func_0808645C(void*,i32,i32);
i32 func_0800F970(void*,i32);
i32 func_0800DC28(void*);
i32 func_0800B3F0(void*,i32);
i32 func_0800F9DC(void*,i32);
i32 func_0800B454(void*,i32);
void *func_0800DF38(void*);
void *func_0800DB14(void*);
u32 func_0800FEA8(void*,i32,u32);
void func_0800B588(void*,i32,u32);
i32 func_0800D428(void*,void*);
i32 func_0800D464(void*,void*);
u32 func_08050B7C(void*);
void *func_08009AFC(void*);
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) { void *p = func_080CFA7C(bytes); if (p == 0) { p = func_080D3378(bytes); } return p; }
static inline UploadRec *AllocElems(u32 n) { return n != 0 ? (UploadRec *)Allocate(n * 16) : 0; }
static inline UploadRec *UCopy(UploadRec *first, UploadRec *last, UploadRec *result) { for (; first != last; first++, result++) { if (result != 0) { *result = *first; } } return result; }
static inline UploadRec *UFillN(u32 n, UploadRec *first, const UploadRec *x) { for (; n != 0; n--, first++) { if (first != 0) { *first = *x; } } return first; }
static inline void Destroy(UploadRec *first, UploadRec *last) { for (; first != last; first++) { } }
static inline void Deallocate(UploadRec *p) { if (p != 0) { func_080CFAE4(p); } }
static inline void FillInsert(Vec *v, UploadRec *pos, u32 n, const UploadRec *x) { u32 old_size = v->end - v->begin; u32 len = old_size + *Max(&old_size, &n); UploadRec *new_start = AllocElems(len); UploadRec *new_finish; new_finish = new_start; new_finish = UCopy(v->begin, pos, new_finish); if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; } else { new_finish = UFillN(n, new_finish, x); } { UploadRec *l = v->end; Destroy(v->begin, l); } Deallocate(v->begin); { UploadRec *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; } }
static inline void PushBack(Vec *v, const UploadRec *x) { if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; } else { FillInsert(v, v->end, 1, x); } }
static inline Size *mkSize(Size *p,u16 x,u16 y){p->x=x;p->y=y;return p;}
static inline void copyEntry(Entry86 *dst, Entry86 *src) { *dst=*src; }
static inline void append86(u32 value,MenuList *m) {
 u32 *p;
 if(m->count<=39) { p=m->values+m->count; if(p) *p=value; m->count++; }
}
static inline void append16(u32 value,MenuList *m) {
 u32 *p;
 if(m->count<=15) { p=m->values+m->count; if(p) *p=value; m->count++; }
}
static inline u32 *At86(MenuList *m,u32 i){u32 *p=m->values+i; return p;}
static inline void pop86(MenuList *m) { if(m->count) m->count--; }
#define HCOPY(p) ((u8*)((u32)(p)+((u32)(u16)(u32)(p)>>16)))
static inline void clear86(MenuList *m) { u32 *b=m->values; u32 *e=m->values+m->count; ((MenuList*)HCOPY(m))->count-=e-b; }
typedef struct { MenuHandle *h; Entry86 e; } Local86;
static inline void cat99z(u8 *dst,u8 *src,u32 z) {
u32 n,space,len; u8 *end;
len=func_080D3330(dst); end=dst+len;space=99-len;
if(space){n=func_080D3330(src);if(n>space)n=space;func_080D314C(end,src,n);end[n]=z;}
}
static inline void cat127z(u8 *dst,u8 *src,u32 z) {
u32 n,space,len; u8 *end;
len=func_080D3330(dst); end=dst+len;space=127-len;
if(space){n=func_080D3330(src);if(n>space)n=space;func_080D314C(end,src,n);end[n]=z;}
}
static inline u16 setH(u16 *t,u16 v){*t=v;return v;}
static inline void cat99z2(u8 *dst,u8 *s1,u8 *s2,u32 z) {
u32 n,space,len; u8 *end;
len=func_080D3330(dst); end=dst+len;space=99-len;
if(space){n=func_080D3330(s1);if(n>space)n=space;func_080D314C(end,s2,n);end[n]=z;}
}
static inline void cat127_2(u8 *dst,u8 *s1,u8 *s2) {
u32 n,space,len; u8 *end;
len=func_080D3330(dst); end=dst+len;space=127-len;
if(space){n=func_080D3330(s1);if(n>space)n=space;func_080D314C(end,s2,n);do{end[n]=0;}while(0);}
}
static inline void cat99(u8 *dst,u8 *src) {
u32 n,space,len; u8 *end;
len=func_080D3330(dst); end=dst+len;space=99-len;
if(space){n=func_080D3330(src);if(n>space)n=space;func_080D314C(end,src,n);end[n]=0;}
}
static inline void cat127(u8 *dst,u8 *src) {
u32 n,space,len; u8 *end;
len=func_080D3330(dst); end=dst+len;space=127-len;
if(space){n=func_080D3330(src);if(n>space)n=space;func_080D314C(end,src,n);end[n]=0;}
}
#define CAT127A(dst,A) {u32 n,space,len; u8 *end; len=func_080D3330(dst); end=dst+len;space=127-len; if(space){n=func_080D3330(A);if(n>space)n=space;func_080D314C(end,A,n);end[n]=0;}}
#define CAT99A(dst,A) {u32 n,space,len; u8 *end; len=func_080D3330(dst); end=dst+len;space=99-len; if(space){n=func_080D3330(A);if(n>space)n=space;func_080D314C(end,A,n);end[n]=0;}}
static inline u8 *Text0(u8 *o,Local86 *l,u32 z) {
 u8 num[16]; Byte86 art; u8 *buf;
 func_0804E98C(func_0800CE4C(B(o)+0x5F0),num,7);
 func_0800DF30(&art,l->e.id);
 {u8 *b0=o+0x3B34; *b0=z;
 {u8 *nm=func_0800DF38(&art); u8 *s1=HCOPY(nm); u32 n,space,len; u8 *end;
 len=func_080D3330(b0); buf=b0; b0=0; end=buf+len; space=99-len;
 if(space){n=func_080D3330(s1);if(n>space)n=space;func_080D314C(end,nm,n);end[n]=z;}}}
 cat99(buf,D_080FF70C);cat99(buf,D_08118A10);CAT99A(buf,num)
 return buf;
}
static inline u8 *Text2(u8 *o,Local86 *l,i32 v) {
 u8 num[12]; Byte86 tool; u8 *buf; u32 z;
 func_0804E98C(v,num,7);
 func_0800DB0C(&tool,l->e.id);
 {u8 *b0=o+0x3B34; z=0;*b0=z;
 {u8 *nm=func_0800DB14(&tool); u8 *s1=HCOPY(nm); u32 n,space,len; u8 *end;
 len=func_080D3330(b0); buf=b0; b0=0; end=buf+len; space=99-len;
 if(space){n=func_080D3330(s1);if(n>space)n=space;func_080D314C(end,nm,n);end[n]=z;}}}
 cat99(buf,D_080FF70C);cat99(buf,D_08118A10);CAT99A(buf,num)
 return buf;
}
static inline void Text1(u8 *o) {
 u8 num[12]; u8 *buf; u32 z; u8 *s2; u8 *src;
 {u8 *b0=o+0x3AB4;z=0;*b0=z;
 {u32 t8=ID*8; u8 *p=o+0x6B0; func_0804E98C(*(u32*)(p+t8),src=num,0);}
 {u32 n,space,len; u8 *end;
 len=func_080D3330(b0); buf=b0; b0=0; end=buf+len; space=127-len;
 if(space){n=func_080D3330(src);if(n>space)n=space;func_080D314C(end,src,n);end[n]=z;}}}
 s2=D_080FF810;
 CAT127A(buf,s2);
}
#define LHZ(x) ((Local86*)((u8*)&local+(((u32)(u16)(x))>>16)))
static inline void set63(u8 *regs){struct{u16 v; struct{u8 q[3];} e[0];} t; {u16 *tp=(u16*)((u8*)&t+(((u32)(u16)(u32)regs)>>16)); u32 v=63; *tp=v; *(u16 *)(regs+0x50)=v;}}
static inline u32 eqid(i32 a,u8 *lb){u32 r=0;if(a==((Local86*)(lb+((u32)(u16)a>>16)))->e.id)r=1;return r;}
#define LHO ((u8*)&local)
static inline u32 lt86(u32 a,u32 b){u32 r=0;if(a<b)r=1;return r;}
static inline void setdesc(AnimDesc0809 *d,u16 a,u16 b,u16 c,u16 e,u16 f){d->f0=a;d->f1=b;d->f2=c;d->f3=e;d->f4=f;}
#define owncall(OB,OW) do{void *ob_=(OB);void **vt;vt=*(void***)((u8*)ob_+8);((void(*)(void*,void*))vt[4])(ob_,OW);}while(0)
#define BUSY(h) ((i32)(-(h)->a|(h)->a)<0)
#define RESET(X,ZD,Z,AFTER) { ZD func_08075A30((void*)W(o,0x1C)); x=X; *(i16*)(o+12)=Z; ((union{u32 v;}*)(o+0x648))->v=40; func_08075A14((void*)W(o,0x1C),*(i16*)(o+12)); func_08075A80((void*)W(o,0x1C),(i16)((x+8)<<3)); AFTER }
typedef struct { u32 x; u8 tiles[0x300]; } Row86T;
typedef struct { u8 pad[0x770]; Row86T rows[9]; } Obj86;
static inline void ClearRow(u8 *o,u32 i,u32 ro){ Size s; u8 *b=(u8*)(i*0x304+(u32)o); b+=ro; lblC: func_0804E5C8(*(u32*)mkSize(&s,12,2),b+4,0); }
static inline void PrintRow(u8 *o,u32 i,Entry86 *e,u32 ro){ Size s; u32 one=1; u8 *b=(u8*)(i*0x304+(u32)o); u8 *name; b+=ro; name=e->name; lblP: func_0804E780(*(u32*)mkSize(&s,12,2),b+4,0,0,name,0,one); }
static inline UploadRec *MakeUpload(UploadRec *e, i32 src, i32 dst, i32 size) { DmaTransfer_BuildCopyDescriptor(e, src, dst, size); return e; }
static inline Row86T *RowAt(u8 *o,u32 i){ return &((Obj86*)o)->rows[i]; }
static inline void InitRow(u8 *o,u32 i,u32 ro) {
 Entry86 entry; UploadRec rec; Vec *v; UploadRec *x;
 copyEntry(&entry,&D_080FF53C[i]);
 ClearRow(o,i,ro);
 if(entry.kind!=0 && entry.kind!=2) PrintRow(o,i,&entry,ro);
 { i32 tile=i*24+0xD0; Vec *t=SceneContext_GetTransferQueue(o); u8 *src=((Obj86*)o)->rows[i].tiles; v=t;
 x=MakeUpload(&rec,(i32)src,MEM_VRAM+(tile<<5),0x300); PushBack(v,x); }
}
#define TAIL99 cat99(buf,D_081189FC); func_080CA3FC((i32)o,(i32)(o+0x3B34)); func_080CA0A4(o+0x684,entry.price,amount,5); STATE=2;
static inline void GiveTool(u8 *dst,i32 id,u32 n) {
 Stack86 st; Byte86 t; Stack86 *sp=(Stack86*)((u8*)&st+((u32)(u16)(u32)dst>>16)); Byte86 *tp=&t;
 func_0800DB0C(tp,id);
 func_0800DBC0(sp,tp->v,n);
 func_080D314C(dst,sp,2);
}
static inline void GiveToolP(u8 *dst,Entry86 *e,u32 n) {
 Stack86 st; Byte86 t; Stack86 *sp=(Stack86*)((u8*)&st+((u32)(u16)(u32)dst>>16)); Byte86 *tp=&t;
 func_0800DB0C(tp,e->id);
 func_0800DBC0(sp,tp->v,n);
 func_080D314C(dst,sp,2);
}
static inline u8 *MkAnim(Anim86 *anim,u16 a,u16 b,u16 c,u16 e,u16 f,u32 *zp) {
 Desc86 desc;
 setdesc(&desc.d,a,b,c,e,f);
 { u8 *an=anim->b;u8 z=0; func_080D314C(an,&desc,6);an[6]=z; *zp=z; return an; }
}
static inline i32 AddA(u8 *o,u8 *an) { Animal86 animal; Animal86 *ap=(Animal86*)((u8*)&animal+(((u32)(u16)(u32)an)>>16)); func_0809B780(ap,D_080FF508,an,14,14); return func_0800D428(B(o)+0x5F0,ap); }
static inline i32 AddB(u8 *o,u8 *an) { Animal86 animal; Animal86 *ap=(Animal86*)((u8*)&animal+(((u32)(u16)(u32)an)>>16)); func_0809B8CC(ap,D_080FF508,an,14,14); return func_0800D464(B(o)+0x5F0,ap); }
static inline i32 AddB2(u8 *o,u32 *zp) { Animal86 animal; Anim86 anim; u8 *an=MkAnim(&anim,37,2,2,2,2,zp); Animal86 *ap=(Animal86*)((u8*)&animal+(((u32)(u16)(u32)an)>>16)); func_0809B8CC(ap,D_080FF508,an,14,14); return func_0800D464(B(o)+0x5F0,ap); }
static inline u8 *MkAnim1(u32 *zp) { Anim86 anim; Desc86 desc; setdesc(&desc.d,37,46,1,46,1); { u8 *an=(u8*)&anim+(((u32)(u16)(u32)&desc)>>16); u8 z=0; func_080D314C(an,&desc,6);an[6]=z; *zp=z; return an; } }
i32 func_08086580(u8 *o) {
 u32 roff; i32 x;
 roff=0x770;
 SceneContext_SetDisplayFlagAndWait(o);
 func_080C7FC4(o);
 append86(0,LIST);append86(1,LIST);append86(2,LIST);append86(3,LIST);append86(4,LIST);append86(5,LIST);
 {
 u32 flag; Byte86 t0;
 flag=func_0800F90C(B(o)+0x1C38,73)!=-1;
 if(!(u8)func_0800DC14(B(o)+0x1C34)) { t0.v=func_0800DBF0(B(o)+0x1C34); if(func_0800DB10(&t0)==73) flag=1; }
 if(func_0800B524(B(o)+0x380,73)!=-1) flag=1;
 if(!flag) append86(6,LIST);
 }
 append86(7,LIST);append86(8,LIST);
 {
 u32 i;
 for(i=0;i<=8;i++) InitRow(o,i,roff);
 }
 { i32 k; u32 z=0; for(k=15;k>=0;k--) o[0x3B98+k*132]=z; }
 { x=func_080851B8(o);
 func_080758E4((void*)W(o,0x1C),*(i16*)(o+12));
 func_08075A80((void*)W(o,0x1C),(i16)((x+8)<<3)); }
 func_08085A80(o,ITEM);
 { u8 *d=SceneContext_GetDisplayRegs(o); set63(d);}
 {
 Local86 local; MenuHandle *h; u32 done; u32 amount;
 h=func_080005D4(16);
 { u8 *d=SceneContext_GetDisplayRegs(o);
 h->a=0;h->b=0;h->vt=D_080E4FC0;
 ScreenFade_StateConstruct(&h->payload,d);}
 local.h=h;
 ScreenFade_StartTowardZero(&h->payload,0x889,1,1);
 owncall(SceneContext_GetTaskQueue(o),local.h);
 done=0;
 for(;;){
 MenuList *m;
#define entry local.e
 SceneContext_UpdateFrame(o);SceneContext_InputUpdateKeys(o);
 if(BUSY(local.h)) goto tick;
 if(done) { ((void (*)(void *,i32))W(local.h->vt,12))(local.h,3);return -1; }
 switch(STATE) {
 case 0:
 if(W(o,0x14)!=ID) func_08085A80(o,ITEM);
 W(o,0x14)=ID;m=LIST;func_080C8A2C(o,m->count);
 if(o[0x6A1]) {
 u32 k;
 Entry86 *e=&entry; copyEntry(e,&D_080FF53C[k=*At86(m,ID)]);
 switch(e->kind) {
 case 0: {
 u8 *g; u8 *b0=B(o); u32 balance=W(b0,0x1AA8); u32 f; u32 z; g=b0+(((u32)(u16)balance)>>16); f=0; if(balance<entry.price) f=1; z=(u8)f;
 if(f) {MSG(D_080FF6C4);SHOW(0xB4);STATE=8;}
 else if(func_0800CE4C(g+0x5F0)>0x3E6) {MSG(D_080FF6E4);STATE=8;}
 else {
 amount=0x3E7-func_0800CE4C(B(o)+0x5F0);
 { u8 *buf=Text0(o,&local,z);
 TAIL99 }
 }
 break; }
 case 2: {
 u32 balance=W(B(o),0x1AA8); u32 f=0; if(balance<entry.price) f=1;
 if(f) {MSG(D_080FF6C4);SHOW(0xB4);STATE=8;}
 else switch(k) {
 case 3: case 4: case 5: {
 i32 a; u32 cap=0;
 a=func_0800F970(B(o)+0x1C38,74);
 if((u8)func_0800DC14(B(o)+0x1C34)) cap=99;
 else { Byte86 t1; t1.v=func_0800DBF0(B(o)+0x1C34);
 if(eqid(func_0800DB10(&t1),LHO)) { if(func_0800DC28(B(o)+0x1C34)!=99) cap=99-func_0800DC28(B(o)+0x1C34); } }
 amount=a+cap+func_0800B3F0(B(o)+0x380,entry.id);
 if(amount==0) {MSG(D_080FF714);SHOW(0xB4);STATE=8;}
 else {
 { Byte86 t2; u8 *buf; i32 have,held,stored;
 have=func_0800F9DC(B(o)+0x1C38,entry.id);
 held=0;
 stored=func_0800B454(B(o)+0x380,entry.id);
 if(!(u8)func_0800DC14(B(o)+0x1C34)) { t2.v=func_0800DBF0(B(o)+0x1C34);
 if(eqid(func_0800DB10(&t2),LHO)) held=func_0800DC28(B(o)+0x1C34); }
 buf=Text2(o,&local,have+held+stored);
 TAIL99 }
 }
 break; }
 case 6: STATE=3; break;
 }
 break; }
 case 1: {
 u8 *g; u8 *b0=B(o); u32 balance=W(b0,0x1AA8); u32 f; g=b0+(((u32)(u16)balance)>>16); f=0; if(balance<entry.price) f=1;
 if(f) {MSG(D_080FF6C4);SHOW(0xB4);STATE=8;}
 else {
 u32 cap=func_0800CE54(g+0x5F0); u32 used=func_0800D004(B(o)+0x5F0);
 i32 c9=func_08086518(o);
 if(cap-used==c9) {MSG(D_080FF740);STATE=8;}
 else {MSG(D_080FF758);SHOW(0xB5);STATE=4;}
 }
 break; }
 case 3: {
 i32 id=entry.id; u32 i,row; i32 skip; void *p;
 { i32 j; i32 m1=-1; for(j=15;j>=0;j--) W(o,0x6AC+j*8)=m1; }
 if(id==7) {
 skip=func_0800D038(B(o)+0x5F0);
 for(i=0;i<func_0800CE54(B(o)+0x5F0);i++) {
 if(skip==-1||i!=skip) { p=func_0800D3B0(B(o)+0x5F0,i);
 if(p&&!(u8)func_0809B2E8(p)&&func_0809B7C8(p)==2) break; }
 }
 if(i==func_0800CE54(B(o)+0x5F0)) {MSG(D_080FF788);STATE=8;}
 else {
 clear86(LIST2);
 row=0;
 for(i=0;i<func_0800CE54(B(o)+0x5F0);i++) {
 if(skip==-1||i!=skip) { p=func_0800D3B0(B(o)+0x5F0,i);
 if(p&&!(u8)func_0809B2E8(p)&&func_0809B7C8(p)==2) {
 append16(9,LIST2);
 { u32 t=row<<3; u8 *a=o+0x6AC; i32 v; a+=t; *(u32*)a=i; v=func_0808645C(o,i,0); {u8 *a2=o+0x6B0; a2+=t; *(u32*)a2=v;} }
 row++;
 } }
 }
 RESET(func_080853E4(o,30),u32 zr;,(zr=0),ID=zr;)
 W(o,0x14)=-1;STATE=1;
 }
 } else {
 skip=func_0800D038(B(o)+0x5F0);
 for(i=0;i<func_0800CE54(B(o)+0x5F0);i++) {
 if(skip==-1||i!=skip) { p=func_0800D3D8(B(o)+0x5F0,i);
 if(p&&!(u8)func_0809B2E8(p)&&func_0809B914(p)==1) break; }
 }
 if(i==func_0800CE54(B(o)+0x5F0)) {MSG(D_080FF7A4);STATE=8;}
 else {
 clear86(LIST2);
 row=0;
 for(i=0;i<func_0800CE54(B(o)+0x5F0);i++) {
 if(func_0800D038(B(o)+0x5F0)==-1||i!=func_0800D038(B(o)+0x5F0)) { p=func_0800D3D8(B(o)+0x5F0,i);
 if(p&&!(u8)func_0809B2E8(p)&&func_0809B914(p)==1) {
 append16(10,LIST2);
 { u32 t=row<<3; u8 *a=o+0x6AC; i32 v; a+=t; *(u32*)a=i; v=func_0808645C(o,i,1); {u8 *a2=o+0x6B0; a2+=t; *(u32*)a2=v;} }
 row++;
 } }
 }
 RESET(func_080853E4(o,31),u32 zr;,(zr=0),ID=zr;)
 W(o,0x14)=-1;STATE=1;
 }
 }
 break; }
 }
 } else if((u16)(SceneContext_InputGetNewKeys(o)&2)) {
 if(o[0x6A8]) MSG(D_080FF7C0); else MSG(D_080FF7FC);
 SHOW(0xB4);STATE=11;
 }
 break;
 case 1:
 if(W(o,0x14)!=ID) func_08085A80(o,W(o,0x730+ID*4));
 W(o,0x14)=ID;func_080C8A2C(o,LIST2->count);
 { u32 a=o[0x6A1];
 if(a) {
 Text1(o);
 { u8 *q;
 func_08050BBC(q,(i32)o+0x3AB4,(i32)(q=o+0x348,D_080FF820),(i32)D_080FF828,0,0,0);
 func_08050BDC(q,0xB4); }
 STATE=10;
 } else if(o[0x6A3]) {
 RESET(func_080851B8(o),,a,STATE=a;ID=a;)
 W(o,0x14)=-1;
 } }
 break;
 case 2: {
 u32 a=SceneContext_InputGetNewKeys(o); a&=1;
 if(a) {
 u32 qty,k;
 { u8 *q=o+0x684; qty=W(q,20); func_080CA304(q); }
 { MenuList *m; { Entry86 *e=&entry; m=LIST; copyEntry(e,&D_080FF53C[*At86(m,ID)]);
 func_0809A6F8(B(o)+0x1AA8,qty*e->price); }
 func_080C7F74(o);
 STATE=7;
 k=*At86(m,ID); }
 if(k==0) { func_0800D21C(B(o)+0x5F0,qty); MSG(D_080FF830); }
 else switch(k) { case 3: case 4: case 5: {
 u32 part=0;
 if((u8)func_0800DC14(B(o)+0x1C34)) {
 if(qty>99) qty=99;
 GiveToolP(B(o)+0x1C34,&entry,qty);
 qty=0;part=1;
 } else { Byte86 t; t.v=func_0800DBF0(B(o)+0x1C34);
 if(eqid(func_0800DB10(&t),LHO)) { if(func_0800DC28(B(o)+0x1C34)!=99) {
 u32 n=99-func_0800DC28(B(o)+0x1C34); if(qty<n) n=qty;
 func_0800DC3C(B(o)+0x1C34,n);
 qty-=n;part=1;
 } } }
 if(qty) {
 u32 r=func_0800FEA8(B(o)+0x1C38,entry.id,qty);
 if(qty!=r) part=1;
 if(r) { func_0800B588(B(o)+0x380,entry.id,r); if(part) MSG(D_080FF870); else MSG(D_080FF8BC); goto shown2; }
 }
 MSGV(D_080FF900); shown2:;
 } }
 o[0x6A8]=1;SHOW(0xB4);
 } else if((u16)(SceneContext_InputGetNewKeys(o)&2)) {
 func_080CA304(o+0x684);STATE=a;W(o,0x14)=-1;
 } else { u8 *q=o+0x684; if(q[8]) func_080CA19C(q); }
 break; }
 case 3: {
 Entry86 *e=&entry; Entry86 *ex; u32 er; copyEntry(e,&D_080FF53C[ITEM]);
 er=(u8)func_0800DC14(B(o)+0x1C34); ex=e; e=0;
 if(er) {
 GiveTool(B(o)+0x1C34,73,1);
 MSG(D_080FF900);
 } else if(func_0800F970(B(o)+0x1C38+(((u32)(u16)(u32)ex)>>16),73)) {
 func_0800FEA8(B(o)+0x1C38,73,1);MSG(D_080FF900);
 } else if(func_0800B3F0(B(o)+0x380,73)==0) {
 MSG(D_080FF714);SHOW(0xB4);STATE=8;break;
 } else {func_0800B588(B(o)+0x380,73,1);MSG(D_080FF8BC);}
 func_0809A6F8(B(o)+0x1AA8,entry.price);
 func_080C7F74(o);
 o[0x6A8]=1;SHOW(0xB4);
 pop86(LIST);pop86(LIST);pop86(LIST);
 append86(7,LIST);append86(8,LIST);
 RESET(func_080851B8(o),u32 zr;,(zr=0),{u32 *stp=&STATE; ID=zr; W(o,0x14)=-1;*stp=7;})
 break; }
 case 4:
 if(W(o,0x350)==3) {
 i32 r;
 { Entry86 *e=&entry; copyEntry(e,&D_080FF53C[ITEM]);
 func_0809A6F8(B(o)+0x1AA8,e->price); }
 func_080C7F74(o);
 if(entry.id==1) {
 u32 z;
 r=AddA(o,MkAnim1(&z));
 if(r==-1) {STATE=7;break;}
 W(o,0x43D8)=z;
 {MenuHandle *hh=local.h;i32 id=0x889;ScreenFade_StartTowardFull(&hh->payload,id,1,1);}
 owncall(SceneContext_GetTaskQueue(o),local.h);
 STATE=12;W(o,0x43DC)=r;
 } else if(entry.id==2) {
 u32 z;
 r=AddB2(o,&z);
 if(r==-1) {STATE=7;break;}
 W(o,0x43D8)=1;
 {MenuHandle *hh=local.h;i32 id=0x889;ScreenFade_StartTowardFull(&hh->payload,id,1,1);}
 owncall(SceneContext_GetTaskQueue(o),local.h);
 STATE=12;W(o,0x43DC)=r;
 }
 }
 break;
 case 5: case 6:
 MSG(D_080FF910);SHOW(0xB4);o[0x6A8]=1;STATE=7;break;
 case 7:
 if(W(o,0x350)==3) {MSG(D_080FF944);SHOW(0xB4);STATE=8;}
 break;
 case 8:
 if(W(o,0x350)==3) {W(o,0x14)=-1;func_08050BE8(o+0x348);STATE=0;}
 break;
 case 9:
 if(W(o,0x350)==3) {
 RESET(func_080851B8(o),u32 zr;,(zr=0),ID=zr;)
 W(o,0x14)=-1;
 MSG(D_080FF944);SHOW(0xB4);STATE=8;
 }
 break;
 case 10:
 if(W(o,0x350)==3) {
 u8 *q=o+0x348;
 switch(func_08050B7C(q)) {
 case 1: {
 Row86 row; Row86 *rp; u8 *buf; u8 *src; u32 len; u32 z; u8 *s;
 { Row86 tmp=*(Row86*)(o+0x6AC+ID*8); rp=&row; *rp=tmp; }
 func_0809A610(B(o)+0x1AA8,rp->price);
 func_080C7F74(o);
 func_0800D4A0(B(o)+0x5F0,rp->index);
 buf=o+0x3AB4;src=D_080FF508;len=func_080D3330(src);if(len>127)len=127;func_080D314C(buf,src,len);{u8 zq[1]; {u8 *pe=buf+len;zq[0]=0;*pe=zq[0];}
 {u8 *s2=D_080FF960; u32 n,space,len2; u8 *end; len2=func_080D3330(buf); end=buf+len2;space=127-len2; if(space){n=func_080D3330(s2);if(n>space)n=space;func_080D314C(end,s2,n);end[n]=zq[0];}}}
 s=func_08009AFC(B(o)+20);
 cat127_2(o+0x3AB4,HCOPY(s),s);
 cat127(o+0x3AB4,D_080FF974);
 func_080CA3B0(o,o+0x3AB4);SHOW(0xB5);STATE=9;o[0x6A8]=1;
 break; }
 case 2: func_08050BE8(q);STATE=1;W(o,0x14)=-1;break;
 }
 }
 break;
 case 11:
 if(W(o,0x350)==3 && !BUSY(local.h)) {
 done=1;{i32 id=0x889;ScreenFade_StartTowardFull(&local.h->payload,id,1,1);}
 owncall(SceneContext_GetTaskQueue(o),local.h);
 }
 break;
 case 12:
 if(!BUSY(local.h)) { i32 r=W(o,0x43DC); ((void (*)(void *,i32))W(local.h->vt,12))(local.h,3);return r; }
 break;
 }
 tick:func_080C90D0(o);
 }
 }
}
