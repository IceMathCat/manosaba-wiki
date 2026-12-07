# 未知的药水

**稀有度：** 蓝 · 差可之具　**来源：** [通用道具](../common.md#%E6%9C%AA%E7%9F%A5%E7%9A%84%E8%8D%AF%E6%B0%B4)

[← 返回道具大全](../index.md)

游戏内标注为「主动药物」。八种名称与外观完全相同的药水。

- 使用耗时 1.6 s，使用后即消耗。
- 游戏内说明的效果行统一显示为「？？？」，物品栏里无法分辨种类。
- 游戏内说明为「不知谁人遗留的药水，并没有标注是什么药」。

| 实际效果 | 持续时间 |
|---|---|
| 直接死亡 | — |
| 瞬间治疗 | — |
| 反胃 | 20 s |
| 隐身 | 15 s |
| 失明 | 8 s |
| 中毒 III | 5 s |
| 生命提升 II | 无时限 |
| 饱和 | 0.4 s |

## 获取途径

当前页面记录：物资点（医务室·低档、医务室·中档、医务室·高档）。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 医务室·低档 | 11.11% | ×3 | 33.33% | — |
| 物资点 | 医务室·中档 | 11.11% | ×3 | 33.33% | — |
| 物资点 | 医务室·高档 | 11.11% | ×2 | 22.22% | — |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 八种药水：`datapacks/manosaba/data/props/function/give/common/potion/` 下的 `damage_potion`（`custom_data.potion` 1，进度 `props:damage_potion` 执行 kill）、`treatment_potion`（2，`props:treatment_potion` 给予瞬间治疗）、`nausea_potion`（3，400 tick）、`invisibility_potion`（4，300 tick）、`blindness_potion`（5，160 tick）、`poison_potion`（6，100 tick，amplifier 2）、`health_boost_potion`（7，amplifier 1，`duration:-1`）、`saturation_potion`（8，8 tick）。
- 3 至 8 号的效果写在物品的 `consumable.on_consume_effects` 里；`potion_contents.custom_color` 固定为 8843518 且 `tooltip_display` 隐藏 `potion_contents`。
- 给予函数：`datapacks/manosaba/data/props/function/give/common/potion/` 下的八个 `.mcfunction`；使用音效 `entity.witch.drink`。
```

[← 返回道具大全](../index.md)
