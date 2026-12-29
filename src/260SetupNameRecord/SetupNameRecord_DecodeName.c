#include "prelude.h"
#undef EC
extern u16 D_08100C24[][2];
extern u8 D_08100A0C[], D_08100A34[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_08100944[],D_08100A34[];
extern u16 D_081003BA[];
typedef struct {u32 a,b;void *state;u32 c;u32 flag;} S;
void func_08094188(S*p,i32 n);
void func_080944C8(void *unused,u8 *dst,u8 *src){u8 *s=src;u8 *d=dst;i32 i=0;u32 c;while(i<=6 && (c=s[i])!=0 && c<=0xF9){u16 v=D_081003BA[c-1];*d++=v>>8;*d++=v;i++;}*d=0;}
typedef struct {u16 a,b,c,d;u32 rest[3];} Input;
void func_08099FC4(Input*);
extern u16 D_08100C24[][2];
u16 func_0809725C(void *unused,void *unused2,Input *p);
