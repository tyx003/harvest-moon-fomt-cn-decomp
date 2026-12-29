/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PaletteHandleSet_Init func_08007714
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_TileHandleSet_Init func_08008364
#define TilePaletteManager_TileHandleSet_Destroy func_0800836C
#define SceneContext_Unresolved_08008AE8 func_08008AE8
#define SceneContext_WaitForVBlank func_08008AF8
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#define DmaTransfer_BuildFillDescriptor func_08008F68
#define InputManager_Construct func_080091AC
#define InputManager_ConstructDefault func_080091F0
#define InputManager_UpdateRepeatKeys func_08009270
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StateDestroy func_0800932C
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#define ScreenFade_Update func_080093B4
#define ScreenFade_GetStep func_080094AC
#define OamBuffer_Init func_0800974C
#define IntrusiveTaskList_NodeDestroy func_080098B4
#define SceneController_UpdateFrame func_08011CB8
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* func_080D7930 —— 农场/田地场景（Field scene）的主循环（每帧一次）
 * 美版对应 sub_080D81C4（w129 的 12 KB 大函数的干净重写版）。
 *
 * 参数:
 *   out   —— 隐藏返回槽：返回 SmartPtr<AScene>（下一个场景对象）
 *   scene —— 场景状态结构体（this）
 *
 * scene 用到的字段（下方有同名宏）:
 *   +0x10  / +0x5C / +0x60  显示寄存器影子（DISPSTAT / 亮度 / 混合控制之类）
 *   +0x68  SceneContext（场景服务上下文：VBlank / 输入 / 显示寄存器 / 队列）
 *   +0x88  进入时用的地图 id
 *   +0x8C  GAME  = GameState（整局存档状态）
 *   +0x90  入场模式：switch (W(scene,0x90)) 决定进入时做什么
 *   +0x94  地图 id（配合 +0x88）
 *   +0x98  (x, y)（i16 × 2）
 *   +0x9C  STATE = 本函数的状态机状态（见下表）
 *   +0xA0  FADER（ScreenFade 状态）
 *   +0xA4  NEXT  （下一场景对象）
 *   +0xA8  MAP   （世界对象 GameObject：GetEntity / GetMapTerrain 等）
 *   +0xAC  DLG   （对话框对象）
 *   +0xB4  HUD
 *   +0xB8  MENU
 *   +0xD0  PVec（vector<void*>；+0xC0..0xCC 的 4 个回调登记在这里）
 *   +0xE0  倒计时（状态 21）
 *   +0xE4  正在等待的实体（状态 22）
 *   +0xE8/0xE9 退出标志 / 颜色（BeginExit、BeginExit2）
 *   +0xEC..0xEF 调色板渐变参数（状态 26）
 *   +0xF0  可释放的小对象
 *
 * STATE 表（0 = 田野正常；14..29 这些“等待”状态多由脚本命令设置）:
 *   0   田野正常：HUD 更新 + 按键（菜单 / 换 HUD / 手持物品）
 *   1   菜单（MENU）选择中；按选项生成 NEXT
 *   2   脚本 / 事件推进（引擎空闲时弹脚本事件队列；队列空 → 清理并回 0）
 *   3/4/5  等淡出 → 切到下一场景对象
 *   6   对话 / 选项处理（DLG 选项 1/2/3/4 各有分支）
 *   7   等 HUD 关闭 → 打开菜单
 *   8   等菜单关闭 → 恢复 HUD → 0
 *   9   等淡出 → 返回 NEXT
 *   10  等对话框关闭 → 回菜单
 *   11  等淡出 → 返回 NEXT
 *   12  等对话框可显示文字 → 设置文字 → 6
 *   13  等菜单关闭 → 新建对话框 → 12
 *   14/15/16  等对话框状态（3 / 0 / 3）→ 回 2
 *   17  对话框按键 → 0..5 的选项结果 → 回 2
 *   18  等淡出完成 → 标记退出 → 回 2
 *   19  等淡入完成 → 回 2
 *   20  关闭对话框窗口 → 把选项结果给脚本 → 回 2
 *   21  倒计时 H(scene,0xE0) 到 0 → 回 2
 *   22  等实体移动完成（func_08032104(实体) == 1）→ 回 2
 *   23  等镜头移动结束（MAP 虚槽 +0x28）→ 回 2
 *   24  立即返回 NEXT（脚本切场景）
 *   25  等玩家实体（entity 0）的状态（MAP 的 +0x14 表 +0x3C）→ 回 2
 *   26  调色板逐帧渐变（scene+0xEF 计到 120）→ 回 2
 *   27/28  等实体 93 的查询（func_080385A0 / func_0803856C）→ 回 2
 *   29  等音效 / BGM（SoundManager_Unresolved_08008CD8(scene+0xBC)）→ 回 2
 *
 * 每帧流程（下方 for (;;)）:
 *   1) InputManager_UpdateRepeatKeys + 记时间 + rand
 *   2) 按 STATE 定 busy（等待类状态 busy = 0，输入会转给地图）
 *   3) 按 STATE 更新 HUD / MENU / DLG
 *   4) 按 STATE 推进状态机（可能 goto ret，直接返回 *out 的下一场景）
 *   5) !busy 时把按键交给 MAP；推调色板 / 画地图；刷新 HUD 时钟
 *   6) SceneController_UpdateFrame(scene, buf) 提交本帧
 *
 * 注意: TW / TWV / HB / tA / tA1，以及那行标了 PAD 的 dz 赋值，都是 agbcc
 *       逐字节匹配的“技巧”，不要随意改；改完跑 python build.py compare 验证。
 */
/* ── 数据类型 ─────────────────────────────────────────────────────────────
 *   KeyState / KeyBits  输入状态（InputManager 构造时的 30/4 重复延迟）
 *   PVec / RVec         vector<void*> / vector<Rec16>（自写的小 vector）
 *   Rec16               16 字节传输记录（DmaTransfer_BuildFillDescriptor 填）
 *   Pair                脚本事件队列元素 {事件号, 参数}
 *   Rec12               “对象 kind + 参数”（NEWX 用）
 *   T16                 给 VBlank 回调用的小节点 {a, b, vt, ptr}
 *   Ref                 智能引用 {owner, p}
 *   Bits / Location     选项位域 / 地图坐标
 *   Queue               Pair 队列（count + items[]）
 *   Date / DateB        GameState 的日期时间（W(GAME, 16) 起）
 */
typedef struct { u16 held, f2, pressed, f6, bits; u8 rest[26]; } KeyState;
typedef struct { u16 b0:1, b1:1, b2:1, b3:1, b4:1, b5:1, b6:1, b7:1; } __attribute__((packed, aligned(2))) KeyBits;
typedef struct { void **begin, **end; i32 pad; void **cap; } PVec;
typedef struct { u32 w[4]; } Rec16;
typedef struct { Rec16 *begin, *end; i32 pad; Rec16 *cap; } RVec;
typedef struct { i32 a, b; } Pair;
typedef struct { i32 kind, a, b; } Rec12;
typedef struct { u32 a, b; void *vt; void *ptr; } T16;
typedef struct { void *owner; void *p; } Ref;
typedef struct { u16 a:5; u16 b:6; } __attribute__((packed, aligned(2))) Bits;
typedef struct { u32 map:10; i32 x:16; i32 y:16; } __attribute__((packed, aligned(2))) Location;
typedef struct { i32 count; Pair items[1]; } Queue;
typedef struct { u32 year:3; u32 p0:5; u32 season:2; u32 day:5; u32 p1:1; u32 hour:5; u32 min:6; u32 p2:5; } Date;
typedef struct { u8 year:3; u8 unused:5; u8 season:2; u8 day:5; u8 pad:1; u16 clock; } __attribute__((packed)) DateB;

/* ── 直接引用的 ROM 数据（vtable / 文本） ── */
extern u8 D_080E4F30[], D_080E52B4[], D_080E52F4[], D_080E5054[], D_080E5284[], D_080E5064[], D_080E52D4[];
extern u8 D_080E5194[], D_080E5294[], D_080E52E4[], D_080E5134[];
extern u8 D_080EFDF8[], D_080EFE08[], D_080EFE18[], D_080EFE24[], D_080EFE2B[];

