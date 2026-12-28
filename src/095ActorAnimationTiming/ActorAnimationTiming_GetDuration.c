#define ActorAnimationTiming_GetDuration func_08031E24
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u16 a,duration;} AnimFrame;
typedef struct {AnimFrame *frames;u16 count,pad;} AnimRange;
static inline u32 count(AnimRange *p){AnimFrame*q=p->frames;u16 n=0;if(q)n=p->count;return n;}
u32 ActorAnimationTiming_GetDuration(void *p,i32 id){AnimRange a,b;u32 sum,i,n;AnimFrame *q;AnimRange*bp;a=((AnimRange(*)(void*,i32))(*(void***)p)[3])(p,id);b=a;bp=&b;sum=0;i=0;n=count(bp);if(i<n){q=b.frames;do{sum+=q->duration;q++;i++;}while(i<n);}return sum;}
