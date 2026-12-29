#include "world_prop_entities.hh"

DogBallEntity::DogBallEntity(GameObject * world, Location * saved_location)
    : AEntity(world, *saved_location), saved_location(saved_location), height_q16(0),
      in_flight(false), carried(false), animation(49)
{
    DogActor * dog = static_cast<DogActor *>(world->GetEntity(ENTITY_FARM_DOG));
    if (dog != 0 && dog->GetMap() == GetMap() && IsDogActorCarryingBall(dog))
        SetCarriedPosition(dog->GetQ16X(), dog->GetQ16Y(), dog->GetAnim(), dog->GetFacing());
}


DogBallEntity::~DogBallEntity()
{
    *saved_location = GetLocation();
}


void DogBallEntity::Throw(u32 direction)
{
    throw_direction = direction;
    height_q16 = 0xA8 << 13;
    vertical_velocity_q16 = 0xC0 << 10;
    in_flight = true;
}

bool DogBallEntity::IsInFlight() const
{
    return in_flight;
}

namespace
{

static inline FieldRenderTileAttributes const * GetDogBallLandingTile(
    MapTerrainView const * terrain, u32 tile_x, u32 tile_y)
{
    FieldRenderTileAttributes const * attributes = terrain->attributes;
    u32 width = terrain->width;
    if (attributes && tile_x <= width && tile_y <= terrain->height)
    {
        u8 const * indices = terrain->indices;
        u32 index = width * tile_y + tile_x;
        if (indices)
            return attributes + indices[index];
        return attributes + index;
    }
    return nullptr;
}

enum
{
    DogBallGravityQ16 = 18339,
    DogBallTravelQ16 = 116508,
    DogBallProbeDistance = 32,
    DogBallTerrainTileShift = 19,
};
} // namespace

void DogBallEntity::UpdateFlight()
{
    if (!in_flight)
        return;
    GameObject * world = GetGameWorld(*this);
    u16 map = location_map;
    MapTerrainView terrain = world->GetMapTerrain(map);
    MapTerrainView const * landing_terrain = &terrain;
    vertical_velocity_q16 -= DogBallGravityQ16;
    height_q16 += vertical_velocity_q16;
    if (height_q16 > 0)
    {
        Box const & collision_box = GetBox();
        TerrainMovementBounds bounds(terrain, collision_box, DogBallProbeDistance);
        i32 next_x = x_q16;
        i32 next_y = y_q16;
        switch (throw_direction)
        {
            case FACING_UP: {
                i32 step_q16 = bounds.GetUp() * 0x10000;
                if (step_q16 > -DogBallTravelQ16)
                    next_y += step_q16;
                else
                    next_y -= DogBallTravelQ16;
                break;
            }
            case FACING_DOWN: {
                i32 step_q16 = bounds.GetDown() * 0x10000;
                if (step_q16 < DogBallTravelQ16)
                    next_y += step_q16;
                else
                    next_y += DogBallTravelQ16;
                break;
            }
            case FACING_RIGHT: {
                i32 step_q16 = bounds.GetRight() * 0x10000;
                if (step_q16 < DogBallTravelQ16)
                    next_x += step_q16;
                else
                    next_x += DogBallTravelQ16;
                break;
            }
            case FACING_LEFT: {
                i32 step_q16 = bounds.GetLeft() * 0x10000;
                if (step_q16 > -DogBallTravelQ16)
                    next_x += step_q16;
                else
                    next_x -= DogBallTravelQ16;
                break;
            }
        }
        x_q16 = next_x;
        y_q16 = next_y;
    }
    else
    {
        height_q16 = 0;
        in_flight = false;
        Location const & landing = GetLocation();
        *saved_location = landing;
        i32 landing_x = x_q16;
        i32 landing_y = y_q16;
        FieldRenderTileAttributes const * tile = GetDogBallLandingTile(
            landing_terrain, landing_x >> DogBallTerrainTileShift, landing_y >> DogBallTerrainTileShift);
        if (tile == nullptr)
        {
            world->QueueDogBallRemoval(true);
        }
        else if (tile->fields.water)
        {
            world->QueueDogBallRemoval(false);
        }
        else
        {
            DogActor * dog = static_cast<DogActor *>(GetGameWorld(*this)->GetEntity(ENTITY_FARM_DOG));
            if (dog != nullptr)
                NotifyDogActorBallLanded(dog, landing);
        }
    }
}

void DogBallEntity::Update(EntityUpdateContext const & context)
{
    if (unk_10.Get())
        unk_10->Update();
    UpdateFlight();
}

