#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

struct ArchivePart {

 i32 address;u16 size;

 ArchivePart(i32 p,u32 n):address(p),size(n) {}

};

struct ArchiveBundle {

 ArchivePart part0,part1,part2,part3;

 ArchiveBundle(i32 p0,u32 n0,i32 p1,u32 n1,i32 p2,u32 n2,i32 p3,u32 n3)

  :part0(p0,n0),part1(p1,n1),part2(p2,n2),part3(p3,n3) {}

};

struct ArchiveBundleEntry {u16 a,b,c,d,e,f,g,h;};

struct ArchiveTable {

 void *vtable;void *indexEntries;ArchiveBundleEntry *entries;

 i32 baseC,base10,base14,base18,base1C;

 u16 indexCount,bundleCount;

};

extern "C" ArchiveBundle func_0805E4D4(const ArchiveTable *table,u32 index) {

 if(index<table->bundleCount) {

  const ArchiveBundleEntry *entry=table->entries+index;

  u16 a=entry->b;

  u16 b=entry->a;

  u32 c=entry->d*32+table->base10;

  u16 d=entry->c;

  u32 f=entry->f*32+table->base14;

  u16 g=entry->e;

  u16 h=entry->h;

  u16 i=entry->g;

  return ArchiveBundle(a*8+table->baseC,b,c,d*32,f,g*32,h*8+table->base18,i);

 }

 return ArchiveBundle(0,0,0,0,0,0,0,0);

}
