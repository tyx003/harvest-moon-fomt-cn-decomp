/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
// WCFLAGS: -mlong-calls
#include "prelude.h"

#define FieldSpriteFrameSet_DrawFrame func_0803ABEC
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0803BDBC(i32,i32,i32,i32,i32,i32,i32);
i32 func_0803BDA0(i32 a,i32 b,i32 c,i32 d,i32 e,i32 f,i32 g);
void func_0803BA8C(void *);
typedef struct __attribute__((packed)){u8 pad[11];u32 low:7;u32 state:8;u8 tail;} Status;
void func_0803BAF4(Status *p);
typedef void (*DrawFn)(i32,i32,i32,i32,i32,void*,i32,i32,void*);
extern __typeof__(*(DrawFn)0) D_030004DC;
static inline void draw(i32 a,i32 b,i32 c,i32 d,i32 e,void *f,i32 g,i32 h,void *i){D_030004DC(a,b,c,d,e,f,g,h,i);}
void FieldSpriteFrameSet_DrawFrame(u8 *p,i32 a,i32 b,i32 c,i32 i){
u8 *q=p+(44*i+4); i32 v=*(u16*)(q+40);
draw(a,b,c,170,32768,q,*(i32*)p,v,p+136);
}
void SoundManager_PlaySongById(void *,u16);
i32 func_08008A64(void **);
typedef struct {void **begin,**end;} Vec;
Vec *func_080D35BC(void*,void*);
void func_0803A0E4(void **obj,i32 id);