/* ── 外部函数声明 ── */
void InputManager_Construct(void *, i32, i32);
void OamBuffer_Init(void *, i32, i32);
void *SceneContext_Unresolved_08008AE8(void *);
void func_080D30CC(void *, void *, void *);
void SceneContext_WaitForVBlank(void *);
void IntrusiveTaskList_NodeDestroy(void *, i32);
void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void *);
void *func_080D31B0(void *, const void *, u32);
void *func_080005D4(u32);
void func_08000608(void *);
void *ScreenFade_StateConstruct(void *, void *);
void ScreenFade_StateDestroy(void *, i32);
void *func_0803B244(void *, void *);
#define FieldObjectRuntime_Create func_0801F910
void FieldObjectRuntime_Create(void *, void *, i32, i32);
void func_080DBA68(void *, u32, i32, i32);
void func_080DBB14(void *, i32, i32, i32, i32);
void func_080DBA48(void *, i32, i32);
void *func_0803C2E0(void *, i32, i32, i32, i32);
void *func_0803BD0C(void *, i32, i32, i32, i32, i32);
void func_0803CB10(void *, void *, i32);
void func_0803D014(void *, i32);
void ScreenFade_StartTowardZero(void *, i32, i32, i32);
void ScreenFade_StartTowardFull(void *, i32, i32, i32);
void TilePaletteManager_TileHandleSet_Init(void *);
void TilePaletteManager_PaletteHandleSet_Init(void *);
void TilePaletteManager_PaletteHandleSet_Destroy(void *, i32);
void TilePaletteManager_TileHandleSet_Destroy(void *, i32);
void *func_08050A4C(void *, i32, i32, i32, i32, void *, void *);
void func_08050A98(void *, i32);
void func_08050AF4(void *);
void func_08050AE8(void *);
void func_08050B00(void *);
i32 func_08050B7C(void *);
void func_08050B98(void *, void *, void *, void *, void *, i32, i32, i32);
void func_0803F52C(void *, u32);
void func_0803F4EC(void *, u32, u32);
void func_080D76F4(void *);
void InputManager_UpdateRepeatKeys(void *);
i32 func_080D099C(void);
i16 ScreenFade_GetStep(void *);
i32 func_0803BDA0(void *, void *, void *, void *, void *, void *, void *);
i32 func_08050AC8(void *, void *, void *, void *, void *, void *, void *);
void InputManager_ConstructDefault(void *, u32);
u32 func_0803BC30(void *);
u8 func_08037E9C(void *);
u32 func_08050AC0(void *);
void *func_0803B490(void *, void *, i32);
u32 func_0803C2D4(void *);
void func_0803C2D8(void *);
u8 func_08032104(void *);
u8 func_080385A0(void *);
u8 func_0803856C(void *);
u8 SoundManager_Unresolved_08008CD8(void *);
void DmaTransfer_BuildFillDescriptor(void *, u16, i32, i32);
u32 func_080D0706(u32, u32);
u32 func_080D0692(u32, u32);
void func_0803CFB4(void *, i32);
void func_0803CEA4(void *, u32);
void func_0803CE00(void *, i32, u32);
void func_0803CD90(void *, i32);
void func_0803CF5C(void *, u8);
u8 func_0800DC14(void *);
void func_0803D0B4(void *);
u32 func_0800DBF0(void *);
i32 func_0800E530(void *, u32);
u16 func_0800DB40(void *);
void func_0803D078(void *, u32);
void ScreenFade_Update(void *);
void SceneController_UpdateFrame(void *, void *);

/* ── 通用访问宏：W = i32、P = 指针、H = u16、B = u8（p 基址，o 字节偏移） ── */
#define W(p, o) (*(i32 *)((u8 *)(p) + (o)))
#define P(p, o) (*(void **)((u8 *)(p) + (o)))
#define H(p, o) (*(u16 *)((u8 *)(p) + (o)))
#define B(p, o) (*(u8 *)((u8 *)(p) + (o)))
extern u8 *D_0300040C;
/* G0 = 0x0300040C 处的全局对象（“游戏场景”对象）。
 * VC0 / VC4 / VC20 取对象的 vtable 槽：VC0 是第 1 个 vtable，VC4 取 o+4 处的，
 * VC20 取 o+20 处的（多继承 / 接口子对象）。o 是对象指针，off 是槽的字节偏移。 */
#define G0 D_0300040C
#define VC0(o, off, T) (*(T *)(*(u8 **)(o) + (off)))
#define VC4(o, off, T) (*(T *)(*(u8 **)((u8 *)(o) + 4) + (off)))
#define VC20(o, off, T) (*(T *)(*(u8 **)((u8 *)(o) + 20) + (off)))
/* 函数指针类型：FnV = void f(void*)；FnD = void f(void*, i32)；FnB = u8 f(void*)；
 * FnG = void* f(void*, i32)；FnH = void f(void*, void*, void*, void*, void*)；
 * FnP = void f(void*, void*) */
typedef void (*FnV)(void *);
typedef void (*FnD)(void *, i32);
typedef u8 (*FnB)(void *);
typedef void *(*FnG)(void *, i32);
typedef void (*FnH)(void *, void *, void *, void *, void *);
typedef void (*FnP)(void *, void *);

/* ---- vector<void*> at scene+0xD0 ---- */
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
/* 分配：先走 func_080CFA7C（堆），失败再走 func_080D3378（兜底/重试） */
static inline void *Allocate(u32 bytes) { void *p = func_080CFA7C(bytes); if (p == 0) { p = func_080D3378(bytes); } return p; }
static inline void **AllocP(u32 n) { return n != 0 ? (void **)Allocate(n * 4) : 0; }
static inline void **CopyP(void **first, void **last, void **result) {
    if (last != first) { u32 n = (u8 *)last - (u8 *)first; return (void **)((u8 *)func_080D31B0(result, first, n) + n); }
    return result;
}
static inline void FillInsertP(PVec *v, void **pos, u32 n, void *const *x) {
    u32 old_size = pos - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    void **new_start = AllocP(len);
    void **new_finish;
    new_finish = CopyP(v->begin, pos, new_start);
    new_finish = (void **)((u32)new_finish + (((u32)new_finish << 6) & 32));
    { u32 k = n; for (; k != 0; k--) { *new_finish++ = *x; } if (v->begin != 0) { func_080CFAE4(v->begin); } }
    { void **ec = (void **)(len * 4 + (u32)new_start); v->begin = new_start; v->end = new_finish; v->cap = ec; }
}
static inline PVec *VecP(u8 *s) { return (PVec *)(s + 0xD0); }
static inline void *const *TmpP(void **t, void *val) { *t = val; return t; }
static inline void PushBackP(PVec *v, void *const *x) {
    if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; } else { FillInsertP(v, v->end, 1, x); }
}

