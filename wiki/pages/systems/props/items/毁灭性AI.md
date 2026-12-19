# 毁灭性AI

**稀有度：** 红 · 传世之作　**来源：** [Skadi](../pack-skadi.md#%E6%AF%81%E7%81%AD%E6%80%A7AI)

[← 返回道具大全](../index.md)

锐利近战，3.5 伤害、1.6 攻速，附魔锐利 V、易碎 I。

- 攻击伤害 3.5、攻击速度 1.6、攻击距离 3.0 格。
- 耐久耗尽后会留下电子垃圾线索。
- 最大耐久 9
- 它卸下了所有跟帮助人类有关的模块。
- 剑刃由内存条和固态硬盘重组而成，十分锋利。
- 逆模因圣剑（雾。

## 获取途径

当前页面记录：由[创造性AI](./%E5%88%9B%E9%80%A0%E6%80%A7AI.md)第 8 次使用后损毁并变成。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 其他 | — | — | 1 | — | 由[创造性AI](./%E5%88%9B%E9%80%A0%E6%80%A7AI.md)第 8 次使用后损毁并变成。 |

单次概率：物资点指一次抽取命中该组一个槽位的概率；每次搜索抽 2–4 件（万圣惊魂夜 6–8 件），每件独立选择普通池（84%）或稀有池（16%）。任务奖励指该任务奖励桶的一次槽位抽取。数量指同一来源里同概率的槽位数或奖励槽数；合计概率 = 单次概率 × 数量，物资点即一次搜索的期望件数。任务奖励概率来自 1.12 参考数据；物品页只列普通对局的物资点，万圣惊魂夜池见[按获取途径查道具](../by-source.md#万圣惊魂夜物资点)。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:netherite_sword`，`item_model` 为 `manosaba:destructive_ai`，`item_name` 为 `（未设置）`，实际发放版本的 `max_damage` 为 9（`regive/common/destructive_ai/mainhand.mcfunction` L8、L19；`offhand` 同为 9）。
- 附魔：`enchantment_skadi:sharp` 5 级、`enchantment_skadi:fragile` 1 级。
- 带 `attribute_modifiers` 组件，并用 `tooltip_display` 隐藏属性提示。
- 实际发放：创造性AI第 8 次触发 `effection/common/creative_ai/creative_ai_destroy.mcfunction` L7–8，按手位调度 `regive/common/destructive_ai/mainhand` 或 `offhand`。
- `give/common/red/destructive_ai.mcfunction` 另定义一个 `max_damage=14` 的版本，但新快照中没有文件调用它，不是实际获得路径。
```

[← 返回道具大全](../index.md)
