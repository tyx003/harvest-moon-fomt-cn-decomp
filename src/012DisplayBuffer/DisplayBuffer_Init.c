/* HMcn semantic names: generated ABI aliases */
#define DisplayBuffer_Init func_080096B8
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern void func_080D2F08(void *,void *,i32);
typedef struct {i32 flags;u8 pad[28];i16 a,b,c,d;u8 pad2[8];i16 e,f,g,h;} Init;
/* ABI: zero is a volatile local; the explicit void * cast preserves its address while discarding the qualifier for this generic source pointer. */
void *DisplayBuffer_Init(Init *p) {volatile i16 zero; zero=0;func_080D2F08((void *)&zero,p,0x0100002B);p->flags=128;p->a=256;p->b=0;p->c=0;p->d=256;p->e=256;p->f=0;p->g=0;p->h=256;return p;}
