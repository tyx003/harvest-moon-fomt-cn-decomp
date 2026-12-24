/* HMcn semantic names: generated ABI aliases */
#define EntryName_ProfileConfirmBuildGraphics func_080052E8
#include "prelude.h"
#include "gbaio.h"

typedef struct { i16 a; i32 b, c, d; } Elem;
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; } Vec;
extern "C" {
void *sub_080D0228(u32);
void sub_080D0290(void *);
void *sub_080D3C0C(u32);
void BuildDmaTransfer(void *, void *, u32, u32);
Vec *GetTransferQueue(void *);
u16 *GetDisplayRegs(void *);
i32 GetSceneInput(void *);
i32 GetSceneResQueue(void *);
void *GetSceneTaskQueue(void *);
i32 GetSceneEvents(void *);
void UpdateDialogWindow(i32, i32, i32, u16 *, void *, i32, void *);
void CopyMemoryDma3(u32, u32, u32);
void FillMemoryDma3(i32, u32, u32);
void sub_0804E7B4(u32, void *, u32);
void sub_0804E904(u32, void *, i32, i32, void *);
void sub_08051334(u32, i32, i32, i32, i32, i32, i32);
extern u32 D_080F9FBC, D_080F9FC0, D_080F9FC4;
extern u8 D_080E89A4[], D_080E89B4[], D_080E89C4[], D_080E89D4[];
}

