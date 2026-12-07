# 橘雪梨

**稀有度：** 蓝 · 差可之具　**来源：** [Tiroaw](../pack-tiroaw.md#%E6%A9%98%E9%9B%AA%E6%A2%A8)

[← 返回道具大全](../index.md)

游戏内标注为「食物」。回复 2 点饱食度。

- 游戏内标注 2.0 饱食度与 5.0 饱和度，食用耗时 4 秒。
- 食用后消耗一个。
- 不会被火焰销毁。
- 放在营火上可加工成焗雪梨。

## 获取途径

当前页面记录：物资点（会客厅·中档、餐厅·中档）。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 餐厅·中档 | 11.11% | ×2 | 22.22% | — |
| 物资点 | 会客厅·中档 | 11.11% | ×3 | 33.33% | — |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:kelp`，`item_model` 为 `manosaba:pear`，`food` 为 `nutrition:2`、`saturation:5`，带 `damage_resistant={"#is_fire"}`。
- 加工配方：`datapacks/manosaba/data/props_tiroaw/recipe/grilled_orange.json`（`campfire_cooking`，200 刻）
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/common/blue/orange.mcfunction`
```

[← 返回道具大全](../index.md)
