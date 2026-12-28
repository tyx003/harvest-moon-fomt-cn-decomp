#define PlayerUiScriptCommands_ops69_EatRandomMeal func_08016B44
#define PlayerUiScriptCommands_RefreshAndSuspendAnimalEntity func_08016A80
/* HMcn semantic names: generated ABI aliases */
#define GameState_GetFlagBit3 func_08010E40
#define GameState_AllAnimalsAffectionAbove199 func_08010E48
#define GameState_SetFlagBit0 func_08010F04
#define GameState_SetFlagBit2 func_08010F1C
#define GameState_SetFlagBit3 func_08010F28
#define FarmHouseDecorationSelection_GetSelected func_080114FC
#define FarmHouseDecorationSelection_GetPending func_08011500
#define FarmHouseDecorationSelection_IsPendingReady func_08011504
#define FarmHouseDecorationSelection_SetSelected func_08011520
#define FarmHouseDecorationSelection_CommitPending func_08011524
#define FarmHouseDecorationSelection_ClearPending func_08011530
#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

namespace CFNativeAPI {extern "C" i32 func_0809E0C0(const void*,u32);}

struct CFNativeNpc {bool HasValue(u32 index)const{return CFNativeAPI::func_0809E0C0(this,index);}};

namespace Family120 {extern "C" const u8 D_080F9721[][4];}

struct __attribute__((packed)) D8Fields{u8 low:3;u8 high:5;};

static inline const u32& vmMin(const u32&a,const u32&b){return b<a?b:a;}

namespace Family126 {extern "C" const u16 D_080F9750[];}

enum Season {SEASON_SPRING,SEASON_SUMMER,SEASON_AUTUMN,SEASON_WINTER};

struct __attribute__((packed)) GameDate {Season season:2;u8 day:5;bool operator==(const GameDate&d)const{return season==d.season&&day==d.day;}};

struct Tool;struct ToolStack;struct Article;

namespace F3TypedCalls {extern "C" {Tool func_0800DBF0(const ToolStack*);i32 func_0800DB10(const Tool*);void func_0800F3C8(void*,Article);}}

struct __attribute__((packed)) Tool {u8 id;Tool(u32);i32 GetId()const{return F3TypedCalls::func_0800DB10(this);}};

struct __attribute__((packed)) ToolStack : Tool {u8 amount;ToolStack();ToolStack(Tool,u32);Tool GetTool()const{return F3TypedCalls::func_0800DBF0(this);}};

struct __attribute__((packed)) Article {u8 id;Article(u32);};

struct __attribute__((packed)) ArticleStack:Article{u8 amount;ArticleStack();};

struct Shelf;

namespace Early60Calls {extern "C" {Shelf*func_0800C040(const void*);ArticleStack*func_0800BA80(Shelf*,u32);bool func_0800E05C(const ArticleStack*);Article func_0800E038(const ArticleStack*);i32 func_0800DF34(const Article*);}}

static inline bool earlyArticleMatches(const Article&a,u32 key){return Early60Calls::func_0800DF34(&a)==key;}



struct __attribute__((packed)) Food {u8 id;i8 stamina,fatigue;Food(u32);};

namespace Middle120API {extern "C" Food func_0800F1EC(const void*);}

struct RucksackItem {enum Kind {KIND_FOOD,KIND_ARTICLE};struct __attribute__((packed)) Inner{u8 item_id;i8 stamina_bonus,fatigue_bonus;};Kind kind:1;bool wrapped:1;Inner inner;RucksackItem();RucksackItem(Food);};

#define ENT (*(u32 *)(vm + 0x354))

#define WLD (*(u32 *)(vm + 0x350))

#define OBJ (*(u32 *)(vm + 0x358))

struct VmStack{i32 data[100];u32 count;i32&Top(){return data[count-1];}void Pop(){if(count!=0)count--;}void Push(const i32&value){if(count<100)data[count++]=value;}};static inline u32 pop(VmStack*st){i32 value=st->Top();st->Pop();return value;}static inline void push(VmStack*st,const i32&v){st->Push(v);}

#define s ((VmStack *)(vm + 0x24))

#define POP(x) { x=s->Top();s->Pop(); }

static inline void pushp(VmStack*st,u32*v){st->Push(*(i32*)v);}

