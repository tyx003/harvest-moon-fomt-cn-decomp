/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#define DmaTransfer_BuildCopyDescriptor func_08008F14
/* func_080C90D0 (CN 0x080C90D0, 3604 B) - ARCHIVED MATCH
 * US source: src/sub_080C96F4.c (US 0x080C96F4, 4144 B, delta 0x624)
 * CN/JP version has no RB-tree tile/pal cache; single nt counter indexes both
 * Res arrays (p+0x3a4 / p+0x3ec), no tree Insert/Delete calls, no memcpy, no
 * tile>=0&&pal>=0 check.
 *
 * The 29 unused `pdi*` locals plus swapped declaration order (i before nt) are
 * a compiler-allocation shape fix: they only shift agbcc pseudo numbering so
 * the 4 spilled RELOAD temporaries get the CN stack slots. They emit no code;
 * keep them. Found via giant.py slots/gcse/solve/pad (target regnos:
 * i -> 107, nt -> 108). vfx 0x080C90D0 3604 => MATCH 3604 bytes (85 relocs).
 */

#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u32 a,b,c,d;} Rec;
typedef struct {Rec *begin,*end,*unused,*cap;} Vec;
typedef struct Node {u8 color,pad[3];struct Node *parent,*left,*right;u32 key,value;} Node;
typedef struct {u32 unused;union{Node *n;} hu;u32 count,extra;} Tree;
typedef struct It {Node *node; struct{u8 q[3];} e[0];} It;
typedef struct {u32 key,value;struct{u8 q[3];} e[0];} Pair;
typedef struct {void *p;u16 n,pad;} Res;
typedef struct {Res r0,r1,r2,r3;} Frame;
typedef struct {i16 a,b,c,d,e;i32 f;u8 g,h;i32 i;u8 j;} Draw;
typedef struct {u32 w[2];} RetCC;
typedef struct {u32 w[2];struct{u8 q[3];} e[0];} RetB;
typedef struct {i16 x,y;i32 z;u32 tileKey,palKey;} Item;
typedef struct {u32 count;Item items[1];} ItemList;
static inline u8 Flag8(u8 *f){return f[8];}
#define LIST ((ItemList*)(p+32))
static inline Item *At(ItemList *l,u32 i){return &l->items[i];}
i32 TilePaletteManager_PalettePool_HandleToIndex(void*,i32); i32 TilePaletteManager_TilePool_ResolveHandle(void*,i32);
i32 SceneContext_GetInput(void*); Vec *SceneContext_GetTransferQueue(void*); i32 SceneContext_GetDisplayRegs(void*); u8 *SceneContext_GetResourceQueue(void*);
u32 SceneContext_GetTaskQueue(void*); i32 SceneContext_GetEvents(void*);
void DmaTransfer_BuildCopyDescriptor(Rec*,void*,i32,u16);
RetCC func_0804E8BC(i32,i32,i32,i32,i32,i32,i32);
i32 func_08050AC0(void*); i32 func_08050AC8(void*,i32,u8*,i32,u32,i32,void*);
void func_0805E634(void*); void func_0805E6E0(void*,void*,u16,Draw*);
void *func_080CFA7C(i32); void func_080CFAE4(void*); void *func_080D3378(i32);
void *func_080D314C(void*,const void*,u32);
void func_080E4C7C(Tree*,Node*);
It func_080E4E1C(Tree*,It*,Pair*);
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define W(p,o) (*(i32*)((u8*)(p)+(o)))
typedef union {i32 i;i16 h[2];} U32;
#define WU(p,o) (((U32*)((u8*)(p)+(o)))->i)
#define HF(p,o) (((struct{u8 pad[o];u16 v;}*)(p))->v)
#define WF(p,o) (((struct{u8 pad[o];i32 v;}*)(p))->v)
#define P(p,o) (*(void**)((u8*)(p)+(o)))
#define H(p,o) (*(u16*)((u8*)(p)+(o)))
#define B(p,o) (*((u8*)(p)+(o)))
static inline Rec *MakeUpload(Rec *e,void *s,i32 d,i32 z){DmaTransfer_BuildCopyDescriptor(e,s,d,z);return e;}
static inline void *ResP(Res *r){return r->p;}
static inline u32 ResSize(Res *r){return r->p?r->n:0;}
static inline const u32 *Max(const u32 *a,const u32 *b){if(*a<*b)return b;return a;}
static inline void *Allocate(u32 bytes){void *p=func_080CFA7C(bytes);if(p==0)p=func_080D3378(bytes);return p;}
static inline Rec *AllocElems(u32 n){return n!=0?(Rec*)Allocate(n*16):0;}
static inline Rec *UCopy(Rec *first,Rec *last,Rec *result){for(;first!=last;first++,result++){if(result!=0)*result=*first;}return result;}
static inline Rec *UFillN(u32 n,Rec *first,const Rec *x){for(;n!=0;n--,first++){if(first!=0)*first=*x;}return first;}
static inline void Destroy(Rec *first,Rec *last){for(;first!=last;first++){}}
static inline void Deallocate(Rec *p){if(p!=0)func_080CFAE4(p);}
static inline void FillInsert(Vec *v,Rec *pos,u32 n,const Rec *x){u32 old_size=v->end-v->begin;u32 len=old_size+*Max(&old_size,&n);Rec *new_start=AllocElems(len);Rec *new_finish;new_finish=new_start;new_finish=UCopy(v->begin,pos,new_finish);if(n==1){if(new_finish!=0)*new_finish=*x;new_finish++;}else new_finish=UFillN(n,new_finish,x);{Rec *l=v->end;Destroy(v->begin,l);}Deallocate(v->begin);{Rec *ec=new_start+len;v->begin=new_start;v->end=new_finish;v->cap=ec;}}
static inline u32 FillInsertZ(Vec *v,Rec *pos,u32 n,const Rec *x){u32 old_size=v->end-v->begin;u32 len=old_size+*Max(&old_size,&n);Rec *new_start=AllocElems(len);Rec *new_finish;new_finish=new_start;new_finish=UCopy(v->begin,pos,new_finish);if(n==1){if(new_finish!=0)*new_finish=*x;new_finish++;}else new_finish=UFillN(n,new_finish,x);{Rec *l=v->end;Destroy(v->begin,l);}Deallocate(v->begin);{Rec *ec=new_start+len;v->begin=new_start;v->end=new_finish;v->cap=ec;return HZ(ec);}}
static inline void PushBack(Vec *v,const Rec *x){if(v->end!=v->cap){if(v->end!=0)*v->end=*x;v->end++;}else FillInsert(v,v->end,1,x);}
static inline void PushC(Rec *r,Vec *v0,void *p,u32 val,u32 n,i32 base){Vec*v=v0;PushBack(v,MakeUpload(r,p,(val<<5)+base,n));}
static inline void PushK(Rec *r,Vec *v0,u32 *key,u32 val,u32 n,i32 base){Vec*v=v0;void*pk=(void*)*key;PushBack(v,MakeUpload(r,pk,(val<<5)+base,n));}

