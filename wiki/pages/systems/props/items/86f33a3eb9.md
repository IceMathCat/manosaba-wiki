# 快速谐振步枪

**稀有度：** 红 · 传世之作　**来源：** [Tiroaw](../pack-tiroaw.md#%E5%BF%AB%E9%80%9F%E8%B0%90%E6%8C%AF%E6%AD%A5%E6%9E%AA)

[← 返回道具大全](../index.md)

游戏内标注为「weapon」。发射可经墙壁反射的激光。

- 使用冷却 0.2 秒。
- 满电可发射 10 次，每发消耗 1 点电量；空电时无法发射。
- 激光碰到方块会反射，最多反射约 9 次。
- 命中玩家造成 4 点火焰伤害，并扣 2 点最大生命值。
- 能量水晶每次充能 0.05 点。
- 游戏内说明：「发射单束高能激光，可经墙壁反射」。

## 获取途径

当前页面记录：当前地图里没有查到发放途径。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 无 | 当前地图没有查到发放途径 | — | — | — | 当前地图里没有查到发放途径。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:redstone_torch`，`item_model` 为 `manosaba:resonance_laser`，`custom_data` 为 `resonance_laser:1`，最大耐久 10，满电 `damage=0`、空电 `damage=10`，冷却组 `energy_props`。
- `advancement/resonance_laser.json`（`consume_item`）调用 `asks/unique/resonance_laser/using.mcfunction`，按手位进入 `effection/resonance_laser/mainhand` 或 `offhand`：空电时只重新给予物品，否则在眼前生成带 `item_display` 的 `arrow`（`life` 1199、`damage` 0.01、标签 `laser`）并把电量加 1。
- 反射由 `asks/unique/resonance_laser/land_detect.mcfunction`、`bound_detect.mcfunction` 与 `effection/resonance_laser/bound/` 下的 `x`、`y`、`z`、`result_check` 完成，`stuck_timer` 达到 9 时激光消失。
- `advancement/laser.json`（`entity_hurt_player`，来源为带 `laser` 标签的箭）调用 `effection/resonance_laser/damage.mcfunction`：4 点 `in_fire` 伤害并调用 `api/health_operation/data_get` -2。
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/unique/resonance_laser/`
```

[← 返回道具大全](../index.md)
