/* HMcn semantic names: generated ABI aliases */
#define EntryName_CreateNewGameProfile func_08004C80
#define EntryName_ProfileConfirmSceneCtor func_08005860
#define EntryName_ProfileConfirmSceneDtor func_080058A4
#define EntryName_ProfileConfirmSceneRun func_080058D4
#define EntryName_ProfileConfirmGetResult func_08005910
#define EntryName_InputSceneCtor func_08007080
#define EntryName_InputSceneDtor func_080070AC
#define EntryName_InputSceneRun func_080070DC
#define EntryName_GetName func_08007118
#define SceneContext_AuxiliaryContainerConstruct func_08008988
#define SoundManager_SongStartOrChange func_08008DC0
// 0x08004C80 —— 新游戏档案创建控制器（cn_fill_011 第 30 函数），中文版
// 来源：美版 src/CreateNewGameProfile.cpp（US 0x08004C7C，同长 660B）
// 新游戏创建场景虚表 0x080E4EC8 的 +0x0C Run 槽指向本函数；
// 该场景由 0x08004C60 初始化，其 +0x08 析构槽为 0x08004C6C。
// 本函数返回的档案命令对象使用另一张虚表 0x080E4EB8。
// 映射：sub_08008994->func_08008988, sub_08008DCC->func_08008DC0,
//   sub_0800708C->func_08007080, sub_080070B8->func_080070AC,
//   sub_080070E8->func_080070DC, sub_08007124->func_08007118,
//   sub_0806E9EC->func_0806E634, sub_0806EA44->func_0806E68C,
//   sub_0806EA80->func_0806E6C8, sub_0806EA14->func_0806E65C,
//   sub_080059A0->func_08005860, sub_08005A14->func_080058D4,
//   sub_08005A50->func_08005910, sub_080059E4->func_080058A4；
//   D_080E8980/88/90->gUnk_080E7D94/7D9C/7DA4,
//   D_080E5A28->gUnk_080E4E1C, D_080E5AC4->gUnk_080E4EB8
#include "prelude.h"
#undef EC
#define EC

extern "C" {
extern u8 gUnk_080E7D94[];
extern u8 gUnk_080E7D9C[];
extern u8 gUnk_080E7DA4[];
extern u8 gUnk_080E4E1C[];
extern u8 gUnk_080E4EB8[];
void *__builtin_new(u32);
void SceneContext_AuxiliaryContainerConstruct(void *);
void SoundManager_SongStartOrChange(i32);
void func_08008A7C(void *, i32);
void EntryName_InputSceneCtor(void *, void *, void *);
void EntryName_InputSceneDtor(void *, i32);
void EntryName_InputSceneRun(void *, void *);
u8 *EntryName_GetName(void *);
typedef struct { u8 a : 2; u8 b : 5; u8 c : 1; } __attribute__((packed)) Cfg4C;
void func_0806E634(void *, Cfg4C);
void func_0806E68C(void *, void *);
Cfg4C func_0806E6C8(void *);
void func_0806E65C(void *, i32);
void EntryName_ProfileConfirmSceneCtor(void *, void *, Cfg4C, void *, void *);
void EntryName_ProfileConfirmSceneRun(void *, void *);
u8 EntryName_ProfileConfirmGetResult(void *);
void EntryName_ProfileConfirmSceneDtor(void *, i32);
u32 func_080D3330(u8 *);
extern void func_080D314C(void *, void *, u32);
typedef struct
{
    void *p;
    u32 pad;
} Owned4C;
typedef struct
{
    void **slot;
    void *value;
} Transfer4C;
typedef union
{
    struct
    {
        u32 a : 2;
        u32 b : 5;
        u32 c : 1;
    } bits;
    u32 raw;
} Config4C;
inline static u32 ZeroString(u8 *p)
{
    p[0] = 0;
    return 0;
}
inline static u32 ZeroStringDoWhile(u8 *p)
{
    do { p[0] = 0; } while (0);
    return 0;
}
inline static void FreeOwned(void *p)
{
    if (p)
        ((void (*)(void *, i32))(*((void ***)p))[2])(p, 3);
}
inline static void CopyNameCapped(u8 *dest, u8 *src)
{
    u32 n;
    n = func_080D3330(src);
    if (n > 12)
        n = 12;
    func_080D314C(dest, src, n);
    dest[n] = 0;
}
}

