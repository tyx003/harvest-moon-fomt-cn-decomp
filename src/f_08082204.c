/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
void func_0804E5C8(u32 size, void *dest, u32 color);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i16 a; i32 b,c,d; } Upload826;
typedef struct { Upload826 *begin,*end; i32 unused; Upload826 *cap; } Vec826;
typedef struct { i32 id,text,value,kind,extra; } Row826;
typedef struct { u16 x,y; } Size826;
extern Row826 D_080FE6A0[];
extern u8 D_083ED9FC[], D_084D94D8[], D_084D5354[], D_084DB100[];
void func_08075A30(void *);
void func_08075A14(void *,i16);
void func_08075A80(void *,i16);
void func_0804EB50(i32,void *,i32,i32,i32);
void func_0804E81C(void *,u32,i32,i32,i32,i32);
void func_0804E780(Size826,void *,i32,i32,i32,i32,i32);
Vec826 *SceneContext_GetTransferQueue(void *);
void DmaTransfer_BuildCopyDescriptor(Upload826 *,void *,i32,i32);
void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void *);
void func_0800DB0C(void *,i32);
u16 func_0800DB40(void *);
void func_0800DF30(void *,i32);
u16 func_0800DF64(void *);
void func_08081DDC(void *,u16,i32,i32,void *);
void func_08081EC4(void *,i32,i32,i32);
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) {
    void *p = func_080CFA7C(bytes);
    if (p == 0) { p = func_080D3378(bytes); }
    return p;
}
static inline Upload826 *AllocElems(u32 n) { return n != 0 ? (Upload826 *)Allocate(n * 16) : 0; }
static inline Upload826 *UCopy(Upload826 *first, Upload826 *last, Upload826 *result) {
    for (; first != last; first++, result++) {
        if (result != 0) { *result = *first; }
    }
    return result;
}
static inline Upload826 *UFillN(u32 n, Upload826 *first, const Upload826 *x) {
    for (; n != 0; n--, first++) {
        if (first != 0) { *first = *x; }
    }
    return first;
}
static inline void Destroy(Upload826 *first, Upload826 *last) {
    for (; first != last; first++) { }
}
static inline void Deallocate(Upload826 *p) { if (p != 0) { func_080CFAE4(p); } }

static inline void FillInsert(Vec826 *v, Upload826 *pos, u32 n, const Upload826 *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    Upload826 *new_start = AllocElems(len);
    Upload826 *new_finish;
    new_finish = new_start;
    new_finish = UCopy(v->begin, pos, new_finish);
    if (n == 1) {
        if (new_finish != 0) { *new_finish = *x; }
        new_finish++;
    } else {
        new_finish = UFillN(n, new_finish, x);
    }
    { Upload826 *l = v->end; Destroy(v->begin, l); }
    Deallocate(v->begin);
    { u32 cap = len * 16; cap += (u32)new_start; v->begin = new_start; v->end = new_finish; v->cap = (Upload826 *)cap; }
}

static inline void PushBack(Vec826 *v, const Upload826 *x, u32 n) {
    if (v->end != v->cap) {
        if (v->end != 0) { *v->end = *x; }
        v->end++;
    } else {
        FillInsert(v, v->end, n, x);
    }
}


