# 凿刻刀

**稀有度：** 绿 · 堪用之品　**来源：** [Myc](../pack-myc.md#%E5%87%BF%E5%88%BB%E5%88%80)

[← 返回道具大全](../index.md)

锐利近战，攻击伤害 3.0、攻击速度 2.5、攻击距离 1.5 格。

- 其他武器的攻击距离是 3.0 格，这把刀只有 1.5 格。
- 耐久 6 点，每次攻击消耗 1 点。耐久只剩 1 点时变为线索物品「损坏的凿刻刀」，所以能攻击 5 次。
- 游戏内说明：「画室中用于石膏雕塑的凿刻刀，前端锋利。」

## 获取途径

当前页面记录：场景里的武器点位，消耗 1 点武器点数，见[武器](../../weapons.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 武器点位 | [武器点位](../../weapons.md) | — | 1 | — | 场景里的武器点位，消耗 1 点武器点数，见[武器](../../weapons.md)。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `feather`，`item_model` 为 `manosaba:chisel`，`custom_data` 为 `sharp:1b`，`item_name` 为 `weapon`。
- `weapon` 组件只有 `item_damage_per_attack:1`；`max_damage` 为 6。
- 主手属性：攻击伤害 +2、攻击速度 -1.5、实体交互距离 -1.5。
- 损坏替换：`function/break_test.mcfunction` 在 `damage=5` 时调用 `props_myc:break_give/chisel_break`。
- 武器点位版本定义在 `datapacks/manosaba/data/manosaba/function/weapon/main/summon/chisel/chisel_all.mcfunction`。
- 给予函数：`datapacks/manosaba/data/props_myc/function/give/common/green/chisel.mcfunction`
```

[← 返回道具大全](../index.md)