/* ---- vector<Rec16> at scene+0 ---- */
static inline Rec16 *AllocR(u32 n) { return n != 0 ? (Rec16 *)Allocate(n * 16) : 0; }
static inline Rec16 *UCopyR(Rec16 *first, Rec16 *last, Rec16 *result)
{
    for (; first != last; first++, result++) {
        if (result != 0) { *result = *first; }
    }
    return result;
}
static inline Rec16 *UFillNR(u32 n, Rec16 *first, const Rec16 *x)
{
    for (; n != 0; n--, first++) {
        if (first != 0) { *first = *x; }
    }
    return first;
}
static inline void DestroyR(Rec16 *first, Rec16 *last) { for (; first != last; first++) { } }
static inline void DeallocR(Rec16 *p) { if (p != 0) { func_080CFAE4(p); } }
static inline void FillInsertR(RVec *v, Rec16 *pos, u32 n, const Rec16 *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    Rec16 *new_start = AllocR(len);
    Rec16 *new_finish;
    new_finish = new_start;
    new_finish = UCopyR(v->begin, pos, new_finish);
    if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; } else { new_finish = UFillNR(n, new_finish, x); }
    { Rec16 *l = v->end; DestroyR(v->begin, l); }
    DeallocR(v->begin);
    { Rec16 *ec = (Rec16 *)(len * sizeof(Rec16) + (u32)new_start); v->begin = new_start; v->end = new_finish; v->cap = ec; }
}
static inline void PushBackR(RVec *v0, const Rec16 *x) {
    RVec *v = v0;
    if (v0->end != v0->cap) { if (v0->end != 0) { *v0->end = *x; } v0->end++; } else { FillInsertR(v, v0->end, 1, x); }
}
static inline void *Id(void *p) { return p; }
static inline void MkRefI(Ref *t0, void *o, void *v) { Ref *u = t0; u->owner = o; t0->p = v; u = 0; }
/* build a Rec16 in t (func_08008F68) and push it */
static inline void PushRecR(RVec *v0, u32 *t, u16 h, i32 k) {
    RVec *v = v0; const Rec16 *x;
    DmaTransfer_BuildFillDescriptor(t, h, k, 2);
    x = (const Rec16 *)Id(t);
    if (v0->end != v0->cap) { if (v0->end != 0) { *v0->end = *x; } v0->end++; } else { FillInsertR(v, v0->end, 1, x); }
}
/* same, the fast-path copy re-reads x (hidden zero = cse cannot replace x by &t) */
static inline void PushRecR2(RVec *v0, u32 *t, u16 h, i32 k) {
    RVec *v = v0; const Rec16 *x;
    DmaTransfer_BuildFillDescriptor(t, h, k, 2);
    x = (const Rec16 *)Id(t);
    if (v0->end != v0->cap) { if (v0->end != 0) { *v0->end = *x; } v0->end++; } else { FillInsertR(v, v0->end, 1, x); }
}

/* ── 智能指针（置位 / 释放） ────────────────────────────────────────────
 * ResetA  : 释放 old（ScreenFade_StateDestroy），*slot = t
 * ResetV0 : 释放 old 的 vtable[8]（虚拟析构），*slot = t
 * ResetV4 : 同上，但 vtable 在 old+4 处
 * ResetD  : 释放 old（func_08050A98），*slot = t
 * DelV0   : 释放 p 的 vtable[8]
 */
/* ---- owning pointers ---- */
static inline void ResetA(void **slot, void *t)
{
    void *p = t;
    void *old = *slot;
    if (p != old && old != 0) { ScreenFade_StateDestroy(old, 3); }
    *slot = p;
}
static inline void ResetV0(void **slot, void *t)
{
    void *p = t;
    void *old = *slot;
    if (p != old && old != 0) { VC0(old, 8, FnD)(old, 3); }
    *slot = p;
}
static inline void ResetV4(void **slot, void *t)
{
    void *p = t;
    void *old = *slot;
    if (p != old && old != 0) { VC4(old, 8, FnD)(old, 3); }
    *slot = p;
}
static inline void ResetD(void **slot, void *t)
{
    void *p = t;
    void *old = *slot;
    if (p != old && old != 0) { func_08050A98(old, 3); }
    *slot = p;
}
static inline void DelV0(void *p) { if (p != 0) { VC0(p, 8, FnD)(p, 3); } }

/* 屏幕渐变是否还在进行（ScreenFade_GetStep != 0） */
static inline u32 Fading(void *f) { return ScreenFade_GetStep(f) != 0; }
static inline u32 Empty(i32 *q) { return *q == 0; }
static inline u32 AllEmpty(u8 *g, i32 *q) { u32 r = 0; if (Empty(q) && Empty(&W(g, 0x38C)) && Empty(&W(g, 0x4D0))) { r = 1; } return r; }
static inline void FadeFlags(u8 *s) { H(s, 0x10) &= 0xF0FF; H(s, 0x60) &= 0xFF3F; H(s, 0x5C) = 0; }
static inline void BeginExit(u8 *s) { B(s, 0xE8) = 1; B(s, 0xE9) = 0; FadeFlags(s); }
static inline void SetOpt(u8 *q, i32 id, Bits b) { q[0] = 1; W(q, 4) = id; *(Bits *)(q + 8) = b; }
static inline void BitsInit(Bits *p) { p->a = 6; p->b = 0; }
static inline void KeyClr(KeyBits *k) { k->b1 = 0; k->b6 = 0; k->b7 = 0; k->b5 = 0; k->b4 = 0; }
static inline void Dtor7728(void *p) { TilePaletteManager_PaletteHandleSet_Destroy(p, 2); }
static inline void Dtor8378(void *p) { TilePaletteManager_TileHandleSet_Destroy(p, 2); }
static inline void LocInit(Location *l, u32 m, i32 x, i32 y) { l->map = m; l->x = x; l->y = y; }
static inline void Init4(void **a, void *p0, void *p1, void *p2, void *p3) { a[0] = p0; a[1] = p1; a[2] = p2; a[3] = p3; }
static inline void ResetV0d(void **dst, void **slot, void *t)
{
    void *p = t;
    void *old = *slot;
    if (p != old && old != 0) { VC0(old, 8, FnD)(old, 3); }
    *dst = p;
}
static inline void *Spr(u8 *s) { return s + 0x6C; }
static inline void HudClock(u8 *h, u8 act, void *date) { func_0803CB10(h + 8, date, act); }
static inline void HudMoney(u8 *h, i32 v) { func_0803D014(h + 8, v); }
static inline void HudMin(u8 *h, i32 v) { func_0803CFB4(h + 8, v); }
static inline void HudHour(u8 *h, u32 v) { func_0803CEA4(h + 8, v); }
static inline void HudDay(u8 *h, i32 d, u32 w) { func_0803CE00(h + 8, d, w); }
static inline void HudSeason(u8 *h, i32 v) { func_0803CD90(h + 8, v); }
static inline void HudBlink(u8 *h, u8 v) { func_0803CF5C(h + 8, v); }
static inline void HudNoTool(u8 *h) { func_0803D0B4(h + 8); }
static inline void HudTool(u8 *h, u32 v) { func_0803D078(h + 8, v); }
static inline void DlgSetText(void *d, void *a, void *b, void *c, void *e) { i32 z = 0; func_08050B98(d, a, b, c, e, z, z, z); }
static inline void HudUpdate(u8 *h, void *bf, void *a, void *b, void *v) { VC4(h, 44, FnH)(h, bf, a, b, v); }
static inline void MenuUpdate(void *m, void *k, void *bf, void *a, void *b, void *v, void *c) { func_0803BDA0(m, k, bf, a, b, v, c); }
static inline void DlgUpdate(void *m, void *k, void *bf, void *a, void *b, void *v, void *c) { func_08050AC8(m, k, bf, a, b, v, c); }
static inline void BeginExit2(u8 *f, u32 z, u8 *s) { *f = 1; B(s, 0xE9) = z; H(s, 0x10) &= 0xF0FF; H(s, 0x60) &= 0xFF3F; H(s, 0x5C) = z; }
typedef struct __attribute__((packed, aligned(2))) { u16 lo:5; u16 f:6; u16 hi:5; } BF6;
static inline u8 Active(u8 *scene)
{
    u32 r = 0;
    if (VC0(P(scene, 0xA8), 176, FnB)(P(scene, 0xA8)) ||
        (((BF6 *)(P(scene, 0x8C) + 18))->f & 1)) {
        r = 1;
    }
    return r;
}

