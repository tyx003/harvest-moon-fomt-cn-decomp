#include "prelude.h"
#undef EC
extern u8 D_080E4E68[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
extern u8 D_086678FC[],D_080E4E68[];
typedef struct {i32 id,a,n,b,type;} Row856;
extern Row856 D_080FF53C[];
void func_0805E410(void*,void*);void *func_0805E568(u8*,u8*,i32,i32);void func_0805E5A4(void*,u16);
void func_0800DF30(void*,i32);u16 func_0800DF64(void*);void func_0800DB0C(void*,i32);u16 func_0800DB40(void*);
void func_0804E81C(void*,u16,i32,i32,i32,i32);void func_0804EB50(i32,void*,i32,i32,i32);
void func_080D336C(void*,void*,u16,void*);void func_080D314C(void*,void*,i32);
typedef struct {u16 a,b,c,d,e,pad;u32 f;u8 g,h;u16 pad2;u32 i;u8 j;} Part856;
typedef struct {i32 value;i16 frac;} Fixed856;
typedef struct {Fixed856 a,b,c,d;} Rect856;
typedef struct {i16 y,pad;i32 h,w,x;} Rec856;
static inline void reset856(Part856*p,u32 z,u8 zb){p->a=z;p->b=z;p->c=z;p->d=z;p->e=z;p->f=z;p->g=zb;p->h=zb;p->i=z;p->j=zb;}
static inline void sprite856(u8 *p,u8*r,u32 z){func_0805E568(p,r,0,256);reset856((Part856*)(p+20),z,0);p[48]=0;}
static inline Fixed856 *fix856(Fixed856*p,u32 z){p->value=z;p->frac=z;return p;}
static inline void rect856(Rect856*p,u32 z){fix856(&p->a,z);fix856(&p->b,z);fix856(&p->c,z);fix856(&p->d,z);}
static inline void pair856(u16*p,u32 z){p[0]=z;p[1]=z;}
typedef struct{volatile u32 count;Rec856 a[40];} Vec856;
static inline Rec856* end856(Vec856*v){return (Rec856*)((u8*)v+(v->count*16+4));}
static inline void erase856(Vec856*v,Rec856*first,Rec856*last){Rec856*it,*stop;u32 n;stop=last;it=first;n=v->count;while(it!=stop)it++;v->count=n-(last-first);}
static inline u32 item856(u8*p,i32 off){u8*base;base=p+0x2A4;return *(u32*)(base+off);}
typedef struct{u32 count;u32 ids[40];} Ids856;
#define IDS(p) ((Ids856*)((p)+0x2A4))
static inline u32 at856(Ids856*s,u32 i){return s->ids[i];}
static inline u32 cnt856(Ids856*s){return s->count;}
static inline u32 rd856(Ids856*s,i32 off){return *(u32*)((u8*)s+off);}
static inline void push856(Rec856*d,u8*b){Rec856*val;val=(Rec856*)(b-184);if(d)*d=*val;}
/* Draw a row of inventory icons on the item-list panel: for each listed item build
 * its sprite and animation, queue the icon and count onto the tilemap, and append
 * its row record to the UI object's vector. */
i32 func_080851B8(u8*ui){
 struct{Row856 row;Rec856 rec;u8 resource[48];u16 pos[2];u8 sprite[52];Rect856 rect,tmp;} work;u8 itemStack[2];
 i32 y;u32 index;i32 tileId;Rec856 *rectOut;i32 offset;u32 itemId;Rec856 *begin,*end,*it,*dst;u32 count;u8*map;u16 animSeq;Fixed856 *a,*b,*c;Rec856*outRec; u32 zero;u32 cv;u8 zeroByte[1];
 y=4;{Rec856 *first,*last,*end,*it; i32 n; i32 z; cv=(u32)ui; cv+=32; first=(Rec856 *)(ui+36); last=(Rec856 *)((u8 *)cv+((*(i32 *)(ui+32)<<4)+4)); z=0; end=last; it=first; do{n=*(volatile i32 *)cv;}while(0); if(it!=end) do it++; while(it!=end); it=first; end=last; *(i32 *)cv=n-(end-it)+z;}
 index=0;
 if(index<cnt856(IDS(ui))){zeroByte[0]=0;do{offset=index*4+4;
 {u32 baseOff=0x2A4; itemId=*(u32*)(ui+baseOff+offset);}work.row=*(Row856*)(itemId*20+(u32)D_080FF53C);tileId=itemId*24+208;
 if(work.row.type==0||work.row.type==2){
 rectOut=&work.rec;zero=0;rectOut->h=16;{u8*text=(u8*)(HZ(index)+(u32)work.resource);func_0805E410(text,(u8*)0x083ED9FC);pair856(work.pos,zero);func_0805E568((u8*)(HZ(ui)+(u32)work.sprite),text,0,256);}reset856((Part856*)(work.sprite+20),zero,zeroByte[0]);work.sprite[48]=zeroByte[0];rect856(&work.rect,zero);
 rectOut->y=y*8;
 if(work.row.type==0){func_0800DF30(itemStack,work.row.id);animSeq=func_0800DF64(itemStack);}
 else{func_0800DB0C(itemStack+1,work.row.id);animSeq=func_0800DB40(itemStack+1);}
 {u8*sprite=work.sprite;func_0805E5A4(sprite,animSeq);
 {void*model=*(void**)sprite;void*vtable=*(void**)model;u16 frameValue;{u32 k=*(u16*)(sprite+12)*4;frameValue=*(u16*)(*(u8**)(work.sprite+4)+k);}(*(void(**)(void*,void*,i32))((u8*)vtable+16))((void*)(HZ(y)+(u32)&work.tmp),model,frameValue);}}
 func_080D314C(&work.tmp,&work.tmp,32);work.rect=work.tmp;{Fixed856*pb=&work.rect.b,*pc=&work.rect.c;outRec=&work.rec;outRec->w=pb->value;outRec->x=pc->value;}
 {Vec856*vec;u32 vecCount;Rec856*dest;vec=(Vec856*)(ui+32);vecCount=*(u32*)(ui+32);if(vecCount<40){dest=(Rec856*)((u8*)vec+(vecCount*16+4));push856(dest,itemStack);(*(u32*)(ui+32))++;}}
 *(void**)work.resource=D_080E4E68;
 }
 {u8*tilemap=*(u8**)(*(u8**)(ui+28)+24);func_0804E81C(tilemap+y*64+4,(u16)tileId,12,2,0,32);}
 if(rd856(IDS(ui),offset)<=6){{u8*d=*(u8**)(*(u8**)(ui+28)+24)+y*64+50;func_0804EB50(work.row.n+HZ(y),d,160,0,32);}func_0804E81C(*(u8**)(*(u8**)(ui+28)+24)+y*64+52,32,2,2,0,32);}
 y+=2;index++;
 }while(index<cnt856(IDS(ui)));}
 cv=0;return y;
}
