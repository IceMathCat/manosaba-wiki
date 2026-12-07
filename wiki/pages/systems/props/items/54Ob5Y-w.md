# 烛台

**稀有度：** 绿 · 堪用之品　**来源：** [Myc](../pack-myc.md#%E7%83%9B%E5%8F%B0)

[← 返回道具大全](../index.md)

钝拙近战，攻击伤害 5.0、攻击速度 0.8、攻击距离 3.0 格，移动速度 -16%，命中后使目标 5 秒内无法举盾。

- 耐久 4 点，每次攻击消耗 1 点。耐久只剩 1 点时变为线索物品「损坏的烛台」，所以能攻击 3 次。
- 游戏内说明：「宅邸中四处可见的老式烛台，分量很沉，似乎还比较趁手。」

## 获取途径

当前页面记录：场景里的武器点位，烛台不参与随机，所有点位都会出现，消耗 1 点武器点数，见[武器](../../weapons.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 武器点位 | [武器点位](../../weapons.md) | — | 1 | — | 场景里的武器点位，烛台不参与随机，所有点位都会出现，消耗 1 点武器点数，见[武器](../../weapons.md)。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `blaze_rod`，`item_model` 为 `manosaba:candlestand`，`custom_data` 为 `blunt:1b`，`item_name` 为 `weapon`。
- `weapon` 组件：`disable_blocking_for_seconds:5`、`item_damage_per_attack:1`；`max_damage` 为 4。
- 主手属性：攻击伤害 +4、攻击速度 -3.2、移动速度 -0.016。
- 损坏替换：`function/break_test.mcfunction` 在 `damage=3` 时调用 `props_myc:break_give/candlestand_break`。
- 武器点位版本定义在 `datapacks/manosaba/data/manosaba/function/weapon/main/summon/candlestand/candlestand_all.mcfunction`。
- 给予函数：`datapacks/manosaba/data/props_myc/function/give/common/green/candlestand.mcfunction`
```

[← 返回道具大全](../index.md)
