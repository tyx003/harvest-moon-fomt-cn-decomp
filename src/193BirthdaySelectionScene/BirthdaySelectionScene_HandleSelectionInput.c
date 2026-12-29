/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 GetKeyFlags(void *);
static inline i32 band(i32 v,i32 m){i32 out;out=m;out&=v;return out;}
extern void SoundManager_PlaySongById(void *, i32);
extern i32 func_080D0680(i32, i32);
extern i32 func_080D0688(i32, i32);
i32 func_0806DEE0(void *arg0) {
i32 r7, r5, val;
i8 *p39,*p44;
u8 *p38;
r7=0;r5=0;
if ((u16)(GetKeyFlags(arg0)&1)||(u16)(GetKeyFlags(arg0)&8)) r5=1;
if(r5){
SoundManager_PlaySongById((u8*)arg0+0x14,0x6A);
p39=(i8*)arg0+0x39;
if(*p39==0){
p38=(u8*)arg0+0x38;
{u32 v;v=*p38;*((u8*)arg0+0x3A)=v;}
p44=(i8*)arg0+0x27A;
val=func_080D0680(*p44-1,7);*p39=val+1;
val=func_080D0688(*p44-1,7);*p38=val;
}else r7=1;
}return r7;
}
