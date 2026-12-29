#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u8 pad[0x30]; i32 entries[100]; u32 count; } PendingEntries;
static inline i32 *entryAt(i32 *p,u32 n){ return p+n; }
void func_080E0184(PendingEntries *p, i32 value) { i32 *entries = p->entries; u32 *count = &p->count; u32 n = *count; if(n < 100) { *entryAt(entries,n) = value; *count = n + 1; } }
