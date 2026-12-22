#include "rucksack.hh"

Rucksack::Rucksack()
    : items(2, RucksackItem()), tools(2, ToolStack())
{
}

u32 Rucksack::GetUpgradeLevel() const
{
    u32 size = items.size();

    if (size < 2)
        return LEVEL_0;

    if (size < 4)
        return LEVEL_0;

    if (size < 8)
        return LEVEL_1;

    return LEVEL_2;
}

u32 Rucksack::GetSize() const
{
    return items.size();
}

RucksackItem const & Rucksack::GetItemAt(u32 idx) const
{
    return items[idx];
}

bool Rucksack::HasNoItems() const
{
    RucksackItem const * begin = items.begin();
    RucksackItem const * end = items.end();

    for (RucksackItem const * it = begin; it != end; ++it)
    {
        if (!it->IsEmpty())
            return false;
    }

    return true;
}

u32 Rucksack::GetFirstFreeItemSlot() const
{
    u32 idx = 0;

    RucksackItem const * begin = items.begin();
    RucksackItem const * end = items.end();

    for (RucksackItem const * it = begin; it != end; ++it, ++idx)
    {
        if (it->IsEmpty())
            return idx;
    }

    return static_cast<u32>(-1);
}

u32 Rucksack::GetLastFreeItemSlot() const
{
    typedef FixedVec<RucksackItem, 8>::const_reverse_iterator It;

    u32 idx = items.size() - 1;

    // TODO: those are probably not dummies but rather space for the begin() and end() iterators that got copied

    It dummy_a, end = items.rend();
    It dummy_b, it = items.rbegin();

    for (; it != end; ++it, --idx)
    {
        if (it->IsEmpty())
            return idx;
    }

    return static_cast<u32>(-1);
}

u32 Rucksack::GetFirstSlotWithFood(u32 food_id) const
{
    int idx = 0;

    RucksackItem const * begin = items.begin();
    RucksackItem const * end = items.end();

    for (RucksackItem const * it = begin; it != end; ++it, ++idx)
    {
        if (!it->IsEmpty() && it->GetKind() == RucksackItem::KIND_FOOD && it->GetFood().GetId() == food_id)
            return idx;
    }

    return static_cast<u32>(-1);
}

u32 Rucksack::GetFirstSlotWithArticle(u32 article_id) const
{
    u32 idx = 0;

    RucksackItem const * begin = items.begin();
    RucksackItem const * end = items.end();

    for (RucksackItem const * it = begin; it != end; ++it, ++idx)
    {
        if (!it->IsEmpty() && it->GetKind() == RucksackItem::KIND_ARTICLE && it->GetArticle().GetId() == article_id)
            return idx;
    }

    return static_cast<u32>(-1);
}

u32 Rucksack::GetEmptyItemSlotCount() const
{
    u32 count = 0;

    RucksackItem const * begin = items.begin();
    RucksackItem const * end = items.end();

    for (RucksackItem const * it = begin; it != end; ++it)
    {
        if (it->IsEmpty())
            count++;
    }

    return count;
}

u32 Rucksack::GetAmountOfFood(u32 food_id) const
{
    u32 count = 0;

    RucksackItem const * begin = items.begin();
    RucksackItem const * end = items.end();

    for (RucksackItem const * it = begin; it != end; ++it)
    {
        if (!it->IsEmpty() && it->GetKind() == RucksackItem::KIND_FOOD && it->GetFood().GetId() == food_id)
            count++;
    }

    return count;
}

u32 Rucksack::GetAmountOfArticles(u32 article_id) const
{
    u32 count = 0;

    RucksackItem const * begin = items.begin();
    RucksackItem const * end = items.end();

    for (RucksackItem const * it = begin; it != end; ++it)
    {
        if (!it->IsEmpty() && it->GetKind() == RucksackItem::KIND_ARTICLE && it->GetArticle().GetId() == article_id)
            count++;
    }

    return count;
}

ToolStack const & Rucksack::GetToolAt(u32 idx) const
{
    return tools[idx];
}

bool Rucksack::HasNoTools() const
{
    ToolStack const * begin = tools.begin();
    ToolStack const * end = tools.end();

    for (ToolStack const * it = begin; it != end; ++it)
    {
        if (!it->IsEmpty())
            return false;
    }

    return true;
}

u32 Rucksack::GetFirstFreeToolSlot() const
{
    u32 idx = 0;

    ToolStack const * begin = tools.begin();
    ToolStack const * end = tools.end();

    for (ToolStack const * it = begin; it != end; ++it, ++idx)
    {
        if (it->IsEmpty())
            return idx;
    }

    return static_cast<u32>(-1);
}

u32 Rucksack::GetLastFreeToolSlot() const
{
    typedef FixedVec<ToolStack, 8>::const_reverse_iterator It;

    int idx = tools.size() - 1;

    // TODO: those are probably not dummies but rather space for the begin() and end() iterators that got copied

    It dummy_a, end = tools.rend();
    It dummy_b, it = tools.rbegin();

    for (; it != end; ++it, --idx)
    {
        if (it->IsEmpty())
            return idx;
    }

    return static_cast<u32>(-1);
}