#define ScriptEntityOps_Opcode02_SetEntityPosition func_08011F34
#define ScriptEntityOps_Opcode03_GetEntityX func_08011F74
#define ScriptEntityOps_Opcode04_GetEntityY func_08011F94
#define ScriptEntityOps_Opcode05_SetEntityFacing func_08011FB4
#define ScriptEntityOps_Opcode06_GetEntityFacing func_08011FE4
#define ScriptEntityOps_Opcode14_GetEntityMapId func_08012004
#define ScriptEntityOps_Opcode07_SetEntitySpritePriority func_08012024
#define ScriptEntityOps_Opcode08_MoveEntityXTo func_08012044
#define ScriptEntityOps_Opcode0A_MoveEntityYTo func_0801206C
#define ScriptEntityOps_Opcode0C_WaitForEntityMovement func_08012094
#define ScriptEntityOps_Opcode0D_SetEntityAnimation func_080120BC
#define ScriptEntityOps_Opcode0E_IgnoreScriptArgument func_080120E8
#define ScriptEntityOps_Opcode0F_MoveEntityOffMap func_080120EC
#define ScriptEntityOps_Opcode15_ShowHarvestSpriteEffectAtOffset func_0801210C
#define ScriptEntityOps_Opcode11_ShowEntityEmote func_08012144
#define ScriptEntityOps_Opcode12_HideEntityEmote func_08012170
#define ScriptEntityOps_Opcode10_SetEntityAuxRenderProfile func_0801218C
#define ScriptEntityOps_Opcode16_ChangeMap func_080121B0
#define ScriptEntityOps_Opcode17_PanCameraTo func_0801225C
#define ScriptEntityOps_Opcode18_WaitForCameraMovement func_08012274
#define FieldScriptCommands_ops19_PlayBgmWithParameters func_0801229C
#define FieldScriptCommands_ops1A_StopBgm func_08012324
#define FieldScriptCommands_ops1B_PlaySongOnAvailablePlayer func_08012334
#define FieldScriptCommands_ops1C_StopAllPlayers func_08012394
#define FieldScriptCommands_ops1E_DestroyDialogueWindow func_080124BC
#define FieldScriptCommands_ops1F_OpenDialogueWindow func_080123A0
#define FieldScriptCommands_ops20_CloseDialogueWindow func_08012528
#define FieldScriptCommands_ops21_ShowDialogueText func_0801255C
#define FieldScriptCommands_ops24_ShowNumberedChoices func_08012730
#define FieldScriptCommands_ops27_ShowChoices func_080127A0
#define FieldScriptCommands_ops2C_SetDialogueNpcLabel func_080125B4
#define FieldScriptCommands_ops2D_SetDialogueLabel func_080125F0
#define FieldScriptCommands_ops2E_ClearDialogueLabel func_0801261C
#define FieldScriptCommands_ops2F_SetDialogueIndicator func_08012630
#define FieldScriptCommands_ops30_ClearDialogueIndicator func_0801265C
#define FieldScriptCommands_ops31_SetDialogueAffectionLevel func_08012670
#define FieldScriptCommands_ops32_ClearDialogueAffectionLevel func_0801271C
#define FieldScriptCommands_ops33_BeginScreenTransition func_0801284C
#define FieldScriptCommands_ops36_SetPendingSceneValue func_08012A7C
#define FieldScriptCommands_ops37_ResetScriptSceneState func_080129D4
#define FieldScriptCommands_ops38_SetDialogueTextArgument func_08012974
#define FieldScriptCommands_ops39_SetDialogueTextArgumentWithMode func_080129AC
#define FieldScriptCommands_ops3A_ForwardDialogueStringArgument func_0801299C
#define FieldScriptCommands_ops8B_QueueSceneRequest09 func_08012A8C
#define FieldScriptCommands_opsFB_ShowDialogueTextWithFlag40 func_0801258C
#define ShopScriptCommands_ops8C_OpenSupermarketPurchase func_08012B20
#define ShopScriptCommands_ops8D_OpenWonShop func_08012BC4
#define ShopScriptCommands_ops8E_OpenCarpenterShop func_08012C58
#define ShopScriptCommands_ops8F_OpenBlacksmithShop func_08012CEC
#define ShopScriptCommands_ops90_OpenClinicShop func_08012D90
#define ShopScriptCommands_ops91_OpenBeachCafeShop func_08012E24
#define ShopScriptCommands_ops92_OpenYodelRanchShop func_08012EB8
#define ShopScriptCommands_ops93_OpenWineryShop func_08012F50
#define ShopScriptCommands_ops94_OpenInnShop func_08012FE4
#define ShopScriptCommands_ops95_OpenPoultryFarmShop func_08013078
#define ShopScriptCommands_ops97_OpenGiftWrappingMenu func_080131A4
#define MenuScriptCommands_ops98_ShowReferencePage func_08013238
#define MenuScriptCommands_ops99_OpenBookList func_080132DC
#define MenuScriptCommands_ops9A_OpenLetterList func_08013378
#define MenuScriptCommands_ops9B_OpenCalendar func_08013418
#define MenuScriptCommands_ops9C_OpenToolChest func_080134AC
#define MenuScriptCommands_ops9D_OpenRefrigerator func_08013540
#define MenuScriptCommands_ops9E_OpenShelf func_080135D4
#define MenuScriptCommands_ops9F_OpenClock func_08013668
#define MenuScriptCommands_opsA0_OpenCookingMenu func_080136FC
#define MenuScriptCommands_opsA1_OpenRecipeList func_08013794
#define SceneTransitionCommands_opsA2_RunGameCubeLink func_08013830
#define SceneTransitionCommands_opsD3_RunHarvestSpriteAnimalCareMinigame func_080138C4
#define SceneTransitionCommands_opsD4_RunHarvestSpriteHarvestingMinigame func_08013968
#define SceneTransitionCommands_opsD5_RunHarvestSpriteWateringMinigame func_08013A0C
#define SceneTransitionCommands_opsA4_StartFarmInheritanceFlashback func_08013AB0
#define SceneTransitionCommands_opsA5_OpenRucksackMenu func_08013B44
#define SceneTransitionCommands_opsA6_OpenTownMap func_08013BD8
#define SceneTransitionCommands_opsA7_SelectFestivalAnimal func_08013C9C
#define SceneTransitionCommands_opsA8_RunStaffCredits func_08013D40
#define SceneTransitionCommands_opsA9_OpenFarmingTutorial func_08013DCC
#define SceneTransitionCommands_opsA3_OpenNameEntry func_08013E5C
#define MenuScriptCommands_opsAA_PrepareClockMenuTransition func_08013F08
#define MenuScriptCommands_opsAB_RestoreAfterClockMenu func_08013F20
#define MenuScriptCommands_opsAC_PrepareCookingMenuTransition func_08013F38
#define MenuScriptCommands_opsAD_RestoreAfterCookingMenu func_08013F50
#define MenuScriptCommands_opsAE_PrepareRecipeMenuTransition func_08013F68
#define MenuScriptCommands_opsAF_RestoreAfterRecipeMenu func_08013F80
#define ScriptEntityOps_OpcodeBF_RefreshBarnFeedTrough func_08013F98
#define ScriptEntityOps_OpcodeB8_RefreshChickenFeedTrough func_08013FB0
#define ScriptEntityOps_OpcodeC0_StartShipmentBoxDepositAnimation func_08013FC8
#define HeldItemScriptCommands_ops63_IsPlayerRidingHorse func_08013FE0
#define HeldItemScriptCommands_ops4C_TryShipPlayerHeldItem func_08014000
#define HeldItemScriptCommands_ops47_SetPlayerHeldItem func_08014038
#define HeldItemScriptCommands_ops72_GivePlayerBasket func_0801406C
#define HeldItemScriptCommands_ops4D_ThrowPlayerHeldItem func_08014098
#define HeldItemScriptCommands_ops45_UsePlayerHeldItem func_080140C0
#define HeldItemScriptCommands_ops46_ClearPlayerHeldItem func_080140E8
#define AdvancedScriptCommands_opsB2_GetEntityActionState func_08014108
#define AdvancedScriptCommands_opsB1_GetEntityActionValue func_08014120
#define AdvancedScriptCommands_ops89_SetEntityEventScript func_08014138
#define AdvancedScriptCommands_ops8A_ClearEntityEventScript func_08014164
#define AdvancedScriptCommands_opsFC_SetEntityMovementMode func_0801418C
#define AdvancedScriptCommands_opsFD_ClearEntityMovementMode func_080141A8
#define AdvancedScriptCommands_opsEF_EnableScriptedNpcControl func_080141C4
#define AdvancedScriptCommands_opsF0_DisableScriptedNpcControl func_080141D8
#define AdvancedScriptCommands_opsF4_SetEntityLocation func_080141EC
#define GameplayScriptCommands_opsD6_StartChickenFestivalContest func_08014250
#define GameplayScriptCommands_opsD7_StartHorseRace func_080142E4
#define GameplayScriptCommands_opsDA_SetFrisbeeGameContestMode func_08014424
#define StateScriptCommands_opsDB_RunFrisbeeGame func_080144CC
#define NpcWorldScriptCommands_ops142_SetNpcAnimation func_08015630
#define NpcWorldScriptCommands_ops61_TriggerNpcAction func_08015660
#define NpcWorldScriptCommands_ops62_ClearNpcAction func_0801568C
#define NpcWorldScriptCommands_opsD2_GetNpcActionValue func_080156B4
#define NpcWorldScriptCommands_ops6C_GetNpcStateValue0 func_080156E4
#define NpcWorldScriptCommands_ops6D_GetNpcStateValue1 func_08015704
#define NpcWorldScriptCommands_ops6E_GetNpcStateValue2 func_08015724
#define NpcWorldScriptCommands_ops134_SetNpcStateValue func_08015744
#define NpcWorldScriptCommands_ops135_RefreshNpcSchedule func_08015BC4
#define NpcWorldScriptCommands_ops111_OpenNpcInteraction func_08015044
#define NpcWorldScriptCommands_ops112_CloseNpcInteraction func_08015150
#define NpcWorldScriptCommands_ops113_ResetNpcInteraction func_08015524
#define NpcInteractionCommands_ops11B_GetNpcInteractionData func_08016540
#define NpcInteractionCommands_ops12D_StartNpcInteraction func_08016570
#define NpcInteractionCommands_ops118_SetNpcInteractionParameter func_080165C8
#define NpcInteractionCommands_ops119_SetNpcInteractionFlag func_08016668
#define NpcInteractionCommands_ops11A_GetNpcInteractionState func_08016890
#define NpcInteractionCommands_opsC7_SetNpcInteractionMode func_08016938
#define NpcInteractionCommands_opsC8_SetNpcInteractionParameter2 func_08016954
#define NpcInteractionCommands_opsC9_RunNpcInteractionHook func_08016970
#define NpcInteractionCommands_opsCA_RunNpcInteractionHook2 func_08016988
#define NpcInteractionCommands_ops12F_ShowNpcInteractionEffect func_080169C0
#define NpcInteractionCommands_ops130_ShowNpcInteractionEffectAndWait func_080169DC
#define NpcInteractionCommands_ops131_ShowNpcInteractionResult func_08016A00
#define NpcInteractionCommands_ops132_ShowNpcInteractionResultAndWait func_08016A1C
#define PlayerUiScriptCommands_ops64_ClosePlayerInteraction func_08016A40
#define PlayerUiScriptCommands_ops65_FinishPlayerInteraction func_08016A60
#define PlayerUiScriptCommands_ops66_FadeOutBgmForPlayerInteraction func_08016ADC
#define PlayerUiScriptCommands_ops67_ResetPlayerInteractionState func_08016B14
#define PlayerUiScriptCommands_ops68_GetPlayerInteractionMap func_08016B30
#define PlayerUiScriptCommands_ops6A_PreparePlayerUiState func_08016C10
#define PlayerUiScriptCommands_ops6B_GetPlayerUiState func_08016C30
#define PlayerUiScriptCommands_ops139_SetPlayerUiPosition func_08016C58
#define PlayerUiScriptCommands_ops13A_SetPlayerUiMode func_08016C84
#define PlayerUiScriptCommands_ops76_SetPlayerInputEnabled func_08016CA0
#define PlayerUiScriptCommands_ops5A_SetPlayerControlMode func_08016CC8
#define PlayerUiScriptCommands_ops129_StartPlayerScriptedAnimation func_08016CF4
#define PlayerUiScriptCommands_ops12E_SetPlayerScriptedAnimation func_08016D38
#define SceneAudio_FadeOutBackgroundMusic func_08016518
#define SceneAudio_IsBackgroundMusicActive func_08016560
#define ShopScriptCommands_ops96_OpenSpecialMerchantShop func_08013110
#define GameplayScriptCommands_opsD9_OpenHorseRaceMedalExchange func_08014390
#define StateScriptCommands_opsB3_LightFireplaceAtLocation func_08014568
#define StateScriptCommands_opsB5_SetVaseArticleId func_08014584
#define StateScriptCommands_opsB9_BeginEggIncubation func_080145A0
#define StateScriptCommands_ops127_FlashScreenColor func_080145D0
#define StateScriptCommands_ops128_RebuildMapEntitiesForNewDay func_080149CC
#define NpcWorldScriptCommands_opsFE_RefreshAllNpcSchedules func_08014AAC
#define NpcWorldScriptCommands_ops5B_ChangePlayerStaminaAndFatigue func_08014AE0
#define NpcWorldScriptCommands_ops100_CreateFarmHorse func_08014B08
#define NpcWorldScriptCommands_ops101_RemoveFarmHorse func_08014C04
#define NpcWorldScriptCommands_ops103_GetInteractingAnimalIndex func_08014C30
#define NpcWorldScriptCommands_ops5C_IsPlayerHoldingTool func_08014C50
#define NpcWorldScriptCommands_ops110_ShowLivestockNeglectDeathSummary func_08014C70
namespace VMCalls {extern "C" {

i32 func_0809ACE0(...);i32 func_0809AF44(...);i32 func_0809AC2C(...);i32 func_0809AC70(...);i32 func_0809ACC8(...);i32 func_0809C804(...);i32 func_0809B30C(...);i32 func_0800C610(...);i32 func_0800C874(...);i32 func_0800C578(...);i32 func_0800C658(...);i32 func_0800C700(...);i32 func_0800CE54(...);i32 func_0800C550(...);i32 func_0809B6E4(...);i32 func_08009C44(...);i32 func_0800DC94(...);i32 func_0800C640(...);i32 func_0800CE7C(...);i32 func_0800DBC0(...);i32 func_0800DC14(...);i32 func_0809B2E8(...);i32 func_0800F170(...);i32 func_0800F614(...);i32 func_0800F888(...);i32 func_0800FCBC(...);i32 SceneAudio_FadeOutBackgroundMusic(...);i32 ScriptEntityOps_Opcode06_GetEntityFacing(...);i32 ScriptEntityOps_Opcode14_GetEntityMapId(...);i32 ScriptEntityOps_Opcode03_GetEntityX(...);i32 ScriptEntityOps_Opcode04_GetEntityY(...);i32 func_0804E200(...);i32 FieldScriptCommands_ops19_PlayBgmWithParameters(...);i32 FieldScriptCommands_ops1B_PlaySongOnAvailablePlayer(...);i32 ScriptEntityOps_Opcode0D_SetEntityAnimation(...);i32 ScriptEntityOps_Opcode05_SetEntityFacing(...);i32 ScriptEntityOps_Opcode02_SetEntityPosition(...);i32 FieldScriptCommands_ops1C_StopAllPlayers(...);i32 FieldScriptCommands_ops2D_SetDialogueLabel(...);i32 FieldScriptCommands_ops1A_StopBgm(...);void FieldScriptCommands_ops27_ShowChoices(u32,const char*,const char*,const char*,const char*,const char*,const char*);i32 FieldScriptCommands_ops20_CloseDialogueWindow(...);i32 FieldScriptCommands_ops21_ShowDialogueText(...);i32 FieldScriptCommands_ops1F_OpenDialogueWindow(...);i32 func_0800C7F4(...);i32 func_080D3330(...);i32 func_0809C824(...);i32 func_0800DB10(...);i32 func_0800DC3C(...);i32 func_0800DC28(...);i32 func_0800DBF0(...);i32 func_0800EFCC(...);i32 func_0800EFE4(...);i32 func_0800F020(...);i32 func_0800DC88(...);i32 func_0800DF30(...);i32 func_080D0688(...);i32 func_080D314C(...);i32 func_080D099C(...);i32 func_08009B28(...);i32 func_0800B104(...);i32 func_0800B120(...);i32 func_0800B13C(...);i32 func_0800B16C(...);i32 func_0800B1AC(...);i32 func_0800B588(...);i32 func_0800BA80(...);i32 func_0800BA88(...);i32 func_0800BB54(...);i32 func_0800BC90(...);i32 func_0800BCB0(...);i32 func_0800BCF4(...);i32 func_0800BD20(...);i32 func_0800BD4C(...);i32 func_0800BDCC(...);i32 func_0800BEF4(...);i32 func_0800BF84(...);i32 func_0800BFA4(...);i32 func_0800C040(...);i32 func_0800C05C(...);i32 func_0800C0F8(...);i32 func_0800C114(...);i32 func_0800C13C(...);i32 func_0800C158(...);i32 func_0800C20C(...);i32 func_0800C218(...);i32 func_0800C25C(...);i32 func_0800C284(...);i32 func_0800C29C(...);i32 func_0800C2B4(...);i32 func_0800C2CC(...);i32 func_0800C2E4(...);i32 func_0800C2FC(...);i32 func_0800C314(...);i32 func_0800C32C(...);i32 func_0800CBAC(...);i32 func_0800CE88(...);i32 func_0800CEB4(...);i32 func_0800CFA4(...);i32 func_0800CFD4(...);i32 func_0800D138(...);i32 func_0800D29C(...);i32 func_0800D314(...);i32 func_0800D3B0(...);i32 func_0800D3D8(...);i32 func_0800D400(...);i32 func_0800D888(...);i32 func_0800DB0C(...);i32 func_0800DB40(...);i32 func_0800DBA8(...);i32 func_0800DCC0(...);i32 func_0800DCE8(...);i32 func_0800DD1C(...);i32 func_0800DF34(...);i32 func_0800DF64(...);i32 func_0800DF90(...);i32 func_0800DFF0(...);i32 func_0800E038(...);i32 func_0800E05C(...);i32 func_0800E0D8(...);i32 func_0800E1A0(...);i32 func_0800E4C0(...);GameDate func_0800E4C8(const void*);i32 func_0800E914(...);i32 func_0800E988(...);i32 func_0800EB0C(...);i32 func_0800EC2C(...);i32 func_0800ECF4(...);i32 func_0800EFB8(...);i32 func_0800F04C(...);i32 func_0800F07C(...);i32 func_0800F0C8(...);i32 func_0800F1E4(...);i32 func_0800F1EC(...);i32 func_0800F238(...);i32 func_0800F324(...);i32 func_0800F368(...);i32 func_0800F370(...);i32 func_0800F3C8(...);i32 func_0800F5B8(...);i32 func_0800F5D8(...);i32 func_0800F694(...);i32 func_0800F6F4(...);i32 func_0800FA40(...);i32 func_0800FD30(...);i32 func_0800FDA4(...);i32 func_0800FEA8(...);i32 GameState_GetFlagBit3(...);i32 GameState_AllAnimalsAffectionAbove199(...);i32 GameState_SetFlagBit0(...);i32 GameState_SetFlagBit2(...);i32 GameState_SetFlagBit3(...);i32 FarmHouseDecorationSelection_GetSelected(...);i32 FarmHouseDecorationSelection_GetPending(...);i32 FarmHouseDecorationSelection_IsPendingReady(...);i32 FarmHouseDecorationSelection_SetSelected(...);i32 FarmHouseDecorationSelection_CommitPending(...);i32 FarmHouseDecorationSelection_ClearPending(...);i32 ScriptEntityOps_Opcode07_SetEntitySpritePriority(...);i32 ScriptEntityOps_Opcode08_MoveEntityXTo(...);i32 ScriptEntityOps_Opcode0A_MoveEntityYTo(...);i32 ScriptEntityOps_Opcode0C_WaitForEntityMovement(...);i32 ScriptEntityOps_Opcode0E_IgnoreScriptArgument(...);i32 ScriptEntityOps_Opcode0F_MoveEntityOffMap(...);i32 ScriptEntityOps_Opcode15_ShowHarvestSpriteEffectAtOffset(...);i32 ScriptEntityOps_Opcode11_ShowEntityEmote(...);i32 ScriptEntityOps_Opcode12_HideEntityEmote(...);i32 ScriptEntityOps_Opcode10_SetEntityAuxRenderProfile(...);i32 ScriptEntityOps_Opcode16_ChangeMap(...);i32 ScriptEntityOps_Opcode17_PanCameraTo(...);i32 ScriptEntityOps_Opcode18_WaitForCameraMovement(...);i32 FieldScriptCommands_ops1E_DestroyDialogueWindow(...);i32 FieldScriptCommands_opsFB_ShowDialogueTextWithFlag40(...);i32 FieldScriptCommands_ops2C_SetDialogueNpcLabel(...);i32 FieldScriptCommands_ops1C_StopAllPlayers(...);i32 FieldScriptCommands_ops2E_ClearDialogueLabel(...);i32 FieldScriptCommands_ops2F_SetDialogueIndicator(...);i32 FieldScriptCommands_ops30_ClearDialogueIndicator(...);i32 FieldScriptCommands_ops31_SetDialogueAffectionLevel(...);i32 FieldScriptCommands_ops32_ClearDialogueAffectionLevel(...);void FieldScriptCommands_ops24_ShowNumberedChoices(u32,const char*,const char*,const char*,const char*,const char*);void FieldScriptCommands_ops33_BeginScreenTransition(u32,u32,u32,bool,bool);i32 FieldScriptCommands_ops38_SetDialogueTextArgument(...);i32 FieldScriptCommands_ops3A_ForwardDialogueStringArgument(...);i32 FieldScriptCommands_ops39_SetDialogueTextArgumentWithMode(...);i32 FieldScriptCommands_ops37_ResetScriptSceneState(...);i32 FieldScriptCommands_ops36_SetPendingSceneValue(...);i32 FieldScriptCommands_ops8B_QueueSceneRequest09(...);i32 ShopScriptCommands_ops8C_OpenSupermarketPurchase(...);i32 ShopScriptCommands_ops8D_OpenWonShop(...);i32 ShopScriptCommands_ops8E_OpenCarpenterShop(...);i32 ShopScriptCommands_ops8F_OpenBlacksmithShop(...);i32 ShopScriptCommands_ops90_OpenClinicShop(...);i32 ShopScriptCommands_ops91_OpenBeachCafeShop(...);i32 ShopScriptCommands_ops92_OpenYodelRanchShop(...);i32 ShopScriptCommands_ops93_OpenWineryShop(...);i32 ShopScriptCommands_ops94_OpenInnShop(...);i32 ShopScriptCommands_ops95_OpenPoultryFarmShop(...);i32 ShopScriptCommands_ops96_OpenSpecialMerchantShop(...);i32 ShopScriptCommands_ops97_OpenGiftWrappingMenu(...);i32 MenuScriptCommands_ops98_ShowReferencePage(...);i32 MenuScriptCommands_ops99_OpenBookList(...);i32 MenuScriptCommands_ops9A_OpenLetterList(...);i32 MenuScriptCommands_ops9B_OpenCalendar(...);i32 MenuScriptCommands_ops9C_OpenToolChest(...);i32 MenuScriptCommands_ops9D_OpenRefrigerator(...);i32 MenuScriptCommands_ops9E_OpenShelf(...);i32 MenuScriptCommands_ops9F_OpenClock(...);i32 MenuScriptCommands_opsA0_OpenCookingMenu(...);i32 MenuScriptCommands_opsA1_OpenRecipeList(...);i32 SceneTransitionCommands_opsA2_RunGameCubeLink(...);i32 SceneTransitionCommands_opsD3_RunHarvestSpriteAnimalCareMinigame(...);i32 SceneTransitionCommands_opsD4_RunHarvestSpriteHarvestingMinigame(...);i32 SceneTransitionCommands_opsD5_RunHarvestSpriteWateringMinigame(...);i32 SceneTransitionCommands_opsA4_StartFarmInheritanceFlashback(...);i32 SceneTransitionCommands_opsA5_OpenRucksackMenu(...);i32 SceneTransitionCommands_opsA6_OpenTownMap(...);i32 SceneTransitionCommands_opsA7_SelectFestivalAnimal(...);i32 SceneTransitionCommands_opsA8_RunStaffCredits(...);i32 SceneTransitionCommands_opsA9_OpenFarmingTutorial(...);i32 SceneTransitionCommands_opsA3_OpenNameEntry(...);i32 MenuScriptCommands_opsAA_PrepareClockMenuTransition(...);i32 MenuScriptCommands_opsAB_RestoreAfterClockMenu(...);i32 MenuScriptCommands_opsAC_PrepareCookingMenuTransition(...);i32 MenuScriptCommands_opsAD_RestoreAfterCookingMenu(...);i32 MenuScriptCommands_opsAE_PrepareRecipeMenuTransition(...);i32 MenuScriptCommands_opsAF_RestoreAfterRecipeMenu(...);i32 ScriptEntityOps_OpcodeBF_RefreshBarnFeedTrough(...);i32 ScriptEntityOps_OpcodeB8_RefreshChickenFeedTrough(...);i32 ScriptEntityOps_OpcodeC0_StartShipmentBoxDepositAnimation(...);i32 HeldItemScriptCommands_ops63_IsPlayerRidingHorse(...);i32 HeldItemScriptCommands_ops4C_TryShipPlayerHeldItem(...);i32 HeldItemScriptCommands_ops47_SetPlayerHeldItem(u32,const RucksackItem*,bool);i32 HeldItemScriptCommands_ops72_GivePlayerBasket(...);i32 HeldItemScriptCommands_ops4D_ThrowPlayerHeldItem(...);i32 HeldItemScriptCommands_ops45_UsePlayerHeldItem(...);i32 HeldItemScriptCommands_ops46_ClearPlayerHeldItem(...);i32 AdvancedScriptCommands_opsB2_GetEntityActionState(...);i32 AdvancedScriptCommands_opsB1_GetEntityActionValue(...);i32 AdvancedScriptCommands_ops89_SetEntityEventScript(...);i32 AdvancedScriptCommands_ops8A_ClearEntityEventScript(...);i32 AdvancedScriptCommands_opsFC_SetEntityMovementMode(...);i32 AdvancedScriptCommands_opsFD_ClearEntityMovementMode(...);i32 AdvancedScriptCommands_opsEF_EnableScriptedNpcControl(...);i32 AdvancedScriptCommands_opsF0_DisableScriptedNpcControl(...);i32 AdvancedScriptCommands_opsF4_SetEntityLocation(...);i32 GameplayScriptCommands_opsD6_StartChickenFestivalContest(...);i32 GameplayScriptCommands_opsD7_StartHorseRace(...);i32 GameplayScriptCommands_opsD9_OpenHorseRaceMedalExchange(...);i32 GameplayScriptCommands_opsDA_SetFrisbeeGameContestMode(...);i32 StateScriptCommands_opsDB_RunFrisbeeGame(...);i32 StateScriptCommands_opsB3_LightFireplaceAtLocation(...);i32 StateScriptCommands_opsB5_SetVaseArticleId(...);i32 StateScriptCommands_opsB9_BeginEggIncubation(...);i32 StateScriptCommands_ops127_FlashScreenColor(...);i32 StateScriptCommands_ops128_RebuildMapEntitiesForNewDay(...);i32 NpcWorldScriptCommands_opsFE_RefreshAllNpcSchedules(...);i32 NpcWorldScriptCommands_ops5B_ChangePlayerStaminaAndFatigue(...);i32 NpcWorldScriptCommands_ops100_CreateFarmHorse(...);i32 NpcWorldScriptCommands_ops101_RemoveFarmHorse(...);i32 NpcWorldScriptCommands_ops103_GetInteractingAnimalIndex(...);i32 NpcWorldScriptCommands_ops5C_IsPlayerHoldingTool(...);i32 NpcWorldScriptCommands_ops110_ShowLivestockNeglectDeathSummary(...);i32 NpcWorldScriptCommands_ops111_OpenNpcInteraction(...);i32 NpcWorldScriptCommands_ops112_CloseNpcInteraction(...);i32 NpcWorldScriptCommands_ops113_ResetNpcInteraction(...);i32 NpcWorldScriptCommands_ops142_SetNpcAnimation(...);i32 NpcWorldScriptCommands_ops61_TriggerNpcAction(...);i32 NpcWorldScriptCommands_ops62_ClearNpcAction(...);i32 NpcWorldScriptCommands_opsD2_GetNpcActionValue(...);i32 NpcWorldScriptCommands_ops6C_GetNpcStateValue0(...);i32 NpcWorldScriptCommands_ops6D_GetNpcStateValue1(...);i32 NpcWorldScriptCommands_ops6E_GetNpcStateValue2(...);i32 NpcWorldScriptCommands_ops134_SetNpcStateValue(...);i32 NpcWorldScriptCommands_ops135_RefreshNpcSchedule(...);i32 NpcInteractionCommands_ops11B_GetNpcInteractionData(...);i32 NpcInteractionCommands_ops12D_StartNpcInteraction(...);i32 NpcInteractionCommands_ops118_SetNpcInteractionParameter(...);i32 NpcInteractionCommands_ops119_SetNpcInteractionFlag(...);i32 NpcInteractionCommands_ops11A_GetNpcInteractionState(...);i32 NpcInteractionCommands_opsC7_SetNpcInteractionMode(...);i32 NpcInteractionCommands_opsC8_SetNpcInteractionParameter2(...);i32 NpcInteractionCommands_opsC9_RunNpcInteractionHook(...);i32 NpcInteractionCommands_opsCA_RunNpcInteractionHook2(...);i32 NpcInteractionCommands_ops12F_ShowNpcInteractionEffect(...);i32 NpcInteractionCommands_ops130_ShowNpcInteractionEffectAndWait(...);i32 NpcInteractionCommands_ops131_ShowNpcInteractionResult(...);i32 NpcInteractionCommands_ops132_ShowNpcInteractionResultAndWait(...);i32 PlayerUiScriptCommands_ops64_ClosePlayerInteraction(...);i32 PlayerUiScriptCommands_ops65_FinishPlayerInteraction(...);i32 PlayerUiScriptCommands_RefreshAndSuspendAnimalEntity(...);i32 PlayerUiScriptCommands_ops66_FadeOutBgmForPlayerInteraction(...);i32 PlayerUiScriptCommands_ops67_ResetPlayerInteractionState(...);i32 PlayerUiScriptCommands_ops68_GetPlayerInteractionMap(...);i32 PlayerUiScriptCommands_ops69_EatRandomMeal(...);i32 PlayerUiScriptCommands_ops6A_PreparePlayerUiState(...);i32 PlayerUiScriptCommands_ops6B_GetPlayerUiState(...);i32 PlayerUiScriptCommands_ops139_SetPlayerUiPosition(...);i32 PlayerUiScriptCommands_ops13A_SetPlayerUiMode(...);i32 PlayerUiScriptCommands_ops76_SetPlayerInputEnabled(...);i32 PlayerUiScriptCommands_ops5A_SetPlayerControlMode(...);i32 PlayerUiScriptCommands_ops129_StartPlayerScriptedAnimation(...);i32 PlayerUiScriptCommands_ops12E_SetPlayerScriptedAnimation(...);i32 func_08045734(...);i32 func_08048E24(...);i32 func_0804DF20(...);i32 func_0804DFA4(...);i32 func_0804DFFC(...);i32 func_0804E054(...);i32 func_0804E0E8(...);i32 func_0804E17C(...);i32 func_08051FC0(...);i32 func_08057C20(...);i32 func_0809A460(...);i32 func_0809A610(...);i32 func_0809A6F8(...);i32 func_0809AC58(...);i32 func_0809AC60(...);i32 func_0809AF3C(...);i32 func_0809AF4C(...);i32 func_0809B56C(...);i32 func_0809B648(...);i32 func_0809B7C8(...);i32 func_0809B914(...);i32 func_0809B938(...);i32 func_0809BD3C(...);i32 func_0809BE7C(...);i32 func_0809BEAC(...);i32 func_0809C024(...);i32 func_0809DD74(...);i32 func_0809DD78(...);i32 func_0809DD80(...);i32 func_0809DD88(...);i32 func_0809DD90(...);i32 func_0809DD98(...);i32 func_0809DDA8(...);i32 func_0809DDD0(...);i32 func_0809DDD4(...);i32 func_0809DE04(...);i32 func_0809DED0(...);i32 func_0809DEE4(...);i32 func_0809DEFC(...);i32 func_0809DF2C(...);i32 func_0809E094(...);i32 func_0809E09C(...);i32 func_0809E0A4(...);i32 func_0809E0B8(...);i32 func_0809E0C0(...);i32 func_0809E0FC(...);i32 func_0809E124(...);i32 func_0809E710(...);i32 func_0809E718(...);i32 func_0809E79C(...);i32 func_0809E8DC(...);i32 func_0809E908(...);GameDate func_0809F8AC(const void*,u32,const GameDate&);i32 func_0809FEC8(...);i32 func_0809FF50(...);i32 func_080A00E8(...);i32 func_080A02B0(...);i32 func_080A0368(...);extern u8 D_0300040C[];extern u8 D_080F9714[];extern u8 D_080F9721[];extern u8 D_080F9735[];extern u8 D_080F973C[];extern u8 D_080F9750[];

}}

