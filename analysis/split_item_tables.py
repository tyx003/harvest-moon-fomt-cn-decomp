"""把 item 的表定义拆到独立文件，并生成字符串 extern 头。"""
import re

ROOT = r'D:\Gba'

# ---------- 1) 生成 include/item_info.hh ----------
structs = '''#ifndef ITEM_INFO_HH
#define ITEM_INFO_HH

#include "prelude.h"

struct ToolInfo
{
    /* +00 */ char const * name;
    /* +04 */ u16 icon_id;
    /* +08 */ char const * desc;
};

struct FoodInfo
{
    /* +00 */ char const * name;
    /* +04 */ bool is_drink : 1;
    /* +05 */ i8 stamina;
    /* +06 */ i8 fatigue;
    /* +08 */ u16 icon_id;
    /* +0C */ char const * desc;
};

struct ArticleInfo
{
    /* +00 */ char const * name;
    /* +04 */ u16 icon_id;
    /* +08 */ char const * desc;
};

struct ProductInfo
{
    enum Kind
    {
        KIND_FOOD,
        KIND_ARTICLE,
    };

    /* +00 */ u32 price : 15;
    /* +01 */ u32 kind : 1;
    /* +02 */ u32 item : 8;
};

extern ToolInfo const gToolInfo[];
extern FoodInfo const gFoodInfo[];
extern ArticleInfo const gArticleInfo[];
extern ProductInfo const gProductInfo[];

// 字符串留在 ROM 里（汉化版原地覆写了日文原串，残留字节不可复现），
// 这里只声明符号；它们的值由 analysis/symbol_overrides.txt 定义。
'''
lines = [structs]
for kind, fmt, n in (('Tool', 'sToolName%02d', 81), ('Tool', 'sToolDesc%02d', 81),
                     ('Food', 'sFoodName%03d', 171), ('Food', 'sFoodDesc%03d', 171),
                     ('Article', 'sArticleName%03d', 95), ('Article', 'sArticleDesc%03d', 95)):
    for i in range(n):
        lines.append('extern char const %s[];' % (fmt % i))
lines.append('')
lines.append('#endif')
open(r'D:\Gba\include\item_info.hh', 'w', encoding='utf-8', newline='\n').write('\n'.join(lines))
print('写出 include/item_info.hh')

# ---------- 2) 四个表文件 ----------
FILES = {
    'item_info_tool': ('ToolInfo const gToolInfo[] = {',
                       '#define o(tag, icon, name, desc) { (name), (icon), (desc) },',
                       '#include "data/item/tool.def"'),
    'item_info_food': ('FoodInfo const gFoodInfo[] = {',
                       '#define o(tag, is_drink, stamina, fatigue, icon, name, desc) { (name), (is_drink), (stamina), (fatigue), (icon), (desc) },',
                       '#include "data/item/food.def"'),
    'item_info_article': ('ArticleInfo const gArticleInfo[] = {',
                          '#define o(tag, icon, name, desc) { (name), (icon), (desc) },',
                          '#include "data/item/article.def"'),
    'item_info_product': ('ProductInfo const gProductInfo[] = {',
                          '#define o(tag, kind, price) { (price), (ProductInfo::KIND_##kind), (kind##_##tag) },',
                          '#include "data/item/product.def"'),
}
for fn, (head, macro, inc) in FILES.items():
    body = '\n'.join([
        '#include "item_info.hh"',
        '',
        head,
        macro,
        inc,
        '#undef o',
        '};',
        '',
    ])
    open(r'D:\Gba\src\%s.cc' % fn, 'w', encoding='utf-8', newline='\n').write(body)
    print('写出 src/%s.cc' % fn)
