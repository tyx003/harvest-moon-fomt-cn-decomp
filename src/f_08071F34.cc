/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#define GameState_GetField6_A func_08010EEC
#define GameState_GetField6_B func_08010EF4
#define GameState_GetField6_C func_08010EFC
#include "prelude.h"
#include "gbaio.h"
#include <new>
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#ifdef __cplusplus
extern "C" {
#endif
#define NULL ((void *)0)
#define FIELD(p,o) (*(u32 *)((u8 *)(p)+(o)))
typedef struct { i16 w,h; } Size;
static inline void InitSizeSpecial(Size *p,u32 x,u32 y){i32 width=x;struct {u32 height:16;} dims;u32 h;dims.height=y;h=dims.height;do{p->w=width;}while(0);p->h=h;}
static inline void InitSize(Size *p,u32 x,u32 y){p->w=x;p->h=y;}
typedef struct Archive Archive;
void *func_0805E410(Archive *, i32);
struct Archive {
 void *vt; u8 *p4,*p8,*pC,*p10,*p14,*p18,*p1C;
 u16 c20,c22,c24,c26,c28,c2A,c2C;
};
void func_080D314C(void*,void*,i32);
typedef struct {u32 a;u16 b;} Descriptor8;
typedef struct {Descriptor8 p0,p1,p2,p3;} Descriptor32;
static inline void GetDescriptor(u8 *fl,Archive *r,u16 id){
 void *vt=r->vt;
 Descriptor8 entry=((Descriptor8(*)(Archive*,u16))FIELD(vt,0xC))(r,id);
 {u16 k=*(u16*)entry.a; ((void(*)(Descriptor32*,Archive*,u16))FIELD(vt,0x10))((Descriptor32*)(fl+(((u32)(u16)(u32)vt>>16)+112)),r,k);}
}
void func_08074F90(void *, i32, i32, i32, i32);
static inline void IconP(void *o,i32 x,i32 y,u32 a,Descriptor8 *b){func_08074F90(o,x,y,a,b->a);}
typedef struct { i16 a; i32 b, c, d; } Elem;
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

static inline void PushBack(Vec *v, const Elem *x) {
    if (v->end != v->cap) {
        if (v->end != 0) { *v->end = *x; }
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}


void *SceneContext_GetTransferQueue(i32);                            
void DmaTransfer_BuildCopyDescriptor(Elem *, void *, i32, i32);              
i32 func_0800C738(void *);                           
i32 func_0800C748(void *);                           
i32 func_0800D1DC(void *);                           
i32 func_0800D1E4(void *);                           
i32 func_0800D1E8(void *);                           
i32 func_0800D1F0(void *);                           
i32 func_0800E95C(void *);                           
i32 func_0800E968(void *);                           
i32 GameState_GetField6_A(void *);                           
i32 GameState_GetField6_C(void *);                           
void func_0804E5C8(Size, void *, i32);                   
void func_0804E718(Size, void *, i32, i32, i32);              
void func_0804E81C(i32, i32, i32, i32, i32, i32);                 
void func_0804EB50(i32, i32, i32, i32, i32);                 

void func_08070880(void *, i32, i32, i32, i32);                  
void func_08074E7C(void *, i32, i32);                   
void func_08074F90(void *, i32, i32, i32, i32);              
i32 func_080750AC(void *, i32);                      
void func_08075A80(void *, i16);                        
i32 func_0809AA94(void *);                           
i32 func_0809AABC(void *);                           
i32 func_0809AAE8(void *);                           
i32 func_0809AB10(void *);                           
i32 GameState_GetField6_B(void *);                            
                                   
i32 func_080D0692(i32, i32);                         
i32 func_080D0706(i32, i32);                         
          
void func_080D314C(void *, void *, i32);                
void *func_080D3378(i32);                            


static inline void InitArchive(Archive *p,i32 source){func_0805E410(p,source);}
static inline i32 RowBytes(i32 row){return row*64;}
static inline u8 *SceneMember(u8 *base, u32 offset) { return base + offset; }
static inline Size MakeSize(Size *p, u32 x, u32 y) { InitSize(p, x, y); return *p; }
static inline void Tr(Elem *e, void *src, i32 dest, i32 size) { DmaTransfer_BuildCopyDescriptor(e, src, dest, size); }
typedef struct { u32 a, b; } IconPair;
struct Money10 { u16 v:10; };
static inline u32 Map(void *b) { return FIELD(b, 0x18); }
#define STATE FIELD(arg0, 0x58C)
#define DRAW(off, a, b, c) func_0804E81C(Map(base) + (row << 6) + (off), a, b, c, 0, 0x20)
#define NUM(v, off) func_0804EB50(v, Map(base) + (row << 6) + (off), 0x120, 0, 0x20)
#define ICON(n) { i32 idx = func_080750AC(arg0, n); func_08074F90((void *)(arg0), 0x10, row * 8, ((IconPair *)0x080FB8B8)[idx].a, ((IconPair *)0x080FB8B8)[idx].b); }
#define COND(TEST, SOFF, TILE, W, ICA, ICB, SZA, SZB, OFF, NAME, DEST, V, DOFF, DTILE, ADV, INIT) \
    if (TEST((void *)(STATE + SOFF)) != 0) { \
        DRAW(8, TILE, W, 2); \
        func_08074F90((void *)(arg0), 0x10, row * 8, ICA, ICB); \
        { Size SZA; \
        func_0804E5C8(MakeSize(&SZA, 0xC, 2), (void *)SceneMember(arg0, OFF), 0); \
        { i32 name = NAME((void *)(STATE + SOFF)); Size SZB; \
        func_0804E718(MakeSize(&SZB, 0xC, 2), (void *)SceneMember(arg0, OFF), 0, 0, name); \
        { void *result = SceneContext_GetTransferQueue(FIELD(arg0, 0x0)); i32 size = 0x300; V = result; \
        Tr(&transfer, (void *)SceneMember(arg0, OFF), DEST, size); } \
        PushBack((Vec *)V, &transfer); \
        DRAW(DOFF, DTILE, 0xC, 2); \
        row += 2; \
        func_08074E7C((void *)(arg0), TEST((void *)(STATE + SOFF)), row); \
        row += ADV; \
        }} \
    }
#define BLOCK(SZ, W, TEXT, OFF, DEST, BYTES, V, EXTRA) { \
    Size SZ; i32 text_##SZ = TEXT; \
    func_0804E718(MakeSize(&SZ, W, 2), (void *)SceneMember(arg0, OFF), 0, 0, text_##SZ); \
    { void *result = SceneContext_GetTransferQueue(FIELD(arg0, 0x0)); i32 size = BYTES; V = result; \
    Tr(&transfer, (void *)SceneMember(arg0, OFF), DEST, size); } \
    EXTRA \
    PushBack((Vec *)V, &transfer);
void *func_08071F34(u8 *arg0,i32 arg1,i32 arg2) {
    Elem transfer;
    i32 pad0;
    i32 pad1;
    i32 pad2;
    i32 pad3;
    i32 pad4;
    i32 pad5;
    i32 pad6;
    i32 pad7;
    i32 pad8;
    i32 pad9;
    i32 pad10;
    i32 pad11;
    i32 pad12;
    i32 pad13;
    i32 pad14;
    i32 pad15;
    i32 pad16;
    i32 pad17;
    i32 pad18;
    i32 pad19;
    i32 pad20;
    i32 pad21;
    i32 pad22;
    i32 pad23;
    i32 pad24;
    i32 pad25;
    i32 pad26;
    i32 pad27;
    i32 pad28;
    i32 pad29;
    i32 pad30;
    i32 pad31;
    i32 pad32;
    i32 pad33;
    i32 pad34;
    i32 pad35;
    i32 pad36;
    i32 pad37;
    i32 pad38;
    i32 pad39;
    i32 pad40;
    i32 pad41;
    i32 pad42;
    i32 pad43;
    i32 pad44;
    i32 pad45;
    i32 pad46;
    i32 pad47;
    i32 pad48;
    i32 pad49;
    i32 pad50;
    i32 pad51;
    i32 pad52;
    i32 pad53;
    i32 pad54;
    i32 pad55;
    i32 pad56;
    i32 pad57;
    i32 pad58;
    i32 pad59;
    void *base;
    i32 row;
    void *temp_r5_23;
    void *temp_r5_24;
    void *temp_r5_25;
    void *temp_r5_3;
    void *temp_r5_4;
    void *temp_r5_5;
    void *temp_r5_6;
    void *temp_r5_7;
    void *temp_r6;
    void *temp_r6_10;
    void *temp_r6_11;
    void *temp_r6_12;
    void *temp_r6_13;
    void *temp_r6_14;
    void *temp_r6_15;
    void *temp_r6_16;
    void *temp_r6_17;
    void *temp_r6_18;
    void *temp_r6_19;
    void *temp_r6_20;
    void *temp_r6_21;
    void *temp_r6_22;
    void *temp_r6_3;
    void *temp_r6_4;
    void *temp_r6_5;
    void *temp_r6_6;
    void *temp_r6_7;
    void *temp_r6_8;
    void *temp_r6_9;
    func_08070880((void *)(arg0), arg1, arg2, 0x78, 0x080FB7A8);
    FIELD(arg0, 0x5B4) = 0x080E6F2C;
    base = (void *)(FIELD(arg0, 0x4));
    row = 4;
BLOCK(sp98, 0x1A, 0x080FB7B0, 0x427C, (MEM_VRAM + 0x3000), 0x680, temp_r6, )
BLOCK(spA4, 4, 0x080FB7CC, 0x4900, (MEM_VRAM + 0x3980), 0x100, temp_r6_3, )
BLOCK(spB0, 8, 0x080FB7D4, 0x4A04, (MEM_VRAM + 0x3A80), 0x200, temp_r6_4, )
BLOCK(spBC, 6, 0x080FB7E0, 0x4C08, (MEM_VRAM + 0x3C80), 0x180, temp_r6_5, )
BLOCK(spC8, 0xA, 0x080FB7E8, 0x4D8C, (MEM_VRAM + 0x3E00), 0x280, temp_r6_6, )
BLOCK(spD4, 2, 0x080FB76C, 0x5010, (MEM_VRAM + 0x700), 0x80, temp_r6_7, )
BLOCK(spE0, 2, 0x080FB798, 0x5094, (MEM_VRAM + 0x780), 0x80, temp_r6_8, )
BLOCK(spEC, 4, 0x080FB79C, 0x5118, (MEM_VRAM + 0x800), 0x100, temp_r6_9, )
BLOCK(spF8, 2, 0x080FB7F4, 0x521C, (MEM_VRAM + 0x900), 0x80, temp_r6_10, )
{
    Archive archive0; func_0805E410(&archive0,0x08311B84);
{
    Archive archive1; func_0805E410(&archive1,0x083ED9FC);
    DRAW(4, 0x180, 0x1A, 2);
    row += 2;
    ICON(0);
    DRAW(8, 0x1CC, 4, 2);
    NUM(GameState_GetField6_A((void *)STATE), 0x32);
    DRAW(0x34, 0x38, 2, 2);
    row += 2;
    ICON(2);
    DRAW(8, 0x1D4, 8, 2);
    NUM(GameState_GetField6_B((void *)STATE), 0x32);
    DRAW(0x34, 0x38, 2, 2);
    row += 2;
    ICON(1);
    DRAW(8, 0x1E4, 6, 2);
    NUM(GameState_GetField6_C((void *)STATE), 0x32);
    DRAW(0x34, 0x38, 2, 2);
    row += 2;
    func_08074F90((void *)(arg0), 0x10, row * 8, 0x084D7E18, 0x084D7E98);
    DRAW(8, 0x1F0, 0xA, 2);
    {
        i32 money = ((u32)(*(u16 *)(STATE + 0x1C9C) << 22) >> 22) * 0xA;
        i32 col;
        i32 rem;
        i32 quot;
        DRAW(0x32, 0x40, 4, 2);
        NUM(money, 0x30);
        col = 0x19;
        rem = func_080D0706(money, 0x64);
        if (rem != 0) {
            DRAW(0x32, 0x40, 4, 2);
            NUM(rem, 0x30);
            col = 0x13;
        }
        quot = func_080D0692(money, 0x64);
        if (quot != 0) {
            DRAW(col * 2, 0x3C, 2, 2);
            NUM(quot, (col - 1) * 2);
        }
    }
    row += 3;
BLOCK(sp104, 0x1A, 0x080FB7F8, 0x52A0, (MEM_VRAM + 0x4300), 0x680, temp_r5_3, )
BLOCK(sp110, 8, 0x080FB814, 0x5924, (MEM_VRAM + 0x4980), 0x200, temp_r5_4, )
BLOCK(sp11C, 8, 0x080FB820, 0x5B28, (MEM_VRAM + 0x4B80), 0x200, temp_r5_5, )
BLOCK(sp128, 8, 0x080FB82C, 0x5D2C, (MEM_VRAM + 0x4D80), 0x200, temp_r5_6, )
BLOCK(sp134, 2, 0x080FB838, 0x5F30, (MEM_VRAM + 0x980), 0x80, temp_r5_7, )
    DRAW(4, 0x218, 0x1A, 2);
    row += 2;
    NUM(1, 6);
    DRAW(8, 0x68, 2, 2);
    DRAW(0xC, 0x25C, 8, 2);
    DRAW(0x1C, 0x24C, 8, 2);
    row += 2;
    NUM(func_0809AA94((void *)(STATE + 0x1AA8)), 0x32);
    DRAW(0x34, 0x4C, 2, 2);
    row += 2;
    NUM(1, 6);
    DRAW(8, 0x68, 2, 2);
    DRAW(0xC, 0x26C, 8, 2);
    DRAW(0x1C, 0x24C, 8, 2);
    row += 2;
    NUM(func_0809AABC((void *)(STATE + 0x1AA8)), 0x32);
    DRAW(0x34, 0x4C, 2, 2);
    row += 2;
    NUM(1, 6);
    DRAW(8, 0x60, 4, 2);
    DRAW(0x10, 0x25C, 8, 2);
    DRAW(0x20, 0x24C, 8, 2);
    row += 2;
    NUM(func_0809AAE8((void *)(STATE + 0x1AA8)), 0x32);
    DRAW(0x34, 0x4C, 2, 2);
    row += 2;
    NUM(1, 6);
    DRAW(8, 0x60, 4, 2);
    DRAW(0x10, 0x26C, 8, 2);
    DRAW(0x20, 0x24C, 8, 2);
    row += 2;
    NUM(func_0809AB10((void *)(STATE + 0x1AA8)), 0x32);
    DRAW(0x34, 0x4C, 2, 2);
    row += 3;
BLOCK(sp140, 0x1A, 0x080FB83C, 0x5FB4, (MEM_VRAM + 0x4F80), 0x680, temp_r6_11, )
BLOCK(sp14C, 2, 0x080FB858, 0x6638, (MEM_VRAM + 0xA00), 0x80, temp_r6_12, )
BLOCK(sp158, 2, 0x080FB85C, 0x66BC, (MEM_VRAM + 0xA80), 0x80, temp_r6_13, )
BLOCK(sp164, 2, 0x080FB860, 0x6740, (MEM_VRAM + 0xB00), 0x80, temp_r6_14, )
BLOCK(sp170, 2, 0x080FB864, 0x67C4, (MEM_VRAM + 0xB80), 0x80, temp_r6_15, )
BLOCK(sp17C, 4, 0x080FB868, 0x6848, (MEM_VRAM + 0xC00), 0x100, temp_r6_16, )
BLOCK(sp188, 2, 0x080FB870, 0x694C, (MEM_VRAM + 0xD00), 0x80, temp_r6_17, )
    if ((func_0800C738((void *)(STATE + 0x410)) != 0) || (func_0800D1DC((void *)(STATE + 0x5F0)) != 0) || (func_0800D1E8((void *)(STATE + 0x5F0)) != 0)) {
        DRAW(4, 0x27C, 0x1A, 2);
        row += 2;
    }
    COND(func_0800C738, 0x410, 0x50, 2, 0x084D8638, 0x084D86B8, sp194, sp198, 0x7864, func_0800C748, (MEM_VRAM + 0x6280), temp_r5_23, 0x10, 0x314, 2, InitSize)
    COND(func_0800D1DC, 0x5F0, 0x54, 2, 0x084D7AF8, 0x084D7B78, sp1A4, sp1A8, 0x7B68, func_0800D1E4, (MEM_VRAM + 0x6580), temp_r5_24, 0x10, 0x32C, 2, InitSize)
    COND(func_0800D1E8, 0x5F0, 0x58, 2, 0x084D91B8, 0x084D9238, sp1B4, sp1B8, 0x7E6C, func_0800D1F0, (MEM_VRAM + 0x6880), temp_r5_25, 0x10, 0x344, 3, InitSizeSpecial)
BLOCK(sp1C4, 0x1A, 0x080FB874, 0x69D0, (MEM_VRAM + 0x5600), 0x680, temp_r6_18, )
BLOCK(sp1D0, 4, 0x080FB890, 0x7054, (MEM_VRAM + 0xD80), 0x100, temp_r6_19, )
BLOCK(sp1DC, 2, 0x080FB898, 0x7158, (MEM_VRAM + 0xE80), 0x80, temp_r6_20, )
    if (func_0800E95C((void *)(STATE + 0x1BD8)) != 0) {
        DRAW(4, 0x2B0, 0x1A, 2);
        row += 2;
        DRAW(0x20, 0x6C, 4, 2);
        NUM(func_0800E95C((void *)(STATE + 0x1BD8)), 0x32);
        DRAW(0x34, 0x74, 2, 2);
        row += 3;
    }
BLOCK(sp1E8, 0x18, 0x080FB89C, 0x71DC, (MEM_VRAM + 0x5C80), 0x600, temp_r6_21, )
BLOCK(sp1F4, 2, 0x080FB794, 0x77E0, (MEM_VRAM + 0xF00), 0x80, temp_r6_22, )
    if (func_0800E968((void *)(STATE + 0x1BD8)) != 0) {
        DRAW(8, 0x2E4, 0x18, 2);
{
        Descriptor32 descriptor; GetDescriptor((u8 *)&transfer,&archive0,0x86B);
        {Descriptor32 *dp=&descriptor; func_080D314C(dp,dp,32); dp=0;}
        IconP((void *)(arg0), 0x10, row * 8, descriptor.p1.a, &descriptor.p2);
        row += 2;
        NUM(func_0800E968((void *)(STATE + 0x1BD8)), 0x32);
        DRAW(0x34, 0x78, 2, 2);
        row += 3;
    }}
    func_08075A80((void *)(FIELD(arg0, 0x4)), (i16) (row * 8));
    row = 1; row = 2; row = 3; row = 4; row = 5; row = 6; row = 7; row = 8; row = 9; row = 10; row = 11; row = 12; row = 13; row = 14; row = 15; row = 16; row = 17; row = 18; row = 19; row = 20; row = 21; row = 22; row = 23; row = 24; row = 25; row = 26; row = 27; row = 28; row = 29; row = 30; row = 31; row = 32; row = 33; row = 34; row = 35; row = 36; row = 37; row = 38; row = 39; row = 40; row = 41; row = 42; row = 43; row = 44; row = 45; row = 46; row = 47; row = 48; row = 49; row = 50; row = 51; row = 52; row = 53; row = 54; row = 55; row = 56; row = 57; row = 58; row = 59; row = 60; row = 61; row = 62; row = 63; row = 64; row = 65; row = 66; row = 67; row = 68; row = 69; row = 70; row = 71; row = 72; row = 73; row = 74; row = 75; row = 76; row = 77; row = 78; row = 79; row = 80; row = 81; row = 82; row = 83; row = 84; row = 85; row = 86; row = 87; row = 88; row = 89; row = 90; row = 91; row = 92; row = 93; row = 94; row = 95; row = 96; row = 97; row = 98; row = 99; row = 100; row = 101; row = 102; row = 103; row = 104; row = 105; row = 106; row = 107; row = 108; row = 109; row = 110; row = 111; row = 112; row = 113; row = 114; row = 115; row = 116; row = 117; row = 118; row = 119; row = 120; row = 121; row = 122; row = 123; row = 124; row = 125; row = 126; row = 127; row = 128; row = 129; row = 130; row = 131; row = 132; row = 133; row = 134; row = 135; row = 136; row = 137; row = 138; row = 139; row = 140; row = 141; row = 142; row = 143; row = 144; row = 145; row = 146; row = 147; row = 148; row = 149; row = 150; row = 151; row = 152; row = 153; row = 154; row = 155; row = 156; row = 157; row = 158; row = 159; row = 160; row = 161; row = 162; row = 163; row = 164; row = 165; row = 166; row = 167; row = 168; row = 169; row = 170; row = 171; row = 172; row = 173; row = 174; row = 175; row = 176; row = 177; row = 178; row = 179; row = 180; row = 181; row = 182; row = 183; row = 184; row = 185; row = 186; row = 187; row = 188; row = 189; row = 190; row = 191; row = 192; row = 193; row = 194; row = 195; row = 196; row = 197; row = 198; 
    archive1.vt=(void *)0x080E4E68;
    archive0.vt=(void *)0x080E4E68;
    return arg0;
}}}}}}}}}}}}}}}}}}}}}}}}}}}}}
#ifdef __cplusplus
}
#endif
