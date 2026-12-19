#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_08000584 (matched), with its names changed by decomp.wtf */
void *func_080CFEFC(u32 size);
void *func_080CFA7C(u32 size);
extern void (*gAllocationFailureHandler)(void);
void *func_080E31E8(u32 size) { return func_080CFEFC(size); }
void *func_08000580(u32 size,void *ptr);
void *func_0800057C(u32 size,void *ptr);
void *AllocateWithFailureHandler(u32 size);