#define PUSHK(r,v0,pp,val,n,base,CNT) {Vec*v=v0;void*pk=pp;const Rec*x=MakeUpload(r,pk,((val)<<5)+base,n);if(v->end!=v->cap){if(v->end!=0)*v->end=*x;v->end++;}else{CNT+=FillInsertZ(v,v->end,1,x);}}
static inline Draw *init(Draw *p){u8 z=0;p->a=0;p->b=0;p->c=0;p->d=0;p->e=0;p->f=0;p->g=z;p->h=z;p->i=0;p->j=z;return p;}
static inline void PushSprite(u8 *list,const RetCC *v){u32 n=*list;if(n<=127){u8 *dst=list+(n*8+4);*(u32*)dst=v->w[0];*(u16*)(dst+4)=*(u16*)&v->w[1];*list=n+1;}}
static inline void PushSpriteV(u8 *list,RetCC v){u32 n=*list;if(n<=127){u8 *dst=list+(n*8+4);*(u32*)dst=v.w[0];*(u16*)(dst+4)=v.w[1];*list=n+1;}}
static inline void PushSpriteA(u8 *list,RetCC v){u32 n=*list;if(n<=127){u8 *dst=list+(n*8+4);*(u32*)dst=v.w[0];*(u16*)(dst+4)=*(u16*)&v.w[1];*list=n+1;}}
static inline void PushSpriteB(u8 *list,RetB v){u32 n=*list;if(n<=127){u8 *dst=list+(n*8+4);*(u32*)dst=v.w[0];*(u16*)(dst+4)=v.w[1];*list=n+1;}}
static inline void PushSpriteC(u8 *list,RetB v){u32 n=*list;if(n<=127){u8 *dst=list+(n*8+4);*(u32*)dst=v.w[0];*(u16*)(dst+4)=*(u16*)&v.w[1];*list=n+1;}}
#define SPR ((RetB(*)(i32,i32,i32,i32,i32,i32,i32))func_0804E8BC)
#define SPRO ((void(*)(RetCC*,i32,i32,i32,i32,i32,i32,i32))func_0804E8BC)
static inline void PushSpriteK(u8 *list,const RetCC v){u32 n=*list;if(n<=127){u8 *dst=list+(n*8+4);*(u32*)dst=v.w[0];*(u16*)(dst+4)=v.w[1];*list=n+1;}}
static inline void PushSpriteL(u8 *list,const RetCC v){u32 n=*list;if(n<=127){u8 *dst=list+(n*8+4);*(u32*)dst=v.w[0];*(u16*)(dst+4)=*(u16*)&v.w[1];*list=n+1;}}
static inline i32 TileIdx(u8 *s){return TilePaletteManager_TilePool_ResolveHandle(s,W(s,4));}
static inline i32 PalIdx(u8 *s){return TilePaletteManager_PalettePool_HandleToIndex(s,W(s,4));}
#define TILE(sl) TileIdx(sl)
#define PAL(sl) PalIdx(sl)
#define HS(p,o) (*(i16*)((u8*)(p)+(o)))
static inline void InitTree(Tree *t){Node *h;t->hu.n=0;h=Allocate(24);t->hu.n=h;t->count=0;t->extra=0;h->color=0;h->parent=0;t->hu.n->left=t->hu.n;t->hu.n->right=t->hu.n;}
static inline void DestroyTree(Tree *t){if(t->count){func_080E4C7C(t,t->hu.n->parent);t->hu.n->left=t->hu.n;t->hu.n->parent=0;t->hu.n->right=t->hu.n;t->count=0;}if(t->hu.n)func_080CFAE4(t->hu.n);}
static inline void LowerBound(It *out,Tree *t,const u32 *k){Node *y=t->hu.n;Node *x=y->parent;while(x){u8 c=0;if(x->key<*k)c=1;if(!c){y=x;x=x->left;}else x=x->right;}out->node=y;}
static inline It LowerBoundV(Tree *t,const u32 *k){It r;Node *y=t->hu.n;Node *x=y->parent;while(x){u8 c=0;if(x->key<*k)c=1;if(!c){y=x;x=x->left;}else x=x->right;}return (It){y};}
static inline void LowerBoundE(It *out,Tree *t,const u32 *k,Node **enp){Node *y=t->hu.n;Node *x=y->parent;*enp=y;while(x){u8 c=0;if(x->key<*k)c=1;if(!c){y=x;x=x->left;}else x=x->right;}out->node=y;}
static inline It LowerBoundVE(Tree *t,const u32 *k,Node **enp){It r;Node *y=t->hu.n;Node *x=y->parent;*enp=y;while(x){u8 c=0;if(x->key<*k)c=1;if(!c){y=x;x=x->left;}else x=x->right;}return (It){y};}
static inline It End(Tree *t){return (It){t->hu.n};}
static inline It Insert(Tree *t,Pair v,It pos){return func_080E4E1C(t,&pos,&v);}
static inline u8 ItEq(Node *a,Node *b){u8 r=0;if(a==b)r=1;return r;}
static inline u8 ItEqP(const It *a,const It *b){u8 r=0;if(a->node==b->node)r=1;return r;}
static inline Pair MakePair(u32 k,i32 v){Pair r;Pair *q=&r;r.key=k;r.value=v;func_080D314C(q,q,8);return r;}
static inline void MakeP(Pair *q,u32 k,i32 v){q->key=k;q->value=v;func_080D314C(q,q,8);}
static inline It InsertH(Tree *t,It hint,const u32 *key,const i32 *cnt){Pair v;Pair r;It pos;{Pair *q=(Pair*)((u8*)&r+HZ(hint.node));r.key=*key;r.value=*cnt;func_080D314C(&r,q,8);}v.key=r.key;v.value=r.value;pos=hint;return func_080E4E1C(t,&pos,&v);}
static inline It InsertH1(Tree *t,It hint,const u32 *key,const i32 *cnt){Pair v;Pair r;It pos;It x;{Pair *q=(Pair*)((u8*)&r+HZ(hint.node));r.key=*key;r.value=*cnt;func_080D314C(&r,q,8);}v.key=r.key;v.value=r.value;pos=hint;return func_080E4E1C(t,&pos,&v);}
static inline void InitTreeP(Tree *t){Node *h;Node **hp=&t->hu.n;u32 *xp=&t->extra;*hp=0;h=Allocate(24);t->hu.n=h;t->count=0;*xp=0;h->color=0;h->parent=0;t->hu.n->left=t->hu.n;t->hu.n->right=t->hu.n;}
#define CACHE(RES,T,KEY,CNT,OFF,GET,NN,BASE,INS,it,DECL,STMT,EX) {u32 key=KEY;u8 ins;DECL It e;Node *en;STMT;ins=0;{e.node=en;} if((ItEqP(&it,&e)||key<it.node->key)&&CNT+EX<=8){ins=1;} if(ins){  {int d_;{int e_;INS(T,it,&key,&CNT);}}  {Rec r;Rec*rp=&r;RES=GET(p+(OFF)+CNT*8);{PUSHK(rp,SceneContext_GetTransferQueue(p),(void*)key,RES,NN,BASE,CNT)}}  CNT++; }else{  RES=GET(p+(OFF)+it.node->value*8); }}
static inline Frame GetFrame(u8 *o,u32 off,u8 *a){void *root=P(a,0);void *vt=P(root,0);u32 idx=H(a,0xc);u8 **pp=(u8**)(o+off+4);idx*=4;return ((Frame (*)(void*,u32))P(vt,0x10))(root,H(*pp,idx));}
#define DRAWPART(BASE,PALO,TILEO,MODE,TICK) DRAWX((BASE)+8,(BASE)+28,H(p,BASE),bv,PALO,TILEO,MODE,TICK,i32 bv;,bv=W(p,(BASE)+4);)
#define DRAWB(O,PALO,TILEO,MODE,TICK) DRAWX((O)+8,(O)+28,H(p,(O)+4),H(p,(O)+6),PALO,TILEO,MODE,TICK,,)
#define DRAWX(AN,CP,AV,BV,PALO,TILEO,MODE,TICK,DECL,PRE) {Frame frame;Rec r;u8 *tl;DECL\
 if(TICK)func_0805E634(p+(AN));\
 frame=GetFrame(p,AN,p+(AN));\
 draw=*(Draw*)(p+(CP));draw.a=AV;PRE draw.b=BV;draw.e=MODE;\
 draw.c=PAL(p+(PALO));tl=p+(TILEO);draw.d=TILE(tl);draw.j=1;\
 {void *root=SceneContext_GetResourceQueue(p);void *q0=frame.r0.p;void *qq=q0;u16 m=0;if(qq)m=frame.r0.n;func_0805E6E0(root,qq,m,&draw);}\
 {Vec*v=SceneContext_GetTransferQueue(p);void*p1=ResP(&frame.r1);u32 val=TILE(tl);PushC(&r,v,p1,val,ResSize(&frame.r1),(MEM_VRAM + 0x10000));}}
