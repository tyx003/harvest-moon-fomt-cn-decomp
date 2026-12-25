/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetDisplayRegs func_08008920
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
// 0x080019D8 —— ExecutePhase（intro_scene 演出阶段执行器），中文版
//
// 来源：移植自美版反编译工程 harvest-moon-fomt-decomp 的 src/sub_080019EC.c
//   （美版地址 0x080019EC = 中文版 0x080019D8，两版函数长度同为 2824 B / 0xB08）
//   该源码在美版上已逐字节匹配；移植到中文版只需改下面几处版本差异。
//
// 中文版与美版的差异（已在本文件中改好）：
//   1. 资源数据地址：0x0874AA1C -> 0x084D1154（主背景），
//                    0x0874E38C -> 0x084D4AC4（调色板）；
//   2. 全局表 D_080E86D0 -> gUnk_080E7AA4（4 张拼图块表）；
//   3. 常量：p+0x6BBC 处 0xFFA00000 -> 0xFFC80000；
//   4. 资源 id：p+0x6BE0 处 1 -> 2，p+0x6C00 处 4 -> 5；
//   5. 符号：FillMemoryDma3 -> func_08008EC0，CopyMemoryDma3 -> func_08008E6C，
//            DecompressHuffman -> Unpack，GetDisplayRegs -> func_08008920，
//            SetAnimationSequence -> func_0805E5A4，HandleToIndex -> func_080074C8，
//            ResolveTileSlot -> func_08007D54，sub_0805E7A4 -> func_0805E4D4。
//
// 编译验证（默认 -O2、无 .s 后处理）：
//   python Tools/verify.py func 0x080019D8 0xB08 Tools/p19d8/final/intro_scene_080019D8.c
//   -> MATCH 2824 bytes (97 relocs)
//
// 说明：本函数是「演出阶段执行器」：清屏 -> 主背景 Unpack -> i=0..3 拼图 ->
//   13 次 LCD 影子写 -> 清零记录区 -> G1..G14 共 14 组「管理器 + 资源 id +
//   虚调用填 0x20 字节记录 + DMA 到 VRAM/调色板」的装载。
//   代码里保留了原工程的 goto 循环、fetch19/fetch19p 宏、WR16、
//   do-while 链等「形状」写法，这些是为了让 agbcc 生成与 ROM 一致的字节。

#include "prelude.h"
#include "gbaio.h"
#undef EC
#define EC

