# 饱满的蒲公英

**稀有度：** 橙 · 瑰稀之奇　**来源：** [Tiroaw](../pack-tiroaw.md#%E8%92%B2%E5%85%AC%E8%8B%B1)

[← 返回道具大全](../index.md)

游戏内标注为「magical props」。吹动后触发全场特效。

- 有「稀疏的蒲公英」和「饱满的蒲公英」两种，吹动效果相同。
- 吹动耗时 0.3 秒。
- 吹动后所有玩家获得 50 刻、等级 51 的虚弱，使用者得到一根「光秃秃的蒲公英」。
- 随后全场落下樱花花瓣，约 50 秒后停止。
- 游戏内说明：「一朵稀疏的蒲公英，吹动它也许会有奇迹发生」「如果你对这一切都失望透顶，那就吹动它吧」。

## 获取途径

当前页面记录：每局第一次发现尸体时，会在尸体处留下标记；审判结束 10 秒后在那里生成一株「稀疏的蒲公英」，可拾取，约 90 秒后消失。「饱满的蒲公英」没有查到发放途径。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 无 | 当前地图没有查到发放途径 | — | — | — | 每局第一次发现尸体时，会在尸体处留下标记；审判结束 10 秒后在那里生成一株「稀疏的蒲公英」，可拾取，约 90 秒后消失。「饱满的蒲公英」没有查到发放途径。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 两种都是 `minecraft:oxeye_daisy`，`custom_data` 为 `blow:1`，使用耗时 0.3 秒，音效 `entity.wind_charge.wind_burst`。
- `advancement/blow.json`（`consume_item`）调用 `effection/dandelion/blowing.mcfunction`：清除 1 个物品，把 `blow_tick` 设为 1000，生成 `firefly` 粒子，给所有玩家 50 刻、amplifier 50（虚弱 LI）的 `weakness`，给予光秃秃的蒲公英并启动 `cherry_rain`。
- `cherry_rain` 每刻生成 `cherry_leaves` 粒子并把一名玩家的 `blow_tick` 减 1，直到归零。
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/unique/dandelion/sparse_dandelion.mcfunction`、`full_dandelion.mcfunction`
```

[← 返回道具大全](../index.md)
