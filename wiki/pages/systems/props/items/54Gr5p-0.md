# 火柴

**稀有度：** 蓝 · 差可之具　**来源：** [Skadi](../pack-skadi.md#%E7%81%AB%E6%9F%B4)

[← 返回道具大全](../index.md)

副手拿着空火柴盒时使用，丢出一根燃烧的火柴。

- 使用耗时 0.5 秒。
- 副手不是空火柴盒时不会消耗，火柴会回到手中。
- 燃烧的火柴对 1.5 格内的玩家造成 0.1 点火焰伤害，并点燃 1.5 格内的可燃物（酒精区域、简易炸药）。
- 附带「灼伤」：每次受伤都会额外附加伤害，见[伤害与异常状态](../../damage.md)。
- 是简易莫洛托夫的合成材料之一。

## 获取途径

当前页面记录：由火柴盒拆开得到。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 其他 | — | — | 1 | — | 由火柴盒拆开得到。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:red_glazed_terracotta`，最大堆叠 16，`custom_data` 为 `match:1b`，`consumable` 耗时 0.5 s。
- 使用后由 `advancement/match.json` 调用 `effection/common/match/match_used.mcfunction`：副手为空火柴盒时播放音效、生成烟粒子并投出带 `match_marker` 标签的盔甲架；条件不成立时重新给予一根火柴。
- `effection/common/match/match_marker_tick.mcfunction` 每刻处理标记：`matchMarkerAge` 达到 2 后对 1.5 格内玩家造成 0.1 点 `in_fire` 伤害，对 1.5 格内带 `ignitable` 的实体加 `ignited` 标记；1.5 格内有玩家或可燃物时清除标记，否则保留到 200 刻。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/blue/match.mcfunction`
```

[← 返回道具大全](../index.md)
