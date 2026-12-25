/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_InputGetRepeatKeys func_080088DC
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#define SoundManager_PlaySongById func_08008B74
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#include "gbaio.h"
/* ABI: func_0800C550 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800C550();
extern void *D_080F97CC;
extern u32 D_080F97D0;
#undef EC
typedef volatile i32 vs32;
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {i16 a; i32 b; i32 c; i32 d;} Elem;
typedef struct {Elem *begin,*end; i32 pad; Elem *cap;} Vec;
typedef struct {u16 x,y;} Size;
typedef struct {i16 y; void *p; u32 dest;} Ent12;
typedef struct {u32 w; u16 h;} Piece;
typedef struct {i16 x,y; u16 pal; i16 tile; u16 mode; u32 a; u8 b,c; u32 d; u8 e;} Draw;
typedef struct {Draw d; Piece parts[4];} DrawAll;
typedef struct {Piece parts[4];} Frame;
typedef struct {u8 bytes[3]; u8 last;} __attribute__((aligned(4))) TargetFn;
typedef struct {u8 season:2; u8 day:5; u8 hi:1;} __attribute__((packed)) Date;
typedef struct {u32 w[2];} RetCC;
typedef struct {i32 a,b,c,d;} S16w;
typedef struct {u32 a; u16 b;} OutCC;
typedef struct {u32 a,b; void *vt; u32 payload;} Dlg;
typedef struct {Dlg *p; struct{u8 q[3];} e[0];} DlgH;
typedef struct {void *p; struct{u8 q[3];} e[0];} PtrH;

void func_080D30D0(void*,void*,u16,TargetFn);
void func_080D30CC(void*,i32,void*);
void *func_080D323C(void*,i32,u32);
void *func_080CFA7C(u32); void *func_080D3378(u32); void func_080CFAE4(void*);
u32 func_080D0692(u32,u32); u32 func_080D0706(u32,u32);
void SceneContext_SetDisplayFlagAndWait(void*);
void SceneContext_UpdateFrame(void*);
void SceneContext_InputUpdateKeys(void*);
i32 SceneContext_GetInput(void*);
Vec *SceneContext_GetTransferQueue(void*);
u16 *SceneContext_GetDisplayRegs(void*);
u8 *SceneContext_GetResourceQueue(void*);
u32 *SceneContext_GetTaskQueue(void*);
i32 SceneContext_GetEvents(void*);
void DmaTransfer_CopyMemoryDma3(const void*,u32,u32);
void DmaTransfer_FillMemoryDma3(i32,u32,u32);
void DmaTransfer_BuildCopyDescriptor(void*,void*,i32,i32);
void ScreenFade_StateConstruct(void*,void*);
void ScreenFade_StartTowardZero(void*,i32,i32,i32);
void ScreenFade_StartTowardFull(void*,i32,i32,i32);
void *func_080005D4(u32);
void func_08000608(void*);
i32 TilePaletteManager_PalettePool_HandleToIndex(void*,i32);
i32 TilePaletteManager_TilePool_ResolveHandle(void*,i32);
void *func_0800C874(void*,u32);
void *func_0800D3B0(void*,u32);
void *func_0800D3D8(void*,u32);
u32 func_0800CE54(void*);
i32 func_0809B6E4(void*);
u8 func_0809AF44(void*);
u8 *func_0809AC2C(void*);
u8 func_0809B2E8(void*);
u8 func_0809AC50(void*);
u32 func_0809AC58(void*);
u32 func_0809AC60(void*);
u8 func_0809AF3C(void*);
u32 func_0809B7C8(void*);
i32 func_0809B914(void*);
u8 func_0809B938(void*);
void func_0804E3D4(u32,void*,i32,i32,i32,i32,i32);
void func_0804E5C8(u32,void*,u32);
void func_0804E780(u32,void*,i32,i32,void*,i32,i32);
void func_0804E81C(void*,u16,i32,i32,i32,i32);
RetCC func_0804E8BC(u32,u32,i32,i32,i32,i32,i32);
void func_0804EB50(i32,void*,u32,i32,i32);
void *func_0807575C(void*,i32,i32,void*,u32);
void func_080758E4(void*,i32);
void func_08075A48(void*,i32);
void func_08075A80(void*,i32);
i32 func_08050AC8(void*,i32,void*,void*,void*,i32,void*);
void func_08050AE8(void*);
void func_08050B00(void*);
void func_08050B18(void*,void*);
i32 func_08050B7C(void*);
void func_08050BBC(void*,void*,void*,void*,i32,i32,i32);
i32 func_0805E634(void*);
void func_0805E6E0(u8*,void*,i32,void*);
i32 SceneContext_InputGetRepeatKeys(void*);
i32 SceneContext_InputGetNewKeys(void*);
void SoundManager_PlaySongById(void*,i32);
extern void *D_080F9FBC; extern u32 D_080F9FC0;
extern u16 D_080FB236[];
extern u8 D_080E4FC0[];
extern u8 D_084D7AF8[],D_084D7B78[],D_084D7B98[],D_084D7C18[],D_084D7C38[],D_084D7CB8[],D_084D7CD8[],D_084D7D58[],D_084D8638[],D_084D86B8[],D_084D86D8[],D_084D8758[],D_084D91B8[],D_084D9238[],D_084D9258[],D_084D92D8[],D_084D92F8[],D_084D9378[],D_084D9398[],D_084D9418[];

static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) { void *p = func_080CFA7C(bytes); if (p == 0) { p = func_080D3378(bytes); } return p; }
static inline Elem *AllocElems(u32 n) { return n != 0 ? (Elem *)Allocate(n * 16) : 0; }
static inline Elem *UCopy(Elem *first, Elem *last, Elem *result) { for (; first != last; first++, result++) { if (result != 0) { *result = *first; } } return result; }
static inline Elem *UFillN(u32 n, Elem *first, const Elem *x) { for (; n != 0; n--, first++) { if (first != 0) { *first = *x; } } return first; }
static inline void Destroy(Elem *first, Elem *last) { for (; first != last; first++) { } }
static inline void Deallocate(Elem *p) { if (p != 0) { func_080CFAE4(p); } }
static inline void FillInsert(Vec *v, Elem *pos, u32 n, const Elem *x) { u32 old_size = v->end - v->begin; u32 len = old_size + *Max(&old_size, &n); Elem *new_start = AllocElems(len); Elem *new_finish; new_finish = new_start; new_finish = UCopy(v->begin, pos, new_finish); if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; } else { new_finish = UFillN(n, new_finish, x); } { Elem *l = v->end; Destroy(v->begin, l); } Deallocate(v->begin); { Elem *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; } }
static inline void PushBack(Vec *v, const Elem *x) { if (v->end != v->cap) { if (v->end != 0) { lblV: *v->end = *x; } v->end++; } else { FillInsert(v, v->end, 1, x); } }

static inline Size *mkSize(Size *p,u16 x,u16 y){p->x=x;p->y=y;return p;}
#define SZ(s,x,y) (*(u32*)mkSize(&s,x,y))
static inline void Transfer(Elem *e,void *src,i32 dest,i32 n){DmaTransfer_BuildCopyDescriptor(e,src,dest,n);}
static inline void callF(void *out,void *m,u16 k,TargetFn *fn){func_080D30D0(out,m,k,*fn);}
static inline u32 EntryF(u8 *a,u32 i){u8 **table=(u8**)(a+4);u32 off=i*4;return *(u16*)(*table+off);}
static inline void GetFrame(void *out,u8 *anim){void *obj=*(void**)anim;void **v=*(void***)obj;callF(out,obj,EntryF(anim,*(u16*)(anim+12)),(TargetFn*)(v+4));}
static inline i32 palget(u8 *a){return TilePaletteManager_PalettePool_HandleToIndex(a,*(i32*)(a+4));}
static inline i32 tileget(u8 *a){return TilePaletteManager_TilePool_ResolveHandle(a,*(i32*)(a+4));}
static inline void *pieceptr(Piece *p){return (void*)p->w;}
static inline u16 piecesize(Piece *p){u32 a=p->w;u16 b=0;if(a)b=p->h;return b;}
static inline void draw(u8 *o,DrawAll *d){u8 *q=SceneContext_GetResourceQueue(o);func_0805E6E0(q,pieceptr(&d->parts[0]),piecesize(&d->parts[0]),&d->d);}
static inline void push32(u8 *l,u32 v){if(*(u32*)l<=15){u32 *q=(u32*)(l+(*(u32*)l*4+4));if(q)*q=v;++*(u32*)l;}}
static inline void push16(u8 *l,Elem *x){if(*(u32*)l<=15){Elem *q=(Elem*)(l+(*(u32*)l*16+4));if(q)*q=*x;++*(u32*)l;}}
static inline void push12(u8 *l,Ent12 *x){if(*(u32*)l<=15){Ent12 *q=(Ent12*)(l+(*(u32*)l*12+4));if(q)*q=*x;++*(u32*)l;}}
static inline void appendCC(u8 *p,OutCC *v){u32 n;n=p[0];if(n<128){OutCC *q;q=(OutCC*)(p+((n*8)+4));q->a=v->a;q->b=v->b;p[0]=n+1;}}
static inline u8 back(Date *d,u32 total){u32 rem,quot,day;Date tmp;if(total<=29){rem=total;quot=0;}else{rem=func_080D0706(total,30);quot=func_080D0692(total,30);}{u32 raw;{u32 raw0;u32 f;raw0=*(u8*)d;f=(raw0<<25)>>27;do{do{do{do{do{raw=raw0+((u32)(u8)raw0>>8);}while(0);}while(0);}while(0);}while(0);}while(0);day=rem-30;day=f-day;}if(day<=29)quot++;else day-=30;{u32 s=(raw<<30)>>30;u32 m;m=(tmp.season=s);tmp.season=m-quot;{u32 v=tmp.season;d->season=v;}}d->day=day;}return *(u8*)d;}
static inline u8 back2(Date *d,u32 total){u32 rem,quot,day;Date tmp;if(total<=29){rem=total;quot=0;}else{rem=func_080D0706(total,30);quot=func_080D0692(total,30);}{u32 raw;{u32 raw0;u32 f;raw0=*(u8*)d;f=(raw0<<25)>>27;do{do{do{do{do{raw=raw0+((u32)(u8)raw0>>8);}while(0);}while(0);}while(0);}while(0);}while(0);day=rem-30;day=f-day;}if(day<=29)quot++;else day-=30;{u32 s=(raw<<30)>>30;u32 m,q;tmp.season=s;m=tmp.season;q=tmp.season;tmp.season=q-quot;{u32 v=tmp.season;d->season=v;}}d->day=day;}return *(u8*)d;}
static inline void vcall3(void *p,u32 off){u32 *v=*(u32**)((u8*)p+8);func_080D30CC(p,3,(void*)v[off/4]);}
static inline void attach(void *p,DlgH *h){u32 *v=*(u32**)((u8*)p+8);func_080D30CC(p,(i32)h->p,(void*)v[4]);}
static inline i32 Upd(void *w,i32 a,void *b,void *c,void *d,i32 f,void *snd){return func_08050AC8(w,a,b,c,d,f,snd);}
static inline u32 DayOf(u32 dv){return (dv<<25)>>27;}

#define REG_WRITE(off,val) {u16 *q=SceneContext_GetDisplayRegs(o); u16 *t=&l.tmp; *t=(val); q[(off)/2]=*t;}
static inline u8 *Map(u8 *tp){return *(u8**)(tp+24);}
static inline void *Cell(u8 *tp,i32 x,i32 y){return Map(tp)+y*64+x*2;}
static inline void *Cell5(u8 *tp,i32 j,i32 y){return Map(tp)+y*64+(j+5)*2;}
#define TP(o) (*(u8**)((o)+28))
#define MAP(o) (*(u8**)(*(u8**)((o)+28)+24))
#define ST(o) (*(i32*)((o)+0x3bf4))
#define SEL(o) (*(i32*)((o)+0x3b2c))
#define KIND(o) (*(i32*)((o)+16))
#define SY(o) (*(i16*)((o)+32))

static inline void DrawG(void *t,u32 pw,u32 g,u32 z,u32 one){func_0804E3D4(pw,t,0,0,g,z,one);}
static inline u8 *TB(u8 *t){return t+4;}
static inline void *Gfx(void *p){return p;}
static inline i16 *AtK(u8 *p,u32 k){return (i16*)(p+k);}
static inline void Clear12(u8 *t){Size s; func_0804E5C8(SZ(s,12,2),TB(t),0);}
static inline void Print12(u8 *t,void *str,i32 a,i32 b){Size s; func_0804E780(SZ(s,12,2),t+4,0,0,str,a,b);}
static inline void NameRow(u8 *o,void *a,i32 row,u32 nidx0,i32 cnt,u32 noff,u32 hz){
    Ent12 e; Ent12 *ep=&e; u32 nidx;
    ep->y=row*8;
    nidx=nidx0+(((u32)(u16)hz)>>16);
    Clear12((u8*)(nidx*772+(u32)o)+noff);
    {u8 *nm=func_0809AC2C(a); Print12((u8*)(nidx*772+(u32)o)+noff,nm,0,1);}
    {ep->p=TB((u8*)(nidx*772+(u32)o)+noff);
    {i32 t=(cnt&3)*24+0x100;
    func_0804E81C(Cell(TP(o),3,row),t,12,2,0,32);
    ep->dest=(t<<5)+MEM_VRAM;}
    }
    {u32 c=0x3a24; u8 *l; lbl12: l=o+c; push12(l,&e);}
}
static inline void NameRowC(u8 *o,void *a,i32 row,u32 nidx0,i32 cnt,u32 noff,u32 hz){
    Ent12 e; Ent12 *ep=&e; u32 nidx;
    ep->y=row*8;
    {u32 t=(nidx0+(((u32)(u16)hz)>>16))<<1; t+=nidx0; t<<=6; t+=nidx0; t<<=2; nidx=t;}
    Clear12((u8*)(nidx+(u32)o)+noff);
    {i32 one=1; u8 *nm=func_0809AC2C(a); Print12((u8*)(nidx+(u32)o)+noff,nm,0,one);}
    {i32 three=3;
    ep->p=TB((u8*)(nidx+(u32)o)+noff);
    {i32 t=(cnt&three)*24+0x100;
    func_0804E81C(Cell(TP(o),3,row),t,12,2,0,32);
    ep->dest=(t<<5)+MEM_VRAM;}
    }
    {u32 c=0x3a24; u8 *l; lbl12c: l=o+c; push12(l,&e);}
}
#define ROWARGS u8 *o,void *a,i32 row,u32 nidx,i32 cnt,u16 *h,i32 t1,i32 t2,i32 t3,i32 t4,i32 t5,u32 noff
#define ROW(HZ,NR) \
    push16(o+0x3920,&r); \
    if(func_0809AC50(a)) func_0804E81C(Cell(TP(o),1,row-2),t4,2,2,1,32); \
    {Date date[1]; u32 j; \
    for(j=0;j<func_080D0692(func_0809AC60(a),25);j++) func_0804E81C(Cell5(TP(o),j,row+2),t5,1,1,2,32); \
    NR(o,a,row,nidx,cnt,noff,HZ); \
    {u8 *dst=Cell(TP(o),16,row); u16 *hp=h; i32 k; \
    if(func_0809AF44(a)) k=2; else k=func_0809AF3C(a)!=0; \
    func_0804E81C(dst,*(u16*)((u8*)hp+(k<<1)),6,2,0,32);} \
    func_0804EB50(func_080D0692(func_0809AC58(a),120),Cell(TP(o),26,row),160,0,32); \
    func_0804E81C(Cell(TP(o),27,row),t2,2,2,0,32); \
    {u32 total=func_0809AC58(a); date[0]=*(Date*)(*(u8**)(o+12)+17); \
    {u8 dv=back(date,total);  \
    func_0804E81C(Cell(TP(o),21,row+2),(u16)(t1+(((u32)dv<<30)>>28)),2,2,0,32); \
    func_0804EB50(DayOf(dv)+1,Cell(TP(o),26,row+2),160,0,32); \
    func_0804E81C(Cell(TP(o),27,row+2),t3,2,2,0,32);}}}
#define ROW2(HZ,NR) \
    push16(o+0x3920,&r); \
    {Date date[1]; u32 j; \
    for(j=0;j<func_080D0692(func_0809AC60(a),25);j++) func_0804E81C(Cell5(TP(o),j,row+2),t5,1,1,2,32); \
    NR(o,a,row,nidx,cnt,noff,HZ); \
    {u8 *dst=Cell(TP(o),16,row); u16 *hp=h; i32 k; \
    if(func_0809AF44(a)) k=2; else k=func_0809AF3C(a)!=0; \
    func_0804E81C(dst,*(u16*)((u8*)hp+(k<<1)),6,2,0,32);} \
    func_0804EB50(func_080D0692(func_0809AC58(a),120),Cell(TP(o),26,row),160,0,32); \
    func_0804E81C(Cell(TP(o),27,row),t2,2,2,0,32); \
    {u32 total=func_0809AC58(a); date[0]=*(Date*)(*(u8**)(o+12)+17); \
    {u8 dv=back2(date,total);  \
    func_0804E81C(Cell(TP(o),21,row+2),(u16)(t1+(((u32)dv<<30)>>28)),2,2,0,32); \
    func_0804EB50(DayOf(dv)+1,Cell(TP(o),26,row+2),160,0,32); \
    func_0804E81C(Cell(TP(o),27,row+2),t3,2,2,0,32);}}}
static inline void RowCoop(ROWARGS){
    Elem r; Elem *rp=&r;
    rp->a=row*8; rp->b=8;
    switch(func_0809B6E4(a)){
    case 1: {Elem *q1=&r; lq1: q1->c=(i32)D_084D8638; q1->d=(i32)D_084D86B8;} break;
    case 0: default: {Elem *q2=&r; lq2: q2->c=(i32)D_084D86D8; q2->d=(i32)D_084D8758;} break;
    }
    ROW(j,NameRowC)
}
static inline void RowBarn(ROWARGS){
    Elem r; Elem *rp=&r;
    rp->a=row*8; rp->b=8;
    switch(func_0809B7C8(a)){
    case 2: {Elem *q3=&r; lq3: q3->c=(i32)D_084D7AF8; q3->d=(i32)D_084D7B78;}
        if(func_0809B2E8(a)){{Elem *q4=&r; lq4: q4->c=(i32)D_084D7C38; q4->d=(i32)D_084D7CB8;}}
        break;
    case 1: {Elem *q5=&r; lq5: q5->c=(i32)D_084D7B98; q5->d=(i32)D_084D7C18;} break;
    case 0: default: {Elem *q6=&r; lq6: q6->c=(i32)D_084D7CD8; q6->d=(i32)D_084D7D58;} break;
    }
    ROW2(0,NameRow)
}
static inline void RowBarn2(ROWARGS){
    Elem r; Elem *rp=&r;
    rp->a=row*8; rp->b=8;
    switch(func_0809B914(a)){
    case 1: {Elem *q7=&r; lq7: q7->c=(i32)D_084D91B8; q7->d=(i32)D_084D9238;}
        if(func_0809B2E8(a)){{Elem *q8=&r; lq8: q8->c=(i32)D_084D92F8; q8->d=(i32)D_084D9378;}}
        if(func_0809B938(a)){{Elem *q9=&r; lq9: q9->c=(i32)D_084D9258; q9->d=(i32)D_084D92D8;}}
        break;
    case 0: default: {Elem *q10=&r; lq10: q10->c=(i32)D_084D9398; q10->d=(i32)D_084D9418;} break;
    }
    ROW2(0,NameRow)
}

typedef struct {void *volatile p; struct{u8 q[3];} e[0];} PtrV;
typedef struct {void *volatile *ref; void *val;} RefT;
static inline RefT *MkRef(RefT *t,void *volatile *ref,void *val){RefT *u=t; u->ref=ref; t->val=val; return t;}
static inline void Release(void **out,u8 *o,PtrV *hh){RefT t; void *p; p=*(void *volatile*)(o+8); *(void**)(o+8)=0; *MkRef(&t,&hh->p,p)->ref=0; *out=p;}
static inline i32 Bytes8(void){return 0x180;}
static inline i32 Bytes6(void){return 0x180;}
static inline i32 Bytes2(void){return 0x80;}
static inline void Clear8(u8 *t){Size s; func_0804E5C8(SZ(s,6,2),TB(t),0);}
static inline void Print8(u8 *t,void *str,i32 a,i32 b){Size s; func_0804E780(SZ(s,6,2),TB(t),0,0,str,a,b);}
static inline void Print6(u8 *t,void *str,i32 a,i32 b){Size s; func_0804E780(SZ(s,6,2),TB(t),0,0,str,a,b);}
static inline void Print2(u8 *t,void *str,i32 a,i32 b){Size s; func_0804E780(SZ(s,2,2),TB(t),0,0,str,a,b);}
static inline void AddTile(Vec *v,void *src,i32 tile,i32 n){Elem r; u32 base; u32 d=tile<<5; base=MEM_VRAM; lblA: d+=base; DmaTransfer_BuildCopyDescriptor(&r,src,d,n); PushBack(v,&r);}
static inline void AddTileP(Vec *v,void *src,i32 tile,i32 n){Elem r; u8 pad[12]; u32 base; u32 d=tile<<5; base=MEM_VRAM; lblA: d+=base; DmaTransfer_BuildCopyDescriptor(&r,src,d,n); PushBack(v,&r);}
static inline void AddObj(Vec *v,void *src,i32 tile,i32 n){Elem r; DmaTransfer_BuildCopyDescriptor(&r,src,(MEM_VRAM + 0x10000)+(tile<<5),n); PushBack(v,&r);}
static inline void AddPal(Vec *v,void *src,i32 pal,i32 n){Elem r; DmaTransfer_BuildCopyDescriptor(&r,src,(MEM_PALETTE + 0x200)+(pal<<5),n); PushBack(v,&r);}
static inline void AddRaw(Vec *v,void *src,i32 dest,i32 n){Elem r; DmaTransfer_BuildCopyDescriptor(&r,src,dest,n); PushBack(v,&r);}

void **func_0806A084(void **out, u8 *o) {
    struct {u16 tmp; u8 pad[6];} l;
    u8 tiles[128];
    u16 h[3];
    
    i32 i; u32 noff;

    noff=0x8e0;
    SceneContext_SetDisplayFlagAndWait(o);
    REG_WRITE(8,0x1d40)
    REG_WRITE(10,0x1e41)
    REG_WRITE(12,0x3f42)
    DmaTransfer_FillMemoryDma3(-1,(MEM_VRAM + 0xE800),0x1800);
    DmaTransfer_FillMemoryDma3(0,(MEM_VRAM + 0x7FE0),32);
    REG_WRITE(0,0x1640)
    DmaTransfer_CopyMemoryDma3(D_080F97CC,MEM_VRAM,D_080F97D0);
    DmaTransfer_FillMemoryDma3(0x30003,(MEM_VRAM + 0xF800),0x800);
    {Size size;
    for(i=0;i<=9;i++){
        u32 g=D_080FB236[i];
        DrawG(tiles,SZ(size,2,2),g,0,1);
        DmaTransfer_CopyMemoryDma3(tiles,(MEM_VRAM + 0x1400)+i*128,128);
    }}
    func_080D323C(h,0,6);
    {i32 pn_0,pn_1,pn_2,pn_3,pn_4,pn_5,pn_6,pn_7,pn_8,pn_9,pn_10,pn_11,pn_12,pn_13,pn_14,pn_15,pn_16,pn_17,pn_18,pn_19,pn_20,pn_21,pn_22,pn_23,pn_24,pn_25,pn_26,pn_27,pn_28,pn_29,pn_30,pn_31,pn_32,pn_33,pn_34,pn_35,pn_36,pn_37,pn_38,pn_39,pn_40,pn_41,pn_42,pn_43,pn_44,pn_45,pn_46,pn_47,pn_48,pn_49,pn_50,pn_51,pn_52,pn_53,pn_54,pn_55,pn_56,pn_57,pn_58,pn_59,pn_60; i32 n;
    n=0; h[0]=n+32;
    Clear8(o+0x13c); Print8(o+0x13c,(void*)0x80fb24c,0,1);
    AddTileP(SceneContext_GetTransferQueue(o),TB(o+0x13c),h[0],Bytes8());
    n=12; h[1]=n+32;
    Print8(o+0x2c0,(void*)0x080fb254,0,1);
    AddTile(SceneContext_GetTransferQueue(o),TB(o+0x2c0),h[1],Bytes8());
    n+=12; h[2]=n+32;
    Clear8(o+0x444); Print8(o+0x444,(void*)0x080fb25c,0,1);
    AddTile(SceneContext_GetTransferQueue(o),TB(o+0x444),h[2],Bytes8());
    n+=12;
    { i32 t1; t1=n+32;
    Print2(o+0x5c8,(void*)0x080fb264,0,1);
    AddTile(SceneContext_GetTransferQueue(o),TB(o+0x5c8),t1,Bytes2());
    n+=4;
    {i32 t=n+32; Print2(o+0x64c,(void*)0x080fb268,0,1);
    AddTile(SceneContext_GetTransferQueue(o),TB(o+0x64c),t,Bytes2());}
    n+=4;
    {i32 t=n+32; Print2(o+0x6d0,(void*)0x080fb26c,0,1);
    AddTile(SceneContext_GetTransferQueue(o),TB(o+0x6d0),t,Bytes2());}
    n+=4;
    {i32 t=n+32; Print2(o+0x754,(void*)0x80fb270,0,1);
    AddTile(SceneContext_GetTransferQueue(o),TB(o+0x754),t,Bytes2());}
    n+=4;
    {i32 pt2_0,pt2_1,pt2_2,pt2_3,pt2_4,pt2_5,pt2_6,pt2_7,pt2_8,pt2_9,pt2_10,pt2_11,pt2_12,pt2_13,pt2_14,pt2_15,pt2_16,pt2_17,pt2_18,pt2_19,pt2_20,pt2_21,pt2_22,pt2_23,pt2_24,pt2_25,pt2_26,pt2_27,pt2_28,pt2_29,pt2_30,pt2_31,pt2_32,pt2_33,pt2_34,pt2_35,pt2_36,pt2_37,pt2_38,pt2_39,pt2_40,pt2_41,pt2_42,pt2_43,pt2_44,pt2_45,pt2_46,pt2_47,pt2_48,pt2_49,pt2_50,pt2_51,pt2_52,pt2_53,pt2_54,pt2_55,pt2_56,pt2_57,pt2_58,pt2_59,pt2_60,pt2_61,pt2_62,pt2_63,pt2_64,pt2_65,pt2_66,pt2_67,pt2_68,pt2_69,pt2_70,pt2_71,pt2_72,pt2_73,pt2_74,pt2_75,pt2_76,pt2_77,pt2_78,pt2_79,pt2_80,pt2_81,pt2_82,pt2_83,pt2_84,pt2_85,pt2_86,pt2_87,pt2_88,pt2_89,pt2_90,pt2_91,pt2_92,pt2_93,pt2_94,pt2_95,pt2_96,pt2_97,pt2_98,pt2_99,pt2_100,pt2_101,pt2_102,pt2_103,pt2_104,pt2_105,pt2_106,pt2_107,pt2_108,pt2_109,pt2_110,pt2_111,pt2_112,pt2_113,pt2_114,pt2_115,pt2_116,pt2_117,pt2_118,pt2_119,pt2_120,pt2_121,pt2_122,pt2_123,pt2_124,pt2_125,pt2_126,pt2_127,pt2_128,pt2_129,pt2_130,pt2_131,pt2_132,pt2_133,pt2_134,pt2_135,pt2_136,pt2_137,pt2_138,pt2_139,pt2_140,pt2_141,pt2_142,pt2_143,pt2_144,pt2_145,pt2_146,pt2_147,pt2_148,pt2_149,pt2_150,pt2_151,pt2_152,pt2_153,pt2_154,pt2_155,pt2_156,pt2_157,pt2_158,pt2_159,pt2_160,pt2_161,pt2_162,pt2_163,pt2_164,pt2_165,pt2_166,pt2_167,pt2_168,pt2_169,pt2_170,pt2_171,pt2_172,pt2_173,pt2_174,pt2_175,pt2_176,pt2_177,pt2_178,pt2_179,pt2_180,pt2_181,pt2_182,pt2_183,pt2_184,pt2_185,pt2_186,pt2_187,pt2_188,pt2_189,pt2_190,pt2_191,pt2_192,pt2_193,pt2_194,pt2_195,pt2_196,pt2_197,pt2_198,pt2_199,pt2_200,pt2_201,pt2_202,pt2_203,pt2_204,pt2_205,pt2_206,pt2_207,pt2_208,pt2_209,pt2_210,pt2_211,pt2_212,pt2_213,pt2_214,pt2_215,pt2_216,pt2_217,pt2_218,pt2_219,pt2_220,pt2_221,pt2_222,pt2_223,pt2_224,pt2_225,pt2_226,pt2_227,pt2_228,pt2_229,pt2_230,pt2_231,pt2_232,pt2_233,pt2_234,pt2_235,pt2_236,pt2_237,pt2_238,pt2_239,pt2_240,pt2_241,pt2_242,pt2_243,pt2_244,pt2_245,pt2_246,pt2_247,pt2_248,pt2_249,pt2_250,pt2_251,pt2_252,pt2_253,pt2_254,pt2_255,pt2_256,pt2_257,pt2_258,pt2_259,pt2_260,pt2_261,pt2_262,pt2_263,pt2_264,pt2_265,pt2_266,pt2_267,pt2_268,pt2_269,pt2_270,pt2_271,pt2_272,pt2_273,pt2_274,pt2_275,pt2_276,pt2_277,pt2_278,pt2_279,pt2_280,pt2_281,pt2_282,pt2_283,pt2_284,pt2_285,pt2_286,pt2_287,pt2_288,pt2_289,pt2_290,pt2_291,pt2_292,pt2_293,pt2_294,pt2_295,pt2_296,pt2_297,pt2_298,pt2_299,pt2_300,pt2_301,pt2_302,pt2_303,pt2_304,pt2_305,pt2_306,pt2_307,pt2_308,pt2_309,pt2_310,pt2_311,pt2_312,pt2_313,pt2_314,pt2_315,pt2_316,pt2_317,pt2_318,pt2_319,pt2_320,pt2_321,pt2_322,pt2_323,pt2_324,pt2_325,pt2_326,pt2_327,pt2_328,pt2_329,pt2_330,pt2_331,pt2_332,pt2_333,pt2_334,pt2_335,pt2_336,pt2_337,pt2_338,pt2_339,pt2_340,pt2_341,pt2_342,pt2_343,pt2_344,pt2_345,pt2_346,pt2_347,pt2_348,pt2_349,pt2_350,pt2_351,pt2_352,pt2_353,pt2_354,pt2_355,pt2_356,pt2_357,pt2_358,pt2_359,pt2_360,pt2_361,pt2_362,pt2_363,pt2_364,pt2_365,pt2_366,pt2_367,pt2_368,pt2_369,pt2_370,pt2_371,pt2_372,pt2_373,pt2_374,pt2_375; i32 pdt2_0; i32 pdt2_1; i32 pdt2_2; i32 pdt2_3; i32 pdt2_4; i32 pdt2_5; i32 pdt2_6; i32 pdt2_7; i32 pdt2_8; i32 pdt2_9; i32 pdt2_10; i32 pdt2_11; i32 pdt2_12; i32 pdt2_13; i32 pdt2_14; i32 pdt2_15; i32 pdt2_16; i32 pdt2_17; i32 pdt2_18; i32 pdt2_19; i32 pdt2_20; i32 pdt2_21; i32 pdt2_22; i32 pdt2_23; i32 pdt2_24; i32 pdt2_25; i32 pdt2_26; i32 pdt2_27; i32 pdt2_28; i32 pdt2_29; i32 pdt2_30; i32 pdt2_31; i32 pdt2_32; i32 pdt2_33; i32 pdt2_34; i32 pdt2_35; i32 pdt2_36; i32 pdt2_37; i32 pdt2_38; i32 pdt2_39; i32 pdt2_40; i32 pdt2_41; i32 pdt2_42; i32 pdt2_43; i32 pdt2_44; i32 pdt2_45; i32 pdt2_46; i32 pdt2_47; i32 pdt2_48; i32 pdt2_49; i32 pdt2_50; i32 pdt2_51; i32 pdt2_52; i32 pdt2_53; i32 pdt2_54; i32 pdt2_55; i32 pdt2_56; i32 pdt2_57; i32 pdt2_58; i32 pdt2_59; i32 pdt2_60; i32 pdt2_61; i32 pdt2_62; i32 pdt2_63; i32 pdt2_64; i32 pdt2_65; i32 pdt2_66; i32 pdt2_67; i32 pdt2_68; i32 pdt2_69; i32 pdt2_70; i32 pdt2_71; i32 pdt2_72; i32 pdt2_73; i32 pdt2_74; i32 pdt2_75; i32 pdt2_76; i32 pdt2_77; i32 pdt2_78; i32 pdt2_79; i32 pdt2_80; i32 pdt2_81; i32 pdt2_82; i32 pdt2_83; i32 pdt2_84; i32 pdt2_85; i32 pdt2_86; i32 pdt2_87; i32 pdt2_88; i32 pdt2_89; i32 pdt2_90; i32 pdt2_91; i32 pdt2_92; i32 pdt2_93; i32 pdt2_94; i32 pdt2_95; i32 pdt2_96; i32 pdt2_97; i32 pdt2_98; i32 pdt2_99; i32 pdt2_100; i32 pdt2_101; i32 pdt2_102; i32 pdt2_103; i32 pdt2_104; i32 pdt2_105; i32 pdt2_106; i32 pdt2_107; i32 pdt2_108; i32 pdt2_109; i32 pdt2_110; i32 pdt2_111; i32 pdt2_112; i32 pdt2_113; i32 pdt2_114; i32 pdt2_115; i32 pdt2_116; i32 pdt2_117; i32 pdt2_118; i32 pdt2_119; i32 pdt2_120; i32 pdt2_121; i32 pdt2_122; i32 pdt2_123; i32 pdt2_124; i32 pdt2_125; i32 pdt2_126; i32 pdt2_127; i32 pdt2_128; i32 pdt2_129; i32 pdt2_130; i32 t2; t2=n+32;
    Print2(o+0x7d8,(void*)0x080fb274,0,1);
    AddTile(SceneContext_GetTransferQueue(o),TB(o+0x7d8),t2,Bytes2());
    n+=4;
    { i32 pdt3_0; i32 pdt3_1; i32 pdt3_2; i32 pdt3_3; i32 pdt3_4; i32 pdt3_5; i32 pdt3_6; i32 pdt3_7; i32 pdt3_8; i32 pdt3_9; i32 pdt3_10; i32 pdt3_11; i32 pdt3_12; i32 pdt3_13; i32 pdt3_14; i32 pdt3_15; i32 pdt3_16; i32 pdt3_17; i32 pdt3_18; i32 pdt3_19; i32 pdt3_20; i32 pdt3_21; i32 pdt3_22; i32 pdt3_23; i32 pdt3_24; i32 pdt3_25; i32 pdt3_26; i32 pdt3_27; i32 t3; t3=n+32;
    Print2(o+0x85c,(void*)0x80fb278,0,1);
    AddTile(SceneContext_GetTransferQueue(o),TB(o+0x85c),t3,Bytes2());
    n+=4;
    { i32 t4; t4=n+32;
    {Vec *v=SceneContext_GetTransferQueue(o); AddTile(v,Gfx((void*)0x084d7918),t4,0x80);}
    {Vec *v=SceneContext_GetTransferQueue(o); AddRaw(v,Gfx((void*)0x084d7998),(MEM_PALETTE + 0x20),32);}
    n+=4;
    { i32 t5; t5=n+32;
    {Vec *v=SceneContext_GetTransferQueue(o); AddTile(v,Gfx((void*)0x084d84f8),t5,32);}
    {Vec *v=SceneContext_GetTransferQueue(o); AddRaw(v,Gfx((void*)0x84d8578),(MEM_PALETTE + 0x40),32);}
    DmaTransfer_FillMemoryDma3(0x03ff03ff,(MEM_VRAM + 0xF000),0x800);
    {void *np=func_080005D4(76); i32 a=SceneContext_GetEvents(o); void *b=SceneContext_GetDisplayRegs(o);
    u8 *nt=func_0807575C(np,100,a,b,(MEM_VRAM + 0xF000));
    u8 **slot=(u8**)(o+28); u8 *nw=nt; u8 *old=*slot;
    if(nw!=old && old){
        void **q,**it,**end; void *vv;
        func_08075A48(old+0x28,2);
        q=(void**)(old+0x18); end=q[1]; it=*(void**)(old+0x18);
        if(it!=end){do{it=(void**)((u8*)it+0x40);}while(it!=end);}
        vv=*q; if(vv) func_080CFAE4(vv);
        func_08000608(old);
    }
    *slot=nw;}
    {i32 prow_0,prow_1,prow_2,prow_3,prow_4,prow_5,prow_6,prow_7,prow_8,prow_9,prow_10,prow_11,prow_12,prow_13,prow_14,prow_15,prow_16,prow_17,prow_18,prow_19,prow_20,prow_21,prow_22,prow_23,prow_24,prow_25,prow_26,prow_27,prow_28,prow_29,prow_30,prow_31,prow_32,prow_33,prow_34,prow_35,prow_36,prow_37,prow_38,prow_39,prow_40,prow_41,prow_42,prow_43,prow_44,prow_45,prow_46,prow_47,prow_48,prow_49,prow_50,prow_51,prow_52,prow_53,prow_54,prow_55,prow_56,prow_57,prow_58,prow_59,prow_60,prow_61,prow_62,prow_63,prow_64,prow_65,prow_66,prow_67,prow_68,prow_69,prow_70,prow_71,prow_72,prow_73,prow_74,prow_75,prow_76,prow_77,prow_78,prow_79,prow_80,prow_81,prow_82,prow_83,prow_84,prow_85,prow_86,prow_87,prow_88,prow_89,prow_90,prow_91,prow_92,prow_93,prow_94,prow_95,prow_96,prow_97,prow_98,prow_99,prow_100,prow_101,prow_102,prow_103,prow_104,prow_105,prow_106,prow_107,prow_108,prow_109,prow_110,prow_111,prow_112,prow_113,prow_114,prow_115,prow_116,prow_117,prow_118,prow_119,prow_120,prow_121,prow_122,prow_123,prow_124,prow_125,prow_126,prow_127,prow_128,prow_129,prow_130,prow_131,prow_132,prow_133,prow_134,prow_135,prow_136,prow_137,prow_138,prow_139,prow_140,prow_141,prow_142,prow_143,prow_144,prow_145,prow_146,prow_147,prow_148,prow_149,prow_150,prow_151,prow_152,prow_153,prow_154,prow_155,prow_156,prow_157,prow_158,prow_159,prow_160,prow_161,prow_162,prow_163,prow_164,prow_165,prow_166,prow_167,prow_168,prow_169,prow_170,prow_171,prow_172,prow_173,prow_174,prow_175,prow_176,prow_177,prow_178,prow_179,prow_180,prow_181,prow_182,prow_183,prow_184,prow_185,prow_186,prow_187,prow_188,prow_189,prow_190,prow_191,prow_192,prow_193,prow_194,prow_195,prow_196,prow_197,prow_198,prow_199,prow_200,prow_201,prow_202,prow_203,prow_204,prow_205,prow_206,prow_207,prow_208,prow_209,prow_210,prow_211,prow_212,prow_213,prow_214,prow_215,prow_216,prow_217,prow_218,prow_219,prow_220,prow_221,prow_222,prow_223,prow_224,prow_225,prow_226,prow_227,prow_228,prow_229,prow_230,prow_231,prow_232,prow_233,prow_234,prow_235,prow_236,prow_237,prow_238,prow_239,prow_240,prow_241,prow_242,prow_243,prow_244,prow_245,prow_246,prow_247,prow_248,prow_249,prow_250,prow_251,prow_252,prow_253,prow_254,prow_255,prow_256,prow_257,prow_258,prow_259,prow_260,prow_261,prow_262,prow_263,prow_264,prow_265,prow_266,prow_267,prow_268,prow_269,prow_270,prow_271,prow_272,prow_273,prow_274,prow_275,prow_276,prow_277,prow_278,prow_279,prow_280,prow_281,prow_282,prow_283,prow_284,prow_285,prow_286,prow_287,prow_288,prow_289,prow_290,prow_291,prow_292,prow_293,prow_294,prow_295,prow_296,prow_297,prow_298,prow_299; i32 row, c0, c1, c2;
    row=0; c0=0; c1=0; c2=0;
    switch(KIND(o)){
    case 0: {
        u32 cap; u32 i; u32 j;
        i=0; cap=func_0800C550(*(u8**)(o+12)+0x410);
        j=i;
        if(j<cap){ do{
            void *a=func_0800C874(*(u8**)(o+12)+0x410,j);
            if(a){
                push32(o+0x3ae8,i);
                row=c0*6+2;
                RowCoop(o,a,row,i,c0,h,t1,t2,t3,t4,t5,noff);
                c0++;
            }
            {u32 one; do{one=1;}while(0); i+=one;} n=c0; j=i;
        }while(j<cap); }
        break; }
    case 1: {
        u32 cap; u32 i; u32 j;
        i=0; cap=func_0800CE54(*(u8**)(o+12)+0x5f0);
        j=i;
        if(j<cap){ do{
            void *a=func_0800D3B0(*(u8**)(o+12)+0x5f0,j);
            if(a){
                push32(o+0x3ae8,i);
                row=c1*6+2;
                RowBarn(o,a,row,c1,c1,h,t1,t2,t3,t4,t5,noff);
                c1++;
            }
            {u32 one; do{one=1;}while(0); i+=one;} n=c1; j=i;
        }while(j<cap); }
        break; }
    case 2: {
        u32 cap; u32 i; u32 j;
        i=0; cap=func_0800CE54(*(u8**)(o+12)+0x5f0);
        j=i;
        if(j<cap){ do{
            void *a=func_0800D3D8(*(u8**)(o+12)+0x5f0,j);
            if(a){
                push32(o+0x3ae8,i);
                row=c2*6+2;
                RowBarn2(o,a,row,c2,c2,h,t1,t2,t3,t4,t5,noff);
                c2++;
            }
            {u32 one; do{one=1;}while(0); i+=one;} n=c2; j=i;
        }while(j<cap); }
        break; }
    }
    func_08075A80(*(void**)(o+28),(i16)((row+6)<<3));
    func_080758E4(*(void**)(o+28),SY(o)>>4);
    *(u16*)(o+132)=232; *(u16*)(o+134)=8;
    *(u16*)(o+188)=232; *(u16*)(o+190)=144;
    {Frame fA, fB;
#define dlg dlgh.p
    {Frame *pa=&fA; GetFrame(pa,o+252);}
    AddPal(SceneContext_GetTransferQueue(o),pieceptr(&fA.parts[2]),palget(o+0x3b38),piecesize(&fA.parts[2]));
    {Frame *pb=&fB; GetFrame(pb,o+136);}
    AddPal(SceneContext_GetTransferQueue(o),pieceptr(&fB.parts[2]),palget(o+0x3b48),piecesize(&fB.parts[2]));
    {DlgH dlgh; i32 done, first;
    {u16 *q=SceneContext_GetDisplayRegs(o); u16 *t=&l.tmp; *t=63; q[40]=*t;}
    {Dlg *d=func_080005D4(16); void *regs=SceneContext_GetDisplayRegs(o);
    d->a=0; d->b=0; d->vt=D_080E4FC0; ScreenFade_StateConstruct(&d->payload,regs); dlg=d;}
    ScreenFade_StartTowardZero(&dlg->payload,0x889,1,1);
    attach(SceneContext_GetTaskQueue(o),&dlgh);
    done=0;
    for(;;){
        i32 res; i32 maxY; u32 busy; DrawAll all;
        SceneContext_UpdateFrame(o);
        SceneContext_InputUpdateKeys(o);
        {i32 a=SceneContext_GetInput(o); void *b=SceneContext_GetResourceQueue(o); void *c=SceneContext_GetDisplayRegs(o); void *d=SceneContext_GetTaskQueue(o);
        res=Upd(o+0x134,a,b,c,d,SceneContext_GetEvents(o),o+0x3bf0);}
        {Dlg *d=dlg; u32 v=d->a; busy=((0-v)|v)>>31;}
        {PtrV hh; Dlg *d;
        if(done && !busy){
            
            ((S16w*)*(u8**)(o+8))->d=*(i32*)(o+24);
            Release(out,o,&hh);
            d=*(Dlg *volatile *)&dlgh.p;
            goto tail;
        }
        switch(*(u32*)(o+0x3ae8)){
        default: maxY=120; break;
        case 0: {
            
            *(i32*)(o+20)=KIND(o); *(i32*)(o+24)=-1;
            ((S16w*)*(u8**)(o+8))->d=-1;
            Release(out,o,&hh);
            d=dlg;
            tail:
            if(d) {u32 *v=*(u32**)((u8*)d+8); func_080D30CC(d,3,(void*)v[3]);}
            done=2;done=3;done=4;done=5;done=6;done=7;done=8;done=9;done=10;done=11;done=12;done=13;done=14;done=15;done=16;done=17;done=18;done=19;done=20;done=21;done=22;done=23;done=24;done=25;done=26;done=27;done=28;done=29;done=30;done=31;done=32;done=33;done=34;done=35;done=36;done=37;done=38;done=39;done=40;done=41;done=42;done=43;done=44;done=45;done=46;done=47;done=48;done=49;done=50;done=51;done=52;done=53;done=54;done=55;done=56;done=57;done=58;done=59;done=60;done=61;done=62;done=63;done=64;done=65;done=66;done=67;done=68;done=69;done=70;done=71;done=72;done=73;done=74;done=75;done=76;done=77;done=78;done=79;done=80;done=81;done=82;done=83;done=84;done=85;done=86;done=87;done=88;done=89;done=90;done=91;done=92;done=93;done=94;done=95;done=96;done=97;done=98;done=99;done=100;done=101;done=102;done=103;done=104;done=105;done=106;done=107;done=108;done=109;done=110;done=111;done=112;done=113;done=114;done=115;done=116;done=117;done=118;done=119;done=120;done=121;done=122;done=123;done=124;done=125;done=126;done=127;done=128;done=129;done=130;done=131;done=132;done=133;done=134;done=135;done=136;done=137;done=138;done=139;done=140;done=141;done=142;done=143;done=144;done=145;done=146;done=147;done=148;done=149;done=150;done=151;done=152;done=153;done=154;done=155;done=156;done=157;done=158;done=159;done=160;done=161;done=162;done=163;done=164;done=165;done=166;done=167;done=168;done=169;done=170;done=171;done=172;done=173;done=174;done=175;done=176;done=177;done=178;done=179;done=180;done=181;done=182;done=183;done=184;done=185;done=186;done=187;done=188;done=189;done=190;done=191;done=192;done=193;done=194;done=195;done=196;done=197;done=198;done=199;done=200;done=201;done=202;done=203;done=204;done=205;done=206;done=207;done=208;done=209;done=210;done=211;done=212;done=213;done=214;done=215;done=216;done=217;done=218;done=219;done=220;done=221;done=222;done=226;
            return out; }
        case 1: maxY=24; break;
        case 2: maxY=72; break;
        }}
        switch(ST(o)){
        case 0: {
            vs32 *cnt=(vs32*)(o+0x130); i32 c=*cnt;
            if(c!=0){
                if(c>0){ i32 v; i32 z; u16 h=*(u16*)(o+32)+4; z=0; *(u16*)(o+32)=h; v=*cnt+1; *cnt=v; if(v==12) *cnt=z; }
                else { i32 v; i32 z; u16 h=*(u16*)(o+32)-4; z=0; *(u16*)(o+32)=h; v=*cnt-1; *cnt=v; if(v==-12) *cnt=z; }
                func_080758E4(*(void**)(o+28),SY(o));
                break;
            }
            if((u16)(SceneContext_InputGetRepeatKeys(o)&0x40)){
                i32 *cur=(i32*)(o+248); i32 v=*cur;
                if(v>24){
                    switch(v){case 24: break; case 72: *cur=24; break; case 120: *cur=72; break;}
                    SEL(o)--;
                    SoundManager_PlaySongById(o+0x3bf0,203);
                } else {
                    if(SY(o)<=0){ *(u16*)(o+32)=c; }
                    else { *(u16*)(o+32)-=4; *cnt=*cnt-1; SEL(o)--; SoundManager_PlaySongById(o+0x3bf0,203); }
                }
                func_080758E4(*(void**)(o+28),SY(o));
            } else if((u16)(SceneContext_InputGetRepeatKeys(o)&0x80)){
                i32 lt=*(i16*)(*(u8**)(o+28)+14); u16 lim=lt-160;
                i32 *cur=(i32*)(o+248); i32 v=*cur;
                if(v<maxY){
                    switch(v){case 24: *cur=72; break; case 72: *cur=120; break; case 120: break;}
                    SEL(o)++;
                    SoundManager_PlaySongById(o+0x3bf0,203);
                } else {
                    if(SY(o)>=(i16)lim){ *(u16*)(o+32)=lim; }
                    else { *(u16*)(o+32)+=4; *cnt=*cnt+1; SEL(o)++; SoundManager_PlaySongById(o+0x3bf0,203); }
                }
                func_080758E4(*(void**)(o+28),SY(o));
            } else if((u16)(SceneContext_InputGetNewKeys(o)&1)){
                switch(KIND(o)){
                case 0: {void *a=func_0800C874(*(u8**)(o+12)+0x410,*(u32*)(o+SEL(o)*4+0x3aec));
                    if(a){i32 k; if(func_0809B6E4(a)==0) k=2; else {u8 f=func_0809AF44(a); k=1; if(f) k=3;} *(i32*)(o+0x138)=k;}
                    break;}
                case 1: {void *a=func_0800D3B0(*(u8**)(o+12)+0x5f0,*(u32*)(o+SEL(o)*4+0x3aec));
                    if(a){i32 k; if(func_0809B7C8(a)<=1) k=2; else if(func_0809AF44(a)) k=3; else {u8 f=func_0809B2E8(a); k=1; if(f) k=4;} *(i32*)(o+0x138)=k;}
                    break;}
                case 2: {void *a=func_0800D3D8(*(u8**)(o+12)+0x5f0,*(u32*)(o+SEL(o)*4+0x3aec));
                    if(a){i32 k; if(func_0809B914(a)==0) k=2; else if(func_0809AF44(a)) k=3; else if(func_0809B2E8(a)) k=4; else {u8 f=func_0809B938(a); k=1; if(f) k=5;} *(i32*)(o+0x138)=k;}
                    break;}
                }
                func_08050AE8(o+0x134);
                ST(o)=1;
            } else if((u16)(SceneContext_InputGetNewKeys(o)&2)){
                func_08050AE8(o+0x134);
                ST(o)=4;
            }
            break; }
        case 1:
            if(res!=3) break;
            switch(*(i32*)(o+0x138)){
            case 1: {i32 t=KIND(o);
                switch(t){
                case 0: func_08050BBC(o+0x134,(void*)0x80fb27c,(void*)0x80fb294,(void*)0x80fb29c,0,0,0); break;
                case 1: func_08050BBC(o+0x134,(void*)0x80fb2a4,(void*)0x80fb294,(void*)0x80fb29c,0,0,0); break;
                case 2: func_08050BBC(o+0x134,(void*)0x80fb2bc,(void*)0x80fb294,(void*)0x80fb29c,0,0,0); break;
                }
                ST(o)=3; break;}
            case 2:
                switch(KIND(o)){
                case 0: func_08050B18(o+0x134,(void*)0x80fb2d4); break;
                case 1: func_08050B18(o+0x134,(void*)0x80fb308); break;
                case 2: func_08050B18(o+0x134,(void*)0x80fb338); break;
                }
                ST(o)=2; break;
            case 3:
                switch(KIND(o)){
                case 0: func_08050B18(o+0x134,(void*)0x80fb368); break;
                case 1: func_08050B18(o+0x134,(void*)0x80fb39c); break;
                case 2: func_08050B18(o+0x134,(void*)0x80fb3cc); break;
                }
                ST(o)=2; break;
            case 4:
                switch(KIND(o)){
                case 1: func_08050B18(o+0x134,(void*)0x80fb3fc); break;
                case 2: func_08050B18(o+0x134,(void*)0x80fb42c); break;
                }
                ST(o)=2; break;
            case 5:
                func_08050B18(o+0x134,(void*)0x80fb45c);
                ST(o)=2; break;
            case 0: break;
            }
            break;
        case 2:
            if(res!=3) break;
            *(i32*)(o+0x138)=0; ST(o)=0;
            func_08050B00(o+0x134);
            break;
        case 3:
            if(res!=3) break;
            switch(KIND(o)){
            case 0: {u8 *p=o+0x134;
                switch(func_08050B7C(p)){
                case 1: func_08050B18(p,(void*)0x080fb490); ST(o)=8; break;
                case 2: func_08050B18(p,(void*)0x80fb4bc); ST(o)=6; break;
                } break;}
            case 1: {u8 *p=o+0x134;
                switch(func_08050B7C(p)){
                case 1: func_08050B18(p,(void*)0x080fb4e4); ST(o)=8; break;
                case 2: func_08050B18(p,(void*)0x80fb510); ST(o)=6; break;
                } break;}
            case 2: {u8 *p=o+0x134;
                switch(func_08050B7C(p)){
                case 1: func_08050B18(p,(void*)0x080fb53c); ST(o)=8; break;
                case 2: func_08050B18(p,(void*)0x80fb568); ST(o)=6; break;
                } break;}
            }
            break;
        case 4:
            if(res!=3) break;
            {i32 t=KIND(o);
            switch(t){
            case 0: func_08050BBC(o+0x134,(void*)0x080fb594,(void*)0x80fb294,(void*)0x80fb29c,0,0,0); ST(o)=5; break;
            case 1: func_08050BBC(o+0x134,(void*)0x080fb5b0,(void*)0x80fb294,(void*)0x80fb29c,0,0,0); ST(o)=5; break;
            case 2: func_08050BBC(o+0x134,(void*)0x080fb5b0,(void*)0x80fb294,(void*)0x80fb29c,0,0,0); ST(o)=5; break;
            }}
            break;
        case 5:
            if(res!=3) break;
            switch(KIND(o)){
            case 0: {u8 *p=o+0x134;
                switch(func_08050B7C(p)){
                case 1: func_08050B18(p,(void*)0x80fb5c4); ST(o)=7; break;
                case 2: func_08050B18(p,(void*)0x80fb4bc); ST(o)=6; break;
                } break;}
            case 1: {u8 *p=o+0x134;
                switch(func_08050B7C(p)){
                case 1: func_08050B18(p,(void*)0x80fb5f0); ST(o)=7; break;
                case 2: func_08050B18(p,(void*)0x80fb510); ST(o)=6; break;
                } break;}
            case 2: {u8 *p=o+0x134;
                switch(func_08050B7C(p)){
                case 1: func_08050B18(p,(void*)0x80fb5f0); ST(o)=7; break;
                case 2: func_08050B18(p,(void*)0x80fb568); ST(o)=6; break;
                } break;}
            }
            break;
        case 6:
            if(res==3){ ST(o)=0; func_08050B00(o+0x134); }
            break;
        case 7:
            if(res==3){
                ST(o)=9;
                func_08050B00(o+0x134);
                *(i32*)(o+20)=KIND(o); *(i32*)(o+24)=-1;
                done=1;
                {Dlg *d=dlg; i32 id=0x889; ScreenFade_StartTowardFull(&d->payload,id,1,1);}
                attach(SceneContext_GetTaskQueue(o),&dlgh);
            }
            break;
        case 8:
            if(res==3){
                *(i32*)(o+20)=KIND(o);
                *(i32*)(o+24)=*(i32*)(o+SEL(o)*4+0x3aec);
                done=1;
                {Dlg *d=dlg; i32 id=0x889; ScreenFade_StartTowardFull(&d->payload,id,1,1);}
                attach(SceneContext_GetTaskQueue(o),&dlgh);
                ST(o)=9;
            }
            break;
        case 9: break;
        }
        all.d.x=0; all.d.y=0; all.d.pal=0; all.d.tile=0; all.d.mode=0; all.d.a=0; all.d.b=0; all.d.c=0; all.d.d=0; all.d.e=0;
        if(SY(o)>=*(i16*)(*(u8**)(o+28)+14)-160) *(u8*)(o+240)=0; else *(u8*)(o+240)=1;
        if(SY(o)==0) *(u8*)(o+184)=0; else *(u8*)(o+184)=1;
        first=0; if(res==0) first=1;
        if(*(u8*)(o+0x12c)){
            if(first) func_0805E634(o+252);
            {Piece *pp=all.parts; GetFrame(pp,o+252);}
            all.d=*(Draw*)(o+0x110);
            all.d.x=*(u16*)(o+244); all.d.y=*(i32*)(o+248); all.d.mode=1;
            all.d.pal=palget(o+0x3b38); all.d.tile=tileget(o+0x3b30); all.d.e=1;
            draw(o,&all);
            AddObj(SceneContext_GetTransferQueue(o),pieceptr(&all.parts[1]),tileget(o+0x3b30),piecesize(&all.parts[1]));
        }
        if(*(u8*)(o+184)){
            if(first) func_0805E634(o+136);
            {Piece *pp=all.parts; GetFrame(pp,o+136);}
            all.d=*(Draw*)(o+156);
            all.d.x=*(u16*)(o+132); all.d.y=*(u16*)(o+134); all.d.mode=1;
            all.d.pal=palget(o+0x3b48); all.d.tile=tileget(o+0x3b40);
            draw(o,&all);
            AddObj(SceneContext_GetTransferQueue(o),pieceptr(&all.parts[1]),tileget(o+0x3b40),piecesize(&all.parts[1]));
        }
        if(*(u8*)(o+240)){
            if(first) func_0805E634(o+192);
            {Piece *pp=(Piece*)((u8*)&h[0] + 128); GetFrame(pp,o+192);}
            all.d=*(Draw*)(o+212);
            all.d.x=*(u16*)(o+188); all.d.y=*(u16*)(o+190); all.d.mode=1;
            all.d.pal=palget(o+0x3b48); all.d.tile=tileget(o+0x3b40);
            draw(o,&all);
            AddObj(SceneContext_GetTransferQueue(o),pieceptr(&all.parts[1]),tileget(o+0x3b40),piecesize(&all.parts[1]));
        }
        {i32 pk_0,pk_1,pk_2,pk_3,pk_4,pk_5,pk_6,pk_7,pk_8,pk_9,pk_10,pk_11,pk_12,pk_13,pk_14,pk_15,pk_16,pk_17,pk_18,pk_19,pk_20,pk_21,pk_22,pk_23,pk_24,pk_25,pk_26,pk_27,pk_28,pk_29,pk_30,pk_31,pk_32,pk_33,pk_34,pk_35,pk_36,pk_37,pk_38,pk_39,pk_40,pk_41,pk_42,pk_43,pk_44,pk_45,pk_46,pk_47,pk_48,pk_49,pk_50,pk_51,pk_52,pk_53,pk_54,pk_55,pk_56,pk_57,pk_58,pk_59,pk_60,pk_61,pk_62,pk_63,pk_64,pk_65,pk_66,pk_67,pk_68,pk_69,pk_70,pk_71,pk_72,pk_73,pk_74,pk_75,pk_76,pk_77,pk_78,pk_79,pk_80,pk_81,pk_82,pk_83,pk_84,pk_85,pk_86,pk_87,pk_88,pk_89,pk_90,pk_91,pk_92,pk_93,pk_94,pk_95,pk_96,pk_97,pk_98,pk_99,pk_100,pk_101,pk_102,pk_103,pk_104,pk_105,pk_106,pk_107,pk_108,pk_109,pk_110,pk_111,pk_112,pk_113,pk_114,pk_115,pk_116,pk_117,pk_118,pk_119,pk_120,pk_121,pk_122,pk_123,pk_124,pk_125,pk_126,pk_127,pk_128,pk_129,pk_130,pk_131,pk_132,pk_133,pk_134,pk_135,pk_136,pk_137,pk_138,pk_139,pk_140,pk_141,pk_142,pk_143,pk_144,pk_145,pk_146,pk_147,pk_148,pk_149,pk_150,pk_151,pk_152,pk_153,pk_154,pk_155,pk_156,pk_157,pk_158,pk_159,pk_160,pk_161,pk_162,pk_163,pk_164,pk_165,pk_166,pk_167,pk_168,pk_169,pk_170,pk_171,pk_172,pk_173,pk_174,pk_175,pk_176,pk_177,pk_178,pk_179,pk_180,pk_181,pk_182,pk_183,pk_184,pk_185,pk_186,pk_187,pk_188,pk_189,pk_190,pk_191,pk_192,pk_193,pk_194,pk_195,pk_196,pk_197,pk_198,pk_199,pk_200,pk_201,pk_202,pk_203,pk_204,pk_205,pk_206,pk_207,pk_208,pk_209,pk_210,pk_211,pk_212,pk_213,pk_214,pk_215,pk_216,pk_217,pk_218,pk_219,pk_220,pk_221,pk_222,pk_223,pk_224,pk_225,pk_226,pk_227,pk_228,pk_229,pk_230,pk_231,pk_232,pk_233,pk_234,pk_235,pk_236,pk_237,pk_238,pk_239,pk_240,pk_241,pk_242,pk_243,pk_244,pk_245,pk_246,pk_247,pk_248,pk_249,pk_250,pk_251,pk_252,pk_253,pk_254,pk_255,pk_256,pk_257,pk_258,pk_259,pk_260,pk_261,pk_262,pk_263,pk_264,pk_265,pk_266,pk_267,pk_268,pk_269,pk_270,pk_271,pk_272,pk_273,pk_274,pk_275,pk_276,pk_277,pk_278,pk_279,pk_280,pk_281,pk_282,pk_283,pk_284,pk_285,pk_286,pk_287,pk_288,pk_289,pk_290,pk_291,pk_292,pk_293,pk_294,pk_295,pk_296,pk_297,pk_298,pk_299,pk_300,pk_301,pk_302,pk_303,pk_304,pk_305,pk_306,pk_307,pk_308,pk_309,pk_310,pk_311,pk_312,pk_313,pk_314,pk_315,pk_316,pk_317,pk_318,pk_319,pk_320,pk_321,pk_322,pk_323,pk_324,pk_325,pk_326,pk_327,pk_328,pk_329,pk_330,pk_331,pk_332,pk_333,pk_334,pk_335,pk_336,pk_337,pk_338,pk_339,pk_340,pk_341,pk_342,pk_343,pk_344,pk_345,pk_346,pk_347,pk_348,pk_349,pk_350,pk_351,pk_352,pk_353,pk_354,pk_355,pk_356,pk_357,pk_358,pk_359,pk_360,pk_361,pk_362,pk_363,pk_364,pk_365,pk_366,pk_367,pk_368,pk_369,pk_370,pk_371,pk_372,pk_373,pk_374,pk_375,pk_376,pk_377,pk_378,pk_379,pk_380,pk_381,pk_382,pk_383,pk_384,pk_385,pk_386,pk_387,pk_388,pk_389,pk_390,pk_391,pk_392,pk_393,pk_394,pk_395,pk_396,pk_397,pk_398,pk_399,pk_400,pk_401,pk_402,pk_403,pk_404,pk_405,pk_406,pk_407,pk_408,pk_409,pk_410,pk_411,pk_412,pk_413,pk_414,pk_415,pk_416,pk_417,pk_418,pk_419,pk_420,pk_421,pk_422,pk_423,pk_424,pk_425,pk_426,pk_427,pk_428,pk_429,pk_430,pk_431,pk_432,pk_433,pk_434,pk_435,pk_436,pk_437,pk_438,pk_439,pk_440,pk_441,pk_442,pk_443,pk_444,pk_445,pk_446,pk_447,pk_448,pk_449,pk_450,pk_451,pk_452,pk_453,pk_454,pk_455,pk_456,pk_457,pk_458,pk_459,pk_460,pk_461,pk_462,pk_463,pk_464,pk_465,pk_466,pk_467,pk_468,pk_469,pk_470,pk_471,pk_472,pk_473,pk_474,pk_475,pk_476,pk_477,pk_478,pk_479,pk_480,pk_481,pk_482,pk_483,pk_484,pk_485,pk_486,pk_487,pk_488,pk_489,pk_490,pk_491,pk_492,pk_493,pk_494,pk_495,pk_496,pk_497,pk_498,pk_499,pk_500,pk_501,pk_502,pk_503,pk_504,pk_505,pk_506,pk_507,pk_508,pk_509,pk_510,pk_511,pk_512,pk_513,pk_514,pk_515,pk_516,pk_517,pk_518,pk_519,pk_520,pk_521,pk_522,pk_523,pk_524,pk_525,pk_526,pk_527,pk_528,pk_529,pk_530,pk_531,pk_532,pk_533,pk_534,pk_535,pk_536,pk_537,pk_538,pk_539,pk_540,pk_541,pk_542,pk_543,pk_544,pk_545,pk_546,pk_547,pk_548,pk_549,pk_550,pk_551,pk_552,pk_553,pk_554,pk_555,pk_556,pk_557,pk_558,pk_559,pk_560,pk_561,pk_562,pk_563,pk_564,pk_565,pk_566,pk_567,pk_568,pk_569,pk_570,pk_571,pk_572,pk_573,pk_574,pk_575,pk_576,pk_577,pk_578,pk_579,pk_580,pk_581,pk_582,pk_583,pk_584,pk_585,pk_586,pk_587,pk_588,pk_589,pk_590,pk_591,pk_592,pk_593,pk_594,pk_595,pk_596,pk_597,pk_598,pk_599,pk_600,pk_601,pk_602,pk_603,pk_604,pk_605,pk_606,pk_607,pk_608,pk_609,pk_610,pk_611,pk_612,pk_613,pk_614,pk_615,pk_616,pk_617,pk_618,pk_619,pk_620,pk_621,pk_622,pk_623,pk_624,pk_625,pk_626,pk_627,pk_628,pk_629,pk_630,pk_631,pk_632,pk_633,pk_634,pk_635,pk_636,pk_637,pk_638,pk_639,pk_640,pk_641,pk_642,pk_643,pk_644,pk_645,pk_646,pk_647,pk_648,pk_649,pk_650,pk_651,pk_652,pk_653,pk_654,pk_655,pk_656,pk_657,pk_658,pk_659,pk_660,pk_661,pk_662,pk_663,pk_664,pk_665,pk_666,pk_667,pk_668,pk_669,pk_670,pk_671,pk_672,pk_673,pk_674,pk_675,pk_676,pk_677,pk_678,pk_679,pk_680,pk_681,pk_682,pk_683,pk_684,pk_685,pk_686,pk_687,pk_688,pk_689,pk_690,pk_691,pk_692,pk_693,pk_694,pk_695,pk_696,pk_697,pk_698,pk_699,pk_700,pk_701,pk_702,pk_703,pk_704,pk_705,pk_706,pk_707,pk_708,pk_709,pk_710,pk_711,pk_712,pk_713,pk_714,pk_715,pk_716,pk_717,pk_718,pk_719,pk_720,pk_721,pk_722,pk_723,pk_724,pk_725,pk_726,pk_727,pk_728,pk_729,pk_730,pk_731,pk_732,pk_733,pk_734,pk_735,pk_736,pk_737,pk_738,pk_739,pk_740,pk_741,pk_742,pk_743,pk_744,pk_745,pk_746,pk_747,pk_748,pk_749,pk_750,pk_751,pk_752,pk_753,pk_754,pk_755,pk_756,pk_757,pk_758,pk_759,pk_760,pk_761,pk_762,pk_763,pk_764,pk_765,pk_766,pk_767,pk_768,pk_769,pk_770,pk_771,pk_772,pk_773,pk_774,pk_775,pk_776,pk_777,pk_778,pk_779,pk_780,pk_781,pk_782,pk_783,pk_784,pk_785,pk_786,pk_787,pk_788,pk_789,pk_790,pk_791,pk_792,pk_793,pk_794,pk_795,pk_796,pk_797,pk_798,pk_799,pk_800,pk_801,pk_802,pk_803,pk_804,pk_805,pk_806,pk_807,pk_808,pk_809,pk_810,pk_811,pk_812,pk_813,pk_814,pk_815,pk_816,pk_817,pk_818,pk_819,pk_820,pk_821,pk_822,pk_823,pk_824,pk_825,pk_826,pk_827,pk_828,pk_829,pk_830,pk_831,pk_832,pk_833,pk_834,pk_835,pk_836,pk_837,pk_838,pk_839,pk_840,pk_841,pk_842,pk_843,pk_844,pk_845,pk_846,pk_847,pk_848,pk_849,pk_850,pk_851,pk_852,pk_853,pk_854,pk_855,pk_856,pk_857,pk_858,pk_859,pk_860,pk_861,pk_862,pk_863,pk_864,pk_865,pk_866,pk_867,pk_868,pk_869,pk_870,pk_871,pk_872,pk_873,pk_874,pk_875,pk_876,pk_877,pk_878,pk_879,pk_880,pk_881,pk_882,pk_883,pk_884,pk_885,pk_886,pk_887,pk_888,pk_889,pk_890,pk_891,pk_892,pk_893,pk_894,pk_895,pk_896,pk_897,pk_898,pk_899,pk_900,pk_901,pk_902,pk_903,pk_904,pk_905,pk_906,pk_907,pk_908,pk_909,pk_910,pk_911,pk_912,pk_913,pk_914,pk_915,pk_916,pk_917,pk_918,pk_919,pk_920,pk_921,pk_922,pk_923,pk_924,pk_925,pk_926,pk_927,pk_928,pk_929,pk_930,pk_931,pk_932,pk_933,pk_934,pk_935,pk_936,pk_937,pk_938,pk_939,pk_940,pk_941,pk_942,pk_943,pk_944,pk_945,pk_946,pk_947,pk_948,pk_949,pk_950,pk_951,pk_952,pk_953,pk_954,pk_955,pk_956,pk_957,pk_958,pk_959,pk_960,pk_961,pk_962,pk_963,pk_964,pk_965,pk_966,pk_967,pk_968,pk_969,pk_970,pk_971,pk_972,pk_973,pk_974,pk_975,pk_976,pk_977,pk_978,pk_979,pk_980,pk_981,pk_982,pk_983,pk_984,pk_985,pk_986,pk_987,pk_988,pk_989,pk_990,pk_991,pk_992,pk_993,pk_994,pk_995,pk_996,pk_997,pk_998,pk_999,pk_1000,pk_1001,pk_1002,pk_1003,pk_1004,pk_1005,pk_1006,pk_1007,pk_1008,pk_1009,pk_1010,pk_1011,pk_1012,pk_1013,pk_1014,pk_1015,pk_1016,pk_1017,pk_1018,pk_1019,pk_1020,pk_1021,pk_1022,pk_1023,pk_1024,pk_1025,pk_1026,pk_1027,pk_1028,pk_1029,pk_1030,pk_1031,pk_1032,pk_1033,pk_1034,pk_1035,pk_1036,pk_1037,pk_1038,pk_1039,pk_1040,pk_1041,pk_1042,pk_1043,pk_1044,pk_1045,pk_1046,pk_1047,pk_1048,pk_1049,pk_1050,pk_1051,pk_1052,pk_1053,pk_1054,pk_1055,pk_1056,pk_1057,pk_1058,pk_1059,pk_1060,pk_1061,pk_1062,pk_1063,pk_1064,pk_1065,pk_1066,pk_1067,pk_1068,pk_1069,pk_1070,pk_1071,pk_1072,pk_1073,pk_1074,pk_1075,pk_1076,pk_1077,pk_1078,pk_1079,pk_1080,pk_1081,pk_1082,pk_1083,pk_1084,pk_1085,pk_1086,pk_1087,pk_1088,pk_1089,pk_1090,pk_1091,pk_1092,pk_1093,pk_1094,pk_1095,pk_1096,pk_1097,pk_1098,pk_1099,pk_1100,pk_1101,pk_1102,pk_1103,pk_1104,pk_1105,pk_1106,pk_1107,pk_1108,pk_1109,pk_1110,pk_1111,pk_1112,pk_1113,pk_1114,pk_1115,pk_1116,pk_1117,pk_1118,pk_1119,pk_1120,pk_1121,pk_1122,pk_1123,pk_1124,pk_1125,pk_1126,pk_1127,pk_1128,pk_1129,pk_1130,pk_1131,pk_1132,pk_1133,pk_1134,pk_1135,pk_1136,pk_1137,pk_1138,pk_1139,pk_1140,pk_1141,pk_1142,pk_1143,pk_1144,pk_1145,pk_1146,pk_1147,pk_1148,pk_1149,pk_1150,pk_1151,pk_1152,pk_1153,pk_1154,pk_1155,pk_1156,pk_1157,pk_1158,pk_1159,pk_1160,pk_1161,pk_1162,pk_1163,pk_1164,pk_1165,pk_1166,pk_1167,pk_1168,pk_1169,pk_1170,pk_1171,pk_1172,pk_1173,pk_1174,pk_1175,pk_1176,pk_1177,pk_1178,pk_1179; u32 k;
        { u32 m; u8 *list;
        for(k=0;*AtK(o+k*16,0x3924)+48<SY(o);k++);
        m=0;
        if(k<*(u32*)(o+0x3920)){ do{
            Elem *e;
            list=o+0x3920;
            e=(Elem*)(list+(k*16+4));
            if(e->a<=SY(o)+160){
                i32 tile=tileget(o+m*8+0x3b50);
                i32 pal=palget(o+m*8+0x3ba0);
                AddObj(SceneContext_GetTransferQueue(o),(void*)e->c,tile,128);
                {Vec *t=SceneContext_GetTransferQueue(o); Elem *e2=(Elem*)(list+(k*16+4)); Vec *v=t; AddPal(v,(void*)e2->d,pal,32);}
                {u8 *q=SceneContext_GetResourceQueue(o); Elem *e2=(Elem*)(list+(k*16+4));
                {i32 y=e2->a-SY(o); appendCC(q,(OutCC*)({ func_0804E8BC(e2->b,y,tile,pal,1,1,0).w; }));}}
                m++;
            }
            k++;
        }while(k<*(u32*)list); }}
        {u8 *list;
        for(k=0;*AtK(o+k*12,0x3a28)+48<SY(o);k++);
        if(k<*(u32*)(o+0x3a24)){ do{
            Ent12 *e;
            list=o+0x3a24;
            e=(Ent12*)(list+(k*12+4));
            if(e->y<=SY(o)+160){
                AddRaw(SceneContext_GetTransferQueue(o),e->p,e->dest,0x300);
            }
            k++;
        }while(k<*(u32*)list); }}}
    }
}}
}}}}}}}
}
