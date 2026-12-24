/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_Unresolved_08007ED0 func_08007ED0
#include "prelude.h"
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Singleton accessor for the handle pool (see the "Pool family" note in
 * context.h): on first call it news the 0x92C-byte Manager at gHandlePoolManager
 * (0x03000408) — 8-word bitmap, func_080CFAE4 list of 0x100 8-byte nodes, and a
 * 2x2x2x2 tree of {a=0,b=1,payload} levels — then bumps the Manager's
 * reference count (+0x924) and returns the caller's handle byte unchanged.
 * The unused pad locals only shift pseudo numbering to match codegen. */
extern "C"{void*func_080005D4(u32);void*func_080D6EC4(void*,i32,void*);void TilePaletteManager_Unresolved_08007ED0(void*);} template<class T> inline void Fill(T*f,T*l,const T&v){while(f!=l)*f++=v;} struct Bitmap{u32 w[8];Bitmap(){Fill(w,w+8,0u);}void Clear(){Fill(w,w+8,0u);}}; struct Word{i32 v;Word():v(0){}}; template<class C> struct Level{u8 a,b;C c[2];Level():a(0),b(1){}}; typedef Level<Word> Leaf; typedef Level<Leaf> L3; typedef Level<L3> L2; typedef Level<L2> L1; typedef Level<L1> Root; struct Manager{Bitmap bits;void*freeList;u8 pool[0x800];Root root;u16 count;u16 serial;i32 refs;u16 len,active; Manager():freeList(func_080D6EC4(pool,0x100,0)),count(0),refs(0),len(0),active(0){bits.Clear();TilePaletteManager_Unresolved_08007ED0(&root);}}; extern "C" Manager*D_03000408; struct Handle{u8 d;}; extern "C" Handle*TilePaletteManager_TilePool_Construct(Handle*out){ /* unused locals: shift pseudo numbering to match register allocation */ i32 pad0, pad1, pad2, pad3, pad4, pad5, pad6, pad7;
if(!D_03000408)D_03000408=new Manager();++D_03000408->refs;return out;}

typedef char CheckManagerSize[sizeof(Manager)==0x92C ? 1 : -1];
typedef char CheckRootSize[sizeof(Root)==0xFC ? 1 : -1];
typedef char CheckBitmapOffset[(u32)&((Manager*)0)->bits==0 ? 1 : -1];
typedef char CheckFreeOffset[(u32)&((Manager*)0)->freeList==0x20 ? 1 : -1];
typedef char CheckPoolOffset[(u32)&((Manager*)0)->pool==0x24 ? 1 : -1];
typedef char CheckRootOffset[(u32)&((Manager*)0)->root==0x824 ? 1 : -1];
typedef char CheckCountOffset[(u32)&((Manager*)0)->count==0x920 ? 1 : -1];
typedef char CheckGenerationOffset[(u32)&((Manager*)0)->serial==0x922 ? 1 : -1];
typedef char CheckRefsOffset[(u32)&((Manager*)0)->refs==0x924 ? 1 : -1];
typedef char CheckRangeStartOffset[(u32)&((Manager*)0)->len==0x928 ? 1 : -1];
typedef char CheckRangeEndOffset[(u32)&((Manager*)0)->active==0x92A ? 1 : -1];
