#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Builds a sprite source record for resource id `resourceId` (archive-index
 * vt+0x10 step): resolves the id through src->lookupFn (call_via_r1) to a
 * section index, takes that section entry's animation record {spriteId:10,
 * kind:2, x, y} and serializes it into the 7-byte descriptor
 * {id:10, x:6+10 bits, y:6+10 bits, kind byte} (default id 0x234, kind 0
 * when the entry is absent), copies it into *out and stores the section
 * index in out's flag bits at +0xC. */
typedef struct { u16 a[4]; } PairE3D;
void func_0809DDA0(PairE3D *d, PairE3D *s);
void *func_080D314C(void *dst, const void *src, u32 n);
i32 func_080D30C8(i32 a, i32 b);
typedef union { u8 b[6]; struct { u16 id : 10; u16 xLo : 6; u16 xHi : 10; u16 yLo : 6; u16 yHi : 10; u16 rest : 6; } h; } Desc3D;
typedef struct { u8 pad[6]; i16 x; i16 y; u16 spriteId : 10; u8 kind : 2; } AnimRecord3D;
typedef struct { u16 kind; u16 pad2; void **anim; } Entry3D;
typedef struct { i32 lookupFn; i32 pad; Entry3D **sections; } Src3D;
typedef struct { u8 pad[0xC]; u32 a : 5; u32 b : 5; u8 c : 5; u32 d : 10; u32 e : 7; } Dst3D;
typedef struct { u8 b[8]; } Out3D;
static inline void CopyDescriptor(Out3D *o, Desc3D *d, u8 kind) { func_080D314C(o, d, 6); o->b[6] = kind; }
static inline void BuildDescriptor(Desc3D *d, u16 id, i32 x, i32 y) {
    d->h.id = id; { u16 t = x; d->h.xLo = t & 63; d->h.xHi = t >> 6; } { u16 t = y; d->h.yLo = t & 63; d->h.yHi = t >> 6; }
}
void func_0803D2FC(Dst3D *out, Src3D *src, i32 resourceId) {
    Out3D descriptor; Desc3D foundDesc; Desc3D defaultDesc; i32 index; AnimRecord3D *animRec; Entry3D *entry;
    index = func_080D30C8(resourceId, src->lookupFn);
    animRec = NULL;
    if (src->sections != NULL) {
        entry = src->sections[index];
        if (entry != NULL && entry->kind != 0 && entry->anim != NULL) animRec = (AnimRecord3D *)entry->anim[1];
    }
    if (animRec != NULL) {
        BuildDescriptor(&foundDesc, animRec->spriteId, animRec->x, animRec->y);
        CopyDescriptor(&descriptor, &foundDesc, animRec->kind);
    } else {
        BuildDescriptor(&defaultDesc, 0x234, 0, 0);
        CopyDescriptor(&descriptor, &defaultDesc, 0);
    }
    func_0809DDA0((PairE3D *)out, (PairE3D *)&descriptor);
    out->a = index; out->b = 0; out->c = 0; out->d = 0;
}