u32 Rucksack::GetFirstSlotWithTool(u32 tool_id) const
{
    u32 idx = 0;

    ToolStack const * begin = tools.begin();
    ToolStack const * end = tools.end();

    for (ToolStack const * it = begin; it != end; ++it, ++idx)
    {
        if (!it->IsEmpty() && it->GetTool().GetId() == tool_id)
            return idx;
    }

    return static_cast<u32>(-1);
}

u32 Rucksack::GetAvailableSpaceForTool(u32 tool_id) const
{
    u32 available = 0;

    ToolStack const * begin = tools.begin();
    ToolStack const * end = tools.end();

    for (ToolStack const * it = begin; it != end; ++it)
    {
        if (it->IsEmpty())
        {
            available += ToolStack::MAX_AMOUNT;
        }
        else if (it->GetTool().GetId() == tool_id)
        {
            available += ToolStack::MAX_AMOUNT - it->GetAmount();
        }
    }

    return available;
}

u32 Rucksack::GetAmountOfTool(u32 tool_id) const
{
    u32 count = 0;

    ToolStack const * begin = tools.begin();
    ToolStack const * end = tools.end();

    for (ToolStack const * it = begin; it != end; ++it)
    {
        if (!it->IsEmpty() && it->GetTool().GetId() == tool_id)
        {
            count += it->GetAmount();
        }
    }

    return count;
}

#if defined(NONMATCHING) && NONMATCHING != 0

void Rucksack::Upgrade()
{
    u32 upgrade_level = GetUpgradeLevel();

    if (upgrade_level < 2)
    {
        ++upgrade_level;

        u32 new_size = 2 << upgrade_level;

        items.resize(new_size, RucksackItem());
        tools.resize(new_size, ToolStack());
    }
}

#else

typedef struct
{
  u32 count;
  RucksackItem data[8];
} V32;
inline static RucksackItem *begin32(V32 *v)
{
  return v->data;
}

typedef ToolStack Item2;
typedef struct
{
  u32 count;
  Item2 data[8];
} V16;
inline static Item2 *begin16(V16 *v)
{
  return v->data;
}

inline static RucksackItem *ucopy32(RucksackItem *first, RucksackItem *last, RucksackItem *result)
{
  while (first != last)
  {
    if (result)
    {
      *result = *first;
    }
    first++;
    result++;
  }
  return result;
}

inline static void ufill32(RucksackItem *first, u32 n, RucksackItem *x)
{
  while (n)
  {
    *first = *x;
    n--;
    first++;
  }
}

inline static void ffill32(RucksackItem *first, RucksackItem *last, RucksackItem *x)
{
  while (first != last)
  {
    *first = *x;
    first++;
  }
}

inline static void resize32(V32 *v, u32 desired, RucksackItem *value)
{
  RucksackItem *last; RucksackItem *pos; RucksackItem *src; RucksackItem *dst; RucksackItem *tail; u32 n; u32 after;  i32 diff;
  if (desired < v->count)
  {
    {RucksackItem *end,*it,*first,*last;u32 chk;first=begin32(v)+desired;last=v->data+v->count;chk=0;end=last;it=first;if(*(u8*)&chk){do{*it++=*first++;}while(it!=end);}
if(it!=end)do it++;while(it!=end);
it=first;end=last;do{do{v->count -= end - it;}while(0);}while(0);}
  }
  else
  {
    n = desired - v->count;
    pos = v->data + v->count;
    if ((n != 0) && ((8 - v->count) >= n))
    {
      after = v->count - (pos - begin32(v));
      last = v->data + v->count;
      if (after > n)
      {
        tail = last - n;
        ucopy32(tail, last, last);
        do{do{do{do{v->count += n;}while(0);}while(0);}while(0);}while(0);
        src = tail;
        diff = src - pos;
        while (diff > 0) { last--; src--; dst = last; *dst = *src; diff--; }
        ufill32(pos, n, value);
      }
      else
      {
        n -= after;
        {u32 kk = n; RucksackItem *d = last; while (kk) { if (d) { *d = *value; } kk--; d++; }}
        v->count += n;
        ucopy32(pos, last, last + n);
        v->count += after;
        ffill32(pos, last, value);
      }
    }
  }
}

inline static Item2 *ucopy16(Item2 *first, Item2 *last, Item2 *result)
{
  while (first != last)
  {
    if (result)
    {
      memcpy(result, first, 2);
    }
    first++;
    result++;
  }
  return result;
}

inline static void ufill16(Item2 *first, u32 n, Item2 *x)
{
  while (n)
  {
    memcpy(first, x, 2);
    n--;
    first++;
  }
}