typedef struct {void *data; u16 size; u16 pad;} Slice19;
typedef struct {Slice19 a,b,c,d;} Result19;
extern void * const gUnk_080E7AA4[4];
EC void DmaTransfer_FillMemoryDma3(i32 fill, void * dst, u32 len);
EC void DmaTransfer_CopyMemoryDma3(void * src, void * dst, u32 len);
EC void Unpack(void * src, void * dst);
EC u16 * SceneContext_GetDisplayRegs(void * ctx);
EC void func_0805E5A4(void * mgr, u32 id);
EC i32 TilePaletteManager_PalettePool_HandleToIndex(void * a, u32 b);
EC i32 TilePaletteManager_TilePool_ResolveHandle(void * a, u32 b);
EC void func_0805E4D4(void * out, void * array, u32 idx);
void memcpy_(void *, void *, i32) asm("memcpy");
typedef struct {u8 *data;} Frames19;
typedef struct {void **vt;} Obj19;
typedef struct {Obj19 *obj; Frames19 frames; u32 x8; u16 idx;} Anim19;
static inline u16 frameid19(Frames19 *f,u32 off){return *(u16*)(f->data+off);}
typedef Result19 (*Get19)(void*,u32);
#define fetch19(t,a) ({Anim19 *_a=(a);t=((Get19)(_a->obj->vt[4]))(_a->obj,frameid19(&_a->frames,_a->idx*4));memcpy_(&t,&t,32);})
static inline i32 pal19(u8 *q){return TilePaletteManager_PalettePool_HandleToIndex(q,*(i32*)(q+4));}
static inline i32 obj19(u8 *q){return TilePaletteManager_TilePool_ResolveHandle(q,*(i32*)(q+4));}
#define clear19z(s,z) ({Slice19 *_s=(s);_s->data=(void*)z;_s->size=z;})
static inline u16 size19(Slice19 *p){return p->data?p->size:0;}
typedef void (*Get19p)(Result19*,void*,u32);
#define fetch19p(t,a) ({Anim19 *_a=(a);u32 _id;Result19 *_q;((Get19p)(_a->obj->vt[4]))(_q,_a->obj,(_id=frameid19(&_a->frames,_a->idx*4),_q=(Result19*)((u8*)&r+(((u32)(u16)(u32)(_id))>>16)+32),_id));memcpy_(&t,&t,32);})
#define WR16(d,v) ({u16 *_d=(d);u16 _v[2];*_v=(v);*_d=*_v;})
void IntroScene_ExecutePhase(u8 *p) asm("func_080019D8");
extern void IntroScene_ExecutePhase(u8 *p);
void IntroScene_ExecutePhase(u8 *p)
{
i32 i,j,k;
u16 *a,*c;
u32 offset;
u16 *reg;
i16 *cnt;
u32 base;
u32 z;
i32 jn;
DmaTransfer_FillMemoryDma3(0,(void*)(MEM_VRAM + 0x7FE0),32);
DmaTransfer_FillMemoryDma3(-1,(void*)(MEM_VRAM + 0xC000),4096);
DmaTransfer_FillMemoryDma3(-1,(void*)(MEM_VRAM + 0xD000),4096);
DmaTransfer_FillMemoryDma3(-1,(void*)(MEM_VRAM + 0xE000),4096);
DmaTransfer_FillMemoryDma3(-1,(void*)(MEM_VRAM + 0xF000),4096);
Unpack((void*)0x084D1154,(void*)MEM_VRAM);
DmaTransfer_CopyMemoryDma3((void*)0x084D4AC4,(void*)MEM_PALETTE,512);
({u16 tiles[2048];
for(i=0;i<4;i++){
Unpack(gUnk_080E7AA4[i],tiles);
base=i<<12;
for(j=0;j<32;j=jn){
{u32 t;offset=(j<<6);c=(u16*)((j<<7)+(u32)(tiles+32+(((u32)(u16)(u32)(jn=j+1))>>16)));a=(u16*)((j<<7)+(u32)tiles);t=base+0xC000;offset+=t;}
k=31;
loop:
*(u16*)(MEM_VRAM+offset)=*a;
*(u16*)((MEM_VRAM + 0x800)+offset)=*c;
c++;a++;offset+=2;
k--;
if(k>=0)goto loop;
}}
0;});
({u16 *_d=(&SceneContext_GetDisplayRegs(p)[0]);u16 _v[2];*_v=(8000);z=0;*_d=*_v;});
WR16(&SceneContext_GetDisplayRegs(p)[4],22595);
WR16(&SceneContext_GetDisplayRegs(p)[5],23106);
WR16(&SceneContext_GetDisplayRegs(p)[6],23617);
WR16(&SceneContext_GetDisplayRegs(p)[7],24128);
WR16(&SceneContext_GetDisplayRegs(p)[8],z);
WR16(&SceneContext_GetDisplayRegs(p)[9],z);
WR16(&SceneContext_GetDisplayRegs(p)[10],z);
WR16(&SceneContext_GetDisplayRegs(p)[11],z);
WR16(&SceneContext_GetDisplayRegs(p)[12],z);
WR16(&SceneContext_GetDisplayRegs(p)[13],z);
WR16(&SceneContext_GetDisplayRegs(p)[14],z);
WR16(&SceneContext_GetDisplayRegs(p)[15],z);
({Result19 r,tmp;
clear19z(&r.a,z);clear19z(&r.b,z);clear19z(&r.c,z);clear19z(&r.d,z);
fetch19p(tmp,(Anim19*)(p+0x6ba0));r=tmp;
DmaTransfer_CopyMemoryDma3((u8*)r.c.data+0x120,(void*)(MEM_PALETTE + 0x320),0xE0);
DmaTransfer_CopyMemoryDma3(r.b.data,(void*)(MEM_VRAM + 0x10000),size19(&r.b));
{i16 n=size19(&r.b)>>5;*(i16*)(p+0x6c60)=n;}
*(i32*)(p+0x6bb8)=0x780000;
*(i32*)(p+0x6bbc)=0xffc80000;
fetch19(tmp,(Anim19*)(p+0x6bc0));r=tmp;
DmaTransfer_CopyMemoryDma3(r.b.data,(void*)((MEM_VRAM + 0x10000)+(*(i16*)(p+0x6c60)<<5)),size19(&r.b));
*(i32*)(p+0x6bd8)=0x780000;
*(i32*)(p+0x6bdc)=0x580000;
func_0805E5A4(p+0x6aa0,352);
fetch19(tmp,(Anim19*)(p+0x6aa0));r=tmp;
DmaTransfer_CopyMemoryDma3(r.c.data,(void*)((MEM_PALETTE + 0x200)+(pal19(p+0x6c80)<<5)),size19(&r.c));
*(i32*)(p+0x6ab8)=0x1080000;
*(i32*)(p+0x6abc)=0x940000;
func_0805E5A4(p+0x6ac0,834);
fetch19(tmp,(Anim19*)(p+0x6ac0));r=tmp;
DmaTransfer_CopyMemoryDma3(r.c.data,(void*)((MEM_PALETTE + 0x200)+(pal19(p+0x6cb8)<<5)),size19(&r.c));
*(i32*)(p+0x6ad8)=0x1080000;
*(i32*)(p+0x6adc)=0x940000;
fetch19(tmp,(Anim19*)(p+0x6ae0));r=tmp;
DmaTransfer_CopyMemoryDma3(r.c.data,(void*)((MEM_PALETTE + 0x200)+(pal19(p+0x6c90)<<5)),size19(&r.c));
*(i32*)(p+0x6af8)=0x280000;
*(i32*)(p+0x6afc)=0x540000;
func_0805E5A4(p+0x6b00,690);
fetch19(tmp,(Anim19*)(p+0x6b00));r=tmp;
DmaTransfer_CopyMemoryDma3(r.c.data,(void*)((MEM_PALETTE + 0x200)+(pal19(p+0x6ca0)<<5)),size19(&r.c));
*(i32*)(p+0x6b18)=0x1100000;
*(i32*)(p+0x6b1c)=0x940000;
func_0805E5A4(p+0x6b20,2340);
fetch19(tmp,(Anim19*)(p+0x6b20));r=tmp;
*(i32*)(p+0x6b38)=0xfff00000;
*(i32*)(p+0x6b3c)=0x940000;
func_0805E5A4(p+0x6b40,1840);
func_0805E5A4(p+0x6b60,1840);
fetch19(tmp,(Anim19*)(p+0x6b40));r=tmp;
DmaTransfer_CopyMemoryDma3(r.c.data,(void*)((MEM_PALETTE + 0x200)+(pal19(p+0x6cc8)<<5)),size19(&r.c));
*(i32*)(p+0x6b58)=0x280000;
*(i32*)(p+0x6b5c)=0x200000;
*(i32*)(p+0x6b78)=0xc80000;
*(i32*)(p+0x6b7c)=0x200000;
func_0805E5A4(p+0x6b80,2330);
fetch19(tmp,(Anim19*)(p+0x6b80));r=tmp;
DmaTransfer_CopyMemoryDma3(r.c.data,(void*)((MEM_PALETTE + 0x200)+(pal19(p+0x6ce8)<<5)),size19(&r.c));
DmaTransfer_CopyMemoryDma3(r.b.data,(void*)((MEM_VRAM + 0x10000)+(obj19(p+0x6cd0)<<5)),size19(&r.b));
func_0805E5A4(p+0x6b80,2331);
fetch19(tmp,(Anim19*)(p+0x6b80));r=tmp;
DmaTransfer_CopyMemoryDma3(r.b.data,(void*)((MEM_VRAM + 0x10000)+(obj19(p+0x6cd8)<<5)),size19(&r.b));
func_0805E5A4(p+0x6b80,2332);
fetch19(tmp,(Anim19*)(p+0x6b80));r=tmp;
DmaTransfer_CopyMemoryDma3(r.b.data,(void*)((MEM_VRAM + 0x10000)+(obj19(p+0x6ce0)<<5)),size19(&r.b));
func_0805E5A4(p+0x6be0,2);
fetch19(tmp,(Anim19*)(p+0x6be0));r=tmp;
DmaTransfer_CopyMemoryDma3(r.c.data,(void*)((MEM_PALETTE + 0x200)+(pal19(p+0x6d00)<<5)),size19(&r.c));
DmaTransfer_CopyMemoryDma3(r.b.data,(void*)((MEM_VRAM + 0x10000)+(obj19(p+0x6cf0)<<5)),size19(&r.b));
*(i32*)(p+0x6bfc)=0x700000;
func_0805E5A4(p+0x6c00,5);
fetch19(tmp,(Anim19*)(p+0x6c00));r=tmp;
DmaTransfer_CopyMemoryDma3(r.b.data,(void*)((MEM_VRAM + 0x10000)+(obj19(p+0x6cf8)<<5)),size19(&r.b));
*(i32*)(p+0x6c1c)=0x700000;
fetch19(tmp,(Anim19*)(p+0x6c20));r=tmp;
DmaTransfer_CopyMemoryDma3(r.c.data,(void*)((MEM_PALETTE + 0x200)+(pal19(p+0x6d10)<<5)),size19(&r.c));
DmaTransfer_CopyMemoryDma3(r.b.data,(void*)((MEM_VRAM + 0x10000)+(obj19(p+0x6d08)<<5)),size19(&r.b));
*(i32*)(p+0x6c38)=0x780000;
*(i32*)(p+0x6c3c)=0x900000;
func_0805E4D4(&tmp,p+0x6a40,0);r=tmp;
DmaTransfer_CopyMemoryDma3(r.c.data,(void*)((MEM_PALETTE + 0x200)+(pal19(p+0x6d20)<<5)),size19(&r.c));
DmaTransfer_CopyMemoryDma3(r.b.data,(void*)((MEM_VRAM + 0x10000)+(obj19(p+0x6d18)<<5)),size19(&r.b));
*(i32*)(p+0x6c5c)=0x780000;
 k=100; k=101; k=102; k=103; k=104; k=105; k=106; k=107; k=108; k=109; k=110; k=111;
    0;});
}
