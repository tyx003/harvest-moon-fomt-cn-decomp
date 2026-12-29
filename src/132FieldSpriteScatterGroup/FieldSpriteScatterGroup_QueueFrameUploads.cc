/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
// WCINC: D:/HMcnDecom/DSHworkspace/Toolkit/workbench/work/fill041/tc/stlport
// 0x0803AEBC = US sub_0803B13C.  The original US build's agbcp toolchain
// (Cyphco/decompdecomp gba-1.0.9, toolchain "agbcp") uses STLport 4.1b4 and
// preprocesses with -D__GNUC__=2 -D__GNUC_MINOR__=9 -D__STL_NO_IOSTREAMS=1
// -D__STL_NO_EXCEPTIONS=1 -D__STL_NO_NAMESPACES=1.  Its prelude includes
// <stl/_config.h>, repoints the native header paths, then includes <vector>.
// vfx.py has no toolchain prelude/-D flags, so the same prelude is repeated
// here; __GNUC__ is only redefined for the STLport headers.  STLport's own
// root <new> wrapper is included explicitly because vfx's -I order would
// otherwise resolve <new> to libagbc++/new (which lacks __stl_new).
#undef __GNUC__
#undef __GNUC_MINOR__
#define __GNUC__ 2
#define __GNUC_MINOR__ 9
#define __STL_NO_IOSTREAMS 1
#define __STL_NO_EXCEPTIONS 1
#define __STL_NO_NAMESPACES 1
#include <stl/_config.h>
#undef __STL_NATIVE_INCLUDE_PATH
#undef __STL_NATIVE_C_INCLUDE_PATH
#undef __STL_NATIVE_CPP_C_INCLUDE_PATH
#undef __STL_NATIVE_CPP_RUNTIME_INCLUDE_PATH
#define __STL_NATIVE_INCLUDE_PATH ../cpp-include
#define __STL_NATIVE_C_INCLUDE_PATH ../include
#define __STL_NATIVE_CPP_C_INCLUDE_PATH ../include
#define __STL_NATIVE_CPP_RUNTIME_INCLUDE_PATH ../cpp-include
#include <new>
#include <vector>
#include "prelude.h"

#define FieldSpriteScatterGroup_QueueFrameUploads sub_0803B13C
#include "gbaio.h"

/* sub_0803B13C: variable-length sprite frame uploader (C++ twin of
 * sub_0803ACEC). The frame list header at self+4 holds the entry count;
 * entries of 40 bytes follow from self+8. Each entry queues one 16-byte DMA
 * request (Elem) into the transfer queue: copy `count` units of tile data
 * from the pointer at entry+8 to OBJ VRAM 0x06010000 + tileSlot*32, the slot
 * resolved through the handle at entry+32 (keyed by the i32 at handle+4).
 * Entries with a NULL source or zero count are skipped. Queue growth is the
 * real STL vector below (Alloc with sub_080D0228/sub_080D3C0C alloc,
 * sub_080D0290 free). Afterwards the palette upload is dispatched through
 * the owner object at self[0]: vtable slot +0x54 called as (owner, palette
 * word at self+0x14, flag byte self+0xD4, 1). */
extern "C" void *sub_080D0228(i32);
extern "C" void *sub_080D3C0C(i32);
extern "C" void sub_080D0290(void*);
struct Elem {i16 a;i32 b,c,d;~Elem(){}};
template<class T> struct Alloc {

 typedef T value_type;typedef T*pointer;typedef const T*const_pointer;typedef T&reference;typedef const T&const_reference;typedef unsigned long size_type;typedef long difference_type;
 T* allocate(size_type n,const void * =0);
 void deallocate(T*p,size_type){if(p)sub_080D0290(p);}
};

static inline void* bytesAllocate(u32 n){void*p=sub_080D0228(n);if(!p)p=sub_080D3C0C(n);return p;}
template<class T> inline T* Alloc<T>::allocate(size_type n,const void*) {return n!=0 ? (T*)bytesAllocate(n*sizeof(T)) : 0;}
template<class T> inline Alloc<T>& __stl_alloc_rebind(Alloc<T>&a,const T*){return a;}
template<class T> inline Alloc<T> __stl_alloc_create(const Alloc<T>&a,const T*){return a;}
typedef vector<Elem,Alloc<Elem> > Vec;
typedef char checkVecSize[(sizeof(Vec)==16)?1:-1];
static inline void PushBack(Vec*v,const Elem*p){v->push_back(*p);}

extern "C" void *BuildDmaTransfer(void*,i32,i32,i32);
extern "C" i32 TilePaletteManager_TilePool_ResolveHandle(void*,i32);

extern "C" {


static inline void QueueFrameEntry(u8 *entry, Vec *queue) {
    Elem request; u32 src; u16 count; u8 *q; i32 dest;
    q = entry + 8;             /* q is reused below as the slot handle */
    src = *(u32*)q;
    count = 0;
    if (src) count = *(u16*)(q + 4);
    if (!count) return;
    q = entry + 32;
    dest = (TilePaletteManager_TilePool_ResolveHandle(q, *(i32*)(q + 4)) << 5) + (MEM_VRAM + 0x10000);
    BuildDmaTransfer(&request, src, dest, count);
    PushBack(queue, &request);
}
void FieldSpriteScatterGroup_QueueFrameUploads(u8 *self, Vec *queue) {
    u8 *it, *end, *q; void *obj; void (*fn)(void*,i32,u8,i32);
    q = self + 4;
    it = q + 4;
    end = q + (*(u32*)q * 40 + 4);
    while (it != end) {
        QueueFrameEntry(it, queue);
        it += 40;
    }
    {
        u32 *walk = (u32*)self; void *vt;
        obj = (void*)*walk++;
        vt = *(void**)obj;
        ((void(*)(void*,i32,u8,i32))*(void**)((u8*)vt + 84))(obj, (i32)walk[5], self[212], 1);
    }
}
}
