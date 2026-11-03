#include "item.hh"
#include "item_info.hh"

ToolInfo const gToolInfo[] = {
#define o(tag, icon, name, desc) { (name), (icon), (desc) },
#include "data/item/tool.def"
#undef o
};
