/* HMcn semantic names: generated ABI aliases */
#define FieldScriptCommands_ops1F_OpenDialogueWindow func_080123A0
#include "prelude.h"
typedef struct FieldScene {
    u8 unk00[0x8C];
    u8 *unk8C;
    u8 unk90[0xC];
    i32 uiState;
    u8 unkA0[8];
    void *actors;
    void *talkWindow;
    void *talkExtra;
    void *ownedB4;
    void *ownedB8;
    u8 bgm[0x14];
    void **songsBegin;
    void **songsEnd;
} FieldScene;


void _call_via_r2(void *, i32, void *);
extern void *__builtin_new(u32);
extern void D_0800836C(i32 *, i32);
extern void D_08007714(i32 *);
extern void D_0800771C(i32 *, i32);
extern void *D_08050A4C(void *, i32, i32, i32, i32, i32 *, i32 *);
extern void D_08050A98(void *, i32);
extern i32 D_08008364(void *);
extern i32 fn_08050AC0(void *);
extern void D_08050AE8(void *);
inline static void destroyOwned(void *p)
{
  if (p)
    _call_via_r2(p, 3, *((void **) ((*((u32 *) (((u8 *) p) + 4))) + 8)));
}

inline static void clearOwned(void **slot)
{
  void *zero = NULL;
  if (zero != (*slot))
    destroyOwned(*slot);
  *slot = zero;
}

typedef struct 
{
  u8 pad[0x3C];
  u8 flag;
} H0124;
static inline i32 *inline_fn(i32 *arg0)
{
  return (i32 *) ((u8 *)arg0 + 4);
}

static inline void ctorB(i32 *p){D_08007714(p);}
static inline void dtorB(i32 *p,i32 k){D_0800771C(p,k);}
static inline void resetWin(void **h, void *created){ void **slot=h; void *obj=created; if(obj!=*slot && *slot!=NULL) D_08050A98(*slot,3); *slot=obj; }
void FieldScriptCommands_ops1F_OpenDialogueWindow(u8 *arg0)
{
  struct{i32 v; struct{u8 q[3];} e[0];} a_,b_;
#define a (*(i32*)&a_)
#define b (*(i32*)&b_)
  FieldScene *base = *((FieldScene **) (arg0 + 4));
  void **h;
  void *cur;
  clearOwned(&base->ownedB4);
  clearOwned(&base->ownedB8);
  {H0124 *p = (H0124 *) (&base->talkWindow); cur = *(void **)p; h = (void **)p;
  if (cur == NULL)
  {
    if (!p->flag)
    {
      void *m = __builtin_new(4);
      D_08008364(&a);
      ctorB(&b);
      resetWin(h, D_08050A4C(m, 0, 0x1F, 0, 1, &a, inline_fn(&a)));
      dtorB(&b, 2);
      D_0800836C(&a, 2);
    }
    else
    {
      void *m = __builtin_new(4);
      D_08008364(&a);
      ctorB(&b);
      resetWin(h, D_08050A4C(m, 0, 0x1F, 0, (i32)cur, &a, inline_fn(&a)));
      dtorB(&b, 2);
      D_0800836C(&a, 2);
    }
  }
  }
  if (fn_08050AC0(*h) != 3)
  {
    D_08050AE8(*h);
    base->uiState = 0x0E;
  }
}
