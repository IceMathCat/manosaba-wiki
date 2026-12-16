# 烧火棍

**稀有度：** 紫 · 难遇之珍　**来源：** [Skadi](../pack-skadi.md#%E7%83%A7%E7%81%AB%E6%A3%8D)

[← 返回道具大全](../index.md)

钝拙近战，1.2 伤害、1.6 攻速，附魔附火 V。

- 攻击伤害 1.2、攻击速度 1.6、攻击距离 3.0 格。
- 最大耐久 16
- 其一端在炉火中烧至红热，宛若朝阳。
- 很遗憾，它并不能用来止血...

## 获取途径

当前页面记录：场景里的武器点位，消耗 3 点武器点数，见[武器](../../weapons.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 武器点位 | [武器点位](../../weapons.md) | — | 1 | — | 场景里的武器点位，消耗 3 点武器点数，见[武器](../../weapons.md)。 |

单次概率：物资点指一次抽取命中该组一个槽位的概率；每次搜索抽 2–4 件（万圣惊魂夜 6–8 件），每件独立选择普通池（84%）或稀有池（16%）。任务奖励指该任务奖励桶的一次槽位抽取。数量指同一来源里同概率的槽位数或奖励槽数；合计概率 = 单次概率 × 数量，物资点即一次搜索的期望件数。任务奖励概率来自 1.12 参考数据；物品页只列普通对局的物资点，万圣惊魂夜池见[按获取途径查道具](../by-source.md#万圣惊魂夜物资点)。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:blaze_rod`，`item_model` 为 `manosaba:burn_stick`，`item_name` 为 `weapon`，`max_stack_size` 为 1，`max_damage` 为 16，初始 `damage` 为 0。
- 附魔：`enchantment_skadi:ablaze` 5 级。
- 带 `attribute_modifiers` 组件，并用 `tooltip_display` 隐藏属性提示。
- 武器点位版本：`datapacks/manosaba/data/manosaba/function/weapon/main/summon/burnstick/burnstick_all.mcfunction`（消耗 3 点）。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/purple/burn_stick.mcfunction`。
```

[← 返回道具大全](../index.md)