using namespace VMCalls;

static inline const char*vmstr(u8*vm,u32 i){if(i<=*(u32*)(vm+0x10))return(const char*)(*(u32*)(vm+0x18)+(*(u32**)(vm+0x14))[i]);return(const char*)D_080F9714;}

#define STR(i) vmstr(vm, i)

static inline i32 isk(u8*p,u32 k){return VMCalls::func_0800DF34(p)==k;}static inline i32 getflag(u8*w,i32 i,u32 o){i32 q=i/8;i32 bit=i-q*8;u8*bytes=w+o;return((i32)bytes[q]>>bit)&1;}static inline void setflag(u8*w,i32 i,u32 o){i32 q=i/8;i32 bit=i-q*8;u8*bytes=w+o;bytes[q]|=1<<bit;}static inline void clrflag(u8*w,i32 i,u32 o){i32 q=i/8;i32 bit=i-q*8;u8*bytes=w+o;bytes[q]&=~(1<<bit);}typedef union {u16 value; struct {u8 type:5;} byte; struct {u16 unused:5,index:6;} half;} MiddleLocationView;

static inline void middleInitLocation(MiddleLocationView*d,u8 type,u8 index){d->byte.type=type;d->half.index=index;}

static inline bool canStackRewardTool(const ToolStack*stack,u32 id){bool found=false;Tool held=stack->GetTool();if(held.GetId()==id&&(u32)VMCalls::func_0800DC28(stack)<=0x62)found=true;return found;}

