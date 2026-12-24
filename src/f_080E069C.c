/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 DmaTransfer_CopyMemoryDma3(i32,i32,i32);
i32 func_080E04F0(i32 *p);
u8 *func_080E0620(u8 *first,u8 *last,u32 *key);
typedef struct { i32 key,value; } SearchPair;
SearchPair *func_080E0654(SearchPair *first,SearchPair *last,i32 *key);
u32 func_080D0692(u32,i32);
void func_080E069C(u32 value,char *out) {
 char *end=out+1; u32 limit=0x19999999; u32 power=10;
 if(value>=power) { ++end; do { power*=10; if(value<power) break; ++end; } while(power<=limit); }
 *end=0;
 do { u32 q; --end; q=func_080D0692(value,10); *end=value-q*10+48; value=q; } while(value);
}
