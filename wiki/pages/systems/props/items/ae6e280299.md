# 花盆

**稀有度：** 灰 · 厌恶之材　**来源：** [Myc](../pack-myc.md#%E8%8A%B1%E7%9B%86)

[← 返回道具大全](../index.md)

钝拙近战，攻击伤害 5.0、攻击速度 0.3、攻击距离 3.0 格，移动速度 -8%，命中后使目标 5 秒内无法举盾。

- 耐久 2 点，每次攻击消耗 1 点。耐久只剩 1 点时在脚下掉出线索物品「打碎的花盆」，所以只能攻击 1 次。
- 游戏内说明：「宅邸中精美的装饰花盆，较为沉重，但看起来十分易碎」。

## 获取途径

当前页面记录：物资点（会客厅·低档、杂物间·低档）。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 杂物间·低档 | 11.11% | ×2 | 22.22% | — |
| 物资点 | 会客厅·低档 | 11.11% | ×2 | 22.22% | — |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `feather`，`item_model` 为 `manosaba:flowerpot`，`custom_data` 为 `blunt:1b`。
- `weapon` 组件：`disable_blocking_for_seconds:5`、`item_damage_per_attack:1`；`max_damage` 为 2。
- 主手属性：攻击伤害 +4、攻击速度 -3.7、移动速度 -0.008。
- 没有 `item_name="weapon"`。
- 损坏替换：`function/break_test.mcfunction` 在 `damage=1` 时调用 `props_myc:break_give/flowerpot_break`，用 `clues:api/broken_item/broken_summon` 在脚下生成线索物品。
- 给予函数：`datapacks/manosaba/data/props_myc/function/give/common/white/flowerpot.mcfunction`
```

[← 返回道具大全](../index.md)
