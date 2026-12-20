#include "prelude.h"
#include <new>
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

// Reconstruction of the observed STLport allocator/vector construction interface.
// Addresses name existing ROM services; no reserve fields or frame directives.
extern "C" void *func_080CFA7C(u32);
extern "C" void *func_080D3378(u32);
extern "C" void func_080CFC98(void*);
extern "C" void *memset(void *, int, unsigned long);

struct MallocAllocator {
 static void *allocate(u32 n) {void *p=func_080CFA7C(n);if(!p)p=func_080D3378(n);return p;}
 static void deallocate(void*p,u32) {func_080CFC98(p);}
};
template<class T> struct NativeAllocator {
 NativeAllocator(){} NativeAllocator(const NativeAllocator&){}
 template<class U>NativeAllocator(const NativeAllocator<U>&){}
 ~NativeAllocator(){}
 T* allocate(u32 n,const void* =0)const {return n ? (T*)MallocAllocator::allocate(n*sizeof(T)) : 0;}
 void deallocate(T*p,u32 n)const{if(p)MallocAllocator::deallocate(p,n*sizeof(T));}
};
template<class Value,class T,class Alloc>struct AllocProxy:Alloc {
 Value data;
 AllocProxy(const Alloc&a,Value p):Alloc(a),data(p){}
 T* allocate(u32 n){return ((Alloc&)*this).allocate(n,0);}
 void deallocate(T*p,u32 n){((Alloc&)*this).deallocate(p,n);}
};
template<class T>struct NativeVectorBase {
 T *start,*finish;AllocProxy<T*,T,NativeAllocator<T> >storage;
 NativeVectorBase(u32 n,const NativeAllocator<T>&a):start(0),finish(0),storage(a,0){
  start=storage.allocate(n);finish=start;storage.data=start+n;
 }
 ~NativeVectorBase(){storage.deallocate(start,storage.data-start);}
};
template<class T>inline T* native_fill(T*first,u32 n,const T&value){
 T*cur=first;for(;n>0;--n,++cur)new(cur)T(value);return cur;
}
template<class T>struct NativeVector:NativeVectorBase<T>{
 explicit NativeVector(u32 n):NativeVectorBase<T>(n,NativeAllocator<T>()){
  this->finish=native_fill(this->start,n,T());
 }
 T*begin(){return this->start;}
};
struct Block64 {u8 bytes[64];Block64(){memset(bytes,0,sizeof(bytes));}};
struct CommandLink {
 CommandLink *previous,*next;
 CommandLink():previous(0),next(0){}
 virtual i32 Execute()=0;
 virtual ~CommandLink();
};
struct TransferTriple {const void*source;void*destination;u32 count;};
struct TileTransferCommand:CommandLink {
 TransferTriple transfers[2];
 TileTransferCommand(){}
 virtual i32 Execute();
 virtual ~TileTransferCommand();
};
struct TilePool {
 i32 kind;
 u16 stride,first,last,limit,current,screenHeight;
 u32 vram;
 i32 mode;
 NativeVector<Block64>blocks;
 TileTransferCommand command;
 TilePool(i32 count,i32 a,i32 b,u32 address);
};
TilePool::TilePool(i32 count,i32 a,i32 b,u32 address):kind(a),mode(b),blocks(count),command(){
 memset(blocks.begin(),255,count*sizeof(Block64));
 stride=count*8;first=0xFFFF;last=0;limit=0xFFFF;current=0;screenHeight=160;vram=address;
}
