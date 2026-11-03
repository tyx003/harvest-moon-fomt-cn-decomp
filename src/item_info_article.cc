#include "item.hh"
#include "item_info.hh"

ArticleInfo const gArticleInfo[] = {
#define o(tag, icon, name, desc) { (name), (icon), (desc) },
#include "data/item/article.def"
#undef o
};
