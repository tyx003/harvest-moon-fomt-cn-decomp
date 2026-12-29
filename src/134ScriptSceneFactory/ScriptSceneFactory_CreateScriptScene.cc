#include "prelude.h"

#define ScriptSceneFactory_CreateScriptScene func_0803B4AC
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

struct PtrBase { void *p; void set(void *q) { p=q; } };
template<class T> struct PtrInterface : protected PtrBase {
 T *get() const { return (T*)p; }
 void set(T *q) { PtrBase::set(q); }
 protected: PtrInterface(T *q=0) { set(q); }
};
template<class T> struct PtrRef {
 PtrBase& owner; T* const value;
 PtrRef(PtrBase& o,T* p):owner(o),value(p){}
 T* release()const{owner.set(0);return value;}
};
template<class T> struct Owner : PtrInterface<T> {
 T* release(){T*q=this->get();this->p=0;return q;}
 explicit Owner(T*p=0):PtrInterface<T>(p){}
 Owner(Owner&r):PtrInterface<T>(r.release()){}
 template<class U>Owner(Owner<U>&r):PtrInterface<T>((U*)r.release()){}
 ~Owner(){delete this->get();}
 Owner(PtrRef<T>r):PtrInterface<T>(r.release()){}
 template<class U>operator PtrRef<U>(){return PtrRef<U>(*this,this->get());}
 template<class U>operator Owner<U>(){return Owner<U>(release());}
};
struct FactoryBase;
struct SceneBase {
 SceneBase(){}
 virtual ~SceneBase();
 virtual Owner<FactoryBase> Run()=0;
};
struct FactoryBase {
 virtual ~FactoryBase();
 virtual Owner<SceneBase> Create()=0;
};
struct SceneIntermediate : SceneBase {
 SceneIntermediate(){}
 virtual ~SceneIntermediate();
};
struct HardwareContext {
 void *implementation;
 HardwareContext();
 virtual ~HardwareContext();
};
struct SceneScriptStack { i32 data[100]; u32 top; };
struct ScriptEngineBase {
 i32 state; const u8 *code; u32 pc,code_length,string_count;
 const u32 *string_offsets; const char *string_pool; u32 jump_count;
 const u8 *jump_table; SceneScriptStack stack; i32 vmmem[100]; i32 unknown348;
 ScriptEngineBase();
 virtual ~ScriptEngineBase();
 virtual i32 Process();
 virtual i32 OnCall(i32)=0;
};
struct ContextObject { virtual ~ContextObject(); };
struct DialogObject { ~DialogObject(); };
struct FadeObject { ~FadeObject(); };
struct HardwareHandle { void *implementation; HardwareHandle(u8); };

template<class T> struct NativeAllocator {
 NativeAllocator(){} NativeAllocator(const NativeAllocator&){}
 template<class U>NativeAllocator(const NativeAllocator<U>&){}
 ~NativeAllocator(){}
};
template<class Value,class T,class Allocator> struct AllocProxy : Allocator {
 Value data;
 AllocProxy(const Allocator&a,Value p):Allocator(a),data(p){}
};
extern "C" void func_080CFEF0(void*);
template<class T> struct HandleVectorBase {
 T *start,*finish; AllocProxy<T*,T,NativeAllocator<T> > storage;
 HandleVectorBase(const NativeAllocator<T>&a):start(0),finish(0),storage(a,0){}
 ~HandleVectorBase(){if(start)func_080CFEF0(start);}
};
template<class T> struct HandleVector : HandleVectorBase<T> {
 explicit HandleVector(const NativeAllocator<T>&a=NativeAllocator<T>()):HandleVectorBase<T>(a){}
};

struct ScriptScene : SceneIntermediate, HardwareContext, ScriptEngineBase {
 Owner<FactoryBase> continuation;
 u32 selector;
 u32 scene_state;
 Owner<ContextObject> context;
 Owner<DialogObject> dialog;
 Owner<FadeObject> fade;
 HardwareHandle handle0,handle1,handle2,handle3,handle4;
 HandleVector<HardwareHandle*> handles;
 u16 timer;
 void *pending;
 bool show_display,secondary_display;
 ScriptScene(Owner<FactoryBase> next,u32 id):
  continuation(next),selector(id),context(),dialog(),fade(),
  handle0(0),handle1(1),handle2(2),handle3(3),handle4(4),
  handles(),timer(0),pending(0),show_display(true),secondary_display(false){}
 virtual ~ScriptScene();
 virtual Owner<FactoryBase> Run();
 virtual i32 OnCall(i32);
};
struct ScriptFactory : FactoryBase {
 Owner<FactoryBase> continuation;
 u32 selector;
 virtual ~ScriptFactory();
 virtual Owner<SceneBase> Create();
};
extern "C" Owner<SceneBase> ScriptSceneFactory_CreateScriptScene(ScriptFactory *factory) {
 /* Create the next script scene, carrying the factory's continuation and selector. */
 return Owner<SceneBase>(new ScriptScene(factory->continuation,factory->selector));
}
