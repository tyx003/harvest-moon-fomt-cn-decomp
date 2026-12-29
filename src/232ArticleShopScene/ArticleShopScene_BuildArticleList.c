#include "prelude.h"
#undef EC
extern u8 D_080E4E68[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u16 a,b,c,d,e; u32 f; u8 g,h; u32 i; u8 j;} AnimParams;
typedef struct {void *res; u16 *frames; u32 x; u16 seq; u8 pad[6]; AnimParams p; u8 end;} IconAnim;
typedef struct {i32 id,value;} ArticleRecord;
typedef struct {u32 data[12];} ResourceData;
typedef struct {u32 a;u16 b;} CoordPair;
typedef struct {CoordPair a,b,c,d;} AnimFrame;
typedef struct {i16 y; i32 mode,x,z;} ListEntry;
typedef struct {u32 n;ListEntry entries[40];} EntryVector;
typedef struct {u8 pad[12];i16 selected;u8 pad2[14];void *window;u32 n;ListEntry entries[40];u32 count;u32 ids[232];i32 delay;} ArticleMenu;
extern u8 D_083ED9FC[],D_084D95B4[];
extern i32 D_080FE184[][2];
void func_0805E410(void*,void*); void func_0805E568(void*,void*,i32,i32); void func_0805E5A4(void*,u16); void func_0800DF30(void*,i32); u16 func_0800DF64(void*); void func_08075A30(void*); void func_08075A14(void*,i16); void func_08075A80(void*,i16); void func_080D314C(void*,void*,i32); void func_0804EB50(i32,void*,i32,i32,i32); void func_0804E81C(void*,i32,i32,i32,i32,i32);
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
static inline void CopyRecord(ArticleRecord *d, ArticleRecord *s){*d=*s;}
static inline void ClearAnimParams(AnimParams *p){p->a=0;p->b=0;p->c=0;p->d=0;p->e=0;p->f=0;p->g=0;p->h=0;p->i=0;p->j=0;}
static inline void InitAnim(IconAnim *a,ResourceData *r){func_0805E568(a,r,0,256);ClearAnimParams(&a->p);a->end=0;}
static inline u8 **EntryTable(u8 *a){return (u8**)(a+4);}
static inline u32 EntryIndex(u8 *a){return *(u16*)(a+12);}
static inline u16 GetFrameEntry(u8 *a,u32 i){u8 **t=EntryTable(a);u32 off=i*4;return *(u16*)(*t+off);}
#define GET_FRAME(a) ({void *_q=(a)->res;void **_vt=*(void***)_q;u32 _id;AnimFrame *_o;((void(*)(AnimFrame*,void*,u32))_vt[4])(_o,_q,(_id=GetFrameEntry((u8*)(a),EntryIndex((u8*)(a))),_o=(AnimFrame*)((u8*)&entry+(((u32)(u16)(u32)(_id))>>16)+152),_id));})
static inline void AppendEntry(ArticleMenu *m,ListEntry *e){EntryVector *v;ListEntry *p;v=(EntryVector*)&m->n;if(v->n<40){p=(ListEntry*)((u8*)v+(v->n*16+4));if(p)*p=*e;v->n++;}}
static inline void InitPair(CoordPair *p){p->a=0;p->b=0;}
static inline void ClearEntryVec(ArticleMenu *m,EntryVector *v){ListEntry *first,*last,*end,*it;u32 n;u32 z;first=m->entries;last=(ListEntry*)((u8*)v+(m->n*16+4));z=0;end=last;it=first;do{n=*(volatile u32*)&v->n;}while(0);if(it!=end)do it++;while(it!=end);it=first;end=last;v->n=n-(end-it)+z;}
// Builds the article-selection list in a menu: each row gets its article icon
// (or a special icon for id 10) and its price text, then resets the cursor.
void func_080809E0(ArticleMenu *menu){
ListEntry entry; ResourceData icons; i16 iconPos[2]; IconAnim iconAnim; AnimFrame iconFrame; AnimFrame frameTmp; ResourceData specialRes; i16 specialPos[2]; IconAnim specialAnim; i32 article; ArticleRecord rec; i32 rowY; u32 idx; u32 *ids; u32 *countPtr; u32 vecAddr;
entry.mode=16;rowY=4;func_0805E410(&icons,D_083ED9FC);iconPos[0]=0;iconPos[1]=0;InitAnim(&iconAnim,&icons);
InitPair(&iconFrame.a);InitPair(&iconFrame.b);InitPair(&iconFrame.c);InitPair(&iconFrame.d);func_08075A30(menu->window);
vecAddr=(u32)menu;vecAddr+=32;ClearEntryVec(menu,(EntryVector*)vecAddr);
idx=0;if(idx<menu->count)do{u32 *idPtr=(u32*)(((u8*)menu+idx*4)+680);entry.y=rowY*8;CopyRecord(&rec,(void *)&D_080FE184[*idPtr]);countPtr=(u32*)((u8*)menu+676);
if(rec.id!=10){func_0800DF30(&article,rec.id);{u16 imageSeq;imageSeq=func_0800DF64(&article);func_0805E5A4(&iconAnim,imageSeq);}
{AnimFrame *frameOut=&frameTmp;GET_FRAME(&iconAnim);func_080D314C(frameOut,frameOut,32);iconFrame=*frameOut;}entry.x=*(volatile u32*)&iconFrame.b.a;entry.z=*(volatile u32*)&iconFrame.c.a;AppendEntry(menu,&entry);
}else{func_0805E410(&specialRes,D_084D95B4);specialPos[0]=0;specialPos[1]=0;InitAnim(&specialAnim,&specialRes);
GET_FRAME(&specialAnim);func_080D314C(&frameTmp,&frameTmp,32);iconFrame=frameTmp;entry.x=*(volatile u32*)&iconFrame.b.a;entry.z=*(volatile u32*)&iconFrame.c.a;AppendEntry(menu,&entry);specialRes.data[0]=(u32)D_080E4E68;}
{u8 *tiles=*(u8 **)((u8*)menu->window+24);u8 *tileDst=tiles+rowY*64+50;func_0804EB50(rec.value,tileDst,160,0,32);}
{i32 width;do{width=32;}while(0);func_0804E81C(*(u8 **)((u8*)menu->window+24)+rowY*64+52,32,2,2,0,width);}rowY+=2;idx++;}while(idx<*countPtr);
menu->selected=0;menu->delay=40;func_08075A14(menu->window,menu->selected);func_08075A80(menu->window,(rowY+8)*8);icons.data[0]=(u32)D_080E4E68;vecAddr=0;
}
