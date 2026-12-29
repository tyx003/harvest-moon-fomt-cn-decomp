#include "world_prop_entities.hh"

inline NewYearSunriseEffectState::NewYearSunriseEffectState(GameObject * world)
    : sprite(world->GetNewYearSunriseArchive(), 0, world, 6, 27),
      y_q16(288 << 16), active(0), x_tile_offset(0)
{
}

EntityEventEffectHost::EntityEventEffectHost(GameObject * world,
    GameEventState * event_state)
    : AEntity(world, Location(MAP_MOTHERS_HILL_SUMMIT, 0, 0)),
      event_state(event_state)
{
}

EntityVisualController * EntityEventEffectHost::CreateVisualController()
{
    return new EntityEventEffectController(this);
}

extern "C" void CreateEntityNewYearSunriseEffect(AEntity * entity)
{
    EntityVisualController * controller = entity->unk_10.Get();
    if (controller != nullptr)
        CreateControllerNewYearSunriseEffect(static_cast<EntityEventEffectController &>(*controller));
}

extern "C" void PlayEntityNewYearSunriseEffect(AEntity * entity)
{
    EntityVisualController * controller = entity->unk_10.Get();
    if (controller != nullptr)
        PlayControllerNewYearSunriseEffect(static_cast<EntityEventEffectController &>(*controller));
}

extern "C" bool IsEntityNewYearSunriseEffectComplete(AEntity * entity)
{
    EntityVisualController * controller = entity->unk_10.Get();
    if (controller != nullptr)
        return IsControllerNewYearSunriseEffectComplete(static_cast<EntityEventEffectController &>(*controller));
    return true;
}

extern "C" void DestroyEntityNewYearSunriseEffect(AEntity * entity)
{
    EntityVisualController * controller = entity->unk_10.Get();
    if (controller != nullptr)
        DestroyControllerNewYearSunriseEffect(static_cast<EntityEventEffectController &>(*controller));
}

extern "C" void PlayEntityStarSparkleEffect(AEntity * entity)
{
    EntityVisualController * controller = entity->unk_10.Get();
    if (controller != nullptr)
        PlayControllerStarSparkleEffect(static_cast<EntityEventEffectController *>(controller));
}

extern "C" bool HasEntityStarSparkleEffect(AEntity * entity)
{
    EntityVisualController * controller = entity->unk_10.Get();
    if (controller != nullptr)
        return HasControllerStarSparkleEffect(static_cast<EntityEventEffectController *>(controller));
    return false;
}


EntityEventEffectController::EntityEventEffectController(EntityEventEffectHost * host)
    : EntityVisualController(host),
      moon(static_cast<i32>(host->event_state->moon_viewing_festival_event_state)
          == EVENT_LIFECYCLE_IN_PROGRESS
          ? new MoonViewingEffectState(GetGameWorld(*host)) : nullptr),
      sunrise(), sparkles(), scrolling_sprites()
{
    scrolling_sprites = new EventScrollingSprites(GetGameWorld(*entity),
        static_cast<i32>(host->event_state->new_year_sunrise_event_state)
            == EVENT_LIFECYCLE_IN_PROGRESS);
}

static inline bool UpdateEntityStarSparkles(EntityStarSparkles & effect)
{
    // Count sprites that finished before this update.
    u32 complete_count = 0;
    for (u32 index = 0; index < EntityStarSparkles::CAPACITY; ++index) {
        if (!effect.complete[index]) {
            IndexedResourceUpdateResult result = effect.Data()[index].UpdateAnimation();
            if (result.flags.wrapped)
                effect.complete[index] = true;
        } else {
            ++complete_count;
        }
    }
    return complete_count == EntityStarSparkles::CAPACITY;
}

