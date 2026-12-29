#include "world_prop_entities.hh"

ShippingBasketEntity::ShippingBasketEntity(GameObject * world, ShippingBasketContents * contents)
    : AEntity(world, contents->GetLocation()), contents(contents)
{
}

ShippingBasketEntity::~ShippingBasketEntity()
{
    contents->SetLocation(GetLocation());
}

EntityVisualController * ShippingBasketEntity::CreateVisualController()
{
    return new ShippingBasketVisualController(this);
}


#include "item.hh"
void ShippingBasketEntity::AppendItem(Product const & product)
{
    contents->PushBack(product.id);
    ShippingBasketVisualController * visual =
        static_cast<ShippingBasketVisualController *>(unk_10.Get());
    if (visual != 0)
        visual->StartItemBounce();
}

Box ShippingBasketEntity::GetBox() const
{
    return Box(-7, -4, 7, 5, x_q16 >> 16, y_q16 >> 16);
}

ShippingBasketVisualController::ShippingBasketVisualController(ShippingBasketEntity * entity)
    : EntityVisualController(entity),
      sprite(entity->GetGameObject()->GetObjectIconArchive(), 53, entity->GetGameObject(), 2, 8),
      bounce_countdown(0)
{
}


void ShippingBasketVisualController::Update()
{
    if (bounce_countdown != 0)
        --bounce_countdown;
}

void ShippingBasketVisualController::StartItemBounce()
{
    bounce_countdown = 10;
}


void ShippingBasketVisualController::Draw(EntityDrawContext const & context)
{
    i32 x = (entity->GetQ16X() >> 16) - context.camera_x;
    i32 pixel_y = entity->GetQ16Y() >> 16;
    i32 y = pixel_y - context.camera_y;
    GameSceneSpriteDrawContext sprites(context.queue, context.buffer);
    if (bounce_countdown != 0)
        y -= 2;
    u32 sort_key = 0x8000 - pixel_y;
    sprite.Draw(sprites, x, y, 0xAA, sort_key);
}


