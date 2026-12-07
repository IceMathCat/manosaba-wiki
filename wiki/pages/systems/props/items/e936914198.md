# 扫帚

**稀有度：** 绿 · 堪用之品　**来源：** [通用道具](../common.md#%E6%89%AB%E5%B8%9A)

[← 返回道具大全](../index.md)

30% 概率获得 8 秒速度 III。

- 使用耗时 1 s。
- 手持时实体交互距离 +1。
- 耐久 8 点，每次使用损耗 1 点。耗尽后散架，返还扫帚头与扫帚棍。
- 游戏内说明为「可合成：稻草人(1/2)（需要两个本道具以合成）」；稻草人的配方材料是骨头，扫帚可以直接当材料。

## 获取途径

当前页面记录：物资点（杂物间·中档、焚烧室（中档，100 级时全池））；由扫帚棍与扫帚头合成，见[合成表](../recipes.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 杂物间·中档 | 11.11% | 1 | 11.11% | — |
| 物资点 | 焚烧室·中档 | 11.11% | 1 | 11.11% | — |
| 合成 | [合成表](../recipes.md) | — | 1 | — | 物资点（杂物间·中档、焚烧室（中档，100 级时全池））；由扫帚棍与扫帚头合成，见[合成表](../recipes.md)。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品本体 `minecraft:bone`，`consumable.on_consume_effects` 以 0.3 的概率给予 160 tick 速度（amplifier 2）。
- 重新给予：`asks/common/broom` 把当前 `damage` 加 1 后由 `regive/common/broom/give_broom` 重发；`TempDamage` 达到 8 时调用 `broom_fall_apart`，给予扫帚头与扫帚棍。
- 交互距离：`regive/common/broom/main_broom.mcfunction` 与 `off_broom.mcfunction` 的重发版本带 `entity_interaction_range` +1，最初的给予函数没有这一条。
- 配方：`datapacks/manosaba/data/props_tiroaw/recipe/broom.json`、`datapacks/manosaba/data/props_tiroaw/recipe/scarecrow.json`
- 给予函数：`datapacks/manosaba/data/props/function/give/common/broom/broom.mcfunction`
```

[← 返回道具大全](../index.md)
