# 简易莫洛托夫

**稀有度：** 蓝 · 差可之具　**来源：** [Skadi](../pack-skadi.md#%E7%AE%80%E6%98%93%E8%8E%AB%E6%B4%9B%E6%89%98%E5%A4%AB)

[← 返回道具大全](../index.md)

副手拿着空火柴盒时使用，较高速地丢出，在地上留下一片火焰区域。

- 使用耗时 1 秒。
- 副手不是空火柴盒时不会消耗，瓶子会回到手中。
- 区域持续 10 秒，初始半径 3 格并逐渐扩大。
- 范围内的玩家受到火焰伤害。游戏内说明为每秒 1.5 点；数据包对带该区域效果的玩家每刻结算 1.5 点，实际频率待确认。
- 附带「灼伤」：每次受伤都会额外附加伤害，见[伤害与异常状态](../../damage.md)。
- 丢出后原地留下线索物品「破碎的试剂瓶」。

## 获取途径

当前页面记录：由火柴、无水乙醇、针线包各 1 无序合成，见[合成表](../recipes.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 合成 | [合成表](../recipes.md) | — | 1 | — | 由火柴、无水乙醇、针线包各 1 无序合成，见[合成表](../recipes.md)。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:gunpowder`，`item_model` 为 `manosaba:simple_molotov`，最大堆叠 1，`custom_data` 为 `simple_molotov:1b`，`consumable` 耗时 1 s。物品自身的 `potion_contents.custom_color` 是 8647167，与投出的实体无关。
- 使用后由 `advancement/simple_molotov.json` 调用 `effection/common/simple_molotov/simple_molotov_used.mcfunction`：副手为空火柴盒时投出 `lingering_potion`（`HasVisualFire`、`custom_color` 8647165、初速度 0.0025，乙醇为 0.0006）；条件不成立时重新给予本道具。
- `props_tick` 按颜色 8647165 调用 `effection/common/simple_molotov/simple_molotov_cloud_replace.mcfunction`：生成半径 3、每刻增长 0.008、持续 200 刻、粒子为 `flame` 的区域效果云，云自带 `unluck` 等级 102、持续 2 刻的效果条目，并留下「破碎的试剂瓶」。
- 伤害结算与乙醇共用 `props_tick` 里对 `unluck` 等级 102 的 `in_fire` 1.5 点判定。
- 合成：`datapacks/manosaba/data/props_skadi/recipe/simple_molotov.json`
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/blue/simple_molotov.mcfunction`
```

[← 返回道具大全](../index.md)
