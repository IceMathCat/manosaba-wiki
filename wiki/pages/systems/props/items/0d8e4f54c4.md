# 蒲公英溶液

**稀有度：** 橙 · 瑰稀之奇　**来源：** [Tiroaw](../pack-tiroaw.md#%E8%92%B2%E5%85%AC%E8%8B%B1%E6%BA%B6%E6%B6%B2)

[← 返回道具大全](../index.md)

游戏内标注为「medicine」。涂在匕首上可合成献祭匕首。

- 可以饮用，耗时 2 秒，数据包里没有找到饮用的效果。
- 游戏内说明：「可以与武器食物等在物品栏合成」；除献祭匕首外没有找到其他合成表。

## 获取途径

当前页面记录：当前地图里没有查到发放途径。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 无 | 当前地图没有查到发放途径 | — | — | — | 当前地图里没有查到发放途径。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:dandelion`，`item_model` 为 `manosaba:dandelion_water`，`custom_data` 为 `potion:13`，使用耗时 2 秒。
- 合成表 `recipe/immolate_dagger.json` 的材料为 `minecraft:dandelion`；数据包内没有以 `potion:13` 为条件的处理函数。
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/unique/dandelion/dandelion_water.mcfunction`
```

[← 返回道具大全](../index.md)
