#include "item.hh"
#include "item_info.hh"

FoodInfo const gFoodInfo[] = {
#define o(tag, is_drink, stamina, fatigue, icon, name, desc) { (name), (is_drink), (stamina), (fatigue), (icon), (desc) },
#include "data/item/food.def"
#undef o
};