void EntityEventEffectController::Update()
{
    if (scrolling_sprites.Get() != nullptr) {
        EventScrollingSprites & effect = *scrolling_sprites;
        for (u32 index = 0; index < effect.count; ++index) {
            EventScrollingSprite & item = effect.Data()[index];
            item.sprite.UpdateAnimation();
            item.x_q16 -= item.speed_q16;
            if (item.x_q16 < -(item.width << 16))
                item.x_q16 = 480 << 16;
        }
    }
    if (sunrise.Get() != nullptr && sunrise->active) {
        sunrise->y_q16 -= 0x8000;
        if (sunrise->y_q16 <= (168 << 16)) {
            sunrise->y_q16 = 168 << 16;
            sunrise->active = 0;
        }
    }
    if (sparkles.Get() != nullptr && UpdateEntityStarSparkles(*sparkles))
        sparkles = nullptr;
}

static inline u32 SubmitEffectGroup(GameSceneSpriteBase * sprite, GameSceneSpriteDrawContext * context,
    i32 x, i32 y, u32 sort_key, IndexedResourceGroupResult const * group)
{
    WorldSpriteDrawBuffer * buffer;
    GameObjectBase * world;
    ObjTileCollectionEntry * tiles;

    // Keep the draw buffer live while the Thumb load advances from world to tiles.
    do {
        buffer = context->buffer;
    } while (0);
    THUMB_REGISTER_SCOPE(3, {
        world = sprite->world;
        tiles = &sprite->tiles;
    });
    if (tiles->HasHandle()) {
        u32 tile = sprite->tile_index;
        GameScenePaletteIndices const & palettes = sprite->palettes;
        return SubmitWorldSpriteRecords(buffer, x, y, 0xFF, sort_key, group->sprites,
            world, tile, palettes);
    }
    return 0;
}

static inline u32 SubmitIndexedEffect(GameSceneSpriteBase const * sprite, GameSceneSpriteDrawContext const * context,
    i32 x, i32 y, u32 sort_key, IndexedResourceGroupResult const * group)
{
    WorldSpriteDrawBuffer * buffer = context->buffer;
    GameObjectBase * world = sprite->world;
    // Keep the handle test here to preserve the sparkle loop's stack layout.
    bool const has_handle = (sprite->tiles.handle != 0);
    if (has_handle) {
        u32 tile = sprite->tile_index;
        GameScenePaletteIndices const & palettes = sprite->palettes;
        return SubmitWorldSpriteRecords(buffer, x, y, 0xFF, sort_key, group->sprites,
            world, tile, palettes);
    }
    return 0;
}

static inline void DrawEventSparkle(GameSceneIndexedSprite * sprite, i32 x, i32 y,
    u32 sort_key, GameSceneSpriteDrawContext * context)
{
    IndexedResourceGroupResult const & group = sprite->handle.GetGroupData();
    if (SubmitIndexedEffect(sprite, context, x, y, sort_key, &group) && sprite->tiles_pending_upload) {
        sprite->QueueTileUpload(*context->queue, group.tiles);
        if (sprite->upload_palettes_each_group)
            sprite->UploadPalettes(group.palettes, 1);
        else if (!sprite->palette_uploaded) {
            sprite->UploadPalettes(group.palettes, 1);
            sprite->palette_uploaded = 1;
        }
        sprite->tiles_pending_upload = 0;
    }

    // Keep the sprite receiver separate from the cursor advanced by the loop.
    asm("" : "+l"(sprite));
}

static inline void DrawEventGroup(GameSceneGroupSprite * sprite, GameSceneSpriteDrawContext * context,
    i32 x, i32 y, u8 tint)
{
    IndexedResourceGroupResult * group = &sprite->group;
    if (SubmitEffectGroup(sprite, context, x, y, 0x8000, group) && sprite->upload_pending) {
        // Keep the same group register through both uploads.
        THUMB_REGISTER_SCOPE(4, asm("" : : "l"(group)));
        sprite->QueueTileUpload(*context->queue, group->tiles);

        sprite->UploadPalettes(group->palettes, tint);
        sprite->upload_pending = 0;
    }
}

