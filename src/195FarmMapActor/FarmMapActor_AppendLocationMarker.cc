#include "prelude.h"
#include <new>
#include <vector.h>
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" {
void*func_080CFA7C(u32);
void*func_080D3378(u32);
void func_080CFAE4(void*);
void*func_080D31B0(void*,const void*,u32);
}
template<class T> struct Alloc6F {
 typedef T value_type;typedef T*pointer;typedef const T*const_pointer;typedef T&reference;typedef const T&const_reference;typedef unsigned long size_type;typedef long difference_type;
 T* allocate(size_type n,const void * =0);
 void deallocate(T*p,size_type){if(p)func_080CFAE4(p);}
};
static inline void* bytesAllocate6F(u32 n){void*p=func_080CFA7C(n);if(!p)p=func_080D3378(n);return p;}
template<class T> inline T* Alloc6F<T>::allocate(size_type n,const void*) {return n!=0 ? (T*)bytesAllocate6F(n*sizeof(T)) : 0;}
template<class T> inline Alloc6F<T>& __stl_alloc_rebind(Alloc6F<T>&a,const T*){return a;}
template<class T> inline Alloc6F<T> __stl_alloc_create(const Alloc6F<T>&a,const T*){return a;}

struct Part6F {const u16 *data;u16 index;};
struct Animation6F {void*archive;Part6F part;u16 remaining,elapsed,step;bool pending;};
struct PositionedAnimation6F {
 i32 x,y;Animation6F animation;
};
typedef vector<u32,Alloc6F<u32> > U32Vec6F;
typedef vector<PositionedAnimation6F,Alloc6F<PositionedAnimation6F> > PosVec6F;
static inline void*CopyTrivial6F(const void*first,const void*last,void*result){
 return (last==first)?result:((char*)func_080D31B0(result,first,((const char*)last-(const char*)first)))+((const char*)last-(const char*)first);
}
template<> inline void U32Vec6F::_M_insert_overflow(u32*position,const u32&x,__true_type,size_type fill_len,bool atend){
 const size_type old_size=size();
 const size_type len=old_size+__STL_MAX(old_size,fill_len);
 u32*new_start=this->_M_end_of_storage.allocate(len);
 u32*new_finish=(u32*)CopyTrivial6F(this->_M_start,position,new_start);
 new_finish=fill_n(new_finish,fill_len,x);
 if(!atend)new_finish=(u32*)CopyTrivial6F(position,this->_M_finish,new_finish);
 this->_M_end_of_storage.deallocate(this->_M_start,this->_M_end_of_storage._M_data-this->_M_start);
 _M_set(new_start,new_finish,new_start+len);
}
template<> inline void PosVec6F::_M_insert_overflow(PositionedAnimation6F*position,const PositionedAnimation6F&x,__false_type,size_type fill_len,bool atend){
 const size_type old_size=size();
 const size_type len=old_size+__STL_MAX(old_size,fill_len);
 pointer new_start=this->_M_end_of_storage.allocate(len);
 pointer new_finish=new_start;
 new_finish=__uninitialized_copy(this->_M_start,position,new_start,__false_type());
 if(fill_len==1){_Construct(new_finish,x);++new_finish;}else new_finish=__uninitialized_fill_n(new_finish,fill_len,x,__false_type());
 if(!atend)new_finish=__uninitialized_copy(position,this->_M_finish,new_finish,__false_type());
 do{_Destroy(this->_M_start,this->_M_finish);}while(0);
 this->_M_end_of_storage.deallocate(this->_M_start,this->_M_end_of_storage._M_data-this->_M_start);
 _M_set(new_start,new_finish,new_start+len);
}
struct OrdVec6F:U32Vec6F{
 void Push(const u32&x){u32 chk;u32 dm;*&chk=(u32)this;*&dm=0;if(this->_M_finish==this->_M_end_of_storage._M_data)goto ovf;if(*&chk!=(u32)this)goto ovf;_Construct(this->_M_finish,x);++this->_M_finish;return;ovf:this->_M_insert_overflow(this->_M_finish,x,__true_type(),1UL,true);}
};
struct Categories6F {
 OrdVec6F ordinary;
 U32Vec6F middle;
 U32Vec6F special;
 void Append(u32 index){
  switch(index){
  case 0:case 1:case 2:case 3:case 4:
  case 10:case 11:case 12:case 13:case 14:case 15:case 16:
   ordinary.Push(index);break;
  case 7:case 8:middle.push_back(index);break;
  case 5:case 6:case 9:special.push_back(index);break;
  }
 }
};
typedef char VectorSize6F[sizeof(U32Vec6F)==16?1:-1];
typedef char AnimationSize6F[sizeof(Animation6F)==20?1:-1];
typedef char PositionedSize6F[sizeof(PositionedAnimation6F)==28?1:-1];
typedef char CategorySize6F[sizeof(Categories6F)==48?1:-1];
extern "C" Animation6F *func_0805E568(Animation6F*,void*,u32,u32);
static inline u16 Count6F(u8*archive){return *(u16*)(archive+0x20);}
extern "C" void func_0806EDC4(u8*self,i32 kind,i32 x,i32 y,u32 index){
 if(index>=Count6F(self+0xA0))return;
 switch(kind){
 case 2:{
  i32 cx=x/2,cy=y/2;
  if(cx<0)cx=0;else if((u32)cx>512)cx=512;
  if(cy<0)cy=0;else if((u32)cy>352)cy=352;
  PositionedAnimation6F value;Animation6F animation;
  func_0805E568(&animation,self+0xA0,index,256);
  value.x=cx;value.y=cy;value.animation=animation;
  ((PosVec6F*)(self+0xD0))->push_back(value);
  return;
 }
 case 29:((Categories6F*)(self+0xE0))->Append(index);return;
 case 17:((Categories6F*)(self+0x110))->Append(index);return;
 case 37:((Categories6F*)(self+0x140))->Append(index);return;
 case 9:((Categories6F*)(self+0x170))->Append(index);return;
 }
}
