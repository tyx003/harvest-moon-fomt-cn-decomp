/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#include <new>
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" {
}
extern "C" void DmaTransfer_BuildCopyDescriptor(void *, const void *, u32, u32);
struct Elem { Elem(const void *src,u32 dst,u32 n){ DmaTransfer_BuildCopyDescriptor(this,src,dst,n); } i32 a, b, c, d; ~Elem() {} };
struct Size { Size() {} Size(u32 x, u32 y) : w(x), h(y) {} i16 w, h; };
extern "C" {
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; } Vec;
extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *func_080D3378(i32);

static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) {
    void *p = func_080CFA7C(bytes);
    if (p == 0) { p = func_080D3378(bytes); }
    return p;
}
static inline Elem *AllocElems(u32 n) { return n != 0 ? (Elem *)Allocate(n * 16) : 0; }
static inline Elem *UCopy(Elem *first, Elem *last, Elem *result) {
    for (; first != last; first++, result++) {
        if (result != 0) { *result = *first; }
    }
    return result;
}
static inline Elem *UFillN(u32 n, Elem *first, const Elem *x) {
    for (; n != 0; n--, first++) {
        if (first != 0) { *first = *x; }
    }
    return first;
}
static inline void Destroy(Elem *first, Elem *last) {
    for (; first != last; first++) { }
}
static inline void Deallocate(Elem *p) { if (p != 0) { func_080CFAE4(p); } }

static inline void FillInsert(Vec *v, Elem *pos, u32 n, const Elem *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    Elem *new_start = AllocElems(len);
    Elem *new_finish;
    new_finish = new_start;
    new_finish = UCopy(v->begin, pos, new_finish);
    if (n == 1) {
        if (new_finish != 0) { *new_finish = *x; }
        new_finish++;
    } else {
        new_finish = UFillN(n, new_finish, x);
    }
    { Elem *l = v->end; Destroy(v->begin, l); }
    Deallocate(v->begin);
    { Elem *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; }
}

static inline void PushBack(Vec *v, const Elem &xr) { const Elem *x=&xr;
    if (v->end != v->cap) {
        if (v->end != 0) { *v->end = *x; }
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}




}


extern "C" {
#define Field(p,T,o) (*(T*)((u8*)(p)+(o)))
extern void *func_0807685C(void *,void *,void *,i32,const void *);
extern Vec *SceneContext_GetTransferQueue(void *);
extern void func_0804E5C8(Size,void *,u32);
extern void func_0804E718(Size,void *,u32,void *,const void *);
extern u32 D_080E6E98[];
static inline u8 *Acc(u8 *base, unsigned int offset) { return base + offset; }
static inline void Fill82(u8 *self, u32 off) { func_0804E5C8(Size(6, 2), self + off, 0); }
static inline void Draw22(u8 *self, u32 off, const void *text) { func_0804E718(Size(2, 2), self + off, 0, 0, text); }
static inline void Draw62(u8 *self, u32 off, const void *text) { func_0804E718(Size(2, 2), self + off, 0, 0, text); }
static inline void Draw82(u8 *self, u32 off, const void *text) { func_0804E718(Size(6, 2), self + off, 0, 0, text); }
#define UPLOAD(buf, dst, bytes) { u32 n; n = bytes; PushBack(q, Elem(buf, dst, n)); }
#define UPLOADK(buf, dst, bytes) { const void *b; b = buf; PushBack(q, Elem(b, dst, bytes)); }
void *func_08062BE0(u8 *const object,void *owner,void *state,i32 mode,const void *text) {
 func_0807685C(object,owner,state,mode,text);
 Field(object,u32*,0x5B4)=D_080E6E98;
 i32 i=15;do{i--;}while(i!=-1);
 Vec *q=SceneContext_GetTransferQueue(Field(object,void*,0));
 Fill82(object,0x5BC);
 Draw82(object,0x5BC,(void*)0x080FB144); UPLOAD(Acc(object,0x5BC),(MEM_VRAM + 0x700),0x180);
 Draw82(object,0x740,(void*)0x080FB14C); UPLOAD(Acc(object,0x740),(MEM_VRAM + 0x880),0x180);
 Fill82(object,0x8C4);
 Draw82(object,0x8C4,(void*)0x080FB154); UPLOAD(Acc(object,0x8C4),(MEM_VRAM + 0xA00),0x180);
 Draw62(object,0xA48,(void*)0x080FB15C); UPLOAD(Acc(object,0xA48),(MEM_VRAM + 0xB80),0x80);
 Draw62(object,0xACC,(void*)0x080FB160); UPLOAD(Acc(object,0xACC),(MEM_VRAM + 0xC00),0x80);
 Draw62(object,0xB50,(void*)0x080FB164); UPLOAD(Acc(object,0xB50),(MEM_VRAM + 0xC80),0x80);
 Draw62(object,0xBD4,(void*)0x080FB168); UPLOAD(Acc(object,0xBD4),(MEM_VRAM + 0xD00),0x80);
 Draw22(object,0xC58,(void*)0x080FB16C); UPLOAD(Acc(object,0xC58),(MEM_VRAM + 0xD80),0x80);
 Draw22(object,0xCDC,(void*)0x080FB170); UPLOAD(Acc(object,0xCDC),(MEM_VRAM + 0xE00),0x80);
 UPLOADK((void*)0x084D7918,(MEM_VRAM + 0xE80),0x80);
 UPLOADK((void*)0x084D7998,(MEM_PALETTE + 0x20),0x20);
 UPLOADK((void*)0x084D84F8,(MEM_VRAM + 0xF00),0x20);
 UPLOADK((void*)0x084D8578,(MEM_PALETTE + 0x40),0x20);
  i=100; i=101; i=102; i=103; i=104; i=105; i=106; i=107; i=108; i=109; i=110; i=111; i=112; i=113; i=114; i=115; i=116; i=117; i=118; i=119; i=120; i=121; i=122; i=123; i=124; i=125; i=126; i=127; i=128; i=129; i=130; i=131; i=132; i=133; i=134; i=135; i=136; i=137; i=138; i=139; i=140; i=141; i=142; i=143; i=144; i=145; i=146; i=147; i=148; i=149; i=150; i=151; i=152; i=153; i=154; i=155; i=156; i=157; i=158; i=159; i=160; i=161; i=162; i=163; i=164; i=165; i=166; i=167; i=168; i=169; i=170; i=171; i=172; i=173; i=174; i=175; i=176; i=177; i=178; i=179; i=180; i=181; i=182; i=183; i=184; i=185; i=186; i=187; i=188; i=189; i=190; i=191; i=192; i=193; i=194; i=195; i=196; i=197; i=198; i=199; i=200; i=201; i=202; i=203; i=204; i=205; i=206; i=207; i=208; i=209; i=210; i=211; i=212; i=213; i=214; i=215;
    return object;
}
}
