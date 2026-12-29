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
void func_0804E5C8(u32 size, void *dest, u32 color);
#undef EC
i32 func_0800F170();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#ifndef M2C_DEFINES
#define M2C_DEFINES
typedef i32 M2C_UNK;
typedef i8 M2C_UNK8;
typedef i16 M2C_UNK16;
typedef i32 M2C_UNK32;
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))
#define M2C_BITWISE(type, expr) ((type)(expr))
#define M2C_ERROR(desc) (0)
#define M2C_CARRY 0
#define M2C_OVERFLOW(a) (0)
#endif

u32 SceneContext_InputGetNewKeys(void *);                    /* extern */
M2C_UNK SceneContext_InputUpdateKeys(void *);                    /* extern */
M2C_UNK func_08083C6C(void *, i32);    /* extern */
u32 func_080D3330(void *);                        /* extern */
M2C_UNK func_0804E98C(u32, void *, i32); /* extern */
M2C_UNK func_0800DF30(void *, i32);                  /* extern */
M2C_UNK func_080D314C(void *, const void *, u32);             /* extern */
i32 *func_080005D4(i32);                             /* extern */
M2C_UNK SceneContext_SetDisplayFlagAndWait();                             /* extern */
M2C_UNK SceneContext_UpdateFrame(void *);                       /* extern */
void *SceneContext_GetTransferQueue(void *);                         /* extern */
void *SceneContext_GetDisplayRegs(void *);                         /* extern */
void *SceneContext_GetTaskQueue(void *);                         /* extern */
M2C_UNK DmaTransfer_BuildCopyDescriptor(void *, void *, i32, i32);  /* extern */
M2C_UNK ScreenFade_StateConstruct(i32 *, void *);                /* extern */
M2C_UNK ScreenFade_StartTowardZero(i32 *, i32, i32, i32);         /* extern */
M2C_UNK ScreenFade_StartTowardFull(i32 *, i32, i32, i32);         /* extern */
u32 func_08009B00(void *);                           /* extern */
M2C_UNK func_08009B70(void *, u32);                  /* extern */
M2C_UNK func_08009BB4(void *, u32);                  /* extern */
i32 func_0800B8F0(i32, i32);                         /* extern */
i32 func_0800B954(i32, i32);                         /* extern */
M2C_UNK func_0800BA88(i32, i32, u32);                /* extern */
i32 func_0800BF4C(void *);                           /* extern */
i32 func_0800BF54(void *);                           /* extern */
i32 func_0800BF5C(void *);                           /* extern */
i32 func_0800C040(void *);                           /* extern */
u32 func_0800DF34(void *);                                 /* extern */
i32 func_0800F1E4(void *);                           /* extern */
i8 func_0800F238(void *);                            /* extern */
M2C_UNK func_0800F3C8(void *, u8);                   /* extern */
i32 func_0800F75C(void *);                           /* extern */
i32 func_0800F7E4(void *, i32);                      /* extern */
u32 func_0800FDA4(void *, i32, u32);                 /* extern */
M2C_UNK func_0804E780(i32, void *, i32, i32, u32, i32, i32);        /* extern */
u32 func_08050B7C(void *);                            /* extern */
M2C_UNK func_08050B98(void *, i32, i32, i32, i32, i32, i32, i32);        /* extern */
M2C_UNK func_08050BDC(void *, i32);                  /* extern */
M2C_UNK func_08050BE8(void *);                       /* extern */
M2C_UNK func_080758E4(i32, i16);                     /* extern */
M2C_UNK func_08075A14(i32, i16);                     /* extern */
M2C_UNK func_08075A30(i32);                          /* extern */
M2C_UNK func_08075A80(i32, i16);                     /* extern */
i32 func_080837DC(void *);                           /* extern */
i32 func_08083BC8(void *, i32);                      /* extern */
u8 func_0809A6F8(void *, u32);                  /* extern */
u32 func_0809E5A0(void *);                           /* extern */
M2C_UNK func_0809E5E0(void *, i32);                  /* extern */
M2C_UNK func_080C7F74(void *);                       /* extern */
M2C_UNK func_080C7FC4(void *);                       /* extern */
M2C_UNK func_080C8A2C(void *, u32);                  /* extern */
M2C_UNK func_080C90D0(void *);                       /* extern */
M2C_UNK func_080CA0A4(void *, u32, i32, i32);        /* extern */
M2C_UNK func_080CA19C(void *);                       /* extern */
M2C_UNK func_080CA304(void *);                       /* extern */
M2C_UNK func_080CA3B0(void *, i32);                  /* extern */
M2C_UNK func_080CA3FC(void *, void *);               /* extern */
void *func_080CFA7C(i32);                            /* extern */
M2C_UNK func_080CFAE4(void *);                             /* extern */
void *func_080D3378(i32);                            /* extern */

