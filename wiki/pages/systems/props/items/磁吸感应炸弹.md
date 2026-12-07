# 磁吸感应炸弹

**稀有度：** 橙 · 瑰稀之奇　**来源：** [Mtiao](../pack-mtiao.md#%E7%A3%81%E5%90%B8%E6%84%9F%E5%BA%94%E7%82%B8%E5%BC%B9)

[← 返回道具大全](../index.md)

游戏内没有类型标注。放置 5 秒后启动，靠近触发电击爆炸。

- 物品是刷怪蛋，放置后只生成一个隐形的标记。
- 数据包里的启动计时、靠近检测、爆炸表现与伤害结算都被注释停用，放置后不会启动，也不会爆炸。

## 获取途径

当前页面记录：当前地图里没有查到发放途径。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 无 | 当前地图没有查到发放途径 | — | — | — | 当前地图里没有查到发放途径。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品：`endermite_spawn_egg`，`entity_data` 放置时召唤带 `magnet_bomb_marker`、`host` 标签的隐身静音盔甲架。
- 停用部分：`effection/magent_bomb/attain.mcfunction`、`used.mcfunction` 的计时、标记、可见实体与音效全部被注释；`used.mcfunction` 只撤销进度并输出一行调试文本。
- 保留部分：`bomb_tick`、`ready`、`explode`、`kill` 仍在，但没有任何函数调用它们；`explode` 只有粒子、音效与清除标记，没有伤害结算。
- 给予函数：`datapacks/manosaba/data/props_mtiao/function/give/common/orange/magent_bomb.mcfunction`
```

[← 返回道具大全](../index.md)