extern "C" void **EntryName_CreateNewGameProfile(void **out)
{
    struct
    {
        u32 ctx;
        u8 playerName[16];
        u8 farmName[16];
        u8 dogName[16];
        Owned4C owner;
        void *temp;
        Transfer4C tr;
    } loc;
    Cfg4C config;
    u32 zero;
    u8 confirmed;
    u8 *copiedFarmName;
    u8 *farmName;
    u8 *r;
    u8 *dog;
    u8 *first;
    Owned4C *owner;
    Transfer4C *transfer;

    SceneContext_AuxiliaryContainerConstruct(&loc.ctx);
    SoundManager_SongStartOrChange(35);
    ZeroString(loc.playerName);
    ZeroString(loc.farmName);
    zero = ZeroStringDoWhile(loc.dogName);
    *(u8 *)&config &= zero - 4;
    config.b = 0;

    farmName = loc.farmName;
    owner = &loc.owner;
    transfer = &loc.tr;
    do
    {
        EntryName_InputSceneCtor(&loc.owner, gUnk_080E7D94, loc.playerName);
        EntryName_InputSceneRun(&loc.temp, &loc.owner);
        FreeOwned(loc.temp);
        CopyNameCapped(loc.playerName, EntryName_GetName(&loc.owner));
        EntryName_InputSceneDtor(&loc.owner, 2);
        func_0806E634(&loc.owner, config);
        func_0806E68C(&loc.temp, &loc.owner);
        FreeOwned(loc.temp);
        if (1) { }
        config = func_0806E6C8(&loc.owner);
        func_0806E65C(&loc.owner, 2);
        EntryName_InputSceneCtor(&loc.owner, gUnk_080E7D9C, farmName);
        EntryName_InputSceneRun(&loc.temp, &loc.owner);
        FreeOwned(loc.temp);
        CopyNameCapped(farmName, EntryName_GetName(&loc.owner));
        EntryName_InputSceneDtor(&loc.owner, 2);
        EntryName_InputSceneCtor(&loc.owner, gUnk_080E7DA4, loc.dogName);
        if (1)
        {
            EntryName_InputSceneRun(&loc.temp, &loc.owner);
            FreeOwned(loc.temp);
            CopyNameCapped(loc.dogName, EntryName_GetName(&loc.owner));
            EntryName_InputSceneDtor(&loc.owner, 2);
            EntryName_ProfileConfirmSceneCtor(&loc.owner, loc.playerName, config, farmName, loc.dogName);
            EntryName_ProfileConfirmSceneRun(&loc.temp, &loc.owner);
        }
        FreeOwned(loc.temp);
        copiedFarmName = 0;
        confirmed = EntryName_ProfileConfirmGetResult(&loc.owner);
        EntryName_ProfileConfirmSceneDtor(&loc.owner, 2);
    } while (!confirmed);
    r = (u8 *)__builtin_new(56);
    copiedFarmName = farmName;
    first = loc.playerName;
    dog = loc.dogName;
    *((void **)r) = gUnk_080E4E1C;
    *((void **)r) = gUnk_080E4EB8;
    CopyNameCapped(r + 4, copiedFarmName);
    CopyNameCapped(r + 20, first);
    *(Cfg4C *)(r + 36) = config;
    CopyNameCapped(r + 40, dog);
    loc.owner.p = r;
    (&loc.tr)->slot = &owner->p;
    transfer->value = r;
    *(&loc.tr)->slot = 0;
    *out = r;
    FreeOwned(loc.owner.p);
    func_08008A7C(&loc.ctx, 2);
    return out;
}