static inline void CopyPair(Pair *first, Pair *last, Pair *out) { i32 n; for (n = last - first; n > 0; n--) { *out++ = *first++; } }
static inline void EraseQ(Queue *q, Pair *pos) {
    if (q->count != 0) {
        Pair *end = (Pair *)((u8 *)q + (q->count * 8 + 4));
        Pair *nx = pos + 1;
        if (nx != end) { CopyPair(nx, end, pos); }
        q->count--;
    }
}
static inline void EraseQC(Queue *q0, Pair *pos) {
    Queue *q = q0;
    if (q->count != 0) {
        Pair *end = (Pair *)((u8 *)q + (q->count * 8 + 4));
        Pair *nx = pos + 1;
        if (nx != end) { CopyPair(nx, end, pos); }
        q->count--;
    }
}
static inline Pair PopFrontC(Queue *q) {
    Pair *b = &q->items[0];
    Pair saved = *b;
    EraseQC(q, b);
    return saved;
}
static inline Pair PopFront(Queue *q) {
    Pair *b = &q->items[0];
    Pair saved = *b;
    EraseQ(q, b);
    return saved;
}
static inline void PairSet(Pair *p, i32 a, i32 b) { p->a = a; p->b = b; }
static inline void SendEvt(Pair *p) { func_0803F4EC(G0 + 8, p->a, p->b); }
static inline void SendEvt2(u8 *scene, Pair *p) { func_080DBA48(scene, p->a, p->b); }
/* 从三条脚本事件队列里弹一条：q、q+20、q+0x158 依次兜底；全空则 res = {zero, zero} */
#define POPNEXT(res, q, zero) { u32 e; \
        e = 0; if ((q)->count == 0) e = 1; if (!e) { res = PopFront(q); } \
        else { Queue *q1 = (Queue *)((u8 *)(q) + 20); \
          e = 0; if (q1->count == 0) e = 1; if (!e) { res = PopFrontC(q1); } \
          else { Queue *q2 = (Queue *)((u8 *)(q) + 0x158); \
            e = 0; if (q2->count == 0) e = 1; if (!e) { res = PopFrontC(q2); } \
            else { PairSet(&res, zero, zero); } } } \
    }

/* ── scene 字段别名（scene 是函数参数，布局见文件头） ── */
#define GAME (*(u8 **)(scene + 0x8C))
#define STATE W(scene, 0x9C)
#define FADER P(scene, 0xA0)
#define NEXT (*(void **)(scene + 0xA4))
#define MAP (*(void **)(scene + 0xA8))
#define DLG (*(void **)(scene + 0xAC))
#define HUD (*(void **)(scene + 0xB4))
#define MENU (*(void **)(scene + 0xB8))

/* ── 淡出 / 淡入（0x889 → 30 帧） ── */
#define FADEOUT() ScreenFade_StartTowardFull(FADER, 0x889, 1, 1)
#define FADEIN() ScreenFade_StartTowardZero(FADER, 0x889, 1, 1)

/* new X(game, Rec12(kind)) into the auto_ptr slot tA[3]; tB holds the by-value copy */
#define NEWX(kindv) { \
        Rec12 *r; u8 *o; \
        o = (u8 *)tA; o = 0; r = (Rec12 *)tA; \
        r->kind = (kindv); \
        o = func_080005D4(20); \
        { void *g; \
        g = GAME; \
        *(Rec12 *)tB = *r; \
        P(o, 0) = D_080E52B4; P(o, 4) = g; *(Rec12 *)(o + 8) = *(Rec12 *)HB(o); } \
        ap.p = o; \
    }

/* 新建菜单对象（选项集 kind k）放进 MENU，再调一次 Init（vtable +0x0C） */
#define MENU_NEW(k) { \
        void *m = func_0803BD0C(func_080005D4(16), 0, 31, 0, 1, (k)); \
        ResetV4(&MENU, m); \
        VC4(MENU, 12, FnV)(MENU); \
    }

/* 新建对话窗口对象（带 palette/tile 句柄集）放进 DLG */
#define DLG_NEW() { \
        void *w = func_080005D4(4); void *d; u32 *ta; \
        d = (void *)tA; d = 0; ta = tA; \
        TilePaletteManager_TileHandleSet_Init(ta); \
        TilePaletteManager_PaletteHandleSet_Init(tA1); \
        d = func_08050A4C(w, 0, 31, 0, 1, ta, tA1); \
        ResetD(&DLG, d); \
        TilePaletteManager_PaletteHandleSet_Destroy(tA1, 2); \
        TilePaletteManager_TileHandleSet_Destroy(tA, 2); \
    }

/* 打开/刷新 HUD：分配 HUD 对象（slot 传 12/16）、时钟、金钱 */
#define HUD_FILL(slot) { \
        u8 *g = GAME; \
        if ((i8)(g[0x2210] << 6) < 0 && g[0x34C4] == 0) { VC4(HUD, slot, FnV)(HUD); } \
        { u8 *h = HUD; HudClock(h, Active(scene), GAME + 16); } \
        { u8 *hm = HUD; HudMoney(hm, W(GAME, 8)); } \
    }

/* HUD 每帧更新：调用 HUD 的 vtable +44 */
#define UPD_HUD(h) HudUpdate(h, buf, scene + 0x10, Spr(scene), SceneContext_Unresolved_08008AE8(scene + 0x68))