static inline void Clear826(u8 *v) {
 Upload826 *first,*last,*end,*it; i32 n; i32 z;
 first=(Upload826 *)(v+4); last=(Upload826 *)(v+(*(i32 *)v*16+4)); z=0; end=last; it=first; n=*(volatile i32 *)v;
 if(it!=end) do it++; while(it!=end);
 it=first; end=last; *(i32 *)v=n-(end-it)+z;
}
static inline Size826 *SizeInit826(Size826 *s) {s->x=24;s->y=2;return s;}
static inline Size826 *SizeInitWH(Size826 *s,u16 w,u16 h) {s->x=w;s->y=h;return s;}
static inline i32 *Slot826(u8 *p,u32 i) {u8 *q=p+i*4;return (i32 *)(q+0x2a8);}
static inline Size826 *SizeW826(Size826 *s,u16 w){s->x=w;s->y=2;return s;}
static inline void ClearRow826(u8 *o,i32 *slot,u32 off){ Size826 s; u8 *b=(u8*)(*slot*0x604+(u32)o); b+=off; func_0804E5C8(*(u32*)SizeInitWH(&s,24,2),b+4,0); }
static inline void PrintRow826(u8 *o,i32 *slot,Row826 *en,u32 off){ Size826 s; u8 *b=(u8*)(*slot*0x604+(u32)o); i32 name; i32 one; b+=off; name=en->text; one=1; func_0804E780(*SizeInitWH(&s,24,2),b+4,0,0,name,0,one); }
static inline Upload826 *MakeUpload826(Upload826 *e,void *src,i32 dst,i32 size){ DmaTransfer_BuildCopyDescriptor(e,src,dst,size); return e; }
void func_08082204(u8 *obj)
{
 Row826 row; Upload826 upload; Upload826 *up;
 Size826 size1,size2;
 struct {u8 t,a;} bytes;
  i32 y;   i32 pdi0; i32 pdi1; i32 pdi2; i32 pdi3; i32 pdi4; i32 pdi5; i32 pdi6; i32 pdi7; i32 pdi8; i32 pdi9; i32 pdi10; i32 pdi11; i32 pdi12; i32 pdi13; i32 pdi14; i32 pdi15; i32 pdi16; i32 pdi17; i32 pdi18; i32 pdi19; i32 pdi20; i32 pdi21; i32 pdi22; i32 pdi23; i32 pdi24; i32 pdi25; i32 pdi26; i32 pdi27; i32 pdi28; i32 pdi29; i32 pdi30; i32 pdi31; i32 pdi32; i32 pdi33; i32 pdi34; i32 pdi35; i32 pdi36; i32 pdi37; i32 pdi38; i32 pdi39; i32 pdi40; i32 pdi41; i32 pdi42; i32 pdi43; i32 pdi44; i32 pdi45; u32 i; i32 tile;

 i32 *slot;
 u8 *buffer;
 u8 *base,*end,*p;
 i32 count;
 Vec826 *v;
 u32 c; i32 off; i32 one; i32 d1,d2;
 y=4; off=0x6ac;
 func_08075A30(*(void **)(obj+28));
 {Upload826 *first,*last,*end,*it; i32 n; i32 z;
 c=(u32)obj; c+=32;
 first=(Upload826 *)(obj+36); last=(Upload826 *)((u8 *)c+((*(i32 *)(obj+32)<<4)+4)); z=0; end=last; it=first; do{n=*(volatile i32 *)c;}while(0);
 if(it!=end) do it++; while(it!=end);
 it=first; end=last; *(i32 *)c=n-(end-it)+z;}
 for(i=0;i<*(u32 *)(obj+0x2a4);y+=2,i++) {
 base=(u8*)(i*4+(u32)obj); slot=(i32 *)(base+0x2a8);
 {Row826 *r=D_080FE6A0+*slot; row=*r;}
 tile=*slot*48+208;
 if(row.kind==1) {
 {u8*m=*(u8 **)(*(u8 **)(obj+28)+24); u8 *a=m+(y<<6)+50; func_0804EB50(row.value,a,160,0,32);}
 func_0804E81C(*(u8 **)(*(u8 **)(obj+28)+24)+(y<<6)+52,32,2,2,0,32);
 } else {
 ClearRow826(obj,slot,off);d1=tile^y;d2=d1^i;d1=d2^tile;d2=d1^y;d1=d2^i;d2=d1^tile;d1=d2^y;d2=d1^i;d1=d2^tile;d2=d1^y;d1=d2^i;d2=d1^tile;
 PrintRow826(obj,slot,&row,off);
 { Vec826 *t=SceneContext_GetTransferQueue(obj); u8 *src; { u8 *b=(u8*)(*slot*0x604+(u32)obj); b+=off; src=b+4; } v=t;
 do{up=MakeUpload826(&upload,src,(tile<<5)+MEM_VRAM,0x600);}while(0); PushBack(v,up,1); }
 if(row.kind==0) func_0804E81C(*(u8 **)(*(u8 **)(obj+28)+24)+(y<<6)+4,(u16)tile,24,2,0,32);
 else func_0804E81C(*(u8 **)(*(u8 **)(obj+28)+24)+(y<<6)+8,(u16)tile,24,2,0,32);
 }
 switch(row.kind) {
 case 1:func_0800DB0C(&bytes.t,row.id);func_08081DDC(obj,func_0800DB40(&bytes.t),16,y*8,D_083ED9FC);break;
 case 2:func_0800DF30(&bytes.a,row.id);func_08081DDC(obj,func_0800DF64(&bytes.a),16,y*8,D_083ED9FC);break;
 case 3:
 if(row.id==4) func_08081DDC(obj,0,16,y*8,D_084D94D8);
 if(row.id==5) func_08081DDC(obj,0,16,y*8,D_084D5354);
 if(row.id==6) func_08081DDC(obj,0,16,y*8,D_084DB100);
 break;
 case 0:
 func_08081EC4(obj,0,2,y);func_08081EC4(obj,8,4,y);func_08081EC4(obj,16,6,y);
 func_08081EC4(obj,24,8,y);func_08081EC4(obj,32,10,y);func_08081EC4(obj,40,12,y);break;
 }
 }
 ((struct {u8 pad[12]; i16 v;} *)obj)->v=0;*(i32 *)(obj+0x648)=40;
 func_08075A14(*(void **)(obj+28),*(i16 *)(obj+12));
 func_08075A80(*(void **)(obj+28),(y+8)*8);
 c=0;
    }
