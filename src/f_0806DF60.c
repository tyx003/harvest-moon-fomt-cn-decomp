/* HMcn semantic names: generated ABI aliases */
#define SceneContext_InputGetRepeatKeys func_080088DC
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline u8 Mask(i32 a){return a&2;}
i32 SceneContext_InputGetRepeatKeys(void*); void SoundManager_PlaySongById(void*,i32);
i32 func_0806DF60(u8 *p){i32 result=0; i8 *flag; if(Mask(SceneContext_InputGetRepeatKeys(p))){SoundManager_PlaySongById(p+20,108);flag=(i8*)(p+57);if(*flag>0){u8 *q=p+58;u8 v;v=*q;*(q-2)=v;*flag=result;*(i16*)(p+82)=19;*(i16*)(p+90)=19;}else result=1;}return result;}
