#include "item.hh"
#include "item_info.hh"

ProductInfo const gProductInfo[] = {
#define o(tag, kind, price) { (price), (ProductInfo::KIND_##kind), (kind##_##tag) },
#include "data/item/product.def"
#undef o
};