typedef struct { u32 count; u32 values[3]; } MenuList;
typedef struct { u8 *name; u32 price; u32 need; i32 arg; i32 w4; } Entry84;
typedef struct { u32 a,b; void *vt; u32 payload; } MenuHandle;
typedef struct { i16 a; i32 b, c, d; } UploadRec;
typedef struct { UploadRec *begin; UploadRec *end; i32 pad; UploadRec *cap; } Vec;
typedef struct {u16 x,y;} Size;
typedef struct { u8 v; } __attribute__((packed)) Byte84;
#define W(p,n) (*(u32 *)((u8 *)(p)+(n)))
#define B(p) ((u8 *)W(p,8))
#define STATE W(o,0x708)
#define ID W(o,0x10)
#define LIST ((MenuList *)(o+0x2A4))
#define LIST2 ((MenuList *)(o+0x710))
#define ITEM W(o,0x2A8+4*ID)
#define ITEM2 W(o,0x714+4*ID)
#define MSG(a) func_080CA3B0(o,(i32)(a))
#define SHOW(a) func_08050BDC(o+0x348,a)
extern Entry84 D_080FF084[];
extern u8 D_080E4FC0[],D_080FF238[],D_080FF250[],D_080FF27C[],D_080FF288[],D_080FF2B0[],D_080FF2C0[],D_080FF30C[],D_080FF328[],D_080FF35C[],D_080FF378[],D_080FF390[],D_080FF3AC[],D_080FF3E0[],D_080FF430[],D_080FF480[],D_080FF490[],D_080FF498[],D_080FF4A4[],D_080FF4B0[],D_080FF4BC[],D_080FF378[],D_080FF4E8[];
extern u8 *D_08118A10,*D_081189FC;
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) { void *p = func_080CFA7C(bytes); if (p == 0) { p = func_080D3378(bytes); } return p; }
static inline UploadRec *AllocElems(u32 n) { return n != 0 ? (UploadRec *)Allocate(n * 16) : 0; }
static inline UploadRec *UCopy(UploadRec *first, UploadRec *last, UploadRec *result) { for (; first != last; first++, result++) { if (result != 0) { *result = *first; } } return result; }
static inline UploadRec *UFillN(u32 n, UploadRec *first, const UploadRec *x) { for (; n != 0; n--, first++) { if (first != 0) { *first = *x; } } return first; }
static inline void Destroy(UploadRec *first, UploadRec *last) { for (; first != last; first++) { } }
static inline void Deallocate(UploadRec *p) { if (p != 0) { func_080CFAE4(p); } }
static inline void FillInsert(Vec *v, UploadRec *pos, u32 n, const UploadRec *x) { u32 old_size = v->end - v->begin; u32 len = old_size + *Max(&old_size, &n); UploadRec *new_start = AllocElems(len); UploadRec *new_finish; new_finish = new_start; new_finish = UCopy(v->begin, pos, new_finish); if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; } else { new_finish = UFillN(n, new_finish, x); } { UploadRec *l = v->end; Destroy(v->begin, l); } Deallocate(v->begin); { UploadRec *ec = (UploadRec*)(len*16 + (u32)new_start); v->begin = new_start; v->end = new_finish; v->cap = ec; } }
static inline void PushBack(Vec *v, const UploadRec *x) { if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; } else { FillInsert(v, v->end, 1, x); } }
static inline Size *mkSize(Size *p,u16 x,u16 y){p->x=x;p->y=y;return p;}
static inline void copyEntry(Entry84 *dst, Entry84 *src) { *dst=*src; }
static inline Entry84 *copyRet(Entry84 *dst, Entry84 *src) { *dst=*src; return dst; }
static inline void append3(u32 value,MenuList *m) {
 u32 *p;
 if(m->count<=2) { p=m->values+m->count; if(p) *p=value; m->count++; }
}
static inline u32 *At84(MenuList *m,u32 i){u32 *p=m->values+i; return p;}
void func_080D344C(void *,void *,u32);
static inline void erase84(MenuList *m,u32 *first,u32 *last){ u32 *end=m->values+m->count; if(last!=end){ if(end!=last) func_080D344C(first,last,(u8*)end-(u8*)last);} m->count=*(volatile u32*)&m->count-(last-first); }
#define CLEAR84() { MenuList *m2=LIST2; u32 *b2=(u32*)(o+0x714); u32 *e2=m2->values+m2->count; erase84(m2,b2,e2); }
typedef struct { MenuHandle *h; Entry84 e; } Local84;
static inline void cat99z(u8 *dst,u8 *src,u32 z) {
u32 n,space,len; u8 *end;
len=func_080D3330(dst); end=dst+len;space=99-len;
if(space){n=func_080D3330(src);if(n>space)n=space;func_080D314C(end,src,n);end[n]=z;}
}
static inline void cat99(u8 *dst,u8 *src) {
u32 n,space,len; u8 *end;
len=func_080D3330(dst); end=dst+len;space=99-len;
if(space){n=func_080D3330(src);if(n>space)n=space;func_080D314C(end,src,n);end[n]=0;}
}
#define CAT99A(dst,A) {u32 n,space,len; u8 *end; len=func_080D3330(dst); end=dst+len;space=99-len; if(space){n=func_080D3330(A);if(n>space)n=space;func_080D314C(end,A,n);end[n]=0;}}
static inline u16 setH(u16 *t,u16 v){*t=v;return v;}
static inline void set63(u8 *regs){struct{u16 v; struct{u8 q[3];} e[0];} t; u16 *tp=&t.v; u16 v=63; *tp=v; *(u16 *)(regs+0x50)=v;}
#define owncall(OB,OW) do{void *ob_=(OB);void **vt;vt=*(void***)((u8*)ob_+8);((void(*)(void*,void*))vt[4])(ob_,OW);}while(0)
#define BUSY(h) ((i32)(-(h)->a|(h)->a)<0)
#define RESET(X,ZD,Z,AFTER) { ZD func_08075A30(W(o,0x1C)); x=X; *(i16*)(o+12)=Z; ((union{u32 v;}*)(o+0x648))->v=40; func_08075A14(W(o,0x1C),*(i16*)(o+12)); func_08075A80(W(o,0x1C),(i16)((x+8)<<3)); AFTER }
static inline void ClearRow(u8 *o,u32 i,u32 off){ Size s; u8 *b=(u8*)(i*0x484+(u32)o); b+=off; func_0804E5C8(*(u32*)mkSize(&s,18,2),b+4,0); }
static inline void PrintRow(u8 *o,u32 i,Entry84 *en,u32 off){ Size s; u8 *b=(u8*)(i*0x484+(u32)o); u8 *name; b+=off; name=en->name; func_0804E780(*(u32*)mkSize(&s,18,2),b+4,0,0,(u32)name,0,1); }
static inline UploadRec *MakeUpload(UploadRec *e, i32 src, i32 dst, i32 size) { DmaTransfer_BuildCopyDescriptor(e, (void*)src, dst, size); return e; }
static inline void InitRow(u8 *o,u32 i,u32 off) {
 Entry84 entry; UploadRec rec; Vec *v; UploadRec *x;
 copyEntry(&entry,&D_080FF084[i]);
 ClearRow(o,i,off);
 PrintRow(o,i,&entry,off);
 { i32 tile=i*36+0xD0; Vec *t=SceneContext_GetTransferQueue(o); u8 *src; { u8 *b=(u8*)(i*0x484+(u32)o); b+=off; src=b+4; } v=t;
 x=MakeUpload(&rec,(i32)src,MEM_VRAM+(tile<<5),0x480); PushBack(v,x); }
}
#define BAL(b,f) do{do{do{do{b=B(o);}while(0);}while(0);}while(0);}while(0); { balance=W(b,0x1AA8); f=0; if(balance<e->price) f=1; }
#define TAIL99 cat99(buf,D_08118A10); cat99(buf,num); cat99(buf,D_081189FC); func_080CA3FC(o,o+0x6A4);
void func_08083DA0(u8 *o) {
 i32 x;
 SceneContext_SetDisplayFlagAndWait(o);
 func_080C7FC4(o);
 {
 u32 i; u32 off=0x720;
 for(i=0;i<=19;i++) InitRow(o,i,off);
 }
 { x=func_080837DC(o);
 func_080758E4(W(o,0x1C),*(i16*)(o+12));
 func_08075A80(W(o,0x1C),(i16)((x+8)<<3)); }
 func_08083C6C(o,ITEM);
 { u8 *d=SceneContext_GetDisplayRegs(o); set63(d);}
 {
 Local84 local; MenuHandle *h; u32 done; u32 balance;
 h=(MenuHandle*)func_080005D4(16);
 { u8 *d=SceneContext_GetDisplayRegs(o);
 h->a=0;h->b=0;h->vt=D_080E4FC0;
 ScreenFade_StateConstruct((i32*)&h->payload,d);}
 local.h=h;
 ScreenFade_StartTowardZero((i32*)&h->payload,0x889,1,1);
 owncall(SceneContext_GetTaskQueue(o),local.h);
 done=0;
 if(func_08009B00(B(o)+0x14)==0x3E7) o[0x61F0]=1;
 for(;;){

#define entry local.e
 SceneContext_UpdateFrame(o);SceneContext_InputUpdateKeys(o);
 { MenuHandle *hh=local.h; if(BUSY(hh)) goto tick;
 if(done) { ((void (*)(void *,i32))W(hh->vt,12))(hh,3);return; } }
 switch(STATE) {
 case 0: { MenuList *m;
 if(W(o,0x14)!=ID) func_08083C6C(o,ITEM);
 W(o,0x14)=ID;m=LIST;func_080C8A2C(o,m->count);
 if(o[0x6A1]) {
 u32 k; u8 num[16]; u8 *b; u8 *buf; i32 amount;
 Entry84 *e; { Entry84 *d=&entry; *d=*(D_080FF084+(k=*At84(m,ID))); e=d; }
 switch(k) {
 case 0: {
 u32 f,f0; BAL(b,f) f0=f;
 if(f) {MSG(D_080FF238);SHOW(0xAC);STATE=3;}
 else if(func_08009B00(b+0x14)>0x3E6) {MSG(D_080FF250);STATE=3;}
 else { f=0;
 amount=0x3E7-func_08009B00(B(o)+0x14); func_080CA0A4(o+0x684,e->price,amount,5); STATE=2;
 func_0804E98C(func_08009B00(B(o)+0x14),num,7);
 {u8 *p=o+0x6A4; *p=f0; buf=p;}
 cat99z(buf,D_080FF27C,f0);
 goto after;
 }
 break; }
 case 1: {
 u32 f; BAL(b,f)
 if(f) {MSG(D_080FF238);SHOW(0xAC);STATE=3;}
 else {
 i32 a,c; u32 bb;
 c=0;
 a=func_0800F75C(b+0x1C38);
 bb=(u8)func_0800F170(B(o)+0x1C2C)!=0;
 if(func_0800C040(B(o)+0x1F4)) c=func_0800B8F0(func_0800C040(B(o)+0x1F4),0x5A);
 amount=a+bb+c;
 if(amount==0) {MSG(D_080FF288);SHOW(0xAC);STATE=3;}
 else {
 i32 s7,i8,have; Byte84 t; u32 z;
 func_080CA0A4(o+0x684,e->price,amount,5); STATE=2;
 s7=i8=0;
 have=func_0800F7E4(B(o)+0x1C38,0x5A);
 if(!(u8)func_0800F170(B(o)+0x1C2C) && func_0800F1E4(B(o)+0x1C2C)==1) {
 t.v=func_0800F238(B(o)+0x1C2C);
 if(func_0800DF34(&t)==0x5A) i8=1;
 }
 if(func_0800C040(B(o)+0x1F4)) s7=func_0800B954(func_0800C040(B(o)+0x1F4),0x5A);
 func_0804E98C(have+i8+s7,num,7);
 {u8 *p=o+0x6A4; z=0; *p=z; buf=p;}
 cat99z(buf,D_080FF2B0,z);
 after: TAIL99
 }
 }
 break; }
 case 2: case 3: case 4: case 5: case 6: case 7:
 if(func_0809E5A0(B(o)+0x1F64)) {MSG(D_080FF2C0);SHOW(0xAC);STATE=3;}
 else {
 u32 f; BAL(b,f)
 if(f) {MSG(D_080FF238);SHOW(0xAC);STATE=3;}
 else if(func_08009B00(b+0x14)<e->need) {MSG(D_080FF30C);SHOW(0xAC);STATE=3;}
 else {MSG(D_080FF328);SHOW(0xAC);STATE=6;}
 }
 break;
 case 8: {
 i32 r=func_0809E5A0(B(o)+0x1F64);
 if(r) {MSG(D_080FF2C0);SHOW(0xAC);STATE=3;}
 else {
 RESET(func_08083BC8(o,8),,r,)
 CLEAR84()
 append3(11,LIST2);append3(12,LIST2);append3(13,LIST2);
 ID=0;W(o,0x14)=-1;STATE=1;
 }
 break; }
 case 9: {
 i32 r=func_0809E5A0(B(o)+0x1F64);
 if(r) {MSG(D_080FF2C0);SHOW(0xAC);STATE=3;}
 else {
 RESET(func_08083BC8(o,9),,r,)
 CLEAR84()
 append3(14,LIST2);append3(15,LIST2);append3(16,LIST2);
 ID=0;W(o,0x14)=-1;STATE=1;
 }
 break; }
 case 10: {
 i32 r=func_0809E5A0(B(o)+0x1F64);
 if(r) {MSG(D_080FF2C0);SHOW(0xAC);STATE=3;}
 else {
 RESET(func_08083BC8(o,10),,r,)
 CLEAR84()
 append3(17,LIST2);append3(18,LIST2);append3(19,LIST2);
 ID=0;W(o,0x14)=-1;STATE=1;
 }
 break; }
 }
 } else if((u16)(SceneContext_InputGetNewKeys(o)&2)) {
 if(o[0x70C]) MSG(D_080FF35C); else MSG(D_080FF378);
 SHOW(0xAC);STATE=11;
 }
 break; }
 case 1: {
 u8 c; MenuList *m;
 if(W(o,0x14)!=ID) func_08083C6C(o,ITEM2);
 W(o,0x14)=ID;m=LIST2;func_080C8A2C(o,m->count);
 do{c=o[0x6A1];}while(0);
 if(c) {
 u32 flag=0;
 switch(*At84(m,ID)) {
 case 11: if(func_0800BF4C(B(o)+0x1F4)==0) flag=1; break;
 case 12: if(func_0800BF4C(B(o)+0x1F4)==1) flag=1; break;
 case 13: if(func_0800BF4C(B(o)+0x1F4)==2) flag=1; break;
 case 14: if(func_0800BF5C(B(o)+0x1F4)==0) flag=1; break;
 case 15: if(func_0800BF5C(B(o)+0x1F4)==1) flag=1; break;
 case 16: if(func_0800BF5C(B(o)+0x1F4)==2) flag=1; break;
 case 17: if(func_0800BF54(B(o)+0x1F4)==0) flag=1; break;
 case 18: if(func_0800BF54(B(o)+0x1F4)==1) flag=1; break;
 case 19: if(func_0800BF54(B(o)+0x1F4)==2) flag=1; break;
 }
 if(flag) {MSG(D_080FF390);SHOW(0xAC);STATE=4;}
 else {
 u8 *b; u32 f;
 Entry84 *e=&entry; copyEntry(e,&D_080FF084[ITEM2]);
 do{do{do{do{do{do{do{do{do{do{do{do{b=B(o);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0); { balance=W(b,0x1AA8); f=0; if(balance<e->price) f=1; }
 if(f) {MSG(D_080FF238);SHOW(0xAC);STATE=4;}
 else if(func_08009B00(b+0x14)<e->need) {MSG(D_080FF30C);SHOW(0xAC);STATE=4;}
 else {MSG(D_080FF328);SHOW(0xAC);STATE=8;}
 }
 } else if((u16)(SceneContext_InputGetNewKeys(o)&2)) {
 RESET(func_080837DC(o),,c,STATE=c;)
 ID=c;W(o,0x14)=-1;
 }
 break; }
 case 2: {
 u32 a=SceneContext_InputGetNewKeys(o)&1;
 if(a) {
 u32 qty,ok,n; u8 *w=o+0x684; Entry84 *e; MenuList *m;
 qty=W(w,0x14); ok=1;
 func_080CA304(w);
 e=&entry; m=LIST; copyEntry(e,&D_080FF084[*At84(m,ID)]);
 func_0809A6F8(B(o)+0x1AA8,e->price*qty);
 func_080C7F74(o);
 switch(*At84(m,ID)) {
 case 0: func_08009B70(B(o)+0x14,qty); MSG(D_080FF3AC); break;
 case 1:
 if((u8)func_0800F170(B(o)+0x1C2C)) {
 u8 *p=B(o)+0x1C2C; Byte84 art;
 func_0800DF30(&art,0x5A);
 func_0800F3C8(p,art.v);
 qty--; ok=0;
 }
 if(qty) {
 n=func_0800FDA4(B(o)+0x1C38,0x5A,qty);
 if(qty>n) ok=0;
 if(n) {
 func_0800BA88(func_0800C040(B(o)+0x1F4),0x5A,n);
 if(ok) MSG(D_080FF3E0); else MSG(D_080FF430);
 break;
 }
 }
 MSG(D_080FF480);
 break;
 }
 o[0x70C]=1;SHOW(0xAC);STATE=10;
 if(func_08009B00(B(o)+0x14)==0x3E7 && !o[0x61F0]) { o[0x61F0]=1; STATE=5; }
 } else if((u16)(SceneContext_InputGetNewKeys(o)&2)) {
 func_080CA304(o+0x684);STATE=a;func_08083C6C(o,ITEM);
 } else {
 u8 *w=o+0x684;
 if(w[8]) func_080CA19C(w);
 }
 break; }
 case 4:
 if(W(o,0x350)==3) {func_08050BE8(o+0x348);STATE=1;W(o,0x14)=-1;}break;
 case 3:
 if(W(o,0x350)==3) {func_08050BE8(o+0x348);STATE=0;W(o,0x14)=-1;}break;
 case 5:
 if(W(o,0x350)==3) {
 u32 z;
 func_08050BE8(o+0x348);STATE=z=0;
 RESET(func_080837DC(o),,z,)
 ID=z;W(o,0x14)=-1;
 }break;
 case 6:
 if(W(o,0x350)==3) {
 u8 *p2=o+0x348;
 func_08050BE8(p2);
 if(ITEM==7) func_08050B98(p2,(i32)D_080FF490,(i32)D_080FF498,0,0,0,0,0);
 else func_08050B98(p2,(i32)D_080FF4A4,(i32)D_080FF4B0,0,0,0,0,0);
 STATE=7;
 }break;
 case 7: {
 u8 *q;u32 r;
 if(W(o,0x350)!=3) break;
 q=o+0x348;r=func_08050B7C(q);
 switch(r) {
 case 1: {
 Entry84 *e=&entry; copyEntry(e,&D_080FF084[ITEM]);
 func_0809E5E0(B(o)+0x1F64,e->arg);
 func_0809A6F8(B(o)+0x1AA8,e->price);
 func_080C7F74(o);
 func_08009BB4(B(o)+0x14,e->need);
 if(o[0x61F0]) {
{ u32 z; u8 c; func_08075A30(W(o,0x1C)); x=func_080837DC(o); c=(u16)x>>16; z=0; *(i16*)(o+12)=z; ((union{u32 v;}*)(o+0x648))->v=40; func_08075A14(W(o,0x1C),*(i16*)(o+12)); func_08075A80(W(o,0x1C),(i16)((x+8)<<3)); ID=z;W(o,0x14)=-1;o[0x61F0]=c; }
 }
 MSG(D_080FF4BC);func_08050BDC(q,0xAD);STATE=10;o[0x70C]=r;
 break; }
 case 2: MSG(D_080FF378);func_08050BDC(q,0xAC);STATE=10;break;
 }
 break; }
 case 8:
 if(W(o,0x350)==3) {
 u8 *p2=o+0x348;
 func_08050BE8(p2);
 func_08050B98(p2,(i32)D_080FF4A4,(i32)D_080FF4B0,0,0,0,0,0);
 STATE=9;
 }break;
 case 9: {
 u8 *q;u32 r;
 if(W(o,0x350)!=3) break;
 q=o+0x348;r=func_08050B7C(q);
 switch(r) {
 case 1: {
 Entry84 *e=&entry; copyEntry(e,&D_080FF084[ITEM2]);
 func_0809E5E0(B(o)+0x1F64,e->arg);
 func_0809A6F8(B(o)+0x1AA8,e->price);
 func_080C7F74(o);
 func_08009BB4(B(o)+0x14,e->need);
 if(o[0x61F0]) o[0x61F0]=0;
 MSG(D_080FF4BC);func_08050BDC(q,0xAD);STATE=5;o[0x70C]=r;
 break; }
 case 2: MSG(D_080FF378);func_08050BDC(q,0xAC);STATE=5;break;
 }
 break; }
 case 10: {
 u32 v=W(o,0x350);
 if(v==3) {MSG(D_080FF4E8);SHOW(0xAC);STATE=v;}
 break; }
 case 11:
 if(W(o,0x350)==3) {
 u32 busy=(u32)(-local.h->a|local.h->a)>>31;
 if(!busy) {
 STATE=busy;done=1;
 { u32 id=0x889; ScreenFade_StartTowardFull((i32*)&local.h->payload,id,1,1); }
 owncall(SceneContext_GetTaskQueue(o),local.h);
 }
 }break;
 }
 tick:func_080C90D0(o);
 }
 }
}