void func_080C90D0(u8 *p){
 i32 tick;
 tick=1;
 {u8 *list=SceneContext_GetResourceQueue(p);i32 tile=TILE(p+0x354);i32 pal=PAL(p+0x35c);PushSprite(list,(RetCC*)({func_0804E8BC(16,4,tile,pal,0,tick,0).w;}));}
 {u8 *dlg=p+0x348;W(p,0x34c)=func_08050AC0(dlg);
 {i32 a=SceneContext_GetInput(p);u8 *list=SceneContext_GetResourceQueue(p);i32 c=SceneContext_GetDisplayRegs(p);u32 b=SceneContext_GetTaskQueue(p);i32 d=SceneContext_GetEvents(p);u8 *t24=p+24;
 W(p,0x350)=func_08050AC8(dlg,a,list,c,b,d,t24);}}
 tick=0;if(W(p,0x350)==3&&!Flag8(p+0x684))tick=1;
    {/*LISTBEGIN*/
  if(LIST->count){
i32 pdi0; i32 pdi1; i32 pdi2; i32 pdi3; i32 pdi4; i32 pdi5; i32 pdi6; i32 pdi7; i32 pdi8; i32 pdi9; i32 pdi10; i32 pdi11; i32 pdi12; i32 pdi13; i32 pdi14; i32 pdi15; i32 pdi16; i32 pdi17; i32 pdi18; i32 pdi19; i32 pdi20; i32 pdi21; i32 pdi22; i32 pdi23; i32 pdi24; i32 pdi25; i32 pdi26; i32 pdi27; i32 pdi28; u32 i=0;i32 nt;i32 tile,pal;
   while(At(LIST,i)->x+8<HS(p,12)){i++;if(i>=LIST->count)break;}
   nt=0;
   for(;i<LIST->count;i++){
    Rec r;
    if(At(LIST,i)->x>HS(p,12)+104)continue;
     tile=TILE(p+0x3a4+nt*8);pal=PAL(p+0x3ec+nt*8);
     {Vec*v=SceneContext_GetTransferQueue(p);PushK(&r,v,&At(LIST,i)->tileKey,tile,128,(MEM_VRAM + 0x10000));}
     {Vec*v=SceneContext_GetTransferQueue(p);PushK(&r,v,&At(LIST,i)->palKey,pal,32,(MEM_PALETTE + 0x200));}
     {u8 *list=SceneContext_GetResourceQueue(p);PushSprite(list,(RetCC*)({func_0804E8BC(At(LIST,i)->z,At(LIST,i)->x-HS(p,12),tile,pal,2,1,0).w;}));}
     nt++;
    }
  }
/*LISTEND*/}
 {Draw draw;
 init(&draw);
 if(HS(p,12)>=HS(P(p,28),14)-160)B(p,0x5d0)=0;else B(p,0x5d0)=1;
 if(HS(p,12)==0)B(p,0x598)=0;else B(p,0x598)=1;
 {u8 *f=p+0x684;
 if(B(f,8)){B(p,0x608)=1;B(p,0x640)=1;HF(p,0x5d4)=(W(f,16)+2)*8;HF(p,0x5d6)=W(p,0x648)-8;HF(p,0x60c)=(W(f,16)+2)*8;HF(p,0x60e)=W(p,0x648)+8;}
 else{B(p,0x608)=0;B(p,0x640)=0;}}
 if(B(p,0x67c))DRAWPART(0x644,0x36c,0x364,1,tick)
 if(B(p,0x598))DRAWB(0x560,0x384,0x374,1,tick)
 if(B(p,0x5d0))DRAWB(0x598,0x384,0x37c,1,tick)
 if(B(p,0x640))DRAWB(0x608,0x39c,0x394,0,1)
 if(B(p,0x608))DRAWB(0x5d0,0x39c,0x38c,0,1)
 }
}
