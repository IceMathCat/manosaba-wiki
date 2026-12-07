# 匕首

**稀有度：** 橙 · 瑰稀之奇　**来源：** [物资池道具](../general.md#%E5%8C%95%E9%A6%96)

[← 返回道具大全](../index.md)

游戏内标注为「weapon」。一把普通的匕首，做工较为精细。

- 主手攻击伤害 +3、实体交互距离 -1、攻击速度 +1；副手持有时移动速度 +0.02。
- 耐久 12 点。
- 右键按住 1 s 会把这把匕首消耗掉，除此之外没有任何效果。
- 可与蒲公英溶液合成献祭匕首，见[合成表](../recipes.md)。

## 获取途径

当前页面记录：当前地图里没有查到发放途径。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 无 | 当前地图没有查到发放途径 | — | — | — | 当前地图里没有查到发放途径。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品本体 `minecraft:wooden_pickaxe`，模型 `manosaba:dagger`，`custom_data` 为 `immolate:2`；`props_tiroaw` 的献祭匕首进度要求 `immolate:1`，因此不会触发。
- 配方：`datapacks/manosaba/data/props_tiroaw/recipe/immolate_dagger.json`
- 给予函数：`datapacks/manosaba/data/general_props/function/give/orange/orange4.mcfunction`
```

[← 返回道具大全](../index.md)