void DogBallEntity::UpdateWhileSuspended(EntityUpdateContext const & context)
{
    AEntity::UpdateWhileSuspended(context);
    UpdateFlight();
}

EntityVisualController * DogBallEntity::CreateVisualController()
{
    return new DogBallVisualController(this);
}


Box DogBallEntity::GetBox() const
{
    return Box(-4, -4, 4, 4, x_q16 >> 16, y_q16 >> 16);
}

i32 DogBallEntity::GetHeight() const
{
    return height_q16 >> 16;
}

void DogBallEntity::SetCarriedPosition(i32 x_q16, i32 y_q16, u32 dog_animation, u32 direction)
{
    carried = true;
    this->x_q16 = x_q16;
    this->y_q16 = y_q16;
    UpdateCarriedAnimation(dog_animation, direction);
}

static inline u32 GetDogBallCarriedAnimationIndex(u32 dog_animation, u32 direction)
{
    u32 base = 21;
    switch (dog_animation) {
    case ANIMATION_FARM_DOG_IDLE:
        break;
    case ANIMATION_FARM_DOG_WALK:
        base = 25;
        break;
    case ANIMATION_FARM_DOG_RUN:
        base = 29;
        break;
    case ANIMATION_ID_0836:
        base = 33;
        break;
    case ANIMATION_ID_0840:
        base = 37;
        break;
    case ANIMATION_ID_0844:
        base = 41;
        break;
    case ANIMATION_FARM_DOG_JUMP:
        base = 45;
        break;
    }
    return base + direction;
}

void DogBallEntity::UpdateCarriedAnimation(u32 dog_animation, u32 direction)
{
    u32 next = GetDogBallCarriedAnimationIndex(dog_animation, direction);
    if (next != animation) {
        DogBallVisualController * visual = static_cast<DogBallVisualController *>(unk_10.Get());
        if (visual != nullptr)
            visual->sprite.SetAnimation(next);
        animation = next;
    }
}

void DogBallEntity::StopBeingCarried()
{
    if (animation != 49)
    {
        DogBallVisualController * visual =
            static_cast<DogBallVisualController *>(unk_10.Get());
        if (visual != 0)
            visual->sprite.SetAnimation(49);
        animation = 49;
    }
    carried = false;
}

DogBallVisualController::DogBallVisualController(DogBallEntity * entity)
    : EntityVisualController(entity),
      sprite(entity->GetGameObject()->GetObjectIconArchive(), entity->animation,
          entity->GetGameObject(), 2, 7, false)
{
}


void DogBallVisualController::Update()
{
    sprite.UpdateAnimation();
}

void DogBallVisualController::Draw(EntityDrawContext const & context)
{
    DogBallEntity * ball = static_cast<DogBallEntity *>(entity);
    i32 pixel_x = ball->GetQ16X() >> 16;
    i32 x = pixel_x - context.camera_x;
    i32 pixel_y = ball->GetQ16Y() >> 16;
    i32 y = pixel_y - context.camera_y;
    bool carried = ball->carried;
    u32 sort_key = 0x8000 - pixel_y;
    if (carried)
        --sort_key;
    GameSceneSpriteDrawContext sprites(context.queue, context.buffer);
    i32 draw_y = y;
    u32 priority = ENTITY_SPRITE_PRIORITY_LOW;
    if (!carried) {
        i32 height = ball->GetHeight();
        draw_y -= height;
        if (height > 15) {
            i32 map = static_cast<i32>(ball->GetMap());
            if (map > static_cast<i32>(MAP_MOTHERS_HILL_SUMMIT))
                priority = ENTITY_SPRITE_PRIORITY_HIGH;
            else if (map == MAP_FARM) {
                i32 const min_x = 0x110;
                i32 const max_x = 0x3BF;
                i32 const min_y = 0xB0;
                i32 const max_y = 0x24F;
                if (static_cast<u32>(pixel_x - min_x) <= max_x - min_x && pixel_y >= min_y && pixel_y <= max_y)
                    priority = ENTITY_SPRITE_PRIORITY_HIGH;
            }
        }
    }
    GameSceneIndexedSprite & indexed = sprite;
    GameSceneSpriteDrawContext const & draw_context = sprites;
    u8 const layer = priority;
    u32 priorities = (layer << 2) | layer | (layer << 4) | (layer << 6);
    indexed.Draw(draw_context, x, draw_y, priorities, sort_key);
    if (!carried)
        ball->GetGameObject()->GetEntityAuxiliarySprites()->Draw(context.buffer, x, y, 0);
}