void EntityEventEffectController::Draw(EntityDrawContext const & input)
{
    i32 camera_x = input.camera_x;
    i32 camera_y = input.camera_y;
    GameSceneSpriteDrawContext context(input.queue, input.buffer);

    if (scrolling_sprites.Get() != nullptr) {
        EventScrollingSprites * scrolling = scrolling_sprites.Get();
        GameSceneSpriteDrawContext scroll_context = context;

        // Materialize this copy before agbcp allocates the loop counter.
        (void)&scroll_context;
        // Index the backing words so the record and palette advance independently.
        for (u32 index = 0; index < scrolling->count; ++index) {
            EventScrollingSprite * record = reinterpret_cast<EventScrollingSprite *>(
                &scrolling->storage[index * (sizeof(EventScrollingSprite) / sizeof(u32))]);
            GameSceneSpriteDrawContext draw_context = scroll_context;
            EventScrollingSprite & item = *record;
            if (item.draw_on_next_call) {
                i32 x = (item.x_q16 >> 16) - camera_x;
                i32 y = item.y - camera_y;
                u32 sort_key = 0x7FFF;
                item.sprite.Draw(draw_context, x, y, 0xFF, sort_key);
                item.draw_on_next_call = false;
            } else {
                item.draw_on_next_call = true;
            }
        }
    }

    if (moon.Get() != nullptr) {
        MoonViewingEffectState * effect = moon.Get();
        GameSceneSpriteDrawContext moon_context = context;
        DrawEventGroup(&effect->sprite, &moon_context, 300 - camera_x, 100 - camera_y, 1);
    }

    if (sunrise.Get() != nullptr) {
        NewYearSunriseEffectState * effect = sunrise.Get();
        GameSceneSpriteDrawContext sunrise_context = context;
        i32 tile_x = effect->x_tile_offset * 8;
        i32 left = camera_x - 240;
        DrawEventGroup(&effect->sprite, &sunrise_context,
            tile_x - left, (effect->y_q16 >> 16) - camera_y, 0);
    }

    if (sparkles.Get() != nullptr) {
        EntityStarSparkles * stars = sparkles.Get();
        GameSceneSpriteDrawContext star_context = context;
        EntityEventSparklePosition const * positions = gEntityEventSparklePositions;
        GameSceneIndexedSprite * const sprites = stars->Data();
        for (u32 index = 0; index < EntityStarSparkles::CAPACITY; ++index) {
            if (!stars->complete[index]) {
                DrawEventSparkle(&sprites[index],
                    positions[index].x - camera_x,
                    positions[index].y - camera_y,
                    0x8000, &star_context);
            }
        }
    }
}

extern "C" void CreateControllerNewYearSunriseEffect(EntityEventEffectController & controller)
{
    controller.sunrise = new NewYearSunriseEffectState(GetGameWorld(*controller.entity));
}

extern "C" void PlayControllerNewYearSunriseEffect(EntityEventEffectController & controller)
{
    NewYearSunriseEffectState * effect = controller.sunrise.Get();
    effect->y_q16 = 288 << 16;
    effect->active = 1;
}

extern "C" bool IsControllerNewYearSunriseEffectComplete(EntityEventEffectController & controller)
{
    NewYearSunriseEffectState * effect = controller.sunrise.Get();
    return effect->active == 0;
}

extern "C" void DestroyControllerNewYearSunriseEffect(EntityEventEffectController & controller)
{
    controller.sunrise = nullptr;
}


