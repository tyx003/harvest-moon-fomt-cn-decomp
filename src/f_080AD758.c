#include "prelude.h"
#undef EC
extern u8 D_080E4E68[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u32 words[8];} Copy32;
void func_080AD740(Copy32 *out, Copy32 **in);
typedef struct {void *vt; u8 pad[28]; u16 value; u8 rest[14];} Temp48;
extern u8 D_082B3AE0[];
void func_0805E410(void *, void *);
u16 func_080AD758(void) { Temp48 t; u16 v; func_0805E410(&t,D_082B3AE0); v=t.value; t.vt=D_080E4E68; return v; }
typedef struct {u32 a; u16 b,c; u32 d,e,f; u8 g;} Init24;
void func_080AD77C(Init24 *p);
void *sub_080005E8(u32);
typedef struct {void *a,*b,*c; void (*first)(void*,void*,u32); void (*second)(void*,void*,u32);} VT;
void func_080AD668(void **out,u32 n);
