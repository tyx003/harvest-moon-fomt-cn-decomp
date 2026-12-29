#include "world_prop_entities.hh"

void DogBallVisualController::SetAnimation(u32 index)
{
    sprite.SetAnimation(index);
}

bool DogBallEntity::IsCarried() const
{
    return carried;
}

Box ShippingBasketEntity::GetBoxAt(i32 x, i32 y)
{
    return Box(x, y, 14, 9);
}

bool ShippingBasketEntity::IsFull() const
{
    bool full;
    if (contents->GetSize() == ARRAY_COUNT(contents->product_ids))
        full = true;
    else
        full = false;
    return full;
}
