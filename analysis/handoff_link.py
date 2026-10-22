p = r'D:\Gba\recon\HANDOFF.md'
s = open(p, encoding='utf-8').read()

# 头部指针
s = s.replace("""> **下次开工从这里开始**：
> - 主线续做 → **§10-C5**（通用「只迁 .text」工具已就绪，42/64 已迁移；
>   下一步用 `eval_textonly.py` + `batch_textonly.py` 扫剩下的 22 个）
> - 文本线 → **§14.1**（修 mapping；码表本身已解决，见 **§13**）""",
"""> **下次开工从这里开始**：
> - 剩余 9 个 object 的**完整分析** → **`recon/REMAINING_9.md`**
>   （5 个是数据块、不建议再迁；4 个是代码差异，逐个给了入口和已试过的方法）
> - 文本线 → **§14.1**（修 mapping；码表本身已解决，见 **§13**）""")

# §10 开头加指引
s = s.replace("## 10. 剩余 9 个 object（2026-10-22 21:00 更新）",
"""> **详细分析见 `recon/REMAINING_9.md`**：那 9 个里 **5 个是数据块**
> （开头同构、中后段整体换掉，整块迁移不可能），**4 个是代码差异**
> （`barn` / `new` / `field` / `intro_scene`），每个都有证据和下一步建议。

## 10. 剩余 9 个 object（2026-10-22 21:00 更新）""")
open(p, 'w', encoding='utf-8', newline='\n').write(s)
print('ok')
