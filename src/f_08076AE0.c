/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetResourceQueue func_08008928
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i32 a,b,c,d; } Transfer;
typedef struct { Transfer *start,*end,*unused,*limit; } Transfers;
typedef struct { i16 x,pad; i32 image,tiles,palette; } Entry;
typedef struct { Entry *start,*end,*unused,*limit; } Entries;
typedef struct { i32 root,child; u8 pad[0x588]; i16 scroll,pad2; Entries sprites,transfers; } Scene;
Transfers *SceneContext_GetTransferQueue(i32);
u8 *SceneContext_GetResourceQueue(i32);
void DmaTransfer_BuildCopyDescriptor(Transfer*,i32,i32,i32);
void func_0804E8BC(void*,i32,i32,i32,i32,i32,i32,i32);
void func_080758E4(i32,i16);
void *func_080CFA7C(i32);
void *func_080D3378(i32);
void func_080CFAE4(void*);
static inline const u32 *LargerCount(const u32 *a, const u32 *b) { if (*a < *b) return b; return a; }
static inline void *AllocateTransferStorage(u32 bytes) {
 void *p=func_080CFA7C(bytes);
 if(p==0) p=func_080D3378(bytes);
 return p;
}
static inline Transfer *AllocateTransfers(u32 n) {return n != 0 ? (Transfer *)AllocateTransferStorage(n*16):0;}
static inline Transfer *CopyTransfers(Transfer *first,Transfer *last,Transfer *result) {
 for(;first!=last;first++,result++){if(result!=0)*result=*first;}
 return result;
}
static inline Transfer *FillTransfers(u32 n,Transfer *first,const Transfer *x) {
 for(;n!=0;n--,first++){if(first!=0)*first=*x;}
 return first;
}
static inline void DestroyTransfers(Transfer *first,Transfer *last){for(;first!=last;first++){}}
static inline void FreeTransferStorage(Transfer *p){if(p!=0)func_080CFAE4(p);}
static inline void GrowAndInsertTransfers(Transfers *v,Transfer *pos,u32 n,const Transfer *x){
 u32 old_size=v->end-v->start;
 u32 len=old_size+*LargerCount(&old_size,&n);
 Transfer *new_start=AllocateTransfers(len);
 Transfer *new_finish;
 new_finish=new_start;
 new_finish=CopyTransfers(((volatile Transfers*)v)->start,pos,new_finish);
 if(n==1){if(new_finish!=0)*new_finish=*x;new_finish++;}
 else new_finish=FillTransfers(n,new_finish,x);
 {Transfer *l=v->end;DestroyTransfers(v->start,l);}
 FreeTransferStorage(v->start);
 {Transfer *ec=new_start+len;v->start=new_start;v->end=new_finish;v->limit=ec;}
}
static inline void append(Transfers *v,Transfer *x){
 if(v->end!=v->limit){if(v->end!=0)*v->end=*x;v->end++;}
 else GrowAndInsertTransfers(v,v->end,1,x);
}
static inline void AppendSprite(u8 *out, void *sprite) {
 u32 n = *out;
 if (n <= 127) {
  u8 *dst = out + (n * 8 + 4);
  *(u32 *)dst = *(u32 *)sprite;
  *(u16 *)(dst + 4) = *(u16 *)((u8 *)sprite + 4);
  *out = n + 1;
 }
}
static inline u32 EntriesSize(Entries *v) { return (u32)(v->end - v->start); }
i32 func_08076AE0(Scene *s) {
 Transfer t;
 struct {u32 a;u16 b,c;} sprite;
 i32 pdi0; i32 pdi1; i32 pdi2; i32 pdi3; i32 pdi4; i32 pdi5; i32 pdi6; i32 pdi7; i32 pdi8; i32 pdi9; i32 pdi10; i32 pdi11; i32 pdi12; i32 pdi13; i32 pdi14; i32 pdi15; i32 pdi16; i32 pdi17; i32 pdi18; i32 pdi19; i32 pdi20; i32 pdi21; i32 pdi22; i32 pdi23; i32 pdi24; i32 pdi25; i32 pdi26; i32 pdi27; i32 pdi28; i32 pdi29; i32 pdi30; i32 pdi31; i32 pdi32; i32 pdi33; i32 pdi34; i32 pdi35; i32 pdi36; i32 pdi37; i32 pdi38; i32 pdi39; i32 pdi40; i32 pdi41; i32 pdi42; i32 pdi43; i32 pdi44; i32 pdi45; i32 pdi46; i32 pdi47; i32 pdi48; i32 pdi49; i32 pdi50; i32 pdi51; i32 pdi52; u32 i;
 i32 pdtile0; i32 pdtile1; i32 pdtile2; i32 pdtile3; i32 pdtile4; i32 pdtile5; i32 pdtile6; i32 pdtile7; i32 pdtile8; i32 pdtile9; i32 pdtile10; i32 pdtile11; i32 pdtile12; i32 pdtile13; i32 pdtile14; i32 pdtile15; i32 pdtile16; i32 pdtile17; i32 pdtile18; i32 pdtile19; i32 pdtile20; i32 pdtile21; i32 pdtile22; i32 pdtile23; i32 pdtile24; i32 pdtile25; i32 pdtile26; i32 pdtile27; i32 pdtile28; i32 pdtile29; i32 pdtile30; i32 pdtile31; i32 pdtile32; i32 pdtile33; i32 pdtile34; i32 pdtile35; i32 pdtile36; i32 pdtile37; i32 pdtile38; i32 pdtile39; i32 pdtile40; i32 pdtile41; i32 pdtile42; i32 pdtile43; i32 pdtile44; i32 pdtile45; i32 pdtile46; i32 pdtile47; i32 pdtile48; i32 pdtile49; i32 pdtile50; i32 pdtile51; i32 pdtile52; i32 pdtile53; i32 pdtile54; i32 pdtile55; i32 pdtile56; i32 pdtile57; i32 pdtile58; i32 pdtile59; i32 pdtile60; i32 pdtile61; i32 pdtile62; i32 pdtile63; i32 pdtile64; i32 pdtile65; i32 pdtile66; i32 pdtile67; i32 pdtile68; i32 pdtile69; i32 pdtile70; i32 pdtile71; i32 pdtile72; i32 pdtile73; i32 pdtile74; i32 pdtile75; i32 pdtile76; i32 pdtile77; i32 pdtile78; i32 pdtile79; i32 pdtile80; i32 pdtile81; i32 pdtile82; i32 pdtile83; i32 pdtile84; i32 pdtile85; i32 pdtile86; i32 pdtile87; i32 pdtile88; i32 pdtile89; i32 pdtile90; i32 pdtile91; i32 pdtile92; i32 pdtile93; i32 pdtile94; i32 pdtile95; i32 pdtile96; i32 pdtile97; i32 pdtile98; i32 pdtile99; i32 pdtile100; i32 pdtile101; i32 pdtile102; i32 pdtile103; i32 pdtile104; i32 pdtile105; i32 pdtile106; i32 pdtile107; i32 pdtile108; i32 pdtile109; i32 pdtile110; i32 pdtile111; i32 pdtile112; i32 pdtile113; i32 pdtile114; i32 pdtile115; i32 pdtile116; i32 pdtile117; i32 pdtile118; i32 pdtile119; i32 pdtile120; i32 pdtile121; i32 pdtile122; i32 pdtile123; i32 pdtile124; i32 pdtile125; i32 pdtile126; i32 pdtile127; i32 pdtile128; i32 pdtile129; i32 pdtile130; i32 pdtile131; i32 pdtile132; i32 pdtile133; i32 pdtile134; i32 pdtile135; i32 pdtile136; i32 pdtile137; i32 pdtile138; i32 pdtile139; i32 pdtile140; i32 pdtile141; i32 pdtile142; i32 pdtile143; i32 pdtile144; i32 pdtile145; i32 pdtile146; i32 pdtile147; i32 pdtile148; i32 pdtile149; i32 pdtile150; i32 pdtile151; i32 pdtile152; i32 pdtile153; i32 pdtile154; i32 pdtile155; i32 pdtile156; i32 pdtile157; i32 pdtile158; i32 pdtile159; i32 pdtile160; i32 pdtile161; i32 pdtile162; i32 pdtile163; i32 pdtile164; i32 pdtile165; i32 pdtile166; i32 pdtile167; i32 pdtile168; i32 pdtile169; i32 pdtile170; i32 pdtile171; i32 pdtile172; i32 pdtile173; i32 pdtile174; i32 pdtile175; i32 pdtile176; i32 pdtile177; i32 pdtile178; i32 pdtile179; i32 pdtile180; i32 pdtile181; i32 pdtile182; i32 pdtile183; i32 pdtile184; i32 pdtile185; i32 pdtile186; i32 pdtile187; i32 pdtile188; i32 pdtile189; i32 pdtile190; i32 pdtile191; i32 pdtile192; i32 pdtile193; i32 pdtile194; i32 pdtile195; i32 pdtile196; i32 pdtile197; i32 pdtile198; i32 pdtile199; i32 pdtile200; i32 pdtile201; i32 pdtile202; i32 pdtile203; i32 pdtile204; i32 pdtile205; i32 pdtile206; i32 pdtile207; i32 pdtile208; i32 pdtile209; i32 pdtile210; i32 pdtile211; i32 pdtile212; i32 pdtile213; i32 pdtile214; i32 pdtile215; i32 pdtile216; i32 pdtile217; i32 pdtile218; i32 pdtile219; i32 pdtile220; i32 pdtile221; i32 pdtile222; i32 pdtile223; i32 pdtile224; i32 pdtile225; i32 pdtile226; i32 pdtile227; i32 pdtile228; i32 pdtile229; i32 pdtile230; i32 pdtile231; i32 pdtile232; i32 pdtile233; i32 pdtile234; i32 pdtile235; i32 pdt_fix; i32 tile;
 Entries *sprites;
 i32 n,pal;
 Entry *p,*p2;
 Transfers *v;
 u8 *out;
 i=0;{Entries *v0=&s->sprites;Entry *end=v0->end;u32 count;p=v0->start;count=end-p;while(count!=0 && p->x+48<s->scroll) {p++;i++;}}
 tile=0;
 for(;i<EntriesSize(&s->sprites);i++) {
  sprites=&s->sprites;
  {Entry *st=sprites->start; if(*(i16*)((u32)st+(i<<4))>s->scroll+160)continue;}
  n=tile*4+32;pal=tile+2;
  {Transfers *q=SceneContext_GetTransferQueue(s->root); Entry *e=sprites->start+i; v=q; DmaTransfer_BuildCopyDescriptor(&t,e->tiles,(n<<5)+(MEM_VRAM + 0x10000),128); append(v,&t);}
  {Transfers *q=SceneContext_GetTransferQueue(s->root); Entry *e=sprites->start+i; v=q; DmaTransfer_BuildCopyDescriptor(&t,e->palette,(pal<<5)+(MEM_PALETTE + 0x200),32); append(v,&t);}
  out=SceneContext_GetResourceQueue(s->root);
  {Entry *st=sprites->start; i32 dx=*(i16*)((u32)st+(i<<4))-s->scroll; func_0804E8BC(&sprite,sprites->start[i].image,dx,n,pal,1,1,0);}
  AppendSprite(out, &sprite);
  tile++;
 }
 i=0;{Entries *v1=&s->transfers;Entry *end=v1->end;u32 count;p2=v1->start;count=end-p2;if(i<count) {while(i<count && p2->x+48<s->scroll) {p2++;i++;}
  for(;i<EntriesSize(&s->transfers);i++) {
   Entries *transfers=&s->transfers;
   {Entry *st=transfers->start; if(*(i16*)((u32)st+(i<<4))>s->scroll+160)continue;}
   {Transfers *q=SceneContext_GetTransferQueue(s->root); Entry *e=transfers->start+i; v=q; DmaTransfer_BuildCopyDescriptor(&t,e->image,e->tiles,e->palette); append(v,&t);}
  }
 }}
 func_080758E4(s->child,s->scroll);
 return 1 + (((u32)(u16)(u32)i)>>16);
}
