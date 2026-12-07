# 医疗包

**稀有度：** 蓝 · 差可之具　**来源：** [Tiroaw](../pack-tiroaw.md#%E5%8C%BB%E7%96%97%E5%8C%85)

[← 返回道具大全](../index.md)

恢复 8 点生命值并清除出血。

- 使用耗时 3 秒。
- 游戏内说明：「立刻恢复8点生命值」。
- 同时清除瞬间伤害、中毒与凋零状态。
- 没有出血时也会消耗并恢复生命值，只是不处理出血。
- 大出血提示「『大出血』 未见好转」，需要加压止血带；其余出血等级全部治愈。

## 获取途径

当前页面记录：物资点（医务室·高档、杂物间·高档）；任务奖励（探索 1「庭中漫步」，仅共犯、魔女；探索 13「午间小憩-5」，仅预备魔女）；合成（3 个绷带、1 个针线包、1 个解毒剂）。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 杂物间·高档 | 11.11% | 1 | 11.11% | — |
| 物资点 | 医务室·高档 | 11.11% | ×3 | 33.33% | — |
| 替补 | 医务室·高档 | — | 1 | — | 「冰上梅露露的遗物」被搜走后该格换成 |
| 任务奖励 | 探索 1「庭中漫步」 | 6.67% | 1 | 6.67% | 身份：预备魔女；奖励桶：中庭 |
| 任务奖励 | 探索 1「庭中漫步」 | 6.67% | 1 | 6.67% | 身份：共犯 / 魔女；奖励桶：中庭 |
| 合成 | [合成表](../recipes.md) | — | 1 | — | 物资点（医务室·高档、杂物间·高档）；任务奖励（探索 1「庭中漫步」，仅共犯、魔女；探索 13「午间小憩-5」，仅预备魔女）；合成（3 个绷带、1 个针线包、1 个解毒剂）。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:gray_shulker_box`，`custom_data` 为 `medicine:2`，最大堆叠 4。
- `consumable` 的 `on_consume_effects` 施加 `regeneration` 8 刻、amplifier 5（生命恢复 VI），每刻回复 1 点，共 8 点，与游戏内说明一致；并移除 `instant_damage`、`poison`、`wither`。
- `advancement/medical_kit.json` 调用 `effection/medical_props/medical_kit.mcfunction`，`bleed_degree` 为 4 时提示，其余调用 `damage:damages/bleed_damage/bleed_clear`。
- 合成表：`datapacks/manosaba/data/props_tiroaw/recipe/medical_kit.json`
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/common/blue/medical_kit.mcfunction`
```

[← 返回道具大全](../index.md)
