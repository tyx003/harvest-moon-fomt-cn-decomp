#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u16 words[4]; } PairD69;
typedef struct __attribute__((packed)) {
    u32 a:4,b:1,c:1,d:1,e:8,f:8,g:8,h:30,j:3,k:7,l:8;
    u32 m:30;
    u32 n:3;
} BitsD69;
typedef struct {
    u8 names[32];
    u8 flag;
    PairD69 pair;
    u32 values[6];
    BitsD69 bits;
    PairD69 pair2;
    u8 tail[4];
    u8 lists[4];
} ObjD69;
void func_080D32E0(void *,void *);
void *func_080D6238(void *,void *);
i32 func_080D314C(void *,void *,u32);

/* Copy both strings, selected packed fields, and the embedded counted lists. */
void *func_080D6078(ObjD69 *dest, ObjD69 *src) {
    func_080D32E0(dest,src);
    func_080D32E0(dest->names+16,src->names+16);
    {
        u8 *flag = &dest->flag;
        *flag = src->flag;
        *(PairD69 *)(flag+4) = src->pair;
    }
    {
        u32 *out = dest->values;
        i32 i = 5;
        u32 *in = src->values;
        do { *out++ = *in++; } while (--i != -1);
    }
    dest->bits.a=src->bits.a;
    dest->bits.b=src->bits.b;
    dest->bits.c=src->bits.c;
    dest->bits.d=src->bits.d;
    dest->bits.e=src->bits.e;
    dest->bits.f=src->bits.f;
    dest->bits.g=src->bits.g;
    dest->bits.h=src->bits.h;
    dest->bits.j=src->bits.j;
    dest->bits.k=src->bits.k;
    dest->bits.l=src->bits.l;
    dest->bits.m=src->bits.m;
    dest->bits.n=src->bits.n;
    dest->pair2=src->pair2;
    func_080D314C(dest->tail,src->tail,2);
    func_080D6238(dest->lists,src->lists);
    return dest;
}
