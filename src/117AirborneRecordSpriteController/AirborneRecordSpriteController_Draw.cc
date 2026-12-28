#define AirborneRecordSpriteController_Draw func_08038344
#include "prelude.h"
#include "gbaio.h"

extern "C" i32 sub_08038380(void *);
extern "C" void func_080A4244(void *, i32, void *);
extern "C" void func_080A437C(void *, void *, i32);
extern "C" void sub_0803AE6C(void *, i32, i32, i32, i32);
typedef i32 (*DrawFn385)(i32, i32, i32, i32, i32, void *, i32, u16, void *);
typedef struct 
{
  u32 words[8];
} AnimFrame;
typedef struct 
{
  i32 queue;      /* view+0: the DMA transfer queue (func_080A4244) */
  i32 rendererArg; /* view+8: first argument of the 0x030004DC renderer */
} CameraPair;
inline static void readCameraPair(CameraPair *out, u8 *v)
{
  i32 a;
  i32 b;
  a = *((i32 *) v);
  b = *((i32 *) (v + 8));
  out->queue = a;
  out->rendererArg = b;
}

/* Returns the 32-byte animation frame record for attachment p: the owner
 * object at p+0x30, its vtable slot +0x10 (index 4) builds the record from
 * the id in the u16 table at p+0x34 with index u16 at p+0x3C. */
inline static AnimFrame getAnimFrame(u8 *p)
{
  u8 *frameOwner;
  u32 *vt;
  u32 idx;
  frameOwner = *((u8 **) (p + 0x30));
  vt = *((u32 **) frameOwner);
  idx = *((u16 *) (p + 0x3c));
  idx *= 4;
  return ((AnimFrame (*)(void *, u16)) vt[4])(frameOwner, *((u16 *) (idx + (*((u8 **) (p + 0x34))))));
}
static inline u8 *inline_fn(u8 *arg0)
{
  return arg0 + 12;
}
static inline u8 *inline_fn2(u8 *arg0)
{
  return arg0 + 0x18;
}

/* Actor draw callback (0x030004DC sprite renderer): draws the animation
 * entity at holder+8 for the actor at holder+0.  screenX/screenY are the
 * actor position minus the camera (view+12/+14); unless the actor's
 * noShadow byte (+0x26) is set, the sprite is raised by the actor's
 * elevation (sub_08038380) and the shadow object from the actor's manager
 * (actor word0, vtable slot +0x58) is drawn at the ground position via
 * sub_0803AE6C.  `color` (1 or 2) is the 2-bit renderer color, replicated
 * into all four bit pairs in colorBits; OAM depth is 0x8000 - y.  After a
 * successful draw, the frame graphic (and palette, per the entity's
 * +0x3D/+0x3E flags) is uploaded and the redraw byte at +0x3C is cleared.
 * The two constant-false guards below store through the renderer/view
 * pointers and are required for the original register allocation. */
extern "C" void AirborneRecordSpriteController_Draw(u8 *holder, u8 *camera)
{
  CameraPair pair; DrawFn385 renderer;
  i32 screenX;
  i32 screenY;
  i32 noShadow;
  i32 drawY;
  CameraPair *pp;
  u8 *actor;
  u8 *anim;
  i16 x;
  i16 y;
  i32 elevation;
  i32 oamDepth;
  i32 color;
  i32 drawn;
  i32 colorBits;
  i32 c;
  u8 *manager;
  u8 **animRef;
  u16 idx;
  u32 *vt;
  void *shadow;
  AnimFrame *fp;
  renderer = (DrawFn385) (MEM_IWRAM + 0x4DC); actor = *((u8 **) holder);
  x = *((i16 *) (actor + 10));
  screenX = x - (*((i16 *) inline_fn(camera)));
  y = *((i16 *) (actor + 14));
  screenY = y - (*((i16 *) (camera + 14)));
  noShadow = actor[0x26];
  oamDepth = 0x8000 - y;
  if (noShadow)
  {
    oamDepth--;
  }
  readCameraPair(&pair, camera);
  drawY = screenY;
  color = 2;
  if (!noShadow)
  {
    elevation = sub_08038380(actor);
    drawY = screenY - elevation;
    if (elevation > 15)
    {
      elevation = *((u16 *) (actor + 4));
      if (elevation > 8)
      {
        color = 1;
      }
      else
        if ((((elevation == 2) && (((u32) (x - 272)) <= 687)) && (y > 175)) && (y <= 591))
      {
        color = 1;
      }
    }
  }
  anim = holder + 8;
  if(((u32)(u16)(u32)anim)>>16){*(u32*)renderer=0;}
  pp = &pair;
  c = color;
  color = 0;
  colorBits = (((c * 4) | c) | (c * 16)) | (c << 6);
  {
  AnimFrame frame = getAnimFrame(holder);
  fp = &frame;
  {
    i32 cameraArg;
    i32 animWord0;
    i32 animWord8;
    
    cameraArg = pp->rendererArg;
    do{ animWord0 = *((i32 *) (holder + 8)); }while(0);
    animWord8 = *((i32 *) (holder + 16));
    
    if (((i32) ((0 - animWord8) | animWord8)) < 0)
    {
      drawn = renderer(cameraArg, screenX, drawY, colorBits, oamDepth, fp, animWord0, *((u16 *) inline_fn(anim)), inline_fn2(holder));
    }
    else
    {
      drawn = 0;
    }
  }
  animRef = &anim;
  if (drawn)
  {
    i32 redraw = (*animRef)[0x3c];
    u8 *flagByte = (*animRef) + 0x3c;
    if (redraw)
    {
      func_080A4244(*animRef, pp->queue, ((u8 *) fp) + 8);
      if ((*animRef)[0x3d])
      {
        func_080A437C(*animRef, ((u8 *) fp) + 16, 1);
      }
      else
      {
        u8 *latched = (*animRef) + 0x3e;
        if (!(*latched))
        {
          func_080A437C(*animRef, ((u8 *) fp) + 16, 1);
          *((*animRef) + 0x3e) = 1;
        }
      }
      *flagByte = 0;
    }
  }
  if (!noShadow)
  {
    manager = *((u8 **) actor);
    shadow = ((void *(*)(void *)) ((u32 *) *((void **) manager))[0x58 / 4])(manager);
    {i32 viewWord = *((i32 *) (camera + 8)); if(((u32)(u16)(u32)anim)>>16){*(u32*)camera=0;} sub_0803AE6C(shadow, viewWord, screenX, screenY, noShadow);}
  }
  }
}
