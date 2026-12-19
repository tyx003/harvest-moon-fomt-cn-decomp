#include "prelude.h"
#include "gbaio.h"
#undef EC

typedef struct {void *p; u16 n;} ChunkA2;
typedef struct {ChunkA2 c[4];} FrameA2;
typedef struct { u8 bytes[3]; u8 last; } __attribute__((aligned(4))) TargetFnA2;
void func_080D30D0(void*,void*,u32,TargetFnA2);
static inline void callA2(void*out,void*m,u32 k,TargetFnA2*fn){func_080D30D0(out,m,k,*fn);}

i32 func_08008920(i32 *);
void func_08008EC0(i32, void *, i32);
void func_080D07E4(void *, void *);
void func_08008E6C(void *, void *, u32);
void func_0805E4D4(FrameA2 *, void *, i32);
void *func_080D314C(void *, const void *, u32);
i32 func_080074C8(void *, u32);
u32 func_08007D54(void *, u32);
void func_0805E5A4(void *, i32);

static inline u8 **TableA2(u8 *anim){return (u8**)(anim+4);}
static inline u32 HandleA2(u8 *p){return *(u32*)(p+4);}
static inline u32 IndexA2(u8 *p){return *(u16*)(p+12);}
static inline u32 EntryA2(u8 *p,u32 i){u8 **table=TableA2(p);u32 off=i*4;return *(u16*)(*table+off);}
static inline void GetFrameA2(FrameA2 *out,u8 *anim) {
    void *obj=*(void**)anim;
    void **v=*(void***)obj; callA2(out,obj,EntryA2(anim,IndexA2(anim)),(TargetFnA2*)(v+4));
}
static inline void InitChunkA2(ChunkA2 *p, i32 v){p->p=(void *)v;p->n=v;}
static inline u32 ChunkSizeA2(ChunkA2 *p){return p->p?p->n:0;}
#define ChunkPtrA2(q) ((q)->p)
static inline i32 palget(u8 *a){return func_080074C8(a,HandleA2(a));}
static inline u32 tileget(u8 *a){return func_08007D54(a,HandleA2(a));}
#define PAL(ch,k) func_08008E6C(ChunkPtrA2(ch),(void*)((MEM_PALETTE + 0x200)+(palget(o+(k))<<5)),ChunkSizeA2(ch))
#define TILE(ch,k,b,n) func_08008E6C(ChunkPtrA2(ch),(void*)((b)+((tileget(o+(k))+(n))<<5)),ChunkSizeA2(ch))
#define HZ(x) ((u32)(x)>>16>>16)
#define TILEH(ch,k,b,n,h) func_08008E6C(ChunkPtrA2(ch),(void*)((b)+((tileget(o+HZ(h)+(k))+(n))<<5)),ChunkSizeA2(ch))
#define FRAME(a) GetFrameA2(&temp,o+(a)); func_080D314C(&temp,&temp,32); frame=temp;

void func_080A25DC(u8 *o) {
    volatile i16 scratch;
    FrameA2 frame;
    FrameA2 temp;
    i16 h[1]; i32 fill;
    { i16 *q=(i16 *)func_08008920((i32 *)o); scratch=h[0]=0; *(i16 *)((u8 *)q+0x14)=h[0]; }
    { i16 *q=(i16 *)func_08008920((i32 *)o); scratch=h[0]; *(i16 *)((u8 *)q+0x16)=h[0]; }
    { i16 *q=(i16 *)func_08008920((i32 *)o); scratch=h[0]; *(i16 *)((u8 *)q+0x18)=h[0]; }
    { i16 *q=(i16 *)func_08008920((i32 *)o); scratch=h[0]; *(i16 *)((u8 *)q+0x1A)=h[0]; }
    { i16 *q=(i16 *)func_08008920((i32 *)o); scratch=h[0]; *(i16 *)((u8 *)q+0x1C)=h[0]; }
    { i16 *q=(i16 *)func_08008920((i32 *)o); scratch=h[0]; *(i16 *)((u8 *)q+0x1E)=h[0]; }
    func_08008EC0(0,(void *)(MEM_VRAM + 0x7FE0),0x20);
    { i32 neg1=-1;
    func_08008EC0(neg1,(void *)(MEM_VRAM + 0xE000),0x800);
    func_08008EC0(neg1,(void *)(MEM_VRAM + 0xE800),0x800);
    func_08008EC0(neg1,(void *)(MEM_VRAM + 0xF000),0x800); }
    func_080D07E4((void *)0x084D5430,(void *)(MEM_VRAM + 0xE000));
    func_080D07E4((void *)0x084D5458,(void *)(MEM_VRAM + 0xE800));
    func_080D07E4((void *)0x084D5508,(void *)(MEM_VRAM + 0xF000));
    func_080D07E4((void *)0x084D556C,(void *)MEM_VRAM);
    func_08008E6C((void *)0x084D5808,(void *)MEM_PALETTE,0x200);
    { i16 *q=(i16 *)func_08008920((i32 *)o); scratch=0x1E40; fill=0; *(i16 *)q=0x1E40; }
    { i16 *q=(i16 *)func_08008920((i32 *)o); scratch=0x1C43; *(i16 *)((u8 *)q+0xE)=0x1C43; }
    { i16 *q=(i16 *)func_08008920((i32 *)o); scratch=0x1D41; *(i16 *)((u8 *)q+0xC)=0x1D41; }
    { i16 *q=(i16 *)func_08008920((i32 *)o); scratch=0x1E42; *(i16 *)((u8 *)q+0xA)=0x1E42; }
    InitChunkA2(&frame.c[0], fill);
    InitChunkA2(&frame.c[1], fill);
    InitChunkA2(&frame.c[2], fill);
    InitChunkA2(&frame.c[3], fill);
    { u8 *src = o + 0x80; func_0805E4D4(&temp, src, 0); } frame=temp;
    PAL(&frame.c[2],0x1AC);
    TILE(&frame.c[1],0x1A4,(MEM_VRAM + 0x10000),0);
    func_0805E5A4(o+0xB0,0);
    FRAME(0xB0)
    PAL(&frame.c[2],0x17C);
    func_0805E5A4(o+0xB0,15);
    FRAME(0xB0)
    PAL(&frame.c[2],0x184);
    func_0805E5A4(o+0xB0,21);
    FRAME(0xB0)
    PAL(&frame.c[2],0x18C);
    {
        i32 i, offset; do { do { do { offset = 0; } while (0); } while (0); } while (0);
        for(i=0;i<=21;i++) {
            func_0805E5A4(o+0xB0,i);
            FRAME(0xB0)
            do { do { u32 t=i*2; *(u16*)(({u8*b=o+0x140+HZ(i); b;})+t)=offset; } while (0); } while (0);
            TILEH(&frame.c[1],0x174,(MEM_VRAM + 0x10000),offset,i);
            offset+=ChunkSizeA2(&frame.c[1])>>5;
        }
    }
    func_0805E5A4(o+0xE0,0);
    FRAME(0xE0)
    PAL(&frame.c[2],0x19C);
    {
        i32 i, offset = 0;
        for(i=0;i<=3;i++) {
            func_0805E5A4(o+0xE0,i);
            FRAME(0xE0)
            do { do { u32 t=i*2; *(u16*)(({u8*b=o+0x16C+HZ(i); b;})+t)=offset; } while (0); } while (0);
            TILEH(&frame.c[1],0x194,(MEM_VRAM + 0x10000),offset,i);
            offset+=ChunkSizeA2(&frame.c[1])>>5;
        }
    }
}
