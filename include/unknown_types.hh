#ifndef UNKNOWN_TYPES_HH
#define UNKNOWN_TYPES_HH

#include "prelude.h"
#include "gamedate.hh"

// TODO: move elsewhere
struct UnkBarnAnimal2C
{
    /* +00 */ u16 unk_00;
    /* +02 */ u8 unk_02;
    /* +03 */ u8 unk_03;
};

// TODO: move elsewhere
struct UnkBarnAnimal2C_x2
{
    /* +00 */ UnkBarnAnimal2C a;
    /* +04 */ UnkBarnAnimal2C b;
};

// TODO: move elsewhere
struct Box
{
    Box() {}

    /* +00 */ i16 x1, y1;
    /* +04 */ i16 x2, y2;

    Box(u32 x, u32 y)
        : x1(x), y1(y), x2(x), y2(y)
    {
    }

    Box(u32 x, u32 y, u32 w, u32 h)
    {
        x1 = x - w / 2;
        y1 = y - h / 2;
        x2 = x + w - w / 2;
        y2 = y + h - h / 2;
    }

    Box(u32 x1, u32 y1, u32 x2, u32 y2, i32 x_off, i32 y_off)
        : x1(x_off + x1), y1(y_off + y1), x2(x_off + x2), y2(y_off + y2)
    {
    }

    Box Moved(i32 x, i32 y) const { return Box(x1, y1, x2, y2, x, y); }
};

struct TerrainInfo
{
    // Packed terrain attributes: bits 0-1 affect collision; bits 2-16
    // contain exit data and bits 17 onward encode an event identifier.
    STRUCT_PAD(0x00, 0x04);
};

struct MapData
{
    /* +00 */ void const * tiles;
    /* +04 */ void const * palette;
    /* +08 */ void const * palette2;
    /* +0C */ void const * layer1;
    /* +10 */ void const * layer2;
    /* +14 */ void const * layer3;
    /* +18 */ TerrainInfo const * terrain;
    /* +1C */ u8 const * terrain_map;
    /* +20 */ u16 width;
    /* +22 */ u16 height;
    /* +24 */ bool indoor;
};

// TODO: rename
// TODO: move elsewhere
struct UnkMapBox : public Box
{
    UnkMapBox(Box const & box)
        : Box(box)
    {
    }
};

struct MapTerrainView
{
    /* +00 */ TerrainInfo const *terrain;
    /* +04 */ u8 const *indices;
    /* +08 */ u16 width;
    /* +0A */ u16 height;
};

// TODO: move elsewhere
struct GameObject
{
    virtual ~GameObject();
    virtual void Update(void *context);
    virtual void Draw(void *context);
    virtual u32 GetCurrentMap();
    virtual i16 GetCameraX();
    virtual i16 GetCameraY();
    virtual void SetCameraPosition(i32 x, i32 y);
    virtual void PanCameraTo(i32 x, i32 y, i32 speed);
    virtual i32 IsCameraMovementComplete();
    virtual i32 GetMapPixelWidth(u32 map_id);
    virtual i32 GetMapPixelHeight(u32 map_id);
    virtual MapTerrainView GetMapTerrain(u32 map_id);
    virtual void RespawnEntity(i32 index);
    virtual void RemoveEntity(i32 index);
    virtual void *GetEntity(u32 id);
    virtual void *GetEntityConst(i32 index);
    virtual i32 ClaimSpritePaletteResource(i32 kind);
    virtual void ClearSpritePaletteResourceFlag(i32 index);
    virtual i32 GetSpritePaletteBank(i32 index);
    virtual void SetSpritePaletteColors(void *colors, i32 resource, u8 tint);
    virtual void *GetEntityAuxiliarySprites();
    virtual void *GetTelevisionProgramArchive();
    virtual void *GetFireplaceSpriteArchive();
    virtual void *GetObjectIconArchive();
    virtual void * GetActorAnimationArchive();
    virtual void *GetEmotionBubbleArchive();
    virtual void *GetNewYearSunriseArchive();
    virtual void *GetMoonViewingArchive();
    virtual void *GetEventStarSparkleArchive();
    virtual void *GetEventScrollingSpriteArchive();

    /* +00 */ // vtable
};

struct SpriteAnimator
{
    /* +00 */ STRUCT_PAD(0x00, 0x14);
};

struct UnknownEntityThingBase
{
    virtual ~UnknownEntityThingBase();
    virtual void vfunc_0C();
    virtual void vfunc_10(u32 dummy);

    /* +00 */ int * dummy;
    /* +04 */ // vtable
};

// TODO: move elsewheres
struct UnknownEntityThing : public UnknownEntityThingBase
{
    /* +08 */ STRUCT_PAD(0x08, 0x30);
    /* +30 */ SpriteAnimator sprite_animator;
    /* +44 */ u8 unk_44;
    /* +45 */ u8 unk_45;
    /* +46 */ u8 unk_46;
    /* +47 */ u8 unk_47;

    // TODO: these may be in a different/derived class

    /* +48 */ STRUCT_PAD(0x48, 0x70);

    /* +70 */ SpriteAnimator sprite_animator_70;
    /* +84 */ u8 unk_84;
    /* +85 */ STRUCT_PAD(0x85, 0x86);
    /* +86 */ u8 unk_86;
    /* +87 */ u8 unk_87;
    /* +88 */ u8 unk_88;
    /* +89 */ STRUCT_PAD(0x89, 0x8A);
    /* +8A */ u8 unk_8A_0 : 2;
    /* +8A */ u8 unk_8A_2 : 6;
};

#endif // UNKNOWN_TYPES_HH