static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) {
    void *p = sub_080D0228(bytes);
    if (p == 0) { p = sub_080D3C0C(bytes); }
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
static inline void Deallocate(Elem *p) { if (p != 0) { sub_080D0290(p); } }

static inline void FillInsert(Vec *v, Elem *pos, u32 n, const Elem *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    Elem *new_start = AllocElems(len);
    Elem *new_finish;
    new_finish = new_start;
    new_finish = UCopy(((volatile Vec *)v)->begin, pos, new_finish);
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

static inline void PushBack(Vec *v, const Elem *x) {
    if (v->end != v->cap) {
        if (v->end != 0) { lblV: *v->end = *x; }
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}

static inline void QueueDst(Vec *v, Elem *e0, u8 *src, u32 dst, u32 size) { Elem *e; BuildDmaTransfer(e0, src, dst, size); size = 0; e = e0; PushBack(v, e); }
static inline void QueueDst2(Vec *v, Elem *e0, u8 *src, u32 off, u32 idx, u32 size) { Elem *e; BuildDmaTransfer(e0, src, MEM_VRAM + off + idx, size); size = 0; e = e0; PushBack(v, e); }
typedef struct { u16 x, y; } Size;
static inline Size *MkSize(Size *s, u16 x, u16 y) { s->x = x; s->y = y; return s; }
static inline u8 *AddOff(u8 *p, u32 a, u32 b) { u8 *q = p + a; return q + b; }

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define SETR(off, val) { u16 *r = GetDisplayRegs(p); u16 *t = &l.value; *t = (val); r[(off) / 2] = *t; }

extern "C" void EntryName_ProfileConfirmBuildGraphics(u8 *p)
{
    Size s1, s2, s3, s4, s5, s6, s7;
    i32 zero;
    u32 i, j;
    i32 pdsz0; i32 pdsz1; i32 pdsz2; i32 pdsz3; i32 pdsz4; i32 pdsz5; i32 pdsz6; i32 pdsz7; i32 pdsz8; i32 pdsz9; i32 pdsz10; i32 pdsz11; i32 pdsz12; i32 pdsz13; i32 pdsz14; i32 pdsz15; i32 pdsz16; i32 pdsz17; i32 pdsz18; i32 pdsz19; i32 pdsz20; i32 pdsz21; i32 pdsz22; i32 pdsz23; i32 pdsz24; i32 pdsz25; i32 pdsz26; i32 pdsz27; i32 pdsz28; i32 pdsz29; i32 pdsz30; i32 pdsz31; i32 pdsz32; i32 pdsz33; i32 pdsz34; i32 pdsz35; i32 pdsz36; i32 pdsz37; i32 pdsz38; i32 pdsz39; i32 pdsz40; i32 pdsz41; i32 pdsz42; i32 pdsz43; i32 pdsz44; i32 pdsz45; i32 pdsz46; i32 pdsz47; i32 pdsz48; i32 pdsz49; i32 pdsz50; i32 pdsz51; i32 pdsz52; i32 pdsz53; i32 pdsz54; i32 pdsz55; i32 pdsz56; i32 pdsz57; i32 pdsz58; i32 pdsz59; i32 pdsz60; i32 pdsz61; i32 pdsz62; i32 pdsz63; i32 pdsz64; i32 pdsz65; i32 pdsz66; i32 pdsz67; i32 pdsz68; i32 pdsz69; i32 pdsz70; i32 pdsz71; i32 pdsz72; i32 pdsz73; i32 pdsz74; i32 pdsz75; i32 pdsz76; i32 pdsz77; i32 pdsz78; i32 pdsz79; i32 pdsz80; i32 pdsz81; i32 pdsz82; i32 pdsz83; i32 pdsz84; i32 pdsz85; i32 pdsz86; i32 pdsz87; i32 pdsz88; i32 pdsz89; i32 pdsz90; i32 pdsz91; i32 pdsz92; i32 pdsz93; i32 pdsz94; i32 pdsz95; i32 pdsz96; i32 pdsz97; i32 pdsz98; i32 pdsz99; i32 pdsz100; i32 pdsz101; i32 pdsz102; i32 pdsz103; i32 pdsz104; i32 pdsz105; i32 pdsz106; i32 pdsz107; i32 pdsz108; i32 pdsz109; i32 pdsz110; i32 pdsz111; i32 pdsz112; i32 pdsz113; i32 pdsz114; i32 pdsz115; i32 pdsz116; i32 pdsz117; i32 pdsz118; i32 pdsz119; i32 pdsz120; i32 pdsz121; i32 pdsz122; i32 pdsz123; i32 pdsz124; i32 pdsz125; i32 pdsz126; i32 pdsz127; i32 pdsz128; i32 pdsz129; i32 pdsz130; i32 pdsz131; i32 pdsz132; i32 pdsz133; i32 pdsz134; i32 pdsz135; i32 pdsz136; i32 pdsz137; i32 pdsz138; i32 pdsz139; i32 pdsz140; i32 pdsz141; i32 pdsz142; i32 pdsz143; i32 pdsz144; i32 pdsz145; i32 pdsz146; i32 pdsz147; i32 pdsz148; i32 pdsz149; i32 pdsz150; i32 pdsz151; i32 pdsz152; i32 pdsz153; i32 pdsz154; i32 pdsz155; i32 pdsz156; i32 pdsz157; i32 pdsz158; i32 pdsz159; i32 pdsz160; i32 pdsz161; i32 pdsz162; i32 pdsz163; i32 pdsz164; i32 pdsz165; i32 pdsz166; i32 pdsz167; i32 pdsz168; i32 pdsz169; i32 pdsz170; i32 pdsz171; i32 pdsz172; i32 pdsz173; i32 pdsz174; i32 pdsz175; i32 pdsz176; i32 pdsz177; i32 pdsz178; i32 pdsz179; i32 pdsz180; i32 pdsz181; i32 pdsz182; i32 pdsz183; i32 pdsz184; i32 pdsz185; i32 pdsz186; i32 pdsz187; i32 pdsz188; i32 pdsz189; i32 pdsz190; i32 pdsz191; i32 pdsz192; i32 pdsz193; i32 pdsz194; i32 pdsz195; i32 pdsz196; i32 pdsz197; i32 pdsz198; i32 pdsz199; i32 pdsz200; i32 pdsz201; i32 pdsz202; i32 pdsz203; i32 pdsz204; i32 pdsz205; i32 pdsz206; i32 pdsz207; i32 pdsz208; i32 pdsz209; i32 pdsz210; i32 pdsz211; i32 pdsz212; i32 pdsz213; i32 pdsz214; i32 pdsz215; i32 pdsz216; i32 pdsz217; i32 pdsz218; i32 pdsz219; i32 pdsz220; i32 pdsz221; i32 pdsz222; i32 pdsz223; i32 pdsz224; i32 pdsz225; i32 pdsz226; i32 pdsz227; i32 pdsz228; i32 pdsz229; i32 pdsz230; i32 pdsz231; i32 pdsz232; i32 pdsz233; i32 pdsz234; i32 pdsz235; i32 pdsz236; i32 pdsz237; i32 pdsz238; i32 pdsz239; i32 pdsz240; i32 pdsz241; i32 pdsz242; i32 pdsz243; i32 pdsz244; i32 pdsz245; i32 pdsz246; i32 pdsz247; i32 pdsz248; i32 pdsz249; i32 pdsz250; i32 pdsz251; i32 pdsz252; u32 sz, off;

    CopyMemoryDma3(D_080F9FBC, (MEM_VRAM + 0x4B00), D_080F9FC0);
    CopyMemoryDma3(D_080F9FC4, MEM_PALETTE, 32);
    {
    struct { u16 value; u16 pad; struct { u8 q[3]; } z[0]; } l;
    { u16 *r = GetDisplayRegs(p); u16 *t = &l.value; *t = 0x1740; zero = 0; r[0] = *t; }
    SETR(10, 0x1841)
    SETR(12, 0x1F01)
    }
    sub_08051334((MEM_VRAM + 0xF800), 0, 0, 30, 20, 600, zero);
    FillMemoryDma3(0, 0x06FFC000, 32);
    for (i = 0; i < 8; i++) sub_0804E7B4(*(u32 *)MkSize(&s1, 12, 2), p + 12 + i * 0x304, 0);
    for (i = 0; i < 4; i++) { u8 *e = (p + ((i << 4) | HZ(i))) + 0x1834; sub_0804E904(*(u32 *)MkSize(&s3, 12, 2), p + 12 + i * 0x304, 0, 0, e); }
    { void *s = D_080E89A4; sub_0804E904(*(u32 *)MkSize(&s4, 12, 2), AddOff(p, 0xC18, 4), 0, 0, s); }
    { void *s = D_080E89B4; sub_0804E904(*(u32 *)MkSize(&s5, 12, 2), AddOff(p, 0xF1C, 4), 0, 0, s); }
    { void *s = D_080E89C4; sub_0804E904(*(u32 *)MkSize(&s6, 12, 2), AddOff(p, 0x1220, 4), 0, 0, s); }
    { void *s = D_080E89D4; sub_0804E904(*(u32 *)MkSize(&s7, 12, 2), AddOff(p, 0x1524, 4), 0, 0, s); }
    {
        Elem e;
        for (i = 0; i < 8; i++) {
            Vec *v;
            sz = 0x300;
            do { v = GetTransferQueue(p); } while (0);
            QueueDst(v, &e, p + 12 + i * 0x304, MEM_VRAM + i * 0x300, sz);
            off = sz * 4;
        }
    }
    FillMemoryDma3(-1, (MEM_VRAM + 0xC000), 0x800);
    for (i = 0; i < 20; i++) {
        u16 *map;
        for (j = 0, map = (u16 *)((MEM_VRAM + 0xC000) + i * 64); j < 30; j++) *map++ = 170;
    }
    for (j = 2; j < 14; j++) {
        u32 o, a, b, base80; u16 *p1;
        base80 = (MEM_VRAM + 0xC080);
        for (i = 0, o = j * 2, a = j + 0x6A, b = j + 0x5E, p1 = (u16 *)((MEM_VRAM + 0xC040) + o); i < 4; a += 24, b += 24, p1 += 96, o += 0xC0, i++) {
            *p1 = b;
            *(u16 *)(o + base80) = a;
        }
        j += HZ(o) + HZ(a);
    }
    for (j = 16; j < 28; j++) {
        u32 o;
        for (i = 0, o = j * 2; i < 4; i++) {
            u32 j12;
            do { j12 = j + 12; } while (0);
            *(u16 *)((MEM_VRAM + 0xC040) + o + i * 0xC0) = (u16)(j - 16) + (u16)(i * 24);
            *(u16 *)((MEM_VRAM + 0xC080) + o + i * 0xC0) = (u16)(j12 - 16) + (u16)(i * 24);
        }
    }
    {
        i32 w = *(i32 *)(p + 0x182C);
        i32 input = GetSceneInput(p);
        i32 res = GetSceneResQueue(p);
        u16 *disp = GetDisplayRegs(p);
        void *task = GetSceneTaskQueue(p);
        i32 ev = GetSceneEvents(p); u8 *f = p + 0x1830;
        UpdateDialogWindow(w, input, res, disp, task, ev, f);
    }
 sz=111; sz=112; sz=113;
    }
