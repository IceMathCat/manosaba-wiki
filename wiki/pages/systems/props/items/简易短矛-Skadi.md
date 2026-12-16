# 简易短矛

**稀有度：** 紫 · 难遇之珍　**来源：** [Skadi](../pack-skadi.md#%E7%AE%80%E6%98%93%E7%9F%AD%E7%9F%9B)

[← 返回道具大全](../index.md)

锐利近战，2.2 伤害、1.6 攻速，背刺 VIII。

- 攻击伤害 2.2、攻击速度 1.6、攻击距离 1.6 格。
- 最大耐久 4
- 一节断裂的栅栏，尖端尚且锋利。
- 它也许只能伤害信任你的人...

## 获取途径

当前页面记录：场景里的武器点位，消耗 3 点武器点数，见[武器](../../weapons.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 武器点位 | [武器点位](../../weapons.md) | — | 1 | — | 场景里的武器点位，消耗 3 点武器点数，见[武器](../../weapons.md)。 |

单次概率：物资点指一次抽取命中该组一个槽位的概率；每次搜索抽 2–4 件（万圣惊魂夜 6–8 件），每件独立选择普通池（84%）或稀有池（16%）。任务奖励指该任务奖励桶的一次槽位抽取。数量指同一来源里同概率的槽位数或奖励槽数；合计概率 = 单次概率 × 数量，物资点即一次搜索的期望件数。任务奖励概率来自 1.12 参考数据；物品页只列普通对局的物资点，万圣惊魂夜池见[按获取途径查道具](../by-source.md#万圣惊魂夜物资点)。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:breeze_rod`，`item_model` 为 `manosaba:simple_short_spear`，`item_name` 为 `weapon`，`max_stack_size` 为 1，`max_damage` 为 4，初始 `damage` 为 0。
- 附魔：`enchantment_skadi:backstabbing` 8 级、`enchantment_skadi:sharp` 3 级。
- 带 `attribute_modifiers` 组件，并用 `tooltip_display` 隐藏属性提示。
- 武器点位版本：`datapacks/manosaba/data/manosaba/function/weapon/main/summon/shortspear/shortspear_all.mcfunction`（消耗 3 点）。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/purple/simple_short_spear.mcfunction`。
```

[← 返回道具大全](../index.md)
