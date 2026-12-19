#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u32 a,b; } CopyPair;
typedef struct { u8 base[28];u8 c;u32 f0:1;u32 f1:1;u32 unused:22;u32 word;CopyPair pair;u32 index:10;u32 flags:3;u32 next:8;u32 rest:11;} CopyRec;
void *func_080D6004(void*,void*);
void *func_080D5F80(void *dest,void *src) { CopyRec *d=dest;CopyRec *s=src;func_080D6004(d,s);d->c=s->c;d->f0=s->f0;d->f1=s->f1;d->word=s->word;d->pair=s->pair;d->index=s->index;d->flags=s->flags;d->next=s->next;return d;}
