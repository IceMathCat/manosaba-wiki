# 筋骨缩注射剂

**稀有度：** 橙 · 瑰稀之奇　**来源：** [Myc](../pack-myc.md#%E7%AD%8B%E9%AA%A8%E7%BC%A9%E6%B3%A8%E5%B0%84%E5%89%82)

[← 返回道具大全](../index.md)

长按 0.5 秒使用，30 秒内体型缩小到 0.4 倍。

- 效果结束后恢复原体型，并获得 3 秒缓慢 II、6 秒反胃 II、4 秒黑暗 III、4 秒失明 III。
- 游戏内说明：「使用后30秒内体型大幅缩小」。
- 使用后变为线索物品「空的注射器」。

## 获取途径

当前页面记录：任务奖励（探索 7「阴森之地」，仅预备魔女、共犯、杀意魔女）。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 任务奖励 | 探索 7「阴森之地」 | 3.33% | 1 | 3.33% | 身份：杀意魔女；奖励桶：惩戒室 |
| 任务奖励 | 探索 7「阴森之地」 | 3.33% | 1 | 3.33% | 身份：预备魔女；奖励桶：惩戒室 |
| 任务奖励 | 探索 7「阴森之地」 | 3.33% | 1 | 3.33% | 身份：共犯 / 魔女；奖励桶：惩戒室 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `ghast_tear`，`item_model` 为 `manosaba:syringe_red`，`custom_data` 为 `syringe_shrink:1b`，`consumable` 耗时 0.5 s，没有 `on_consume_effects`。
- 进度 `advancement/syringe_shrink.json` 调用 `effection/common/syringe_shrink/shrink_ask.mcfunction`：把 `syringeShrinkMinus` 置 30，`attribute @s scale base set 0.4`。
- `shrink_minus` 每秒减 1，剩 1 时调用 `shrink_timeout`：缓慢 3 s amplifier 1、反胃 6 s amplifier 1、黑暗 4 s amplifier 2、失明 4 s amplifier 2，并按 `player_scale` 恢复体型。
- 给予函数：`datapacks/manosaba/data/props_myc/function/give/common/gold/syringe_shrink.mcfunction`
```

[← 返回道具大全](../index.md)
