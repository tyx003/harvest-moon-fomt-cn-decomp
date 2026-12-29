#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u8 *frames;u16 count,pad;} AI; typedef struct {void *manager;AI anim;u16 frame,timer;i16 speed;u8 active;} SA;void func_0805E5A4(SA*a,i32 seq){AI res;void*m=a->manager;res=((AI(*)(void*,i32))(*(void***)m)[3])(m,seq);a->anim=res;a->frame=0;a->timer=*(u16*)(a->anim.frames+2)<<8;a->active=1;}
