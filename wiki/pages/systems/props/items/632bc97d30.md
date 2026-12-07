# 练习木剑

**稀有度：** 蓝 · 差可之具　**来源：** [Myc](../pack-myc.md#%E7%BB%83%E4%B9%A0%E6%9C%A8%E5%89%91)

[← 返回道具大全](../index.md)

钝拙近战，攻击伤害 4.5、攻击速度 1.6、攻击距离 3.0 格，命中后使目标 2 秒内无法举盾。

- 耐久 7 点，每次攻击消耗 1 点。耐久只剩 1 点时变为线索物品「折断的练习剑」，所以能攻击 6 次。
- 游戏内说明：「也许是曾经某位练习剑术的前辈留下的木剑，即使蒙尘也无法掩盖其漂亮的纹理。」

## 获取途径

当前页面记录：场景里的武器点位，消耗 2 点武器点数，见[武器](../../weapons.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 武器点位 | [武器点位](../../weapons.md) | — | 1 | — | 场景里的武器点位，消耗 2 点武器点数，见[武器](../../weapons.md)。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `copper_sword`，`item_model` 为 `manosaba:wooden_sword`，`custom_data` 为 `blunt:1b`，`item_name` 为 `weapon`。
- `weapon` 组件：`disable_blocking_for_seconds:2`、`item_damage_per_attack:1`；`max_damage` 为 7。
- 主手属性：攻击伤害 +3.5、攻击速度 -2.4。
- 损坏替换：`function/break_test.mcfunction` 在 `damage=6` 时调用 `props_myc:break_give/train_sword_break`。
- 武器点位版本定义在 `datapacks/manosaba/data/manosaba/function/weapon/main/summon/trainsword/trainsword_all.mcfunction`。
- 给予函数：`datapacks/manosaba/data/props_myc/function/give/common/blue/train_sword.mcfunction`
```

[← 返回道具大全](../index.md)
