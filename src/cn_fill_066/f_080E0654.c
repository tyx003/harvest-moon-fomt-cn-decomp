#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i32 key,value; } SearchPair;
SearchPair *func_080E0654(SearchPair *p, SearchPair *end, i32 *key)
{
 i32 half;SearchPair *mid;i32 less;
 end=(SearchPair *)((i32)end-(i32)p);
 end=(SearchPair *)((i32)end>>3);
 if((i32)end>0){
 i32 k=*key;
 while((i32)end>0){
 half=(i32)end>>1;mid=p+half;less=0;
 if(mid->key<k)less=1;
 if(less){p=mid+1;end=(SearchPair *)((i32)end-half-1);}
 else end=(SearchPair *)half;
 }}
 return p;
}
