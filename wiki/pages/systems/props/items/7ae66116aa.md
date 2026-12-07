# 加压止血带

**稀有度：** 紫 · 难遇之珍　**来源：** [Tiroaw](../pack-tiroaw.md#%E5%8A%A0%E5%8E%8B%E6%AD%A2%E8%A1%80%E5%B8%A6)

[← 返回道具大全](../index.md)

止血并获得 30 秒抗性提升 II。

- 使用耗时 1 秒。
- 游戏内说明：「立刻止血，获得30秒抗性提升II」。
- 没有出血时也会消耗并获得抗性提升，只是不止血；有任何出血时全部治愈，包括大出血。

## 获取途径

当前页面记录：物资点（医务室·高档）；合成（3 个绷带加绳索）。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 医务室·高档 | 11.11% | 1 | 11.11% | — |
| 合成 | [合成表](../recipes.md) | — | 1 | — | 物资点（医务室·高档）；合成（3 个绷带加绳索）。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:black_shulker_box`，`custom_data` 为 `medicine:3`，最大堆叠 2。
- `consumable` 的 `on_consume_effects` 施加 `resistance` 600 刻、amplifier 1（抗性提升 II），与游戏内说明一致。
- `advancement/tourniquet.json` 调用 `effection/medical_props/tourniquet.mcfunction`，有出血时调用 `damage:damages/bleed_damage/bleed_clear`。
- 合成表：`datapacks/manosaba/data/props_tiroaw/recipe/tourniquet.json`
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/common/purple/tourniquet.mcfunction`
```

[← 返回道具大全](../index.md)
