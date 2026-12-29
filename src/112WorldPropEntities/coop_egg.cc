#include "world_prop_entities.hh"

CoopEggEntity::CoopEggEntity(GameObjectBase * world, Location const & location)
    : AEntity(world, location)
{
}

Box CoopEggEntity::GetBox() const
{
    return Box(0, 1, 0, 1, x_q16 >> 16, y_q16 >> 16);
}

EntityVisualController * CoopEggEntity::CreateVisualController()
{
    return new CoopEggVisualController(this);
}

CoopEggVisualController::CoopEggVisualController(CoopEggEntity * entity)
    : EntityVisualController(entity),
      sprite(entity->GetGameObject()->GetObjectIconArchive(), 125, entity->GetGameObject(), 2, 10)
{
}


void CoopEggVisualController::Update()
{
}


void CoopEggVisualController::Draw(EntityDrawContext const & context)
{
    i32 x = (entity->GetQ16X() >> 16) - context.camera_x;
    i32 pixel_y = entity->GetQ16Y() >> 16;
    i32 y = pixel_y - context.camera_y;
    GameSceneSpriteDrawContext sprites(context.queue, context.buffer);
    u32 sort_key = 0x8000 - pixel_y;
    // Preserve agbcp's allocation order for the sort key and draw buffer.
    sort_key += (sort_key % 2u) / 2u;
    sprite.Draw(sprites, x, y, 0xAA, sort_key);
}