#define tA ((u32 *)Id(tA_.w))
/* address of the u16 temp at tA, hidden from cse/gcse until combine (ROM rebuilds it for the stores) */
#define TW ((u16 *)((u8 *)&keys - (((u32)(u16)(u32)scene >> 16) - 0x428)))
#define TWV(v) ((u16 *)((u8 *)&keys - (((u32)(u16)(u32)(v) >> 16) - 0x428)))
#define tA1 (tA1_.w)
#define HB(v) ((u8 *)&keys - (((u32)(u16)(u32)(v) >> 16) - 0x438))
void **func_080D7930(void **out, u8 *scene)
{
    /* 局部量：keys 输入状态；buf 是 OAM 缓冲（0x404 字节）；tA_ / tA1_ / ap / tB 是
     * 临时对象槽；dz 是 PAD 用变量。 */
    KeyState keys;
    u8 buf[0x404];
    struct { u32 w[1]; struct { u8 q[3]; } e[0]; } tA_;
    struct { u32 w[2]; struct { u8 q[3]; } e[0]; } tA1_;
    struct { void *p; struct { u8 q[3]; } e[0]; } ap;
    u8 tB[36];
    u32 dz;

    /* ── 初始化 ─────────────────────────────────────────────────────────── */
    InputManager_Construct(&keys, 30, 4);
    OamBuffer_Init(buf, 0, 32);
    {
        u16 *flag = (u16 *)(scene + 0x10);
        u32 zero = 0;
        T16 *t;
        u8 *b;
        *flag |= 0x80;
        t = (T16 *)tA;
        t->a = zero; t->b = zero; t->vt = D_080E4F30; t->ptr = flag;
        b = scene + 0x68;
        { u8 *v = SceneContext_Unresolved_08008AE8(b); func_080D30CC(v, t, *(void **)(*(u8 **)(v + 8) + 16)); }
        SceneContext_WaitForVBlank(b);
        IntrusiveTaskList_NodeDestroy(t, 2);
    }
    {
        u16 *w = TW;
        *w = 0x1E40; H(scene, 0x10) = *(volatile u16 *)tA;
        *w = 0x3F; H(scene, 0x60) = *(volatile u16 *)tA;
    }
    { PVec *v = (PVec *)(scene + 0xD0); void *e = scene + 0xC0; PushBackP(v, &e); v = 0; }
    { PVec *v = (PVec *)(scene + 0xD0); void *e = scene + 0xC4; PushBackP(v, &e); v = 0; }
    { PVec *v = (PVec *)(scene + 0xD0); void *e = scene + 0xC8; PushBackP(v, &e); v = 0; }
    { PVec *v = (PVec *)(scene + 0xD0); void *e = scene + 0xCC; PushBackP(v, &e); v = 0; }
    { void *a = ScreenFade_StateConstruct(func_080005D4(4), scene + 0x10); ResetA(&FADER, a); }
    { void *b = func_0803B244(func_080005D4(0x68), GAME); ResetV0((void **)(scene + 0xB0), b); }
    if (W(scene, 0x90) == 41 && B(scene, 0x94) != 0) {
        Ref ref; void *p; void **dst = &MAP;
        u32 *t;
        p = (void *)tA; p = 0;
        FieldObjectRuntime_Create(t, GAME, W(scene, 0x88), (t = tA, 0));
        p = (void *)t[0]; MkRefI(&ref, t, p); t[0] = 0;
        { Ref *rp = &ref; ResetV0d(dst, &MAP, p); }
        DelV0((void *)tA_.w[0]);
        {
            u32 map = (u32)(W(scene, 0x94) << 8) >> 16;
            i16 *xy = (i16 *)(scene + 0x98); i32 x = *xy++; i32 y = *xy;
            func_080DBA68(scene, map, x, y);
            func_080DBB14(scene, 0, x, y, 0);
        }
    } else {
        Ref ref; void *p; void **dst = &MAP;
        u32 *t;
        p = (void *)tA; p = 0;
        FieldObjectRuntime_Create(t, GAME, W(scene, 0x88), (t = tA, 1));
        p = (void *)t[0]; MkRefI(&ref, t, p); t[0] = 0;
        { Ref *rp = &ref; ResetV0d(dst, &MAP, p); }
        DelV0((void *)tA_.w[0]);
    }
    /* ── 按入场模式 W(scene,0x90) 做进入配置；部分模式直接设定初始 STATE ── */
    STATE = 0;
    switch (W(scene, 0x90)) {
    case 0:
        func_080DBA48(scene, 0x363, 0);
        { u8 *q = G0 + 0x36C; Bits r; BitsInit(&r); SetOpt(q, 29, r); }
        break;
    case 1:
        VC0(MAP, 0x128, FnV)(MAP);
        { void *h = func_0803C2E0(func_080005D4(12), 0, 31, 0, 1); ResetV4(&HUD, h); }
        HUD_FILL(12);
        FADEIN();
        break;
    case 6: STATE = 1; MENU_NEW(4); FADEIN(); break;
    case 7: STATE = 1; MENU_NEW(5); FADEIN(); break;
    case 3: STATE = 1; MENU_NEW(1); FADEIN(); break;
    case 2: STATE = 1; VC0(MAP, 0x128, FnV)(MAP); MENU_NEW(0); FADEIN(); break;
    case 4: STATE = 1; MENU_NEW(2); FADEIN(); break;
    case 5: STATE = 1; MENU_NEW(3); FADEIN(); break;
    case 8:
        STATE = 6;
        DLG_NEW();
        func_08050AF4(DLG);
        DlgSetText(DLG, D_080EFDF8, D_080EFE08, D_080EFE18, D_080EFE24);
        FADEIN();
        break;
    case 40:
        { u8 *q = G0 + 0x36C; Bits r; BitsInit(&r); SetOpt(q, 29, r); }
    case 9: case 10: case 11: case 12: case 13: case 14: case 15: case 16: case 17: case 18:
    case 19: case 20: case 21: case 22: case 23: case 24: case 25: case 26: case 27: case 28:
    case 29: case 30: case 37: case 39: case 41: case 42: case 43: case 45: case 46:
        BeginExit2(scene + 0xE8, 0, scene);
        func_080D76F4(scene);
        break;
    case 31:
        BeginExit2(scene + 0xE8, 0, scene);
        func_0803F52C(G0 + 8, W(scene, 0x94));
        func_080D76F4(scene);
        break;
    case 36:
        BeginExit2(scene + 0xE8, 0, scene);
        {
            u8 *g = GAME; i32 v; u32 f = g[0x2C4A];
            if ((i8)(f << 1) < 0) { v = -1; }
            else if ((g[0x2C48] & 3) == 3) { u32 t = f >> 7; v = 2; if (t) { v = 1; } }
            else { v = 0; }
            func_0803F52C(G0 + 8, v);
        }
        func_080D76F4(scene);
        break;
    case 44:
        BeginExit2(scene + 0xE8, 0, scene);
        func_0803F52C(G0 + 8, W(scene, 0x94));
        func_080D76F4(scene);
        break;
    case 38:
        BeginExit2(scene + 0xE8, 0, scene);
        { u8 *q = G0 + 8; i32 v; u8 *a = GAME + 0x2C4C; v = 0; if (*a == 0) { v = 1; } func_0803F52C(q, v); }
        func_080D76F4(scene);
        break;
    case 32: case 33: case 34: case 35:
        BeginExit2(scene + 0xE8, 0, scene);
        func_0803F52C(G0 + 8, B(scene, 0x94));
        func_080D76F4(scene);
        break;
    default:
        break;
    }

    /* 这串 dz 赋值是逐字节匹配用的“填充”（原注释 PAD 那行）：除最后一句外都会
     * 被编译器消掉，但会影响寄存器分配 / 指令布局。不要删或改动。 */
    /*PAD*/ dz = 2; dz = 3; dz = 4; dz = 5; dz = 6; dz = 7; dz = 8; dz = 9; dz = 10; dz = 11; dz = 12; dz = 13; dz = 14; dz = 15; dz = 16; dz = 17; dz = 18; dz = 19; dz = 20; dz = 21; dz = 22; dz = 23; dz = 24; dz = 25; dz = 26; dz = 27; dz = 28; dz = 29; dz = 30; dz = 31; dz = 32; dz = 33; dz = 34; dz = 35; dz = 36; dz = 37; dz = 38; dz = 39; dz = 40; dz = 41; dz = 42; dz = 43; dz = 44; dz = 45; dz = 46; dz = 47; dz = 48; dz = 49; dz = 50; dz = 51; dz = 52; dz = 53; dz = 54; dz = 55; dz = 56; dz = 57; dz = 58; dz = 59; dz = 60; dz = 61; dz = 62; dz = 63; dz = 64; dz = 65; dz = 66; dz = 67; dz = 68; dz = 69; dz = 70; dz = 71; dz = 72; dz = 73; dz = 74; dz = 75; dz = 76; dz = 77; dz = 78; dz = 79; dz = 80; dz = 81; dz = 82; dz = 83; dz = 84; dz = 85; dz = 86; dz = 87; dz = 88; dz = 89; dz = 90; dz = 91; dz = 92; dz = 93; dz = 94; dz = 95; dz = 96; dz = 97; dz = 98; dz = 99; dz = 100; dz = 101; dz = 102; dz = 103; dz = 104; dz = 105; dz = 106; dz = 107; dz = 108; dz = 109; dz = 110; dz = 111; dz = 112; dz = 113; dz = 114; dz = 115; dz = 116; dz = 117; dz = 118; dz = 119; dz = 120; dz = 121; dz = 122; dz = 123; dz = 124; dz = 125; dz = 126; dz = 127; dz = 128; dz = 129; dz = 130; dz = 131; dz = 132; dz = 133; dz = 134; dz = 135; dz = 136; dz = 137; dz = 138; dz = 139; dz = 140; dz = 141; dz = 142; dz = 143; dz = 144; dz = 145; dz = 146; dz = 147; dz = 148; dz = 149; dz = 150; dz = 151; dz = 152; dz = 153; dz = 154; dz = 155; dz = 156; dz = 157; dz = 158; dz = 159; dz = 160; dz = 161; dz = 162; dz = 163; dz = 164; dz = 165; dz = 166; dz = 167; dz = 168; dz = 169; dz = 170; dz = 171; dz = 172; dz = 173; dz = 174; dz = 175; dz = 176; dz = 177; dz = 178; dz = 179; dz = 180; dz = 181; dz = 182; dz = 183; dz = 184; dz = 185; dz = 186; dz = 187; dz = 188; dz = 189; dz = 190; dz = 191; dz = 192; dz = 193; dz = 194; dz = 195; dz = 196; dz = 197; dz = 198; dz = 199; dz = 200; dz = 201; dz = 0;
    /* ── 每帧主循环 ── */
    for (;;) {
        u32 date; u32 busy;
        InputManager_UpdateRepeatKeys(&keys);
        date = W(GAME, 16);
        func_080D099C();
        busy = dz;
        /* 1) 按 STATE 决定 busy（0 时才把输入转给地图 MAP） */
        switch (STATE) {
        case 0: busy = Fading(FADER); break;
        case 1: case 2: case 3: case 4: case 5: case 6: case 7: case 8: case 9: case 10:
        case 11: case 12: case 13: case 14: case 15: case 16: case 17: case 20: case 24:
            busy = 1; break;
        case 18: case 19: case 21: case 22: case 23: case 25: case 26: case 27: case 28: case 29:
            busy = 0; break;
        }
        /* 2) 按 STATE 更新 HUD / MENU / DLG 等对象 */
        switch (STATE) {
        case 0: case 3: case 4: case 5: case 7:
            { void *h = HUD; UPD_HUD(h); }
            break;
        case 1: case 8: case 9: case 13:
            { void *m = MENU; MenuUpdate(m, &keys, buf, scene + 0x10, Spr(scene),
                                         SceneContext_Unresolved_08008AE8(scene + 0x68), scene + 0xC8); }
            break;
        case 6: case 10: case 11: case 12:
            { void *d = DLG; DlgUpdate(d, &keys, buf, scene + 0x10, Spr(scene),
                                       SceneContext_Unresolved_08008AE8(scene + 0x68), scene + 0xC8); }
            break;
        case 2:
            { void *d = DLG; if (d != 0) {
                DlgUpdate(d, &keys, buf, scene + 0x10, Spr(scene),
                          SceneContext_Unresolved_08008AE8(scene + 0x68), scene + 0xC8);
            } }
        case 21: case 22: case 23: case 24: case 25: case 26: case 27: case 28: case 29:
            if (B(scene, 0xE8) == 0) { void *h = HUD; if (h != 0) { UPD_HUD(h); } }
            break;
        case 14: case 15: case 16: case 20:
            { void *d = DLG; if (d != 0) {
                DlgUpdate(d, &keys, buf, scene + 0x10, Spr(scene),
                          SceneContext_Unresolved_08008AE8(scene + 0x68), scene + 0xC8);
            } }
            break;
        case 17:
            {
                void *d = DLG;
                if (d != 0) {
                    u32 kb = *(u16 *)&keys.bits;
                    KeyClr((KeyBits *)&kb);
                    InputManager_ConstructDefault(tB, kb);
                    DlgUpdate(d, tB, buf, scene + 0x10, Spr(scene), SceneContext_Unresolved_08008AE8(scene + 0x68), scene + 0xC8);
                }
            }
            break;
        case 18:
            if (Fading(FADER)) {
                if (B(scene, 0xE8) == 0) { void *h = HUD; if (h != 0) { UPD_HUD(h); } }
            }
            break;
        case 19:
            if (B(scene, 0xE8) == 0) { void *h = HUD; if (h != 0) { UPD_HUD(h); } }
            break;
        }
        /* 3) 按 STATE 推进状态机；goto ret 表示“切到 NEXT 场景并返回” */
        switch (STATE) {
        /* 0：田野正常 —— HUD 更新 + 按键（开菜单 / 换 HUD / 手持物品） */
        case 0:
            {
                u32 pressed = keys.pressed;
                u32 held = keys.held;
                if (pressed & 12) {
                    u32 hs = func_0803BC30(HUD);
                    void *npc = VC0(MAP, 64, FnG)(MAP, 75);
                    u8 *g0 = G0;
                    i32 *q0 = (i32 *)(g0 + 0x378);
                    void *pl = VC0(MAP, 64, FnG)(MAP, 0);
                    if (hs == 3 || hs == 0) {
                        if (AllEmpty(g0, q0)) {
                            if (npc == 0 || !func_08037E9C(npc)) {
                                if (VC20(pl, 148, FnB)(pl)) {
                                    if (((u8 *)&held)[1] & 2) {
                                        if (pressed & 8) { STATE = 4; FADEOUT(); }
                                        else if (pressed & 4) { STATE = 5; FADEOUT(); }
                                    } else {
                                        if (GAME[0x34C4] == 0 && (pressed & 8)) { VC4(HUD, 20, FnV)(HUD); STATE = 7; }
                                        else if (pressed & 4) { STATE = 3; FADEOUT(); }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            break;
        /* 3：淡出后切到下一场景对象（kind 1） */
        case 3:
            {
                u32 f = Fading(FADER);
                if (!f) {
                    u8 *o2; void *p; void *g;
                    NEWX(1);
                    o2 = func_080005D4(16);
                    p = ap.p; ap.p = 0; *(void **)tB = p;
                    g = GAME;
                    P(o2, 0) = D_080E52F4; *(void **)tB = 0; P(o2, 4) = p; P(o2, 8) = g; B(o2, 12) = 1;
                    ResetV0(&NEXT, o2);
                    { void *r = NEXT; NEXT = 0; *out = r; }
                    DelV0(ap.p);
                    goto ret;
                }
            }
            break;
        /* 4：淡出后切到下一场景对象 */
        case 4:
            {
                u32 r; u32 f; u8 *a; u32 t;
                { i32 v = ScreenFade_GetStep(FADER); r = -v; r |= v; r >>= 31; }
                if (r) a = 0;
                t = r << 24; f = t >> 24;
                if (!f) {
                    u8 *b; void *g; a = func_080005D4(16); g = GAME;
                    P(a, 0) = D_080E5054; P(a, 4) = g;
                    b = func_080005D4(20);
                    P(b, 0) = D_080E5284; B(b, 4) = 0;
                    LocInit((Location *)(b + 6), 0x234, 0, 0);
                    P(b, 0) = D_080E5064; P(b, 12) = g; W(b, 16) = 0;
                    P(a, 8) = b; W(a, 12) = 0;
                    t = (u32)&NEXT;
                    { void *p = a; void *old = *(void **)t; if (p != old && old != 0) { VC0(old, 8, FnD)(old, 3); } *(void **)t = p; }
                    { void *r = NEXT; NEXT = 0; *out = r; }
                    goto ret;
                }
            }
            break;
        /* 5：淡出后切到下一场景对象 */
        case 5:
            {
                u32 f = Fading(FADER);
                if (!f) {
                    u8 *o2; void *p; void *g;
                    NEWX(1);
                    o2 = func_080005D4(12);
                    p = ap.p; ap.p = 0; *(void **)tB = p;
                    g = GAME;
                    P(o2, 0) = D_080E52D4; P(o2, 4) = g; *(void **)tB = 0; P(o2, 8) = p;
                    ResetV0(&NEXT, o2);
                    { void *r = NEXT; NEXT = 0; *out = r; }
                    DelV0(ap.p);
                    goto ret;
                }
            }
            break;
        /* 13：菜单关闭 → 新建对话框 → 12 */
        case 13:
            if (func_0803BC30(MENU) == 0) {
                ResetV4(&MENU, 0);
                DLG_NEW();
                func_08050AE8(DLG);
                STATE = 12;
            }
            break;
        /* 12：对话可显示文字 → 设置文字 → 6 */
        case 12:
            if (func_08050AC0(DLG) == 3) {
                DlgSetText(DLG, D_080EFDF8, D_080EFE08, D_080EFE18, D_080EFE24);
                STATE = 6;
            }
            break;
        /* 6：对话 / 选项处理（选项 1/2/3/4 各有分支） */
        case 6:
            {
                u32 f = Fading(FADER);
                if (!f) {
                    if (func_08050AC0(DLG) == 6) {
                        { u32 kp = keys.pressed; if (kp & 2) { func_08050B00(DLG); STATE = 10; } }
                    } else {
                        switch (func_08050B7C(DLG)) {
                        case 1:
                            {
                                void *w;
                                FADEOUT(); STATE = 11;
                                NEWX(8);
                                { void *p = ap.p; ap.p = (void *)f; *(void **)tB = p; }
                                w = func_0803B490(func_080005D4(12), tB, 0);
                                ResetV0(&NEXT, w);
                                DelV0(ap.p);
                            }
                            break;
                        case 2:
                            {
                                void *w;
                                FADEOUT(); STATE = 11;
                                NEWX(8);
                                { void *p = ap.p; ap.p = (void *)f; *(void **)tB = p; }
                                w = func_0803B490(func_080005D4(12), tB, 1);
                                ResetV0(&NEXT, w);
                                DelV0(ap.p);
                            }
                            break;
                        case 3:
                            {
                                u8 *o2; void *p; void *g;
                                FADEOUT(); STATE = 11;
                                NEWX(8);
                                o2 = func_080005D4(16);
                                p = ap.p; ap.p = (void *)f; *(void **)tB = p;
                                g = GAME;
                                { i32 k = 136; P(o2, 0) = D_080E5194; *(void **)tB = (void *)f; P(o2, 4) = p; P(o2, 8) = g; W(o2, 12) = k; }
                                ResetV0(&NEXT, o2);
                                DelV0(ap.p);
                            }
                            break;
                        case 4:
                            func_08050B00(DLG); STATE = 10;
                            break;
                        }
                    }
                }
            }
            break;
        /* 10：对话框关闭 → 回菜单 */
        case 10:
            if (func_08050AC0(DLG) == 0) {
                ResetD(&DLG, 0);
                MENU_NEW(6);
                STATE = 1;
            }
            break;
        /* 11：淡出 → 返回 NEXT */
        case 11:
            {
                u32 f = Fading(FADER);
                if (!f) { void *r = NEXT; NEXT = 0; *out = r; goto ret; }
            }
            break;
        /* 7：HUD 关闭 → 打开菜单 */
        case 7:
            if (func_0803BC30(HUD) == 0) {
                ResetV4(&HUD, 0);
                MENU_NEW(0);
                STATE = 1;
            }
            break;
        /* 1：菜单选择 → 生成 NEXT（或 13 / 8 / 9） */
        case 1:
            if (func_0803BC30(MENU) == 3) {
                u32 pressed = keys.pressed;
                if (pressed & 1) {
                    u32 keep = 0;
                    switch (func_0803C2D4(MENU)) {
                    case 0:
                        {
                            u8 *o2; void *p; void *g;
                            NEWX(2);
                            o2 = func_080005D4(12);
                            p = ap.p; ap.p = 0; *(void **)tB = p;
                            g = GAME;
                            P(o2, 0) = D_080E5294; P(o2, 4) = g; *(void **)tB = 0; P(o2, 8) = p;
                            ResetV0(&NEXT, o2);
                            DelV0(ap.p);
                        }
                        break;
                    case 2:
                        {
                            u8 *a = func_080005D4(16); u8 *b; void *g = GAME; i32 v = 1;
                            P(a, 0) = D_080E5054; P(a, 4) = g;
                            b = func_080005D4(20);
                            P(b, 0) = D_080E5284; B(b, 4) = 0;
                            LocInit((Location *)(b + 6), 0x234, 0, 0);
                            P(b, 0) = D_080E5064; P(b, 12) = g; W(b, 16) = v;
                            P(a, 8) = b; W(a, 12) = v;
                            ResetV0(&NEXT, a);
                        }
                        break;
                    case 3:
                        {
                            u8 *o2; void *p; void *g;
                            NEWX(5);
                            o2 = func_080005D4(12);
                            p = ap.p; ap.p = 0; *(void **)tB = p;
                            g = GAME;
                            P(o2, 0) = D_080E52D4; P(o2, 4) = g; *(void **)tB = 0; P(o2, 8) = p;
                            ResetV0(&NEXT, o2);
                            DelV0(ap.p);
                        }
                        break;
                    case 4:
                        {
                            u8 *o2; void *p; void *g;
                            NEWX(6);
                            o2 = func_080005D4(16);
                            p = ap.p; ap.p = 0; *(void **)tB = p;
                            g = GAME;
                            P(o2, 0) = D_080E52F4; *(void **)tB = 0; P(o2, 4) = p; P(o2, 8) = g; B(o2, 12) = 0;
                            ResetV0(&NEXT, o2);
                            DelV0(ap.p);
                        }
                        break;
                    case 5:
                        {
                            u8 *o2; void *p; void *g;
                            NEWX(7);
                            o2 = func_080005D4(12);
                            p = ap.p; ap.p = 0; *(void **)tB = p;
                            g = GAME;
                            P(o2, 0) = D_080E52E4; *(void **)tB = 0; P(o2, 4) = p; P(o2, 8) = g;
                            ResetV0(&NEXT, o2);
                            DelV0(ap.p);
                        }
                        break;
                    case 1:
                        {
                            u8 *o2; void *p; void *g;
                            NEWX(3);
                            o2 = func_080005D4(12);
                            p = ap.p; ap.p = 0; *(void **)tB = p;
                            g = GAME;
                            P(o2, 0) = D_080E5134; *(void **)tB = 0; P(o2, 4) = p; P(o2, 8) = g;
                            ResetV0(&NEXT, o2);
                            DelV0(ap.p);
                        }
                        break;
                    case 6:
                        keep = 1;
                        VC4(MENU, 20, FnV)(MENU);
                        STATE = 13;
                        break;
                    }
                    if (!keep) {
                        func_0803C2D8(MENU);
                        FADEOUT();
                        STATE = 9;
                    }
                } else if (((u32)(pressed << 28) >> 31) + ((u32)(pressed << 30) >> 31) != 0) {
                    VC4(MENU, 20, FnV)(MENU);
                    STATE = 8;
                }
            }
            break;
        /* 8：菜单关闭 → 恢复 HUD → 0 */
        case 8:
            if (func_0803BC30(MENU) == 0) {
                ResetV4(&MENU, 0);
                { void *h = func_0803C2E0(func_080005D4(12), 0, 31, 0, 1); ResetV4(&HUD, h); }
                HUD_FILL(12);
                STATE = 0;
            }
            break;
        /* 9：淡出 → 返回 NEXT */
        case 9:
            {
                u32 f = Fading(FADER);
                if (!f) { void *r = NEXT; NEXT = 0; *out = r; goto ret; }
            }
            break;
        /* 2：脚本 / 事件推进（引擎空闲时弹脚本事件队列；队列空 → 清理并回 0） */
        case 2:
            {
                u8 *g = G0;
                u8 *o = g + 8;
                if (((i32 (*)(void *))W(P(g, 0x354), 12))(o) == 0) {
                    u32 all; Queue *q;
                    u8 *g2 = G0;
                    q = (Queue *)(g2 + 0x378);
                    all = AllEmpty(g2, &q->count);
                    if (!all) {
                        Pair res;
                        POPNEXT(res, q, all);
                        do { do { do { SendEvt(&res); } while (0); } while (0); } while (0);
                    } else {
                        if (DLG != 0) { ResetD(&DLG, 0); }
                        { void **s = (void **)(scene + 0xF0); void *n = 0; if (n != *s) { func_08000608(*s); } *s = n; }
                        VC0(MAP, 0x128, FnV)(MAP);
                        if (HUD == 0) { void *h = func_0803C2E0(func_080005D4(12), 0, 31, 0, 1); ResetV4(&HUD, h); }
                        HUD_FILL(16);
                        STATE = 0;
                    }
                    all = 0;
                }
            }
            break;
        /* 14/15/16：等对话框状态变化 → 回 2 */
        case 14:
            if (func_08050AC0(DLG) == 3) { STATE = 2; }
            break;
        /* 15：等对话框关闭（0）→ 释放对话框 → 回 2 */
        case 15:
            if (func_08050AC0(DLG) == 0) { ResetD(&DLG, 0); STATE = 2; }
            break;
        /* 16：等对话框状态 3 → 回 2 */
        case 16:
            if (func_08050AC0(DLG) == 3) { STATE = 2; }
            break;
        /* 17：对话框按键 → 0..5 的结果发给脚本 → 回 2 */
        case 17:
            {
                u32 k = keys.bits;
                switch (func_08050AC0(DLG)) {
                case 0: case 1: case 2: case 3: case 6:
                    STATE = 2; func_0803F52C(G0 + 8, 4);
                    break;
                case 4: case 5:
                    if (k & 2) { STATE = 2; func_0803F52C(G0 + 8, 5); }
                    else if (k & 64) { STATE = 2; func_0803F52C(G0 + 8, 0); }
                    else if (k & 128) { STATE = 2; func_0803F52C(G0 + 8, 1); }
                    else if (k & 32) { STATE = 2; func_0803F52C(G0 + 8, 2); }
                    else if (k & 16) { STATE = 2; func_0803F52C(G0 + 8, 3); }
                    break;
                }
            }
            break;
        /* 18：等屏幕渐变结束 → 标记退出（scene+0xE8=1）→ 回 2 */
        case 18:
            {
                u32 f = Fading(FADER);
                if (!f) { B(scene, 0xE8) = 1; FadeFlags(scene); STATE = 2; }
            }
            break;
        /* 19：等屏幕渐变结束 → 回 2 */
        case 19:
            if (!Fading(FADER)) { STATE = 2; }
            break;
        /* 21：倒计时到 0 → 回 2 */
        case 21:
            if (--H(scene, 0xE0) == 0) { STATE = 2; }
            break;
        /* 22：等实体移动完成 → 回 2 */
        case 22:
            if (func_08032104(P(scene, 0xE4))) { P(scene, 0xE4) = 0; STATE = 2; }
            break;
        /* 20：关对话框窗口 → 把选项结果给脚本 → 回 2 */
        case 20:
            if (func_08050AC0(DLG) != 6) {
                u8 *q = G0 + 8;
                func_0803F52C(q, func_08050B7C(DLG));
                STATE = 2;
            }
            break;
        /* 23：等镜头移动结束 → 回 2 */
        case 23:
            if (VC0(MAP, 40, FnB)(MAP)) { STATE = 2; }
            break;
        /* 25：等玩家实体的某个状态 → 回 2 */
        case 25:
            { void *pl = VC0(MAP, 64, FnG)(MAP, 0); if (!VC20(pl, 60, FnB)(pl)) { STATE = 2; } }
            break;
        /* 26：调色板逐帧渐变（scene+0xEF 计到 120）→ 回 2 */
        case 26:
            {
                if (B(scene, 0xEF) == 120) {
                    u32 z; u16 *w;
                    { u8 *a = scene + 0xEA; z = 0; *a = z; }
                    H(scene, 0x10) &= 0xFEFF;
                    w = TWV(B(scene, 0xEF));
                    *w = 0x3F; H(scene, 0x60) = *(volatile u16 *)tA;
                    *w = z; H(scene, 0x62) = *(volatile u16 *)tA;
                    STATE = 2;
                } else {
                    PushRecR((RVec *)scene, tA_.w, H(scene, 0xEC), (MEM_PALETTE + 0x2));
                    {
                        u32 tv = D_080EFE2B[B(scene, 0xEF)]; B(scene, 0xEE) = tv;
                        { u16 *w = TWV(tv); *w = B(scene, 0xEE) + 0x1000; } H(scene, 0x62) = *(volatile u16 *)tA;
                        B(scene, 0xEF)++;
                    }
                }
            }
            break;
        /* 24：立刻返回 NEXT（脚本切场景） */
        case 24:
            { void *r = NEXT; NEXT = 0; *out = r; goto ret; }
        /* 27：等实体 93 的查询 A（func_080385A0）→ 回 2 */
        case 27:
            if (!func_080385A0(VC0(MAP, 64, FnG)(MAP, 93))) { STATE = 2; }
            break;
        /* 28：等实体 93 的查询 B（func_0803856C）→ 回 2 */
        case 28:
            if (func_0803856C(VC0(MAP, 64, FnG)(MAP, 93))) { STATE = 2; }
            break;
        /* 29：等音效 / BGM（SoundManager_Unresolved_08008CD8）→ 回 2 */
        case 29:
            if (!SoundManager_Unresolved_08008CD8(scene + 0xBC)) { STATE = 2; }
            break;
        }

        /* !busy：把按键交给地图（MAP 的 vtable +0x0C） */
        if (!busy) {
            struct { void *k; } arg;
            { void *pa = &arg; arg.k = &keys;
            VC0(MAP, 12, FnP)(MAP, pa); }
        }
        /* 退出中：推一条全屏调色板填充；否则画地图（MAP 的 vtable +0x10） */
        if (B(scene, 0xE8) != 0) {
            u32 col; { u32 e9 = B(scene, 0xE9); col = 0xFFFF; if (e9 != 0) { col = 0; } }
            PushRecR2((RVec *)scene, tA_.w, col, MEM_PALETTE);
        } else {
            Init4((void **)tA_.w, scene, scene + 0x10, buf, Spr(scene));
            VC0(MAP, 16, FnP)(MAP, tA_.w);
        }
        {
            /* HUD：分钟 / 小时 / 日期变化时刷新对应显示；金钱 / 工具栏每帧刷新 */
            u8 *hud = HUD;
            if (hud != 0) {
                u8 *g = GAME;
                Date *now;
                u32 om, nm;
                do { do { now = (Date *)(g + 16); } while (0); } while (0);
                om = ((Date *)&date)->min; nm = now->min;
                do { do { om = (u8)om; } while (0); } while (0);
                nm = (u8)nm;
                if (om != nm) {
                    if ((u8)(nm % 10u) == 0) {
                        HudMin(hud, (u8)func_080D0692(now->min, 10) * 10);
                        { u32 oh = ((Date *)&date)->hour; u32 nh = now->hour; oh = (u8)oh; nh = (u8)nh;
                        if (oh != nh) {
                            i32 oday, day;
                            { u8 *hh = HUD; HudHour(hh, now->hour); }
                            do { oday = ((DateB *)((Date *)&date))->day + 1; } while (0);
                            day = ((DateB *)(g + 16))->day + 1;
                            if (oday != day) {
                                u8 *h2;
                                u32 y, s, w;
                                struct { u8 d:3; } __attribute__((packed)) wd;
                                hud = HUD; h2 = hud; y = ((DateB *)(g + 16))->year; s = ((DateB *)(g + 16))->season;
                                y += 6; w = s * 30 + y * 120 + day - 1; if (w > 6) { w %= 7; }
                                wd.d = w;
                                HudDay(h2, day, wd.d);
                                { u32 os = ((DateB *)((Date *)&date))->season; u32 ns = ((DateB *)(g + 16))->season;
                                if (os != ns) {
                                    HudSeason(HUD, ns);
                                } }
                            }
                        } }
                    }
                    { u8 *hb = HUD; HudBlink(hb, now->min & 1); }
                }
                { u8 *hm = HUD; HudMoney(hm, W(GAME, 8)); }
                {
                    u8 *stack = GAME + 0x1C34;
                    if (func_0800DC14(stack)) { HudNoTool(HUD); }
                    else {
                        u8 *tools = GAME + 0x1BD8; struct { u8 v; } __attribute__((packed)) id;
                        id.v = func_0800E530(tools, func_0800DBF0(stack));
                        { u32 t = func_0800DB40(&id); HudTool(HUD, t); }
                    }
                }
            }
        }
        /* 推进屏幕渐变；STATE == 0 时再推进脚本事件队列（G0+0x378 等三条） */
        if (B(scene, 0xEA) == 0) { ScreenFade_Update(FADER); }
        if (STATE == 0) {
            u8 *g0 = G0;
            Queue *q = (Queue *)(g0 + 0x378);
            if (!AllEmpty(g0, &q->count)) {
                u32 f = Fading(FADER);
                if (!f) {
                    void *pl = VC0(MAP, 64, FnG)(MAP, 0);
                    if (pl == 0 || !VC20(pl, 152, FnB)(pl)) {
                        Pair res;
                        POPNEXT(res, q, f);
                        SendEvt2(scene, &res);
                    }
                }
            }
        }
        /* 提交本帧（渲染 / 传输队列） */
        SceneController_UpdateFrame(scene, buf);
    }
    /* 返回给场景调度器：*out 非空 → 切到下一场景；为空 → 结束 */
ret:
    return out;
}