// CN: preserve the packed final argument and the five sprite copies.
extern "C" {
typedef struct SparkleEntry {u32 head[9]; void *vt; u32 words[5]; u8 bytes[4];} SparkleEntry;
/* A list of up to five sparkles entries (owned at obj+16); destroying it runs
 * the virtual destructor (vtable+8) on every live entry. */
typedef struct SparkleList {u32 count; SparkleEntry entries[5]; u8 flags[5]; SparkleEntry*begin(){return entries;} SparkleEntry*end(){return entries+count;} ~SparkleList(); static void operator delete(void*);} SparkleList;
typedef struct __attribute__((packed)) Flag38 {u8 v;} Flag38;
extern u8 D_080E6868[];                             /* sparkles entry vtable */
void *__builtin_new(u32); void func_08000608(void*); void sub_080DC88C(void*,void*); void sub_080A47E4(void*,i32); void sub_080A4A30(void*,i32,i32,void*,i32,i32,Flag38);
/* copy constructor of the 36-byte entry header (head[]) */
/* Appends a copy of src to the list (count <= 5): copy-constructs the
 * header, installs the entry vtable, then copies the payload words/bytes. */
struct Copy38 {u32 words[5];};
static inline void AppendEntry(SparkleList *list,SparkleEntry *src) {SparkleEntry *dst; if(list->count<=4) {dst=&list->entries[list->count]; if(dst) {sub_080DC88C(dst,src);dst->vt=D_080E6868; *(struct Copy38 *)dst->words=*(struct Copy38*)src->words;dst->bytes[0]=src->bytes[0];dst->bytes[1]=src->bytes[1];dst->bytes[2]=src->bytes[2];dst->bytes[3]=src->bytes[3];}list->count++;}}
static inline void DestroyEntries(SparkleEntry*last,SparkleEntry*first){for(;first!=last;++first)(*(void(**)(void*,i32))((u8*)first->vt+8))(first,2);}
inline SparkleList::~SparkleList(){DestroyEntries(end(),begin());}
inline void SparkleList::operator delete(void*p){func_08000608(p);}
/* Stores *source into *slot, destroying the previous list if it differs. */
static inline SparkleList * AssignOwnedList(SparkleList **slot,SparkleList **source){SparkleList*list=*source;SparkleList*old=*slot;if(list!=old&&old){old->~SparkleList();func_08000608(old);}*slot=list;return list;}
/* Builds this object's five-entry sparkles list (owned at obj+16): allocates a
 * SparkleList and appends five entries constructed by sub_080A4A30 around
 * the root object's vtable+0x78 getter - mode 2 for the first entry, mode 1
 * for the next two, mode 0 for the last two, each with flag byte 0 and the
 * scratch entry destroyed afterwards - then swaps the new list into
 * obj+16, destroying any previous one. */
void PlayControllerStarSparkleEffect(EntityEventEffectController * raw0)
{
    u8 *obj = (u8 *)raw0;
SparkleList *sparkles; SparkleList *allocated; void *root; void **owner; u32 i; SparkleList **slot; Flag38 flag; SparkleEntry item;
allocated=(SparkleList*)__builtin_new(0x14c);owner=*(void***)obj;sparkles=allocated;root=*owner;sparkles->count=0;
for(i=0;i<=4;i++) {
switch(i){
case 0: sub_080A4A30(&item,(*(i32(**)(void*))(*(u8**)root+0x78))(root),2 ,root,4,28,(flag.v=0,flag));AppendEntry(sparkles,&item);sub_080A47E4(&item,2);break;
case 1:case 2: sub_080A4A30(&item,(*(i32(**)(void*))(*(u8**)root+0x78))(root),1 ,root,4,28,(flag.v=0,flag));AppendEntry(sparkles,&item);sub_080A47E4(&item,2);break;
case 3:case 4: sub_080A4A30(&item,(*(i32(**)(void*))(*(u8**)root+0x78))(root),0 ,root,4,28,(flag.v=0,flag));AppendEntry(sparkles,&item);sub_080A47E4(&item,2);break;
}
sparkles->flags[i]=0;
}
AssignOwnedList((SparkleList**)(obj+16),&sparkles);
}

}
extern "C" bool HasControllerStarSparkleEffect(EntityEventEffectController * controller)
{
    return controller->sparkles.Get() != nullptr;
}
