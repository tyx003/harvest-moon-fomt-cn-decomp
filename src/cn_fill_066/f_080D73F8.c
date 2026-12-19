#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u16 a[4];} PairD; typedef struct {PairD hdr; char name[16]; u32 index:10;u32 f4:1;u32 f8:1;u32 f16:1;u32 next:8;u32 rest:11;u32 a:5;u32 b:1;u8 c:1;u32 d:1;u32 e:2;u32 f:3;u32 g:3;u32 h:9;u32 ij:16;} RecF;
void *func_080D6004(void*,void*);
void *func_080D73F8(void *dest,void *src){RecF*d=dest;RecF*s=src;func_080D6004(dest,src);d->a=s->a;d->b=s->b;d->c=s->c;d->d=s->d;d->e=s->e;d->f=s->f;d->g=s->g;d->h=s->h;d->ij=s->ij;return dest;}
