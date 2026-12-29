/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

#define HZ(x) (((u32)(u16)(u32)(x))>>16)

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
typedef struct { u32 w[4]; } DmaCmd;
typedef struct { DmaCmd *begin,*end,*unused,*cap; } CmdVec;
typedef struct { u32 count; u32 entries[128]; } RenderGroup;
typedef struct { u8 count; u8 pad[3]; RenderGroup groups[4]; u32 sprites[128][2]; } RenderQueue;
typedef struct { CmdVec *dma; void *field4; u8 *sprites; void *fieldC; } Frame;
typedef struct { void *dma; void *field4; RenderQueue *renderQueue; i16 x,y; } RenderArgs;
typedef struct { u32 w[8]; } DrawData;
extern u8 D_05000200[];

void func_0803AA6C(void *,void *);
void func_080AAE48(void *,void *,void *);
void func_080A4244(void *,void *,void *);
void func_080A437C(void *,void *,i32);
void func_08094510(void *,void *);
void *DmaTransfer_BuildCopyDescriptor(void *,void *,void *,i32);
void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void *);
static inline void fillflags(u8 *p,i32 n,i32 *value){do{*p=*value;n--;p++;}while(n>0);}
static inline void copycmd(DmaCmd *d,DmaCmd *s) { if(d) *d=*s; }
static inline void insertcmd(CmdVec *v,u32 n,DmaCmd *cmd) {
 DmaCmd *oldend,*src,*dst,*mem,*finish,*p; u32 len,cap,bytes,k; u32 *maxp;
 oldend=v->end;
 if(oldend!=v->cap) { copycmd(oldend,cmd); v->end++; }
 else {
 len=oldend-v->begin;
 maxp=&len; if(len<n) maxp=&n;
 cap=len+*maxp;
 if(cap) {bytes=cap*sizeof(DmaCmd);mem=func_080CFA7C(bytes);if(!mem)mem=func_080D3378(bytes);}
 else {mem=0;bytes=0;}
 src=v->begin;dst=mem;
 while(src!=oldend) {copycmd(dst,src);src++;dst++;}
 finish=dst;
 if(n==1) {copycmd(finish,cmd);finish++;}
 else {k=n;p=finish;while(k){copycmd(p,cmd);k--;p++;}finish=p;}
 src=v->begin;p=src;while(p!=v->end)p++;
 if(src)func_080CFAE4(src);
 v->begin=mem;v->end=finish;v->cap=(DmaCmd *)((u8 *)mem+bytes);
 }
}
static inline i16 virtualcoord(void *obj,u32 off) {
 return ((i16 (*)(void *))F(F(obj,void *,0),void *,off))(obj);
}
static inline void drawentry(void *obj,RenderArgs *args) {
 ((void (*)(void *,RenderArgs *))F(F(obj,void *,0x14),void *,0x1c))(obj,args);
}
typedef struct ContextPair326 {i32 v[2];} ContextPair326;
static inline void context326(ContextPair326 *out,u8 *b){i32 a,c;a=*(i32*)b;c=*(i32*)(b+8);out->v[0]=a;out->v[1]=c;}
typedef struct RenderResult326 { u32 v[8]; } RenderResult326;
typedef i32 (*DrawFn326)(i32,i32,i32,i32,i32,void*,i32,i32,void*);
static __inline__ RenderResult326 *const AsRR326(RenderResult326 *p){return p;}
static __inline__ RenderResult326 *frame326(RenderResult326 *out,u8 *a,i32 off,i32 ord) {
 void *q;u32 *vt;u32 idx;u8 *anim;
 {u32 z_=HZ(ord);if(z_)out=0;}
 anim=a+off;q=*(void**)anim;vt=*(u32**)q;idx=*(u16*)(anim+12);idx*=4;
 *AsRR326(out)=((RenderResult326(*)(void*,u16))vt[4])(q,*(u16*)(*(u8**)(a+off+4)+idx));
 return out;
}
static __inline__ void update326(u8 *p,ContextPair326 *c,RenderResult326 *r) {
 if(p[60]) {
 func_080A4244(p,(void*)c->v[0],(u8*)r+8);
 if(p[61]) func_080A437C(p,(u8*)r+16,1);
 else if(!p[62]) {func_080A437C(p,(u8*)r+16,1);p[62]=1;}
 p[60]=0;
 }
}
static __inline__ u8 *p4(u8 *p){return p+4;}
static __inline__ u8 *p8(u8 *p){return p4(p)+4;}
static __inline__ u8 *p26(u8 *p){return p+16;}
static __inline__ i32 draw326(DrawFn326 fn,u8 *p,i32 ctx,i32 x,i32 y,i32 col,i32 z,RenderResult326 *r) {
i32 resource;u32 active;
resource=*(i32*)p;active=*(u32*)p8(p);
if((i32)(-active|active)<0) {i32 size=*(u16*)(p+12);return fn(ctx,x,y,col,z,r,resource,size,p26(p));}
return 0;
}
static __inline__ void drawanim(DrawFn326 fn,u8 *p,ContextPair326 *pair,i32 x,i32 y,i32 alpha,i32 order) {
 RenderResult326 bundle; RenderResult326 *bp;
 bp=frame326(&bundle,p,0x28,order);
 if(draw326(fn,p,pair->v[1],x,y,alpha,order,bp)) {
 i32 active=p[60]; u8 *dirty=p+60;
 if(active) {
 {u32 z_=HZ(dirty);if(z_){u8 *t_=D_05000200;i32 v_=*(i16*)(t_+2);*t_=v_;} }
 func_080A4244(p,(void*)pair->v[0],(u8*)bp+8);
 if(p[61]) func_080A437C(p,(u8*)bp+16,1);
 else if(!p[62]) {func_080A437C(p,(u8*)bp+16,1);p[62]=1;}
 *dirty=0;
 }
 }
}
static __inline__ void drawanimL(DrawFn326 fn,u8 *p0,ContextPair326 *pair,i32 x,i32 y,i32 alpha,i32 order) {
 RenderResult326 bundle; RenderResult326 *bp; u8 *p; do{p=p0+HZ(p0);}while(0);
 bp=frame326(&bundle,p0,0x28,order);
 if(draw326(fn,p0,pair->v[1],x,y,alpha,order,bp)) {
 i32 active=p[60]; u8 *dirty=p+60;
 if(active) {
 {u32 z_=HZ(dirty);if(z_){u8 *t_=D_05000200;i32 v_=*(i16*)(t_+2); v_^=*(i16*)(t_+4);*t_=v_;} }
 func_080A4244(p,(void*)pair->v[0],(u8*)bp+8);
 if(p[61]) func_080A437C(p,(u8*)bp+16,1);
 else if(!p[62]) {func_080A437C(p,(u8*)bp+16,1);p[62]=1;}
 *dirty=0;
 }
 }
}
static inline i32 vcoord(void *obj,u32 off) {
 return ((i32 (*)(void *))F(F(obj,void *,0),void *,off))(obj);
}
static inline void drawselected(u8 *root,u8 *sel,RenderArgs *args) {
 ContextPair326 pair; ContextPair326 *pp1, *pp2; i32 x,y; u8 *anim; DrawFn326 fn;
 fn=(DrawFn326)(MEM_IWRAM + 0x4DC);do{do{do{context326(&pair,(u8*)args);}while(0);}while(0);}while(0);
 x=vcoord(root,0x18);y=vcoord(root,0x1c);
 anim=F(sel,u8 *,0);
 if((i32)(-(u32)anim|(u32)anim)<0) {
 if(sel[8]) {
 if(sel[10]>2) { pp1=&pair; drawanimL(fn,anim,pp1,F(sel,i16,4)-x,F(sel,i16,6)-y,0xaa,0x8000-F(sel,i16,6)); }
 } else { pp2=&pair; drawanim(fn,anim,pp2,F(sel,i16,4)-x,F(sel,i16,6)-y,0xaa,0x8000-F(sel,i16,6)); }
 }
 pp1=0; pp2=0;
}typedef struct { u8 pad[8]; u8 slot; i8 index; u8 flag; u8 pad2; } PalEntry;
typedef struct { u8 data[0x60]; u8 alt[0x20]; u8 f80,f81,f82,f83; } Pal;
typedef struct { u8 used[32]; Pal pals[22]; PalEntry entries[13]; u8 count; u8 prev; } PalSet;
static inline void Release(Pal*p){*((u8*)p+HZ(p)+128)=255;}
static inline void palbegin(PalSet *ps,u8 *o) { u32 i; ps->prev=ps->count; for(i=0;i<ps->prev;i++){ Pal *pals=(Pal*)(o+0x1bc); if(!((u8)ps->entries[i].index>>7)) { u32 off_ = ps->entries[i].index * sizeof(Pal); Release((Pal *)((u8 *)pals + off_)); } } ps->count=0; }
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) { void *p = func_080CFA7C(bytes); if (p == 0) { p = func_080D3378(bytes); } return p; }
static inline DmaCmd *AllocElems(u32 n) { return n != 0 ? (DmaCmd *)Allocate(n * 16) : 0; }
static inline DmaCmd *UCopy(DmaCmd *first, DmaCmd *last, DmaCmd *result) { for (; first != last; first++, result++) { if (result != 0) { *result = *first; } } return result; }
static inline DmaCmd *UFillN(u32 n, DmaCmd *first, const DmaCmd *x) { for (; n != 0; n--, first++) { if (first != 0) { *first = *x; } } return first; }
static inline void Destroy(DmaCmd *first, DmaCmd *last) { for (; first != last; first++) { } }
static inline void Deallocate(DmaCmd *p) { if (p != 0) { func_080CFAE4(p); } }
static inline void FillInsert(CmdVec *v, DmaCmd *pos, u32 n, const DmaCmd *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    DmaCmd *new_start = AllocElems(len);
    DmaCmd *new_finish;
    new_finish = new_start;
    new_finish = UCopy(v->begin, pos, new_finish);
    if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; }
    else { new_finish = UFillN(n, new_finish, x); }
    { DmaCmd *l = v->end; Destroy(v->begin, l); }
    Deallocate(v->begin);
    { DmaCmd *ec = (DmaCmd *)(len * sizeof(DmaCmd) + (u32)new_start); v->begin = new_start; v->end = new_finish; v->cap = ec; }
}
static inline void PushBack(CmdVec *v, const DmaCmd *x) {
    if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; }
    else { FillInsert(v, v->end, 1, x); }
}
static inline void palend(PalSet *ps) { u32 i,d1,d2; for(i=ps->count;i<ps->prev;++i){PalEntry*e=&ps->entries[i]; d1=i^(u32)e;d2=d1^i;d1=d2^(u32)e;d2=d1^i;d1=d2^(u32)e; if(!((u8)e->index>>7))e->index=(u8)e->index|0xff;} }
static inline void argsinit(RenderArgs*a,void*d,void*f,RenderQueue*q,i32 x,i32 y){a->dma=d;a->field4=f;a->renderQueue=q;a->x=x;a->y=y;}
static inline void **endptr(u8 *o) { u8 *s = o + 8; return (void **)(s + 400); }
static inline RenderGroup *geptr(RenderQueue *q) { RenderGroup *g0 = q->groups; return g0 + 4; }
void func_080AC648(u8 *obj,Frame *frame) {
 
 union { RenderQueue queue; DmaCmd transfer; } u; u8 *flags,*p,*base,*pal,*ent; void *q; u32 i,n,limit,index; i32 j,left,zero; RenderGroup *g,*ge;
 void **slots,**end,**start,**cur,**special; i32 x,y; CmdVec *v; u8 *vram;
 vram=D_05000200;zero=0;flags=obj+0x19c;fillflags(flags,32,&zero);
 {void *q0=F(obj,void *,4);
 ((void (*)(void *,void *,void *,void *))F(F(q0,void *,0x90),void *,16))(q0,frame->dma,frame->field4,frame->fieldC);}
 {void *q1=F(obj,void *,0x1024); void *dm=frame->dma;
 if(F(q1,u8,0x9c)){func_0803AA6C(q1,dm);F(q1,u8,0x9c)=0;}}
 palbegin((PalSet*)(obj+0x19c),obj);
 limit=124-**(u8*volatile*)&frame->sprites;
 if(limit<=128) {
 RenderArgs args;
 i32 j, x, y; void **special, **slots, **start, **cur; RenderGroup *g; void *q; u32 index;
 u.queue.count=0;g=u.queue.groups;j=3;
 {u32 d1_,d2_;i32 m1_;do{i32 z0_=0;m1_=-1;d1_=j^(u32)g;d2_=d1_^j;d1_=d2_^(u32)g;d2_=d1_^j;d1_=d2_^(u32)g;d2_=d1_^j;d1_=d2_^(u32)g;d2_=d1_^j;d1_=d2_^(u32)g;d2_=d1_^j;d1_=d2_^(u32)g;d2_=d1_^j;d1_=d2_^(u32)g;d2_=d1_^j;d1_=d2_^(u32)g;d2_=d1_^j;d1_=d2_^(u32)g;d2_=d1_^j;d1_=d2_^(u32)g;d2_=d1_^j;d1_=d2_^(u32)g;g->count=z0_;g++;j--;}while(j!=m1_);}
 x=vcoord(obj,0x18);y=vcoord(obj,0x1c);
 {RenderArgs *ap=&args; argsinit(ap,frame->dma,frame->field4,&u.queue,x,y);
 do{do{do{do{slots=(void **)(obj+8);}while(0);}while(0);}while(0);}while(0);
 special=slots+(94+HZ(endptr(obj))+HZ(geptr(&u.queue)));
 if(*special)drawentry(*special,ap);}
 q=F(obj,void *,0x1028);if(q)func_080AAE48(q,&u.queue,args.dma);
 {u8 *sel_=obj+0x102c; u32 v_=F(sel_,u32,0); if((i32)(-v_|v_)<0) drawselected(obj,sel_,&args);}
 index=F(obj,u32,0x198);{u32 h=100;if(index>=h)index=0;}
 start=slots+index;{void **end2=endptr(obj);cur=start;
 goto loop_check;
 do {
 {u32 z_=HZ(cur);if(z_){u8 *t_=D_05000200;i32 v_=*(i16*)(t_+2);*t_=v_;} }
 if(cur!=special && *cur){void *e_=*cur;void *vt_=F(e_,void *,0x14);((void (*)(void *,RenderArgs *))F(vt_,void *,0x1c))(e_,&args);}
 cur++;if(cur==end2)cur=slots;
 if(cur==start)goto done;
 loop_check:;
 } while(u.queue.count<limit);}
 index=cur-slots;
 done:
 F(obj,u32,0x198)=index;
 do{do{do{func_08094510(&u.queue,frame->sprites);}while(0);}while(0);}while(0);
 g=geptr(&u.queue);if(u.queue.groups!=g){u32 d1_,d2_;RenderGroup *g0=u.queue.groups;do{d1_=(u32)g^(u32)g0;d2_=d1_^(u32)g;d1_=d2_^(u32)g0;d2_=d1_^(u32)g;d1_=d2_^(u32)g0;d2_=d1_^(u32)g;d1_=d2_^(u32)g0;d2_=d1_^(u32)g;d1_=d2_^(u32)g0;d2_=d1_^(u32)g;d1_=d2_^(u32)g0;d2_=d1_^(u32)g;d1_=d2_^(u32)g0;d2_=d1_^(u32)g;d1_=d2_^(u32)g0;d2_=d1_^(u32)g;d1_=d2_^(u32)g0;d2_=d1_^(u32)g;d1_=d2_^(u32)g0;d2_=d1_^(u32)g;d1_=d2_^(u32)g0;d2_=d1_^(u32)g;d1_=d2_^(u32)g0;d2_=d1_^(u32)g;d1_=d2_^(u32)g0;g--;}while(g0!=g);}
}
 {
 PalSet *ps=(PalSet*)(obj+0x19c); CmdVec *queue=frame->dma;
 u32 i=0;u32 n=ps->count;
 for(;i<n;++i){
  u8*eb=(u8*)ps+0xb78;PalEntry*entry=(PalEntry*)(eb+i*12);
  Pal*palette;
  if((u8)entry->index>>7)continue;
  { i32 idx_=entry->index; u8 *pals_=(u8*)ps+32; palette=(Pal*)(pals_+idx_*sizeof(Pal)); }
  if(!palette->f82&&entry->flag)continue;
  
   { u8 *d_=(u8*)((entry->slot<<5)+(u32)vram); do { DmaTransfer_BuildCopyDescriptor(&u.transfer,palette,d_,32); } while (0); }
  PushBack(queue,&u.transfer);
  palette->f82=0;
  if(!entry->flag&&!((u8)entry->index>>7))entry->flag=1;
 }
}
 vram=0;
 palend((PalSet*)(obj+0x19c));
  limit=100; limit=101; limit=102; limit=103; limit=104; limit=105; limit=106; limit=107; limit=108; limit=109; limit=110; limit=111; limit=112; limit=113; limit=114; limit=115; limit=116; limit=117; limit=118; limit=119; limit=120; limit=121; limit=122; limit=123; limit=124; limit=125; limit=126; limit=127; limit=128; limit=129; limit=130; limit=131; limit=132; limit=133; limit=134; limit=135; limit=136; limit=137; limit=138; limit=139; limit=140; limit=141; limit=142; limit=143;
    }