inline static void resize16(V16 *v, u32 desired, Item2 *value)
{

  Item2 *last;
  Item2 *pos;
  Item2 *src;
  Item2 *dst;
  Item2 *tail;
  u32 n;
  u32 after;
  u32 k;

  i32 diff;
  if (desired < v->count)
  {
    {Item2 *end,*it,*first,*last;u32 chk;first=begin16(v)+desired;last=v->data+v->count;chk=0;end=last;it=first;if(*(u8*)&chk){do{*it++=*first++;}while(it!=end);}
if(it!=end)do it++;while(it!=end);
it=first;end=last;v->count -= end - it;}
  }
  else
  {
    n = desired - v->count;
    pos = v->data + v->count;
    if ((n != 0) && ((8 - v->count) >= n))
    {
      after = v->count - (pos - begin16(v));
      last = v->data + v->count;
      if (after > n)
      {
        tail = last - n;
        ucopy16(tail, last, last);

        v->count += n;
        src = tail;
        diff = src - pos;
        while (diff > 0)
        {
          last--;
          src--;
          dst = last;
          memcpy(dst, src, 2);
          diff--;
        }

        ufill16(pos, n, value);

      }
      else
      {
        n -= after;
        k = n;
        dst = last;
        while (k)
        {
          if (dst)
          {
            memcpy(dst, value, 2);
          }
          k--;
          dst++;
        }

        v->count += n;
        ucopy16(pos, last, last + n);

        v->count += after;
        dst = pos;
        while (dst != last)
        {
          memcpy(dst, value, 2);
          dst++;
        }

      }
    }
  }
}

void Rucksack::Upgrade()
{
  u8 *p=(u8 *)this;
  u32 temp;
  Item2 *new_var;
  Item2 *ptr;
  u32 level;
  u32 count;
  level = GetUpgradeLevel();
  if (level > 1)
  {
    return;
  }
  count = 2 << (level + 1);

  new_var = (Item2 *) (((u8 *) (&temp)) + ((u32)(u16)level >> 16));
  new_var = (Item2 *) (&temp);
  new (&temp) RucksackItem();

  do
  {
    resize32((V32 *) p, count, (RucksackItem *)&temp);
  }
  while (0);
  new (&temp) ToolStack();
  ptr = new_var;
  resize16((V16 *) (p + sizeof(items)), count, ptr);
}

#endif // NONMATCHING

RucksackItem & Rucksack::GetItemAt(u32 idx)
{
    return items[idx];
}

RucksackItem Rucksack::ExtractItemAt(u32 idx)
{
    if (!items[idx].IsEmpty())
    {
        RucksackItem result(items[idx]);
        items[idx] = RucksackItem();
        return result;
    }

    return RucksackItem();
}

RucksackItem Rucksack::CycleItemBack(RucksackItem item)
{
    return items.push_back(item);
}

RucksackItem Rucksack::CycleItemFront(RucksackItem item)
{
    return items.push_front(item);
}

u32 Rucksack::AddAmountOfFood(u32 food_id, u32 amount)
{
    typedef FixedVec<RucksackItem, 8>::iterator It;

    if ((int)food_id >= FOOD_NONE)
        return amount;

    It begin = items.begin();
    It end = items.end();

    for (It it = begin; amount > 0 && it != end; ++it)
    {
        if (it->IsEmpty())
        {
            *it = RucksackItem(Food(food_id));
            amount--;
        }
    }

    return amount;
}

u32 Rucksack::AddAmountOfArticle(u32 article_id, u32 amount)
{
    typedef FixedVec<RucksackItem, 8>::iterator It;

    if ((int)article_id >= ARTICLE_NONE)
        return amount;

    It begin = items.begin();
    It end = items.end();

    for (It it = begin; amount > 0 && it != end; ++it)
    {
        if (it->IsEmpty())
        {
            *it = RucksackItem(Article(article_id));
            amount--;
        }
    }

    return amount;
}

ToolStack & Rucksack::GetToolAt(u32 idx)
{
    return tools[idx];
}

ToolStack Rucksack::ExtractToolAt(u32 idx)
{
    if (!tools[idx].IsEmpty())
    {
        ToolStack result(tools[idx]);
        tools[idx] = ToolStack();
        return result;
    }

    return ToolStack();
}

ToolStack Rucksack::CycleToolBack(ToolStack tool_stack)
{
    return tools.push_back(tool_stack);
}

ToolStack Rucksack::CycleToolFront(ToolStack tool_stack)
{
    return tools.push_front(tool_stack);
}

u32 Rucksack::AddAmountOfTool(u32 tool_id, u32 amount)
{
    typedef FixedVec<ToolStack, 8>::iterator It;

    if ((int)tool_id >= TOOL_NONE)
        return amount;

    It begin = tools.begin();
    It end = tools.end();

    for (ToolStack * it = begin; amount > 0 && it != end; ++it)
    {
        if (it->IsEmpty())
        {
            u32 added = std::min<u32>(amount, ToolStack::MAX_AMOUNT);
            *it = ToolStack(Tool(tool_id), added);
            amount -= added;
        }
        else if (it->GetTool().GetId() == tool_id)
        {
            u32 added = std::min<u32>(amount, ToolStack::MAX_AMOUNT - it->GetAmount());
            it->AddAmount(added);
            amount -= added;
        }
    }

    return amount;
}