extern "C" i32 func_0803F550(u8*vm,u32 op){switch(op){

case 0x0:{pop(s);goto dispatcherDone;}

case 0x1:{s->Pop();goto dispatcherDone;}

case 0x2:{u32 a0,a1,a2,a3;POP(a0);POP(a1);POP(a2);POP(a3);if(ENT==0){goto dispatcherDone;}VMCalls::ScriptEntityOps_Opcode02_SetEntityPosition(ENT,a3,a2,a1,a0);goto dispatcherDone;}

case 0x3:{u32 a0,r;POP(a0);r=0;if(ENT!=0){r=VMCalls::ScriptEntityOps_Opcode03_GetEntityX(ENT,a0);push(s,r);goto dispatcherDone;}push(s,r);goto dispatcherDone;}

case 0x4:{u32 a0,r;POP(a0);r=0;if(ENT!=0){r=VMCalls::ScriptEntityOps_Opcode04_GetEntityY(ENT,a0);push(s,r);goto dispatcherDone;}push(s,r);goto dispatcherDone;}

case 0x5:{u32 a0,a1;POP(a0);POP(a1);if(ENT==0){goto dispatcherDone;}VMCalls::ScriptEntityOps_Opcode05_SetEntityFacing(ENT,a1,a0);goto dispatcherDone;}

case 0x15:{u32 a0,a1,a2;POP(a0);POP(a1);POP(a2);if(ENT==0){goto dispatcherDone;}VMCalls::ScriptEntityOps_Opcode15_ShowHarvestSpriteEffectAtOffset(ENT,a2,a1,a0);goto dispatcherDone;}

case 0x7:{u32 a0,a1;POP(a0);POP(a1);if(ENT==0){goto dispatcherDone;}VMCalls::ScriptEntityOps_Opcode07_SetEntitySpritePriority(ENT,a1,a0);goto dispatcherDone;}

case 0x6:{u32 a0,r;POP(a0);r=0;if(ENT!=0){r=VMCalls::ScriptEntityOps_Opcode06_GetEntityFacing(ENT,a0);push(s,r);goto dispatcherDone;}push(s,r);goto dispatcherDone;}

case 0x8:{u32 a0,a1,a2;POP(a0);POP(a1);POP(a2);if(ENT==0){goto dispatcherDone;}VMCalls::ScriptEntityOps_Opcode08_MoveEntityXTo(ENT,a2,a1,(u32)(a0<<16));goto dispatcherDone;}

case 0x9:{u32 a0,a1,a2;POP(a0);POP(a1);POP(a2);if(ENT==0){goto dispatcherDone;}VMCalls::ScriptEntityOps_Opcode08_MoveEntityXTo(ENT,a2,a1,a0);goto dispatcherDone;}

case 0xa:{u32 a0,a1,a2;POP(a0);POP(a1);POP(a2);if(ENT==0){goto dispatcherDone;}VMCalls::ScriptEntityOps_Opcode0A_MoveEntityYTo(ENT,a2,a1,(u32)(a0<<16));goto dispatcherDone;}

case 0xb:{u32 a0,a1,a2;POP(a0);POP(a1);POP(a2);if(ENT==0){goto dispatcherDone;}VMCalls::ScriptEntityOps_Opcode0A_MoveEntityYTo(ENT,a2,a1,a0);goto dispatcherDone;}

case 0xc:{u32 a0;POP(a0);if(ENT!=0){VMCalls::ScriptEntityOps_Opcode0C_WaitForEntityMovement(ENT,a0);}return 1;}

case 0xd:{u32 a0,a1;POP(a0);POP(a1);if(ENT==0){goto dispatcherDone;}VMCalls::ScriptEntityOps_Opcode0D_SetEntityAnimation(ENT,a1,a0);goto dispatcherDone;}

case 0xe:{u32 a0;POP(a0);if(ENT==0){goto dispatcherDone;}VMCalls::ScriptEntityOps_Opcode0E_IgnoreScriptArgument(ENT,a0);goto dispatcherDone;}

case 0xf:{u32 a0;POP(a0);if(ENT==0){goto dispatcherDone;}VMCalls::ScriptEntityOps_Opcode0F_MoveEntityOffMap(ENT,a0);goto dispatcherDone;}

case 0x11:{u32 a0,a1,a2;POP(a0);POP(a1);POP(a2);if(ENT==0){goto dispatcherDone;}VMCalls::ScriptEntityOps_Opcode11_ShowEntityEmote(ENT,a2,a1,a0);goto dispatcherDone;}

case 0x12:{u32 a0;POP(a0);if(ENT==0){goto dispatcherDone;}VMCalls::ScriptEntityOps_Opcode12_HideEntityEmote(ENT,a0);goto dispatcherDone;}

case 0x10:{u32 a0,a1;POP(a0);POP(a1);if(ENT==0){goto dispatcherDone;}VMCalls::ScriptEntityOps_Opcode10_SetEntityAuxRenderProfile(ENT,a1,a0);goto dispatcherDone;}

case 0x16:{u32 a0,a1,a2;POP(a0);POP(a1);POP(a2);if(ENT==0)goto L_080403A8;VMCalls::ScriptEntityOps_Opcode16_ChangeMap(ENT,a2,a1,a0);L_080403A8:VMCalls::func_0809C024((WLD+0x34d8));goto dispatcherDone;}

case 0x17:{u32 a0,a1,a2;POP(a0);POP(a1);POP(a2);if(ENT==0){goto dispatcherDone;}VMCalls::ScriptEntityOps_Opcode17_PanCameraTo(ENT,a2,a1,a0);goto dispatcherDone;}

case 0x18:{if(ENT!=0){VMCalls::ScriptEntityOps_Opcode18_WaitForCameraMovement(ENT);}return 1;}

case 0x19:{union{u8 b[0xc];u16 h[6];u32 w[3];}F;u32 a0,a1;struct{u16 a,b,c;u8 d,e,f;}*t;POP(a0);POP(a1);if(ENT==0)goto dispatcherDone;t=(__typeof__(t))&F.b[0];t->a=0x100;t->b=0x100;t->c=0;t->d=0;t->e=0;t->f=0;VMCalls::FieldScriptCommands_ops19_PlayBgmWithParameters(ENT,a1,a0,t);goto dispatcherDone;}

case 0x1a:{if(ENT==0){goto dispatcherDone;}VMCalls::FieldScriptCommands_ops1A_StopBgm(ENT);goto dispatcherDone;}

case 0x1b:{u32 a0,a1;POP(a0);POP(a1);if(ENT==0){goto dispatcherDone;}VMCalls::FieldScriptCommands_ops1B_PlaySongOnAvailablePlayer(ENT,a1,a0);goto dispatcherDone;}

case 0x1c:{if(ENT==0){goto dispatcherDone;}VMCalls::FieldScriptCommands_ops1C_StopAllPlayers(ENT);goto dispatcherDone;}

case 0x1e:{if(ENT==0){goto dispatcherDone;}VMCalls::FieldScriptCommands_ops1E_DestroyDialogueWindow(ENT);goto dispatcherDone;}

case 0x1f:{if(ENT!=0){VMCalls::FieldScriptCommands_ops1F_OpenDialogueWindow(ENT);}return 1;}

case 0x20:{if(ENT!=0){VMCalls::FieldScriptCommands_ops20_CloseDialogueWindow(ENT);}return 1;}

case 0x22:{u32 a0;POP(a0);if(ENT!=0){VMCalls::FieldScriptCommands_ops21_ShowDialogueText(ENT,STR(a0),0x40);}return 1;}

case 0x23:{u32 a0;POP(a0);if(ENT!=0){VMCalls::FieldScriptCommands_ops21_ShowDialogueText(ENT,STR(a0),0);}return 1;}

case 0x21:{u32 a0;POP(a0);if(ENT!=0){VMCalls::FieldScriptCommands_ops21_ShowDialogueText(ENT,STR(a0),0x100);}return 1;}

case 0x2c:{u32 a0;POP(a0);if(ENT==0){goto dispatcherDone;}VMCalls::FieldScriptCommands_ops2C_SetDialogueNpcLabel(ENT,a0);goto dispatcherDone;}

case 0x2d:{u32 a0;POP(a0);if(ENT==0)goto dispatcherDone;VMCalls::FieldScriptCommands_ops2D_SetDialogueLabel(ENT,STR(a0));goto dispatcherDone;}

case 0x2e:{if(ENT==0){goto dispatcherDone;}VMCalls::FieldScriptCommands_ops2E_ClearDialogueLabel(ENT);goto dispatcherDone;}

case 0x24:{u32 a0,a1,a2;POP(a0);POP(a1);POP(a2);if(ENT!=0){VMCalls::FieldScriptCommands_ops24_ShowNumberedChoices(ENT,STR(a2),STR(a1),STR(a0),0,0);}return 1;}

case 0x25:{u32 a0,a1,a2,a3;POP(a0);POP(a1);POP(a2);POP(a3);if(ENT!=0){VMCalls::FieldScriptCommands_ops24_ShowNumberedChoices(ENT,STR(a3),STR(a2),STR(a1),STR(a0),0);}return 1;}

case 0x26:{u32 a0,a1,a2,a3,a4;POP(a0);POP(a1);POP(a2);POP(a3);POP(a4);if(ENT!=0){VMCalls::FieldScriptCommands_ops24_ShowNumberedChoices(ENT,STR(a4),STR(a3),STR(a2),STR(a1),STR(a0));}return 1;}

case 0x27:{u32 a0,a1;POP(a0);POP(a1);if(ENT!=0){VMCalls::FieldScriptCommands_ops27_ShowChoices(ENT,STR(a1),STR(a0),0,0,0,0);}return 1;}

case 0x28:{u32 a0,a1,a2;POP(a0);POP(a1);POP(a2);if(ENT!=0){VMCalls::FieldScriptCommands_ops27_ShowChoices(ENT,STR(a2),STR(a1),STR(a0),0,0,0);}return 1;}

case 0x29:{u32 a0,a1,a2,a3;POP(a0);POP(a1);POP(a2);POP(a3);if(ENT!=0){VMCalls::FieldScriptCommands_ops27_ShowChoices(ENT,STR(a3),STR(a2),STR(a1),STR(a0),0,0);}return 1;}

case 0x2a:{u32 a0,a1,a2,a3,a4;POP(a0);POP(a1);POP(a2);POP(a3);POP(a4);if(ENT!=0){VMCalls::FieldScriptCommands_ops27_ShowChoices(ENT,STR(a4),STR(a3),STR(a2),STR(a1),STR(a0),0);}return 1;}

case 0x2b:{u32 a0,a1,a2,a3,a4,a5;POP(a0);POP(a1);POP(a2);POP(a3);POP(a4);POP(a5);if(ENT!=0){VMCalls::FieldScriptCommands_ops27_ShowChoices(ENT,STR(a5),STR(a4),STR(a3),STR(a2),STR(a1),STR(a0));}return 1;}

case 0x2f:{u32 a0;POP(a0);if(ENT==0){goto dispatcherDone;}VMCalls::FieldScriptCommands_ops2F_SetDialogueIndicator(ENT,a0);goto dispatcherDone;}

case 0x30:{if(ENT==0){goto dispatcherDone;}VMCalls::FieldScriptCommands_ops30_ClearDialogueIndicator(ENT);goto dispatcherDone;}

case 0x31:{u32 a0;POP(a0);if(ENT==0){goto dispatcherDone;}VMCalls::FieldScriptCommands_ops31_SetDialogueAffectionLevel(ENT,a0);goto dispatcherDone;}

case 0x32:{if(ENT==0){goto dispatcherDone;}VMCalls::FieldScriptCommands_ops32_ClearDialogueAffectionLevel(ENT);goto dispatcherDone;}

case 0x33:{u32 a0,a1;POP(a0);POP(a1);if(ENT!=0){VMCalls::FieldScriptCommands_ops33_BeginScreenTransition(ENT,a1,a0,1,1);}return 1;}

case 0x34:{u32 a0,a1;POP(a0);POP(a1);if(ENT!=0){VMCalls::FieldScriptCommands_ops33_BeginScreenTransition(ENT,a1,a0,0,1);}return 1;}

case 0x35:{u32 a0,a1;POP(a0);POP(a1);if(ENT!=0){VMCalls::FieldScriptCommands_ops33_BeginScreenTransition(ENT,a1,a0,0,0);}return 1;}

case 0x36:{u32 a0;POP(a0);if(ENT!=0){VMCalls::FieldScriptCommands_ops36_SetPendingSceneValue(ENT,a0);}return 1;}

case 0x37:{u32 a0;POP(a0);if(ENT==0){goto dispatcherDone;}VMCalls::FieldScriptCommands_ops37_ResetScriptSceneState(ENT,a0,0);goto dispatcherDone;}

case 0x38:{u32 a0,a1;POP(a0);POP(a1);if(ENT==0){goto dispatcherDone;}VMCalls::FieldScriptCommands_ops38_SetDialogueTextArgument(ENT,a1,a0);goto dispatcherDone;}

case 0x39:{u32 a0,a1,a2;POP(a0);POP(a1);POP(a2);if(ENT==0){goto dispatcherDone;}VMCalls::FieldScriptCommands_ops39_SetDialogueTextArgumentWithMode(ENT,a2,a1,a0);goto dispatcherDone;}

case 0x3a:{u32 a0,a1;POP(a0);POP(a1);if(ENT==0)goto dispatcherDone;VMCalls::FieldScriptCommands_ops3A_ForwardDialogueStringArgument(ENT,a1,STR(a0));goto dispatcherDone;}

case 0x3b:{i32 t0;t0=VMCalls::func_080D099C();push(s,(t0&0x7fff));goto dispatcherDone;}

case 0x3c:{i32 high,low;POP(high);POP(low);if(low<=high){push(s,VMCalls::func_080D099C()%(high-low+1)+low);goto dispatcherDone;}push(s,0);goto dispatcherDone;}

case 0x3d:{u32 a0;POP(a0);push(s,VMCalls::func_08045734(vm,a0));goto dispatcherDone;}

case 0x3e:{u32 a0,a1;POP(a0);POP(a1);VMCalls::func_08048E24(vm,a1,a0);goto dispatcherDone;}

case 0x13:{i32 facing;POP(facing);switch(facing){case 0:push(s,1);goto dispatcherDone;case 1:push(s,0);goto dispatcherDone;case 2:push(s,3);goto dispatcherDone;case 3:push(s,2);goto dispatcherDone;}push(s,1);goto dispatcherDone;}case 0x14:{u32 a0,r;POP(a0);r=0;if(ENT!=0){r=VMCalls::ScriptEntityOps_Opcode14_GetEntityMapId(ENT,a0);push(s,r);goto dispatcherDone;}push(s,r);goto dispatcherDone;}

case 0x3f:{push(s,(u8)VMCalls::func_0800F170((WLD+0x1c2c)));goto dispatcherDone;}

case 0x4b:{u8 B18[1];i32 k;u8*rec;rec=(u8*)WLD+0x1c2c;if((u8)VMCalls::func_0800F170(rec)==0&&(k=VMCalls::func_0800F1E4(rec))==1){B18[0]=VMCalls::func_0800F238(rec);if((u8)VMCalls::func_0800DF90(&B18[0])){push(s,k);goto dispatcherDone;}}push(s,0);goto dispatcherDone;}

case 0x40:{u8*rec;rec=(u8*)WLD+0x1c2c;if((u8)VMCalls::func_0800F170(rec)==0){push(s,VMCalls::func_0800F1E4(rec));goto dispatcherDone;}push(s,-1);goto dispatcherDone;}

case 0x41:{u8*rec;rec=(u8*)WLD+0x1c2c;if((u8)VMCalls::func_0800F170(rec)==0){push(s,(u8)VMCalls::func_0800F368(rec));goto dispatcherDone;}push(s,0);goto dispatcherDone;}

case 0x42:{union{u8 b[0xc];u16 h[6];u32 w[3];}F;u8*rec;rec=(u8*)WLD+0x1c2c;if((u8)VMCalls::func_0800F170(rec)==0&&VMCalls::func_0800F1E4(rec)==0){VMCalls::func_0800F1EC(&F.b[0],rec);push(s,VMCalls::func_0800DC94(&F.b[0]));goto dispatcherDone;}push(s,-1);goto dispatcherDone;}

case 0x43:{u8 B19[1];u8*rec;rec=(u8*)WLD+0x1c2c;if((u8)VMCalls::func_0800F170(rec)==0&&VMCalls::func_0800F1E4(rec)==1){B19[0]=VMCalls::func_0800F238(rec);push(s,VMCalls::func_0800DF34(&B19[0]));goto dispatcherDone;}push(s,-1);goto dispatcherDone;}

case 0x44:{u8*rec;rec=(u8*)WLD+0x1c2c;if((u8)VMCalls::func_0800F170(rec)==0&&VMCalls::func_0800F1E4(rec)==3){push(s,VMCalls::func_0800F324(rec));goto dispatcherDone;}push(s,-1);goto dispatcherDone;}

case 0x45:{if(ENT!=0){VMCalls::HeldItemScriptCommands_ops45_UsePlayerHeldItem(ENT);}return 1;}

case 0x46:{if(ENT==0){goto dispatcherDone;}VMCalls::HeldItemScriptCommands_ops46_ClearPlayerHeldItem(ENT);goto dispatcherDone;}

case 0x47:{u32 e_;u32 a0;POP(a0);e_=ENT;if(e_!=0){RucksackItem item((Food(a0)));VMCalls::HeldItemScriptCommands_ops47_SetPlayerHeldItem(e_,&item,0);}return 1;}

case 0x48:{u8 B1A[1];union{u8 b[0xc];u16 h[6];u32 w[3];}F;u32 e_;u32 a0;POP(a0);e_=ENT;if(e_!=0){VMCalls::func_0800DF30(&B1A[0],a0);VMCalls::func_0800F020(&F.b[0x0],B1A[0]);VMCalls::HeldItemScriptCommands_ops47_SetPlayerHeldItem(e_,(const RucksackItem*)&F.b[0x0],0);}return 1;}

case 0x49:{u32 e_;u32 a0;POP(a0);e_=ENT;if(e_!=0){RucksackItem item((Food(a0)));VMCalls::HeldItemScriptCommands_ops47_SetPlayerHeldItem(e_,&item,1);}return 1;}

case 0x4a:{u8 B1B[1];union{u8 b[0xc];u16 h[6];u32 w[3];}F;u32 e_;u32 a0;POP(a0);e_=ENT;if(e_!=0){VMCalls::func_0800DF30(&B1B[0],a0);VMCalls::func_0800F020(&F.b[0x0],B1B[0]);VMCalls::HeldItemScriptCommands_ops47_SetPlayerHeldItem(e_,(const RucksackItem*)&F.b[0x0],1);}return 1;}

case 0x4c:{u8 r;r=0;if(ENT)r=VMCalls::HeldItemScriptCommands_ops4C_TryShipPlayerHeldItem(ENT);push(s,r);if(r==0)goto dispatcherDone;return 1;}

case 0x4d:{if(ENT!=0){VMCalls::HeldItemScriptCommands_ops4D_ThrowPlayerHeldItem(ENT);}return 1;}

case 0x4e:{ToolStack*stack=(ToolStack*)(WLD+0x1c34);i32 result=-1;if(!(u8)VMCalls::func_0800DC14(stack)){Tool tool=stack->GetTool();result=tool.GetId();}push(s,result);goto dispatcherDone;}

case 0x4f:{u8*stack=(u8*)WLD+0x1c34;i32 result=-1;if(!(u8)VMCalls::func_0800DC14(stack))result=VMCalls::func_0800DC28(stack);push(s,result);goto dispatcherDone;}

case 0x50:{u32 amount,id;POP(amount);POP(id);ToolStack*stack=(ToolStack*)(WLD+0x1c34);*stack=ToolStack(Tool(id),amount);goto dispatcherDone;}

case 0x146:{u8 B1E[1];u8 B1F[1];u8 B20[1];u8 B21[1];u8 B22[1];u8 B23[1];u32 i;u8*cal,*st;cal=(u8*)WLD+0x1bd8;for(i=0;i<=9&&(VMCalls::func_0800EC2C(cal),st=(u8*)WLD+0x1c34,!(u8)VMCalls::func_0800DC14(st));i++){B1E[0]=VMCalls::func_0800DBF0(st);if(VMCalls::func_0800DB10(&B1E[0])==5)continue;B1F[0]=VMCalls::func_0800DBF0(st);if(VMCalls::func_0800DB10(&B1F[0])==0xd)continue;B20[0]=VMCalls::func_0800DBF0(st);if(VMCalls::func_0800DB10(&B20[0])==0x15)continue;B21[0]=VMCalls::func_0800DBF0(st);if(VMCalls::func_0800DB10(&B21[0])==0x1d)continue;B22[0]=VMCalls::func_0800DBF0(st);if(VMCalls::func_0800DB10(&B22[0])==0x25)continue;B23[0]=VMCalls::func_0800DBF0(st);if(VMCalls::func_0800DB10(&B23[0])==0x2d)continue;goto dispatcherDone;}goto dispatcherDone;}

case 0x51:{ToolStack*stack=(ToolStack*)(WLD+0x1c34);*stack=ToolStack();goto dispatcherDone;}

case 0x52:{u32 a0;POP(a0);push(s,VMCalls::func_0800F694((WLD+0x1c38),a0));goto dispatcherDone;}

case 0x53:{u32 a0;POP(a0);push(s,VMCalls::func_0800F6F4((WLD+0x1c38),a0));goto dispatcherDone;}

case 0x54:{union{u8 b[0xc];u16 h[6];u32 w[3];}F;u32 a0;i32 t1;POP(a0);t1=VMCalls::func_0800FCBC((WLD+0x1c38),a0);VMCalls::func_0800EFCC(&F.b[0x0]);*(u32*)t1=*(u32*)&F.b[0x0];goto dispatcherDone;}

case 0x55:{push(s,VMCalls::func_0800F888((WLD+0x1c38)));goto dispatcherDone;}

case 0x56:{u32 x;x=VMCalls::func_0800F614(WLD+0x1c38);push(s,x);goto dispatcherDone;}

case 0x57:{u32 a0,a1;POP(a0);POP(a1);push(s,VMCalls::func_0800FDA4((WLD+0x1c38),a1,a0));goto dispatcherDone;}

case 0x58:{u32 a0,a1;POP(a0);POP(a1);push(s,VMCalls::func_0800FD30((WLD+0x1c38),a1,a0));goto dispatcherDone;}

case 0x59:{u32 a0,a1;POP(a0);POP(a1);push(s,VMCalls::func_0800FEA8((WLD+0x1c38),a1,a0));goto dispatcherDone;}

case 0x77:{u32 a0;POP(a0);push(s,getflag((u8*)WLD,a0,0x21dc));goto dispatcherDone;}

case 0x78:{u32 a0;POP(a0);push(s,getflag((u8*)WLD,a0,0x21d4));goto dispatcherDone;}

case 0x79:{u32 a0;POP(a0);setflag((u8*)WLD,a0,0x21dc);goto dispatcherDone;}

case 0x7a:{u32 a0;POP(a0);clrflag((u8*)WLD,a0,0x21dc);goto dispatcherDone;}

case 0x7b:{u32 id;POP(id);u8*w=(u8*)WLD;GameDate today=*(const GameDate*)(w+0x11);const void*npcs=w+0x1cd4;GameDate playerBirthday=VMCalls::func_0800E4C8(w+0x1bd8);GameDate birthday=VMCalls::func_0809F8AC(npcs,id,playerBirthday);push(s,today==birthday);goto dispatcherDone;}

case 0x7c:{u32 a0,r;i32 t1;POP(a0);t1=VMCalls::func_080A00E8((WLD+0x1cd4),a0);r=0;if(t1!=0)r=VMCalls::func_0809DD74(t1);push(s,r);goto dispatcherDone;}

case 0x7d:{u32 a0,a1;i32 t2;POP(a0);POP(a1);t2=VMCalls::func_080A00E8((WLD+0x1cd4),a1);if(t2==0){goto dispatcherDone;}VMCalls::func_0809DDA8(t2,a0);goto dispatcherDone;}

case 0x7e:{u32 a0,a1;i32 t2;POP(a0);POP(a1);t2=VMCalls::func_080A00E8((WLD+0x1cd4),a1);if(t2==0){goto dispatcherDone;}VMCalls::func_0809DDD0(t2,a0);goto dispatcherDone;}

case 0x7f:{u32 a0,r;i32 t1;POP(a0);t1=VMCalls::func_080A00E8((WLD+0x1cd4),a0);r=0;if(t1!=0)r=VMCalls::func_0809DD78(t1);push(s,r);goto dispatcherDone;}

case 0x80:{u32 a0;i32 t1;POP(a0);t1=VMCalls::func_080A00E8((WLD+0x1cd4),a0);if(t1==0){goto dispatcherDone;}VMCalls::func_0809DDD4(t1);goto dispatcherDone;}

case 0x81:{u32 a0,r;i32 t1;POP(a0);t1=VMCalls::func_080A00E8((WLD+0x1cd4),a0);r=0;if(t1!=0)r=(u8)VMCalls::func_0809DD88(t1);push(s,r);goto dispatcherDone;}

case 0x82:{u32 a0,r;i32 t1;POP(a0);t1=VMCalls::func_080A00E8((WLD+0x1cd4),a0);r=0;if(t1!=0)r=(u8)VMCalls::func_0809DD90(t1);push(s,r);goto dispatcherDone;}

case 0x83:{u32 a0,r;i32 t1;POP(a0);t1=VMCalls::func_080A00E8((WLD+0x1cd4),a0);r=0;if(t1!=0)r=(u8)VMCalls::func_0809DD98(t1);push(s,r);goto dispatcherDone;}

case 0x84:{u32 a0;i32 t1;POP(a0);t1=VMCalls::func_080A00E8((WLD+0x1cd4),a0);if(t1==0){goto dispatcherDone;}VMCalls::func_0809DE04(t1);goto dispatcherDone;}

case 0x85:{u32 a0,r;i32 t1;POP(a0);t1=VMCalls::func_080A00E8((WLD+0x1cd4),a0);r=0;if(t1!=0)r=(u8)VMCalls::func_0809DD80(t1);push(s,r);goto dispatcherDone;}

case 0x86:{u32 a0,r;i32 t1;POP(a0);t1=VMCalls::func_080A02B0((WLD+0x1cd4),a0);r=0;if(t1!=0)r=VMCalls::func_0809DED0(t1);push(s,r);goto dispatcherDone;}

case 0x87:{u32 a0,a1;i32 t2;POP(a0);POP(a1);t2=VMCalls::func_080A02B0((WLD+0x1cd4),a1);if(t2==0){goto dispatcherDone;}VMCalls::func_0809DEFC(t2,a0);goto dispatcherDone;}

case 0x88:{u32 a0,a1;i32 t2;POP(a0);POP(a1);t2=VMCalls::func_080A02B0((WLD+0x1cd4),a1);if(t2==0){goto dispatcherDone;}VMCalls::func_0809DF2C(t2,a0);goto dispatcherDone;}

case 0x89:{u32 a0,a1;POP(a0);POP(a1);if(ENT==0){goto dispatcherDone;}VMCalls::AdvancedScriptCommands_ops89_SetEntityEventScript(ENT,a1,a0);goto dispatcherDone;}

case 0x8a:{u32 a0;POP(a0);if(ENT==0){goto dispatcherDone;}VMCalls::AdvancedScriptCommands_ops8A_ClearEntityEventScript(ENT,a0);goto dispatcherDone;}

case 0x8b:{if(ENT!=0){VMCalls::FieldScriptCommands_ops8B_QueueSceneRequest09(ENT);}return 1;}

case 0x8c:{u32 a0;POP(a0);if(ENT!=0){VMCalls::ShopScriptCommands_ops8C_OpenSupermarketPurchase(ENT,a0);}return 1;}

case 0x96:{if(ENT!=0){VMCalls::ShopScriptCommands_ops96_OpenSpecialMerchantShop(ENT);}return 1;}

case 0x97:{if(ENT!=0){VMCalls::ShopScriptCommands_ops97_OpenGiftWrappingMenu(ENT);}return 1;}

case 0x8d:{if(ENT!=0){VMCalls::ShopScriptCommands_ops8D_OpenWonShop(ENT);}return 1;}

case 0x8e:{if(ENT!=0){VMCalls::ShopScriptCommands_ops8E_OpenCarpenterShop(ENT);}return 1;}

case 0x8f:{if(ENT!=0){VMCalls::ShopScriptCommands_ops8F_OpenBlacksmithShop(ENT);}return 1;}

case 0x90:{if(ENT!=0){VMCalls::ShopScriptCommands_ops90_OpenClinicShop(ENT);}return 1;}

case 0x91:{if(ENT!=0){VMCalls::ShopScriptCommands_ops91_OpenBeachCafeShop(ENT);}return 1;}

case 0x92:{if(ENT!=0){VMCalls::ShopScriptCommands_ops92_OpenYodelRanchShop(ENT);}return 1;}

case 0x93:{if(ENT!=0){VMCalls::ShopScriptCommands_ops93_OpenWineryShop(ENT);}return 1;}

case 0x94:{if(ENT!=0){VMCalls::ShopScriptCommands_ops94_OpenInnShop(ENT);}return 1;}

case 0x95:{if(ENT!=0){VMCalls::ShopScriptCommands_ops95_OpenPoultryFarmShop(ENT);}return 1;}

case 0x98:{u32 a0;POP(a0);if(ENT!=0){VMCalls::MenuScriptCommands_ops98_ShowReferencePage(ENT,a0);}return 1;}

case 0x99:{if(ENT!=0){VMCalls::MenuScriptCommands_ops99_OpenBookList(ENT);}return 1;}

case 0x9a:{if(ENT!=0){VMCalls::MenuScriptCommands_ops9A_OpenLetterList(ENT);}return 1;}

case 0x9b:{if(ENT!=0){VMCalls::MenuScriptCommands_ops9B_OpenCalendar(ENT);}return 1;}

case 0x9c:{if(ENT!=0){VMCalls::MenuScriptCommands_ops9C_OpenToolChest(ENT);}return 1;}

case 0x9d:{if(ENT!=0){VMCalls::MenuScriptCommands_ops9D_OpenRefrigerator(ENT);}return 1;}

case 0x9e:{if(ENT!=0){VMCalls::MenuScriptCommands_ops9E_OpenShelf(ENT);}return 1;}

case 0x9f:{if(ENT!=0){VMCalls::MenuScriptCommands_ops9F_OpenClock(ENT);}return 1;}

case 0xaa:{if(ENT==0){goto dispatcherDone;}VMCalls::MenuScriptCommands_opsAA_PrepareClockMenuTransition(ENT);goto dispatcherDone;}

case 0xab:{if(ENT==0){goto dispatcherDone;}VMCalls::MenuScriptCommands_opsAB_RestoreAfterClockMenu(ENT);goto dispatcherDone;}

case 0xac:{if(ENT==0){goto dispatcherDone;}VMCalls::MenuScriptCommands_opsAC_PrepareCookingMenuTransition(ENT);goto dispatcherDone;}

case 0xad:{if(ENT==0){goto dispatcherDone;}VMCalls::MenuScriptCommands_opsAD_RestoreAfterCookingMenu(ENT);goto dispatcherDone;}

case 0xae:{if(ENT==0){goto dispatcherDone;}VMCalls::MenuScriptCommands_opsAE_PrepareRecipeMenuTransition(ENT);goto dispatcherDone;}

case 0xaf:{if(ENT==0){goto dispatcherDone;}VMCalls::MenuScriptCommands_opsAF_RestoreAfterRecipeMenu(ENT);goto dispatcherDone;}

case 0xb7:{u32 a0;POP(a0);push(s,(u8)VMCalls::func_0800C578((WLD+0x410),a0));goto dispatcherDone;}

case 0xb8:{u32 a0;POP(a0);VMCalls::func_0800C7F4((WLD+0x410),a0);if(ENT==0){goto dispatcherDone;}VMCalls::ScriptEntityOps_OpcodeB8_RefreshChickenFeedTrough(ENT,a0);goto dispatcherDone;}

case 0xbe:{u32 a0;POP(a0);if((i32)a0>(i32)0xf){push(s,(u8)VMCalls::func_0800CEB4((WLD+0x5f0),(a0+-16)));goto dispatcherDone;}push(s,(u8)VMCalls::func_0800CE88((WLD+0x5f0),a0));goto dispatcherDone;}

case 0xbf:{u32 a0;POP(a0);if((i32)a0<=(i32)0xf)goto L_080423BE;VMCalls::func_0800D314((WLD+0x5f0),(a0+-16));goto L_080423D2;L_080423BE:VMCalls::func_0800D29C((WLD+0x5f0),a0);L_080423D2:if(ENT==0){goto dispatcherDone;}VMCalls::ScriptEntityOps_OpcodeBF_RefreshBarnFeedTrough(ENT,a0);goto dispatcherDone;}

case 0xc0:{if(ENT==0){goto dispatcherDone;}VMCalls::ScriptEntityOps_OpcodeC0_StartShipmentBoxDepositAnimation(ENT);goto dispatcherDone;}

case 0xfc:{u32 a0;POP(a0);if(ENT==0){goto dispatcherDone;}VMCalls::AdvancedScriptCommands_opsFC_SetEntityMovementMode(ENT,a0);goto dispatcherDone;}

case 0xfd:{if(ENT==0){goto dispatcherDone;}VMCalls::AdvancedScriptCommands_opsFD_ClearEntityMovementMode(ENT);goto dispatcherDone;}

case 0xb0:{i32 t0;t0=VMCalls::func_0800C05C((WLD+0x1f4));push(s,(u8)VMCalls::func_0800BB54(t0));goto dispatcherDone;}

case 0xb1:{i32 value;POP(value);if(ENT!=0)value=VMCalls::AdvancedScriptCommands_opsB1_GetEntityActionValue(ENT,value);push(s,value);goto dispatcherDone;}

case 0xc9:{if(ENT==0){goto dispatcherDone;}VMCalls::NpcInteractionCommands_opsC9_RunNpcInteractionHook(ENT);goto dispatcherDone;}

case 0xca:{if(ENT==0){goto dispatcherDone;}VMCalls::NpcInteractionCommands_opsCA_RunNpcInteractionHook2(ENT);goto dispatcherDone;}

case 0xb2:{u32 m2;m2=0;if(ENT!=0){m2=VMCalls::AdvancedScriptCommands_opsB2_GetEntityActionState(ENT);}push(s,m2);goto dispatcherDone;}

case 0xa0:{if(ENT!=0){VMCalls::MenuScriptCommands_opsA0_OpenCookingMenu(ENT);}return 1;}

case 0xa1:{if(ENT!=0){VMCalls::MenuScriptCommands_opsA1_OpenRecipeList(ENT);}return 1;}

case 0xa2:{if(ENT!=0){VMCalls::SceneTransitionCommands_opsA2_RunGameCubeLink(ENT);}return 1;}

case 0xa4:{if(ENT!=0){VMCalls::SceneTransitionCommands_opsA4_StartFarmInheritanceFlashback(ENT);}return 1;}

case 0xa5:{if(ENT!=0){VMCalls::SceneTransitionCommands_opsA5_OpenRucksackMenu(ENT);}return 1;}

case 0xa6:{u32 a0;POP(a0);if(ENT!=0){VMCalls::SceneTransitionCommands_opsA6_OpenTownMap(ENT,((u32)(-a0|a0)>>31));}return 1;}

case 0xa7:{u32 a0;POP(a0);if(ENT!=0){VMCalls::SceneTransitionCommands_opsA7_SelectFestivalAnimal(ENT,a0);}return 1;}

case 0xa8:{if(ENT!=0){VMCalls::SceneTransitionCommands_opsA8_RunStaffCredits(ENT);}return 1;}

case 0xa9:{u32 a0;POP(a0);if(ENT!=0){VMCalls::SceneTransitionCommands_opsA9_OpenFarmingTutorial(ENT,a0);}return 1;}

case 0xcb:{u32 a0;POP(a0);i32 npc=VMCalls::func_080A0368(WLD+0x1cd4,a0);i32 result=3;if(npc!=0)result=VMCalls::func_0809E094(npc);push(s,result);goto dispatcherDone;}

case 0xcc:{u32 a0,r;i32 t1;POP(a0);t1=VMCalls::func_080A0368((WLD+0x1cd4),a0);r=0;if(t1!=0)r=VMCalls::func_0809E09C(t1);push(s,r);goto dispatcherDone;}

case 0xcd:{u32 a0,a1,r;i32 t2;POP(a0);POP(a1);t2=VMCalls::func_080A0368((WLD+0x1cd4),a1);r=0;if(t2!=0)r=VMCalls::func_0809E0A4(t2,a0);push(s,r);goto dispatcherDone;}

case 0xce:{u32 a0,r;i32 t1;POP(a0);t1=VMCalls::func_080A0368((WLD+0x1cd4),a0);r=0;if(t1!=0)r=(u8)VMCalls::func_0809E0B8(t1);push(s,r);goto dispatcherDone;}

case 0xcf:{u32 a0,a1;POP(a0);POP(a1);CFNativeNpc*npc=(CFNativeNpc*)VMCalls::func_080A0368(WLD+0x1cd4,a1);bool result=false;if(npc)result=npc->HasValue(a0);push(s,result);goto dispatcherDone;}

case 0xd0:{u32 a0,a1,a2;i32 t3;POP(a0);POP(a1);POP(a2);t3=VMCalls::func_080A0368((WLD+0x1cd4),a2);if(t3==0){goto dispatcherDone;}VMCalls::func_0809E0FC(t3,a1,a0);goto dispatcherDone;}

case 0xd1:{u32 a0;i32 t1;POP(a0);t1=VMCalls::func_080A0368((WLD+0x1cd4),a0);if(t1==0){goto dispatcherDone;}VMCalls::func_0809E124(t1);goto dispatcherDone;}

case 0xd2:{u32 a0,r;POP(a0);r=0;if(ENT!=0)r=(u8)VMCalls::NpcWorldScriptCommands_opsD2_GetNpcActionValue(ENT,a0);push(s,r);goto dispatcherDone;}

case 0xd3:{u32 a0;POP(a0);if(ENT!=0){VMCalls::SceneTransitionCommands_opsD3_RunHarvestSpriteAnimalCareMinigame(ENT,a0);}return 1;}

case 0xd5:{u32 a0;POP(a0);if(ENT!=0){VMCalls::SceneTransitionCommands_opsD5_RunHarvestSpriteWateringMinigame(ENT,a0);}return 1;}

case 0xd4:{u32 a0;POP(a0);if(ENT!=0){VMCalls::SceneTransitionCommands_opsD4_RunHarvestSpriteHarvestingMinigame(ENT,a0);}return 1;}

case 0xd6:{if(ENT!=0){VMCalls::GameplayScriptCommands_opsD6_StartChickenFestivalContest(ENT);}return 1;}

case 0xd7:{u32 a0;POP(a0);if(ENT!=0){VMCalls::GameplayScriptCommands_opsD7_StartHorseRace(ENT,a0);}return 1;}

case 0xd8:{u32 a0;POP(a0);u8*state=(u8*)WLD+0x2c1c;u8 flag=(a0!=0);const u32&limit=vmMin(200u,7u*((const D8Fields*)((u8*)WLD+0x10))->high+((const D8Fields*)((u8*)WLD+0x10))->low);VMCalls::func_08057C20(state,flag,limit);goto dispatcherDone;}

case 0xd9:{if(ENT!=0){VMCalls::GameplayScriptCommands_opsD9_OpenHorseRaceMedalExchange(ENT);}return 1;}

case 0xda:{u32 a0;POP(a0);if(ENT!=0){VMCalls::GameplayScriptCommands_opsDA_SetFrisbeeGameContestMode(ENT,((u32)(-a0|a0)>>31));}return 1;}

case 0xdb:{if(ENT!=0){VMCalls::StateScriptCommands_opsDB_RunFrisbeeGame(ENT);}return 1;}

case 0xdc:{VMCalls::func_08051FC0((WLD+0x2c4c),((u32)(u32)(*(u32*)(WLD+0x1c9c)<<11)>>24));goto dispatcherDone;}

case 0xdd:{push(s,VMCalls::FarmHouseDecorationSelection_GetSelected((WLD+0x2c74)));goto dispatcherDone;}

case 0xde:{push(s,VMCalls::FarmHouseDecorationSelection_GetPending((WLD+0x2c74)));goto dispatcherDone;}

case 0xdf:{push(s,(u8)VMCalls::FarmHouseDecorationSelection_IsPendingReady((WLD+0x2c74)));goto dispatcherDone;}

case 0xe0:{u32 a0;POP(a0);VMCalls::FarmHouseDecorationSelection_SetSelected((WLD+0x2c74),a0);goto dispatcherDone;}

case 0xe1:{VMCalls::FarmHouseDecorationSelection_CommitPending((WLD+0x2c74));goto dispatcherDone;}

case 0xe2:{switch(VMCalls::FarmHouseDecorationSelection_GetPending(WLD+0x2c74)){case 0:VMCalls::func_0800C218(WLD+0x1f4);break;case 1:VMCalls::func_0800C20C(WLD+0x1f4);break;case 2:VMCalls::func_0800C0F8(WLD+0x1f4);break;case 3:VMCalls::func_0800C114(WLD+0x1f4);break;case 4:VMCalls::func_0800C25C(WLD+0x1f4);break;case 5:VMCalls::func_0800C158(WLD+0x1f4);break;case 6:VMCalls::func_0800C13C(WLD+0x1f4);break;case 7:VMCalls::func_0800C284(WLD+0x1f4);break;case 8:VMCalls::func_0800C29C(WLD+0x1f4);break;case 9:VMCalls::func_0800C2B4(WLD+0x1f4);break;case 10:VMCalls::func_0800C2CC(WLD+0x1f4);break;case 11:VMCalls::func_0800C2E4(WLD+0x1f4);break;case 12:VMCalls::func_0800C2FC(WLD+0x1f4);break;case 13:VMCalls::func_0800C314(WLD+0x1f4);break;case 14:VMCalls::func_0800C32C(WLD+0x1f4);break;case 15:break;}VMCalls::FarmHouseDecorationSelection_ClearPending(WLD+0x2c74);goto dispatcherDone;}

case 0xe3:{struct MiddleWallet {u32 balance;u8 flags;};

push(s,((u32)((struct MiddleWallet*)(WLD+0x1aa8))->flags<<30)>>31);goto dispatcherDone;}

case 0xe4:{push(s,(u8)VMCalls::func_0809FF50((WLD+0x1cd4)));goto dispatcherDone;}

case 0xe5:{push(s,(u8)VMCalls::func_0800B16C((WLD+0x54)));goto dispatcherDone;}

case 0xeb:{push(s,(u8)VMCalls::func_0800B13C((WLD+0x54)));goto dispatcherDone;}

case 0xe6:{push(s,(u8)VMCalls::GameState_AllAnimalsAffectionAbove199(WLD));goto dispatcherDone;}

case 0xe7:{push(s,(u8)VMCalls::func_0800B1AC((WLD+0x54)));goto dispatcherDone;}

case 0xe8:{push(s,(u8)VMCalls::func_0809C804((WLD+0x2c80)));goto dispatcherDone;}

case 0xe9:{push(s,VMCalls::func_0809C824((WLD+0x2c80)));goto dispatcherDone;}

case 0xea:{push(s,(u8)VMCalls::GameState_GetFlagBit3(WLD));goto dispatcherDone;}

case 0xec:{push(s,*(u32*)(WLD+0x1aa8));goto dispatcherDone;}

case 0xed:{u32 a0;POP(a0);VMCalls::func_0809A610((WLD+0x1aa8),a0);goto dispatcherDone;}

case 0xee:{u32 a0;POP(a0);VMCalls::func_0809A6F8((WLD+0x1aa8),a0);goto dispatcherDone;}

case 0x11f:{union{u8 b[0xc];u16 h[6];u32 w[3];}F;u32 res,min;i32 t;res=100;t=VMCalls::func_0809FEC8(WLD+0x1cd4);if(t==0){i32 best,i;u16*p;if((u32)VMCalls::func_0809DEE4(WLD+0x1d6c)<=4)F.h[0]=VMCalls::func_0809DED0(WLD+0x1d6c);else F.h[0]=t;if((u32)VMCalls::func_0809DEE4(WLD+0x1e28)<=4)F.h[1]=VMCalls::func_0809DED0(WLD+0x1e28);else F.h[1]=0;if((u32)VMCalls::func_0809DEE4(WLD+0x1eb8)<=4)F.h[2]=VMCalls::func_0809DED0(WLD+0x1eb8);else F.h[2]=0;if((u32)VMCalls::func_0809DEE4(WLD+0x1ee4)<=4)F.h[3]=VMCalls::func_0809DED0(WLD+0x1ee4);else F.h[3]=0;if((u32)VMCalls::func_0809DEE4(WLD+0x1f38)<=4)F.h[4]=VMCalls::func_0809DED0(WLD+0x1f38);else F.h[4]=0;best=-1;min=30000;for(i=0;i<=4;i++){if(F.h[i]>min){best=i;min=F.h[i];}else if(F.h[i]==min){if(best==-1)best=i;else {i32 choice=VMCalls::func_080D099C();if((choice>>8)&1){}else best=i;}}}switch(best){case 0:res=3;break;case 1:res=0xc;break;case 2:res=0x13;break;case 3:res=0x15;break;case 4:res=0x19;break;}}else{switch(VMCalls::func_0809FEC8(WLD+0x1cd4)){case 3:res=3;break;case 12:res=0xc;break;case 19:res=0x13;break;case 21:res=0x15;break;case 25:res=0x19;break;}}if(res==100)res=3;switch(res){default:case 19:push(s,0);break;case 25:push(s,1);break;case 3:push(s,2);break;case 12:push(s,3);break;case 21:push(s,4);break;}goto dispatcherDone;}

case 0x120:{u8*w,*rec,*p;u32 res,kind,ok;w=(u8*)WLD;rec=w+0x1c2c;res=5;if((u8)VMCalls::func_0800F170(rec)||VMCalls::func_0800F1E4(rec)!=0){*(u32*)(*(u8**)D_0300040C+0x368)=0xab;}else{Food food=Middle120API::func_0800F1EC(rec);p=(u8*)&food;u32&foodIdSlot=*(u32*)(*(u8**)D_0300040C+0x368);foodIdSlot=VMCalls::func_0800DC94(p);kind=((struct{u8 a:1;u8 k:3;u8 r:4;}__attribute__((packed))*)(w+0x219b))->k;ok=0;switch(kind){case 0:switch(VMCalls::func_0800DC94(p)){

case 0x3e:

case 0x54:

case 0x55:

case 0x56:

case 0x57:

case 0x58:

case 0x59:

case 0x5a:

case 0x5c:

case 0x64:

case 0x6f:

case 0x91:

case 0x9b:ok=1;}break;case 1:switch(VMCalls::func_0800DC94(p)){

case 0x65:

case 0x68:

case 0x69:

case 0x71:

case 0x73:

case 0x75:

case 0x8b:

case 0x8c:

case 0x8e:

case 0x8f:

case 0x90:

case 0x94:

case 0x96:

case 0x97:

case 0x98:

case 0x9d:

case 0xa7:

case 0xa9:ok=1;}break;case 2:switch(VMCalls::func_0800DC94(p)){

case 0x40:

case 0x53:

case 0x7a:

case 0x7b:

case 0x7c:

case 0x7e:

case 0x92:

case 0x93:

case 0x9e:ok=1;}break;case 3:switch(VMCalls::func_0800DC94(p)){

case 0x83:

case 0x84:

case 0x85:

case 0x86:

case 0x9f:ok=1;}break;case 4:switch(VMCalls::func_0800DC94(p)){

case 0x3f:

case 0x4d:

case 0x51:

case 0x6d:

case 0x76:

case 0x77:

case 0x78:

case 0x79:

case 0x81:

case 0xa3:

case 0xa4:

case 0xa5:

case 0xa6:ok=1;}break;}if(ok){i32 d=VMCalls::func_0800DCE8(p)-VMCalls::func_0800DD1C(p);if(d>Family120::D_080F9721[kind][0])res=0;else if(d>Family120::D_080F9721[kind][1])res=1;else if(d>Family120::D_080F9721[kind][2])res=2;else if(d>Family120::D_080F9721[kind][3])res=3;else res=4;}else res=5;}push(s,res);goto dispatcherDone;}

case 0x121:{u32 residual,i;residual=(VMCalls::func_080D099C()>>4)&255;for(i=0;i<=4;i++){u32 weight=((u8*)D_080F9735)[i];if(residual<=weight){push(s,i+1);goto dispatcherDone;}residual-=weight;}goto dispatcherDone;}

case 0x122:{u32 residual,i;u8*entry;residual=(VMCalls::func_080D099C()>>4)&255;i=0;entry=(u8*)D_080F973C;for(;i<=4;entry+=4,i++){u32 weight=entry[0];if(residual<=weight){push(s,*(u16*)(entry+2));goto dispatcherDone;}residual-=weight;}goto dispatcherDone;}

case 0x123:{push(s,(u8)VMCalls::func_0809E908((WLD+0x1fe4)));goto dispatcherDone;}

case 0x124:{u32 base,i,all;all=1;base=WLD+0x1fe4;for(i=0;i<=9;i++){if(!(u8)VMCalls::func_0809E8DC(base,i)){all=0;break;}}push(s,all);goto dispatcherDone;}

case 0xa3:{u32 a0,a1;POP(a0);POP(a1);if(ENT!=0){VMCalls::SceneTransitionCommands_opsA3_OpenNameEntry(ENT,a1,a0);}return 1;}

case 0xc6:{push(s,(u8)VMCalls::func_08009B28((WLD+0x14)));goto dispatcherDone;}

case 0x125:{u32 a0;i32 m2,t3,t4;POP(a0);m2=(i32)STR(a0);t3=VMCalls::func_080D3330(m2);if((u32)t3<=(u32)1)goto L_08043610;if(((u32)(*(u8*)m2<<8)+*(u8*)((u8*)m2+0x1))!=0xff21)goto L_08043610;{u32 calendar=WLD+0x1bd8;t4=VMCalls::func_0800E4C0(calendar);VMCalls::func_0800E988(calendar,t4);}goto dispatcherDone;L_08043610:VMCalls::func_0800E988((WLD+0x1bd8),m2);goto dispatcherDone;}

case 0xef:{if(ENT==0){goto dispatcherDone;}VMCalls::AdvancedScriptCommands_opsEF_EnableScriptedNpcControl(ENT);goto dispatcherDone;}

case 0xf0:{if(ENT==0){goto dispatcherDone;}VMCalls::AdvancedScriptCommands_opsF0_DisableScriptedNpcControl(ENT);goto dispatcherDone;}

case 0xb3:{u32 a0;POP(a0);if(ENT==0){goto dispatcherDone;}VMCalls::StateScriptCommands_opsB3_LightFireplaceAtLocation(ENT,a0);goto dispatcherDone;}

case 0xb4:{i32 selector;POP(selector);switch(selector){

default:push(s,0);goto dispatcherDone;

case 0x1d:push(s,(u8)VMCalls::func_0800BFA4(WLD+0x1f4));goto dispatcherDone;

case 0x12:{u32 result=*(u8*)(WLD+3)>>7;push(s,result);goto dispatcherDone;}

case 0x27:{u32 result=(u32)(*(u8*)(WLD+4)<<31)>>31;push(s,result);goto dispatcherDone;}

}}

case 0xb5:{u32 a0;POP(a0);if(ENT==0){goto dispatcherDone;}VMCalls::StateScriptCommands_opsB5_SetVaseArticleId(ENT,a0);goto dispatcherDone;}

case 0xb6:{if(VMCalls::func_0800BF84(WLD+0x1f4)==0x5f){push(s,-1);goto dispatcherDone;}push(s,VMCalls::func_0800BF84(WLD+0x1f4));goto dispatcherDone;}

case 0xb9:{u32 a0;POP(a0);if(ENT==0){goto dispatcherDone;}VMCalls::StateScriptCommands_opsB9_BeginEggIncubation(ENT,a0);goto dispatcherDone;}

case 0xba:{u32 a0;POP(a0);push(s,(u8)VMCalls::func_0800C658((WLD+0x410),a0));goto dispatcherDone;}

case 0xf1:{push(s,VMCalls::func_0809E710((WLD+0x1dac)));goto dispatcherDone;}

case 0xf2:{push(s,(u8)VMCalls::func_0809E718((WLD+0x1dac)));goto dispatcherDone;}

case 0xf3:{i32 v;u32 item,tool;u32 res,ok;u8*st;v=VMCalls::func_0809E710(WLD+0x1dac);item=0x51;tool=0x5f;switch(v){case 1:case 2:case 3:case 4:case 5:if((u8)VMCalls::func_0804E17C(vm,0)){switch(v){default:case 1:item=1;break;case 2:item=2;break;case 3:item=3;break;case 4:item=4;break;case 5:item=7;break;}}else{VMCalls::func_0800EFB8(VMCalls::func_0800EB0C(WLD+0x1bd8,1));item=0;}break;case 6:case 7:case 8:case 9:case 10:if((u8)VMCalls::func_0804E17C(vm,8)){switch(v){default:case 6:item=9;break;case 7:item=0xa;break;case 8:item=0xb;break;case 9:item=0xc;break;case 10:item=0xf;break;}}else{VMCalls::func_0800EFB8(VMCalls::func_0800EB0C(WLD+0x1bd8,0));item=8;}break;case 11:case 12:case 13:case 14:case 15:if((u8)VMCalls::func_0804E17C(vm,0x10)){switch(v){default:case 11:item=0x11;break;case 12:item=0x12;break;case 13:item=0x13;break;case 14:item=0x14;break;case 15:item=0x17;break;}}else{VMCalls::func_0800EFB8(VMCalls::func_0800EB0C(WLD+0x1bd8,2));item=0x10;}break;case 16:case 17:case 18:case 19:case 20:if((u8)VMCalls::func_0804E17C(vm,0x18)){switch(v){default:case 16:item=0x19;break;case 17:item=0x1a;break;case 18:item=0x1b;break;case 19:item=0x1c;break;case 20:item=0x1f;break;}}else{VMCalls::func_0800EFB8(VMCalls::func_0800EB0C(WLD+0x1bd8,3));item=0x18;}break;case 21:case 22:case 23:case 24:case 25:if((u8)VMCalls::func_0804E17C(vm,0x20)){switch(v){default:case 21:item=0x21;break;case 22:item=0x22;break;case 23:item=0x23;break;case 24:item=0x24;break;case 25:item=0x27;break;}}else{VMCalls::func_0800EFB8(VMCalls::func_0800EB0C(WLD+0x1bd8,4));item=0x20;}break;case 26:case 27:case 28:case 29:case 30:if((u8)VMCalls::func_0804E17C(vm,0x28)){switch(v){default:case 26:item=0x29;break;case 27:item=0x2a;break;case 28:item=0x2b;break;case 29:item=0x2c;break;case 30:item=0x2f;break;}}else{VMCalls::func_0800EFB8(VMCalls::func_0800EB0C(WLD+0x1bd8,5));item=0x28;}break;case 31:tool=0x2c;break;case 32:tool=0x2d;break;case 33:tool=0x2e;break;case 34:tool=0x2f;break;case 35:case 36:case 37:break;}res=3;ok=0;if(item!=0x51){st=(u8*)WLD+0x1c34;if((u8)VMCalls::func_0800DC14(st)){*(ToolStack*)st=ToolStack(Tool(item),1);res=0;ok=1;}else{bool found=canStackRewardTool((const ToolStack*)st,item);if(found){VMCalls::func_0800DC3C(st,1);res=0;ok=1;}else if(VMCalls::func_0800FEA8(WLD+0x1c38,item,1)==0){res=1;ok=1;}else if(VMCalls::func_0800B588(WLD+0x380,item,1)==0){res=2;ok=1;}}if(ok){switch(v){case 5:case 10:case 15:case 20:case 25:case 30:VMCalls::GameState_SetFlagBit3(WLD);break;}}}else if(tool!=0x5f){u8*rec=(u8*)WLD+0x1c2c;if((u8)VMCalls::func_0800F170(rec)){F3TypedCalls::func_0800F3C8(rec,Article(tool));res=0;ok=1;}else if(VMCalls::func_0800FDA4(WLD+0x1c38,tool,1)==0){res=1;ok=1;}else{i32 x=VMCalls::func_0800C040(WLD+0x1f4);if(x&&VMCalls::func_0800BA88(x,tool,1)==0){res=2;ok=1;}}}else ok=1;if(ok)VMCalls::func_0809E79C(WLD+0x1dac);push(s,res);goto dispatcherDone;}

case 0xf4:{u16 B34[1];u32 a0,a1;POP(a0);POP(a1);if(ENT==0)goto dispatcherDone;middleInitLocation((MiddleLocationView*)B34,a1,a0);VMCalls::AdvancedScriptCommands_opsF4_SetEntityLocation(ENT,B34);goto dispatcherDone;}

case 0xf5:{u32 a0;POP(a0);push(s,(u8)VMCalls::func_0800BCF4((WLD+0x400),a0));goto dispatcherDone;}

case 0xf6:{u32 a0;POP(a0);push(s,(u8)VMCalls::func_0800BD20((WLD+0x400),a0));goto dispatcherDone;}

case 0xf7:{u32 a0;POP(a0);VMCalls::func_0800BC90((WLD+0x400),a0);goto dispatcherDone;}

case 0xf8:{u32 a0;POP(a0);VMCalls::func_0800BCB0((WLD+0x400),a0);goto dispatcherDone;}

case 0xf9:{push(s,VMCalls::func_0800BD4C((WLD+0x400)));goto dispatcherDone;}

case 0xfa:{push(s,VMCalls::func_0800BDCC((WLD+0x400)));goto dispatcherDone;}

case 0x126:{i32 t0;u16 position;if(ENT==0){goto dispatcherDone;}t0=VMCalls::func_0800BEF4((WLD+0x1f4));VMCalls::ScriptEntityOps_Opcode16_ChangeMap(ENT,0x1d,position=Family126::D_080F9750[t0],0x70);VMCalls::ScriptEntityOps_Opcode02_SetEntityPosition(ENT,0,position,0x70,2);goto dispatcherDone;}

case 0x127:{u32 a0,a1,a2;POP(a0);POP(a1);POP(a2);if(ENT!=0){VMCalls::StateScriptCommands_ops127_FlashScreenColor(ENT,((a2|(u32)(a1<<5))|(u32)(a0<<10)));}return 1;}

case 0x5c:{push(s,(u8)VMCalls::NpcWorldScriptCommands_ops5C_IsPlayerHoldingTool(ENT));goto dispatcherDone;}

case 0x134:{u32 a0,a1;POP(a0);POP(a1);if(ENT==0){goto dispatcherDone;}VMCalls::NpcWorldScriptCommands_ops134_SetNpcStateValue(ENT,a1,a0);goto dispatcherDone;}

case 0x128:{if(ENT==0){goto dispatcherDone;}VMCalls::StateScriptCommands_ops128_RebuildMapEntitiesForNewDay(ENT);goto dispatcherDone;}

case 0x6f:{u32 a0;POP(a0);push(s,(u8)VMCalls::func_0804DF20(vm,a0));goto dispatcherDone;}

case 0x70:{u32 a0;POP(a0);push(s,(u8)VMCalls::func_0804DFA4(vm,a0));goto dispatcherDone;}

case 0x71:{u32 a0;POP(a0);push(s,(u8)VMCalls::func_0804DFFC(vm,a0));goto dispatcherDone;}

case 0x5d:{u32 a0;POP(a0);push(s,(u8)VMCalls::func_0804E17C(vm,a0));goto dispatcherDone;}

case 0x5e:{u32 a0;POP(a0);push(s,(u8)VMCalls::func_0804E0E8(vm,a0));goto dispatcherDone;}

case 0x5f:{u32 a0;POP(a0);push(s,(u8)VMCalls::func_0804E054(vm,a0));goto dispatcherDone;}

case 0x12b:{*(u8*)(WLD+0x34c5)=1;goto dispatcherDone;}

case 0x12c:{u32 a0;i32 t1;POP(a0);t1=VMCalls::func_0800B104((WLD+0x54),a0);if((u8)t1!=0){push(s,VMCalls::func_0800B120((WLD+0x54),a0,(u8)t1));goto dispatcherDone;}push(s,(u8)t1);goto dispatcherDone;}

case 0x115:{push(s,VMCalls::func_0800CFA4((WLD+0x5f0)));goto dispatcherDone;}

case 0x116:{push(s,VMCalls::func_0800CFD4((WLD+0x5f0)));goto dispatcherDone;}

case 0x117:{push(s,VMCalls::func_0800C610((WLD+0x410)));goto dispatcherDone;}

case 0x72:{VMCalls::func_0800ECF4((WLD+0x1bd8));if(ENT!=0){VMCalls::HeldItemScriptCommands_ops72_GivePlayerBasket(ENT);}return 1;}

case 0x73:{push(s,(u8)VMCalls::func_0800E914((WLD+0x1bd8)));goto dispatcherDone;}

case 0x74:{VMCalls::func_0800FA40((WLD+0x1c38));goto dispatcherDone;}

case 0x75:{push(s,VMCalls::func_0800F5B8((WLD+0x1c38)));goto dispatcherDone;}

case 0x5b:{u32 a0,a1;POP(a0);POP(a1);if(ENT==0){goto dispatcherDone;}VMCalls::NpcWorldScriptCommands_ops5B_ChangePlayerStaminaAndFatigue(ENT,a1,a0);goto dispatcherDone;}

case 0xfe:{if(ENT==0){goto dispatcherDone;}VMCalls::NpcWorldScriptCommands_opsFE_RefreshAllNpcSchedules(ENT);goto dispatcherDone;}

case 0xff:{u32 a0,a1;POP(a0);POP(a1);push(s,VMCalls::func_0804E200(vm,a1,a0)!=0);goto dispatcherDone;}

case 0x100:{u32 a0,a1,a2,a3,a4;POP(a0);POP(a1);POP(a2);POP(a3);POP(a4);if(ENT==0){goto dispatcherDone;}VMCalls::NpcWorldScriptCommands_ops100_CreateFarmHorse(ENT,a4,a3,a2,a1,a0);goto dispatcherDone;}

case 0x101:{u32 a0,a1;POP(a0);POP(a1);if(ENT==0){goto dispatcherDone;}VMCalls::NpcWorldScriptCommands_ops101_RemoveFarmHorse(ENT,a1,a0);goto dispatcherDone;}

case 0x102:{u32 e_;u32 a0,a1,a2;i32 animal,name;POP(a0);POP(a1);POP(a2);animal=VMCalls::func_0804E200(vm,a1,a0);if(animal==0)goto dispatcherDone;e_=ENT;if(e_==0)goto dispatcherDone;name=VMCalls::func_0809AC2C(animal);VMCalls::FieldScriptCommands_ops3A_ForwardDialogueStringArgument(e_,a2,name);goto dispatcherDone;}

case 0x103:{i32 result=0;if(ENT!=0)result=VMCalls::NpcWorldScriptCommands_ops103_GetInteractingAnimalIndex(ENT);push(s,result);goto dispatcherDone;}

case 0x104:{u32 a0,a1,r;i32 t2;POP(a0);POP(a1);t2=VMCalls::func_0804E200(vm,a1,a0);r=t2;if(r!=0)r=(u8)VMCalls::func_0809AC70(r);push(s,r);goto dispatcherDone;}

case 0x105:{u32 a0,a1;i32 t2;POP(a0);POP(a1);t2=VMCalls::func_0804E200(vm,a1,a0);if(t2==0){goto dispatcherDone;}VMCalls::func_0809ACC8(t2);goto dispatcherDone;}

case 0x10b:{u32 a0,a1,r;i32 t2;POP(a0);POP(a1);t2=VMCalls::func_0804E200(vm,a1,a0);r=t2;if(r!=0)r=VMCalls::func_0809AC58(r);push(s,r);goto dispatcherDone;}

case 0x106:{u32 a0,a1,a2;i32 t3;POP(a0);POP(a1);POP(a2);t3=VMCalls::func_0804E200(vm,a2,a1);if(t3==0){goto dispatcherDone;}VMCalls::func_0809ACE0(t3,a0);goto dispatcherDone;}

case 0x107:{u32 a0,a1,r;i32 t2;POP(a0);POP(a1);t2=VMCalls::func_0804E200(vm,a1,a0);r=t2;if(r!=0)r=(u8)VMCalls::func_0809AF3C(r);push(s,r);goto dispatcherDone;}

case 0x108:{u32 a0,a1,r;i32 t2;POP(a0);POP(a1);t2=VMCalls::func_0804E200(vm,a1,a0);r=t2;if(r!=0)r=(u8)VMCalls::func_0809AF44(r);push(s,r);goto dispatcherDone;}

case 0x109:{u32 a0,a1,r;i32 t2;POP(a0);POP(a1);t2=VMCalls::func_0804E200(vm,a1,a0);r=t2;if(r!=0)r=(u8)VMCalls::func_0809B2E8(r);push(s,r);goto dispatcherDone;}

case 0x10a:{u32 a0,a1,r;i32 t2;POP(a0);POP(a1);t2=VMCalls::func_0804E200(vm,a1,a0);r=t2;if(r!=0)r=VMCalls::func_0809B30C(r);push(s,r);goto dispatcherDone;}

case 0x10c:{u32 a0,a1,r;i32 t2;POP(a0);POP(a1);t2=VMCalls::func_0804E200(vm,a1,a0);r=0;if(t2!=0)r=VMCalls::func_0809AC60(t2);push(s,r);goto dispatcherDone;}

case 0x10d:{u32 res;i32 t;u32 a0,a1;POP(a0);POP(a1);res=0;switch(a1){case 0:t=VMCalls::func_08009C44(WLD+0x14);if(t)res=VMCalls::func_0809B648(t);break;case 4:res=VMCalls::func_0809B56C(WLD+0x1c70);break;case 1:t=VMCalls::func_0800D3B0(WLD+0x5f0,a0);if(t)res=VMCalls::func_0809B7C8(t);break;case 2:t=VMCalls::func_0800D3D8(WLD+0x5f0,a0);if(t)res=VMCalls::func_0809B914(t);break;case 3:t=VMCalls::func_0800C874(WLD+0x410,a0);if(t)res=VMCalls::func_0809B6E4(t);break;}push(s,res);goto dispatcherDone;}

case 0x10e:{u32 a0,r;POP(a0);r=VMCalls::func_0804E200(vm,2,a0);if(r!=0)r=(u8)VMCalls::func_0809B938(r);push(s,r);goto dispatcherDone;}

case 0x118:{u32 a0,a1;POP(a0);POP(a1);if(ENT==0){goto dispatcherDone;}VMCalls::NpcInteractionCommands_ops118_SetNpcInteractionParameter(ENT,a1,a0);goto dispatcherDone;}

case 0x119:{u32 a0;POP(a0);if(ENT==0){goto dispatcherDone;}VMCalls::NpcInteractionCommands_ops119_SetNpcInteractionFlag(ENT,a0);goto dispatcherDone;}

case 0x11a:{u32 a0,r;POP(a0);r=0;if(ENT!=0){r=VMCalls::NpcInteractionCommands_ops11A_GetNpcInteractionState(ENT,a0);push(s,r);goto dispatcherDone;}push(s,r);goto dispatcherDone;}

case 0x10f:{i32 t;u32 a0,a1;u32 cnt,i;POP(a0);POP(a1);cnt=0;switch(a1){case 0:break;case 1:for(i=0;i<(u32)VMCalls::func_0800CE54(WLD+0x5f0);i++){t=VMCalls::func_0800D3B0(WLD+0x5f0,i);if(t&&VMCalls::func_0809AF4C(t)==a0)cnt++;}break;case 2:for(i=0;i<(u32)VMCalls::func_0800CE54(WLD+0x5f0);i++){t=VMCalls::func_0800D3D8(WLD+0x5f0,i);if(t&&VMCalls::func_0809AF4C(t)==a0)cnt++;}break;case 3:for(i=0;i<(u32)VMCalls::func_0800C550(WLD+0x410);i++){t=VMCalls::func_0800C874(WLD+0x410,i);if(t&&VMCalls::func_0809AF4C(t)==a0)cnt++;}break;case 4:break;}push(s,cnt);goto dispatcherDone;}

case 0x110:{if(ENT!=0){VMCalls::NpcWorldScriptCommands_ops110_ShowLivestockNeglectDeathSummary(ENT);}return 1;}

case 0x111:{if(ENT==0){goto dispatcherDone;}VMCalls::NpcWorldScriptCommands_ops111_OpenNpcInteraction(ENT);goto dispatcherDone;}

case 0x112:{if(ENT!=0){VMCalls::NpcWorldScriptCommands_ops112_CloseNpcInteraction(ENT);}return 1;}

case 0x113:{if(ENT==0){goto dispatcherDone;}VMCalls::NpcWorldScriptCommands_ops113_ResetNpcInteraction(ENT);goto dispatcherDone;}

case 0x61:{if(ENT!=0){VMCalls::NpcWorldScriptCommands_ops61_TriggerNpcAction(ENT);}return 1;}

case 0x62:{if(ENT!=0){VMCalls::NpcWorldScriptCommands_ops62_ClearNpcAction(ENT);}return 1;}

case 0x63:{u8 m2;m2=0;if(ENT!=0){m2=VMCalls::HeldItemScriptCommands_ops63_IsPlayerRidingHorse(ENT);}push(s,m2);goto dispatcherDone;}

case 0x6c:{u32 m2;m2=0;if(ENT!=0){m2=VMCalls::NpcWorldScriptCommands_ops6C_GetNpcStateValue0(ENT);}push(s,m2);goto dispatcherDone;}

case 0x6d:{u32 m2;m2=0;if(ENT!=0){m2=VMCalls::NpcWorldScriptCommands_ops6D_GetNpcStateValue1(ENT);}push(s,m2);goto dispatcherDone;}

case 0x6e:{u32 m2;m2=0;if(ENT!=0){m2=VMCalls::NpcWorldScriptCommands_ops6E_GetNpcStateValue2(ENT);}push(s,m2);goto dispatcherDone;}

case 0xbb:{i32 x=VMCalls::func_0800C640(WLD+0x410);push(s,x);goto dispatcherDone;}

case 0xbc:{u32 a0;POP(a0);push(s,(u8)VMCalls::func_0800C700((WLD+0x410),a0));goto dispatcherDone;}

case 0xbd:{u32 a0;i32 t1;POP(a0);t1=VMCalls::func_0800CBAC((WLD+0x410),a0);push(s,t1);if(ENT==0){goto dispatcherDone;}VMCalls::PlayerUiScriptCommands_RefreshAndSuspendAnimalEntity(ENT,(t1+0x2e));goto dispatcherDone;}

case 0xc1:{push(s,VMCalls::func_0800CE7C((WLD+0x5f0)));goto dispatcherDone;}

case 0xc2:{u32 a0;POP(a0);push(s,(u8)VMCalls::func_0800D138((WLD+0x5f0),a0));goto dispatcherDone;}

case 0xc3:{u32 a0;i32 t1;POP(a0);t1=VMCalls::func_0800D888((WLD+0x5f0),a0);push(s,t1);if(ENT==0){goto dispatcherDone;}VMCalls::PlayerUiScriptCommands_RefreshAndSuspendAnimalEntity(ENT,(t1+0x36));goto dispatcherDone;}

case 0x114:{u32 a0;i32 cow,sheep;POP(a0);cow=VMCalls::func_0800D3B0(WLD+0x5f0,a0);if(cow!=0){push(s,1);goto dispatcherDone;}sheep=VMCalls::func_0800D3D8(WLD+0x5f0,a0);if(sheep!=0){push(s,cow);goto dispatcherDone;}push(s,sheep);goto dispatcherDone;}

case 0x12d:{if(ENT==0){goto dispatcherDone;}VMCalls::NpcInteractionCommands_ops12D_StartNpcInteraction(ENT);goto dispatcherDone;}

case 0x135:{if(ENT==0){goto dispatcherDone;}VMCalls::NpcWorldScriptCommands_ops135_RefreshNpcSchedule(ENT);goto dispatcherDone;}

case 0x11b:{u32 e_;u32 a0;i32 t1;POP(a0);e_=ENT;if(e_==0){goto dispatcherDone;}t1=VMCalls::NpcInteractionCommands_ops11B_GetNpcInteractionData(e_);VMCalls::FieldScriptCommands_ops3A_ForwardDialogueStringArgument(e_,a0,*(u32*)t1);goto dispatcherDone;}

case 0x11c:{i32 result=0;if(ENT!=0){result=*(u16*)((u8*)VMCalls::NpcInteractionCommands_ops11B_GetNpcInteractionData(ENT)+4);}push(s,result);goto dispatcherDone;}

case 0x11d:{i32 result=0;if(ENT!=0){result=*(u8*)((u8*)VMCalls::NpcInteractionCommands_ops11B_GetNpcInteractionData(ENT)+0x14);}push(s,result);goto dispatcherDone;}

case 0x11e:{i32 result=0;if(ENT!=0){result=*(u8*)((u8*)VMCalls::NpcInteractionCommands_ops11B_GetNpcInteractionData(ENT)+0xd);}push(s,result);goto dispatcherDone;}

case 0xfb:{u32 index;POP(index);if(ENT!=0){VMCalls::FieldScriptCommands_opsFB_ShowDialogueTextWithFlag40(ENT,STR(index));}return 1;}

case 0xc4:{VMCalls::GameState_SetFlagBit0(WLD);goto dispatcherDone;}

case 0xc5:{VMCalls::GameState_SetFlagBit2(WLD);goto dispatcherDone;}

case 0xc7:{u32 a0;POP(a0);if(ENT==0){goto dispatcherDone;}VMCalls::NpcInteractionCommands_opsC7_SetNpcInteractionMode(ENT,a0);goto dispatcherDone;}

case 0xc8:{u32 a0;POP(a0);if(ENT==0){goto dispatcherDone;}VMCalls::NpcInteractionCommands_opsC8_SetNpcInteractionParameter2(ENT,a0);goto dispatcherDone;}

case 0x136:{u32 a0;POP(a0);push(s,(u8)VMCalls::func_0809BD3C((WLD+0x3480),a0));goto dispatcherDone;}

case 0x137:{u32 a0;POP(a0);push(s,(u8)VMCalls::func_0809BE7C((WLD+0x3480),a0));goto dispatcherDone;}

case 0x138:{u32 a0;POP(a0);push(s,(u8)VMCalls::func_0809BEAC((WLD+0x3480),a0));goto dispatcherDone;}

case 0x12f:{if(ENT==0){goto dispatcherDone;}VMCalls::NpcInteractionCommands_ops12F_ShowNpcInteractionEffect(ENT);goto dispatcherDone;}

case 0x130:{if(ENT!=0){VMCalls::NpcInteractionCommands_ops130_ShowNpcInteractionEffectAndWait(ENT);}return 1;}

case 0x131:{if(ENT==0){goto dispatcherDone;}VMCalls::NpcInteractionCommands_ops131_ShowNpcInteractionResult(ENT);goto dispatcherDone;}

case 0x132:{if(ENT!=0){VMCalls::NpcInteractionCommands_ops132_ShowNpcInteractionResultAndWait(ENT);}return 1;}

case 0x64:{if(ENT==0)goto L_08044FC4;VMCalls::PlayerUiScriptCommands_ops64_ClosePlayerInteraction(ENT);L_08044FC4:return 2;}

case 0x65:{if(ENT==0){goto dispatcherDone;}VMCalls::PlayerUiScriptCommands_ops65_FinishPlayerInteraction(ENT);goto dispatcherDone;}

case 0x66:{if(ENT==0){goto dispatcherDone;}VMCalls::PlayerUiScriptCommands_ops66_FadeOutBgmForPlayerInteraction(ENT);goto dispatcherDone;}

case 0x67:{if(ENT==0){goto dispatcherDone;}VMCalls::PlayerUiScriptCommands_ops67_ResetPlayerInteractionState(ENT);goto dispatcherDone;}

case 0x68:{u32 m2;m2=0x1d;if(ENT!=0){m2=VMCalls::PlayerUiScriptCommands_ops68_GetPlayerInteractionMap(ENT);}push(s,m2);goto dispatcherDone;}

case 0x69:{if(ENT!=0){VMCalls::PlayerUiScriptCommands_ops69_EatRandomMeal(ENT);}return 1;}

case 0x6a:{if(ENT==0){goto dispatcherDone;}VMCalls::PlayerUiScriptCommands_ops6A_PreparePlayerUiState(ENT);goto dispatcherDone;}

case 0x6b:{if(ENT!=0){VMCalls::PlayerUiScriptCommands_ops6B_GetPlayerUiState(ENT);}return 1;}

case 0x139:{u32 a0,a1,a2,a3,a4;POP(a0);POP(a1);POP(a2);POP(a3);POP(a4);if(ENT==0){goto dispatcherDone;}VMCalls::PlayerUiScriptCommands_ops139_SetPlayerUiPosition(ENT,a4,a3,a2,a1,(u16)a0);goto dispatcherDone;}

case 0x13a:{u32 a0;POP(a0);if(ENT==0){goto dispatcherDone;}VMCalls::PlayerUiScriptCommands_ops13A_SetPlayerUiMode(ENT,a0);goto dispatcherDone;}

case 0x13d:{u8 B36[1];u32 a0;POP(a0);VMCalls::func_0800DB0C(&B36[0],a0);push(s,(u16)VMCalls::func_0800DB40(&B36[0]));goto dispatcherDone;}

case 0x13b:{union{u8 b[0xc];u16 h[6];u32 w[3];}F;u32 a0;POP(a0);VMCalls::func_0800DC88(&F.b[0x0],a0);push(s,(u16)VMCalls::func_0800DCC0(&F.b[0x0]));goto dispatcherDone;}

case 0x13c:{u8 B37[1];u32 a0;POP(a0);VMCalls::func_0800DF30(&B37[0],a0);push(s,(u16)VMCalls::func_0800DF64(&B37[0]));goto dispatcherDone;}

case 0x76:{u32 a0;POP(a0);if(ENT==0){goto dispatcherDone;}VMCalls::PlayerUiScriptCommands_ops76_SetPlayerInputEnabled(ENT,((u32)(-a0|a0)>>31));goto dispatcherDone;}

case 0x60:{u8 B38[1];u8 B39[1];u32 k,i,j;u8*rec,*lst,*q,*d;i32 e;Shelf*box;u8 v;POP(k);rec=(u8*)WLD+0x1c2c;if(!(u8)VMCalls::func_0800F170(rec)&&VMCalls::func_0800F1E4(rec)==1){B38[0]=VMCalls::func_0800F238(rec);if(isk(&B38[0],k))VMCalls::func_0800F370(rec);}lst=(u8*)WLD+0x1c38;for(i=0;i<(u32)VMCalls::func_0800F5D8(lst);i++){e=VMCalls::func_0800FCBC(lst,i);if(!(u8)VMCalls::func_0800F04C(e)&&VMCalls::func_0800F07C(e)==1){B39[0]=VMCalls::func_0800F0C8(e);if(isk(&B39[0],k)){*(RucksackItem*)e=RucksackItem();}}}if(Early60Calls::func_0800C040((void*)(WLD+0x1f4))==0)goto dispatcherDone;box=Early60Calls::func_0800C040((void*)(WLD+0x1f4));for(j=0;j<=0x3f;j++){ArticleStack&slot=*Early60Calls::func_0800BA80(box,j);if(!Early60Calls::func_0800E05C(&slot)){Article article=Early60Calls::func_0800E038(&slot);if(earlyArticleMatches(article,k)){slot=ArticleStack();}}}goto dispatcherDone;}case 0x12a:{u32 a0,i,coop,barn;i32 animal;POP(a0);VMCalls::func_0809ACE0(WLD+0x1c70,a0);if(VMCalls::func_08009C44(WLD+0x14)){animal=VMCalls::func_08009C44(WLD+0x14);VMCalls::func_0809ACE0(animal,a0);}coop=WLD+0x410;for(i=0;i<(u32)VMCalls::func_0800C550(coop);i++){animal=VMCalls::func_0800C874(coop,i);if(animal)VMCalls::func_0809ACE0(animal,a0);}barn=WLD+0x5f0;for(i=0;i<(u32)VMCalls::func_0800CE54(barn);i++){animal=VMCalls::func_0800D400(barn,i);if(animal)VMCalls::func_0809ACE0(animal,a0);}goto dispatcherDone;}

case 0x129:{if(ENT==0){goto dispatcherDone;}VMCalls::PlayerUiScriptCommands_ops129_StartPlayerScriptedAnimation(ENT);goto dispatcherDone;}

case 0x12e:{u32 a0,a1,a2,a3;POP(a0);POP(a1);POP(a2);POP(a3);if(ENT==0){goto dispatcherDone;}VMCalls::PlayerUiScriptCommands_ops12E_SetPlayerScriptedAnimation(ENT,a3,a2,a1,a0,0);goto dispatcherDone;}

case 0x5a:{u32 a0;POP(a0);if(ENT!=0){VMCalls::PlayerUiScriptCommands_ops5A_SetPlayerControlMode(ENT,a0);}return 1;}

case 0x1d:{if(ENT==0){goto dispatcherDone;}VMCalls::SceneAudio_FadeOutBackgroundMusic(ENT);goto dispatcherDone;}

case 0x133:{push(s,VMCalls::func_0809A460((WLD+0x2214)));goto dispatcherDone;}

case 0x142:{u32 a0;POP(a0);if(ENT!=0){VMCalls::NpcWorldScriptCommands_ops142_SetNpcAnimation(ENT,(u16)a0);}return 1;}

case 0x145:{pushp(s,(u32*)(vm+0x358));goto dispatcherDone;}

case 0x144:{u8 B3B[1];u32 e_;u32 a0,a1;i32 t3;POP(a0);POP(a1);e_=ENT;if(e_==0){goto dispatcherDone;}VMCalls::func_0800E0D8(&B3B[0],a0);t3=VMCalls::func_0800E1A0(&B3B[0]);VMCalls::FieldScriptCommands_ops3A_ForwardDialogueStringArgument(e_,a1,t3);goto dispatcherDone;}

case 0x13e:

case 0x13f:

case 0x140:

case 0x141:

case 0x143:goto dispatcherDone;}goto dispatcherDone;dispatcherDone:return 0;}
