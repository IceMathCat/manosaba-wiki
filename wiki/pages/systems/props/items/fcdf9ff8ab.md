# 消防斧

**稀有度：** 紫 · 难遇之珍　**来源：** [Myc](../pack-myc.md#%E6%B6%88%E9%98%B2%E6%96%A7)

[← 返回道具大全](../index.md)

锐利近战，攻击伤害 6.0、攻击速度 0.7、攻击距离 3.0 格，命中后使目标 2 秒内无法举盾。

- 主手移动速度 -15%，游戏内说明没有显示这一项。
- 能攻击 9 次，之后变为线索物品「损坏的消防斧」。
- 游戏内说明：「有着厚重红漆的斧身，貌似被看守用于修剪作业...」

## 获取途径

当前页面记录：场景里的武器点位，消耗 3 点武器点数，见[武器](../../weapons.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 武器点位 | [武器点位](../../weapons.md) | — | 1 | — | 场景里的武器点位，消耗 3 点武器点数，见[武器](../../weapons.md)。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `feather`，`item_model` 为 `manosaba:fireaxe`，`custom_data` 为 `sharp:1b`，`item_name` 为 `weapon`。
- `weapon` 组件：`disable_blocking_for_seconds:2`、`item_damage_per_attack:1`；包内给予版本 `max_damage` 为 20。
- 主手属性：攻击伤害 +5、攻击速度 -3.3、移动速度 -0.015。
- 损坏替换：`function/break_test.mcfunction` 在 `damage=9` 时调用 `props_myc:break_give/fireaxe_break`。
- 武器点位版本在 `datapacks/manosaba/data/manosaba/function/weapon/main/summon/fireaxe/fireaxe_all.mcfunction`，`max_damage` 为 10，同样在 `damage=9` 时被替换，所以两个版本都是 9 次。
- 给予函数：`datapacks/manosaba/data/props_myc/function/give/common/purple/fireaxe.mcfunction`
```

[← 返回道具大全](../index.md)
