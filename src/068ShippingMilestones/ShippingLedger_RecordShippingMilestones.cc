/* HMcn semantic names: generated ABI aliases */
#define ShippingLedger_RecordShippingMilestones func_0801F6B8

/* ShippingLedger_RecordShippingMilestones —— 一次“发货”的记账 + 里程碑事件触发
 *
 * ABI 名: func_0801F6B8（对应美版 sub_0801F938）。
 * 参数:  scene —— 场景状态指针
 *        item  —— 刚放进发货箱的产品（实际是 Product*，这里按 i32 传）
 *
 * 这个函数不是 ShippingBin 的成员，而是“场景侧”的调用者：
 * 它从场景数据里取出 ShippingBin（scene 数据的 +0x54），再用 ShippingBin 的成员函数
 * 记账 / 查账。
 *
 * ── 涉及的子结构：都在 *(u8 **)(scene + 0x1038) 指向的“场景数据”里 ─────────────
 *   +0x54   ShippingBin 对象（发货账本 / 出货统计，见 shipping_bin.hh）
 *             +0x00  u32 value_shipped              累计出货额（封顶 1,000,000,000）
 *             +0x04  StatEnt product_stats[103]     每个产品一条 4 字节记录：
 *                      bit0-30 = amount_shipped   该产品累计发货件数（封顶 1e9）
 *                      bit31   = display_enabled  “发过货”（IsDisplayEnabled）
 *   +0x2192 2-bit 奖励标志：全集齐奖励事件 834 的“已领过”标志（本函数只读）
 *
 * ── 流程 ──────────────────────────────────────────────────────────────────
 *   1. itemId = Product::GetId()                          产品 -> 产品 id（NUM_PRODUCTS=103）
 *   2. oldTotal = IsDisplayEnabled(itemId) ? GetAmountShipped(itemId) : 0   记账前的累计件数
 *   3. ShippingBin::Ship(product)                         记账（件数 +1、出货额累加）
 *   4. newTotal = GetAmountShipped(itemId)                记账后的累计件数
 *   5. 若 oldTotal < newTotal，且 newTotal 恰好等于
 *      10^4 / 10^5 / 10^6 / 10^7 / 10^8 / 10^9，
 *      则分别触发脚本事件 828 / 829 / 830 / 831 / 832 / 833，参数 = itemId
 *   6. 若奖励标志 == 0 且 ShippingBin::HasShippedOneOfEachProduct()
 *      （103 个产品全部发过货且件数非 0），则触发脚本事件 834，参数 = 奖励标志（此时为 0）
 *
 * ── 事件派发方式 ──────────────────────────────────────────────────────────
 *   事件参数写成 2 元素的数组 t = { 事件号, 参数 }；
 *   事件分发函数指针从 *(u32 *)scene + 0x140 取出（*f）；
 *   _call_via_r3(scene, t, 1, *f) 是 "bx r3" 跳板，等价于调用 (*f)(scene, t, 1)。
 *
 * 注:
 *   - 累计件数单调递增，所以每个里程碑关口只会命中一次（switch 是精确相等匹配）。
 *   - 事件 834 的“只触发一次”靠 +0x2192 的 2-bit 标志；本函数并不置位它，
 *     置位应发生在事件 834 的脚本 / 事件分发处理里。
 */

#include "prelude.h"
#include "shipping_bin.hh"  /* ShippingBin / Product 的 C++ 声明 */

extern "C" {
i32 _call_via_r3(void *, void *, i32, i32); /* asm/call_via.s 的 `bx r3` 跳板：调用第 4 参数指向的函数 */
}

/* 把 {事件号, 参数} 填进 t[] */
static inline void Set(i32 *q, i32 a, i32 b)
{
    q[0] = a;
    q[1] = b;
}

extern "C" void ShippingLedger_RecordShippingMilestones(u8 *scene, i32 item)
{
    ShippingBin *ledger;
    i32 itemId;
    u32 oldTotal, newTotal;
    i32 rewardFlags;

    ledger = (ShippingBin *)(*(u8 **)(scene + 0x1038) + 0x54);   /* 发货账本（ShippingBin） */

    itemId = ((Product *)item)->GetId();                /* 产品 id */
    if ((u8)ledger->IsDisplayEnabled(itemId))           /* 以前发过货？ */
        oldTotal = ledger->GetAmountShipped(itemId);
    else
        oldTotal = 0;

    ledger->Ship(*(Product *)item);                     /* 记一次发货 */
    newTotal = ledger->GetAmountShipped(itemId);        /* 记完后的累计件数 */

    if (oldTotal < newTotal)
    {
        switch (newTotal)
        {
        case 10000:                             /* 10^4 → 事件 828 */
            {
                i32 t[2];
                i32 *q;
                i32 *f;
                f = (i32 *)(*(u32 *)scene + 0x140);
                q = t;
                Set(q, 828, itemId);
                _call_via_r3(scene, q, 1, *f);
                break;
            }
        case 100000:                            /* 10^5 → 事件 829 */
            {
                i32 t[2];
                i32 *q;
                i32 *f;
                f = (i32 *)(*(u32 *)scene + 0x140);
                q = t;
                Set(q, 829, itemId);
                _call_via_r3(scene, q, 1, *f);
                break;
            }
        case 1000000:                           /* 10^6 → 事件 830 */
            {
                i32 t[2];
                i32 *q;
                i32 *f;
                f = (i32 *)(*(u32 *)scene + 0x140);
                q = t;
                Set(q, 830, itemId);
                _call_via_r3(scene, q, 1, *f);
                break;
            }
        case 10000000:                          /* 10^7 → 事件 831 */
            {
                i32 t[2];
                i32 *q;
                i32 *f;
                f = (i32 *)(*(u32 *)scene + 0x140);
                q = t;
                Set(q, 831, itemId);
                _call_via_r3(scene, q, 1, *f);
                break;
            }
        case 100000000:                         /* 10^8 → 事件 832 */
            {
                i32 t[2];
                i32 *q;
                i32 *f;
                f = (i32 *)(*(u32 *)scene + 0x140);
                q = t;
                Set(q, 832, itemId);
                _call_via_r3(scene, q, 1, *f);
                break;
            }
        case 1000000000:                        /* 10^9 → 事件 833 */
            {
                i32 t[2];
                i32 *q;
                i32 *f;
                f = (i32 *)(*(u32 *)scene + 0x140);
                q = t;
                Set(q, 833, itemId);
                _call_via_r3(scene, q, 1, *f);
                break;
            }
        }
    }

    rewardFlags = (*(u8 **)(scene + 0x1038))[0x2192] & 3;   /* 全集齐奖励标志 */
    if (rewardFlags == 0 && (u8)ledger->HasShippedOneOfEachProduct())
    {
        /* 103 个产品全发过货，且奖励还没领过 → 事件 834 */
        i32 t[2];
        i32 *q;
        i32 *f;
        f = (i32 *)(*(u32 *)scene + 0x140);
        q = t;
        Set(q, 834, rewardFlags);
        _call_via_r3(scene, q, 1, *f);
    }
}
