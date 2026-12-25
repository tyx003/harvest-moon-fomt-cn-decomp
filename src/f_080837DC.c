/* HMcn semantic names: generated ABI aliases */
#define GameState_GetFlagBit1 func_08010E30
#include "prelude.h"
#undef EC
extern u8 D_080E4E68[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct Row83 {u16 y,pad;u32 mode,a,b;} Row83;
typedef struct Rows83 {u32 count;Row83 rows[40];} Rows83;
typedef struct Ids83 {u32 count;u32 ids[40];} Ids83;
typedef struct Info83 {u32 words[5];} Info83;
typedef struct Asset83 {u32 words[12];} Asset83;
typedef struct Anim83 {void *obj;u16 *table;u32 a;u16 index;u8 pad[6];} Anim83;
typedef struct {u32 w;u16 h;} Ent83;
typedef struct Data83 {Ent83 e[4];} Data83;
typedef struct Fields83 {u16 a,b,c,d,e;u32 f;u8 g,h;u32 i;u8 j;} Fields83;
typedef struct Frame83 {Row83 row;Asset83 asset;u16 pos[2];Anim83 anim;Fields83 fields;volatile u8 flag;Data83 data;Info83 info;Data83 tmp;u8 key0,key1;} Frame83;
extern Info83 D_080FF084[];extern u8 D_083ED9FC[];
u32 func_08009B00(void*);u32 func_0800BEF4(u8*);u32 func_0800BF64(void*);u32 func_0800C540(u8*);u32 func_0800CE44(u8*);u32 GameState_GetFlagBit1(void*);
void func_0800DF30(void*,i32);u16 func_0800DF64(u8*);
void func_0804EB50(i32,i16*,u32,i32,i32);
void func_0804E81C(u16*,u16,u32,u32,u16,i32);
void *func_0805E410(void*,u8*);void *func_0805E568(u8*,u8*,i32,i32);void func_0805E5A4(void*,i32);void func_080D33E8(void*,void*,i32);
static inline u32 *idEnd83(Ids83 *v){return (u32*)((u8*)v+(v->count*4+4));}
static inline void idPush83(Ids83*v,u32 id){u32 *p;if(v->count<40){p=idEnd83(v);if(p)*p=id;v->count++;}}
static inline Row83 *rowEnd83(Rows83*v){return (Row83*)((u8*)v+(v->count*16+4));}
static inline void rowPush83(Rows83*v,Row83 *src){Row83 *p;if(v->count<40){p=rowEnd83(v);if(p)*p=*src;v->count++;}}
static inline void idPushQ(Ids83*v,u32 id){u32 *p;if(v->count<40){p=idEnd83(v);if(p)*p=id;do{v->count++;}while(0);}}
static inline void idPush83b(Ids83*v,Ids83*w,u32 id){u32 *p;if(v->count<40){p=(u32*)((u8*)w+(v->count*4+4));if(p)*p=id;v->count++;}}
static inline void idPushActor83(u8*p,u32 id){Ids83*v;v=(Ids83*)(p+0x2a4);idPush83(v,id);}
static inline void resetIds83(u8*p){Ids83*v;u32*first,*last;u32 n;v=(Ids83*)(p+0x2a4);first=(u32*)((u8*)p+0x2a8);n=(*(volatile u32*)&v->count)*4+4;last=(u32*)((u8*)v+n);v->count-=last-first;{Ids83 *w=(Ids83*)((u8*)v+(((u32)(u16)v->count)>>16));idPush83b(v,w,0);}}
void func_080D314C(void*,void*,i32);
static inline void InitSub(u8 *a,u8 *b){func_0805E568(b,a,0,256);}
static inline void initp83(Ent83*e){e->w=0;e->h=0;}
i32 func_080837DC(u8 *p){
u32 *count; Info83 *info; Row83 row;Asset83 asset;u16 pos[2];Anim83 anim;Fields83 fields;volatile u8 flag;Data83 data;Info83 info0;Data83 tmp;u8 keys[2];Rows83 *rows;u32 cnt;Row83 *it,*end;u8 *rb;u32 i,id,c;u32 line;u32 off;u8 *key;u8 zb;u32 zw;Data83 *tp;u32 x;u32 t;
resetIds83(p);
if(func_08009B00(*(u8**)(p+8)+20)==999)idPushActor83(p,1);
if(func_0800BEF4(*(u8**)(p+8)+500)==0)idPushActor83(p,2);
else if(func_0800BEF4(*(u8**)(p+8)+500)==1)idPushActor83(p,3);
else if(!(u8)func_0800BF64(*(u8**)(p+8)+500))idPushActor83(p,4);
if(func_0800C540(*(u8**)(p+8)+1040)==0)idPushActor83(p,5);
if(func_0800CE44(*(u8**)(p+8)+1520)==0)idPushActor83(p,6);
if(!(u8)GameState_GetFlagBit1(*(void**)(p+8)))idPushActor83(p,7);
if(func_0800BEF4(*(u8**)(p+8)+500)==2){{u32 o1=0x2a4;idPushQ((Ids83*)(p+o1),8);}{u32 o2=0x2a4;idPushQ((Ids83*)(p+o2),9);}{u32 o3=0x2a4;idPushQ((Ids83*)(p+o3),10);}}
row.mode=16;func_0805E410(&asset,D_083ED9FC);pos[0]=0;pos[1]=0;zb=0;zw=0;InitSub((u8*)&asset,(u8*)&anim);
{Fields83*pfl;pfl=&fields;pfl->a=zw;pfl->b=zw;pfl->c=zw;pfl->d=zw;pfl->e=zw;pfl->f=zw;pfl->g=zb;pfl->h=zb;pfl->i=zw;pfl->j=zb;}
flag=zb;
initp83(&data.e[0]);initp83(&data.e[1]);initp83(&data.e[2]);initp83(&data.e[3]);
line=4;{Row83 *start,*endp,*q,*stop;u32 old;u32 z;u32 *nv;cnt=(u32)p;cnt+=32;start=(Row83*)(p+36);endp=(Row83*)((u8*)cnt+(((*(u32*)(p+32))<<4)+4));z=0;nv=(u32*)cnt;do{do{stop=endp;}while(0);}while(0);rb=(u8*)cnt;{Row83 *f;u32 hz=((u32)(u16)(u32)(p))>>16;f=start;if(hz){f=(Row83*)cnt;}q=f;}do{do{old=*nv;}while(0);if(q!=stop){do{q++;}while(q!=stop);}q=start;}while(0);stop=endp;*(u32*)cnt=(old-(stop-q))+z;}
i=0;
if(i<((Ids83*)(p+0x2a4))->count){
 info=&info0;
 do{
  count=(u32*)(p+0x2a4);
  id=((Ids83*)(p+0x2a4))->ids[i];
  *info=*(Info83*)((u8*)D_080FF084+id*20);
  if(id<=1){
   {u8 *d=*(u8**)(*(u8**)(p+28)+24); d+=line*64; d+=50; func_0804EB50(info->words[1],(i16*)d,160,0,32);}
   func_0804E81C((u16*)(*(u8**)(*(u8**)(p+28)+24)+line*64+52),32,2,2,0,32);
   {u16 s0;if(((Ids83*)(p+0x2a4))->ids[i]==0){key=&keys[0];func_0800DF30(key,89);s0=func_0800DF64(key);}else{key=&keys[1];func_0800DF30(key,90);s0=func_0800DF64(key);}
   {Anim83 *bp;void *m;void *vt;u16 val;void *out;u16 s=s0;bp=&anim;
   func_0805E5A4(bp,s);
   m=anim.obj;vt=*(void**)m;val=*(u16*)(*(u8*volatile*)&anim.table+((u32)bp->index<<2));
   out=&tmp;(*(void(**)(void*,void*,i32))((u8*)vt+0x10))(out,m,val);out=&data;func_080D314C(&tmp,&tmp,sizeof(*(Data83*)out));data=tmp;}}
   row.y=line*8;row.a=(*(data.e+1)).w;row.b=(*(&data.e[2])).w;if(*(u32*)(p+32)<=39){Row83 *dst=(Row83*)(rb+(*(u32*)(p+32)*16+4));if(dst)*dst=row;++*(u32*)(p+32);}
  }else{u16 a=id*36; func_0804E81C((u16*)(*(u8**)(*(u8**)(p+28)+24)+line*64+4),(u16)(a+208),18,2,0,32);}
  line+=2;i++;
 }while(i<*count);
}
asset.words[0]=(u32)D_080E4E68;cnt=0;return line;
}
