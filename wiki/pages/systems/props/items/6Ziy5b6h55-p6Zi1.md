# 防御矩阵

**稀有度：** 红 · 传世之作　**来源：** [Tiroaw](../pack-tiroaw.md#%E9%98%B2%E5%BE%A1%E7%9F%A9%E9%98%B5)

[← 返回道具大全](../index.md)

游戏内标注为「magical props」。按住使用键在身前展开屏障。

- 屏障由身前 1 格处的 4 个隐形屏障组成，会跟着使用者移动。
- 按住期间每刻消耗 1 点电量刻度，上限 600 点；耗尽后屏障不再更新。
- 屏障可以挡住箭矢，并让 2 格内的箭失去穿透。
- 停止使用后屏障消失。
- 游戏内说明为「可使用能量晶体充能」，数据包里能量水晶只对电棍与快速谐振步枪生效，防御矩阵的充能方式待确认。
- 游戏内说明：「根据某种特殊魔法逆向而来的防御用具」。

## 获取途径

当前页面记录：当前地图里没有查到发放途径。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 无 | 当前地图没有查到发放途径 | — | — | — | 当前地图里没有查到发放途径。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:crying_obsidian`，`item_model` 为 `manosaba:defensive_matrix`，`custom_data` 为 `defensive_matrix:1`，最大耐久 600，使用耗时 32767。
- `advancement/defence.json`（`using_item`）调用 `asks/common/defensive_matrix/using.mcfunction`，再按手位进入 `effection/defensive_matrix/mainhand` 或 `offhand`：读取物品 `damage` 到 `power_point`，满 600 后返回，否则加 1 并重新给予物品。
- 屏障为 4 个带 `matrix` 标签的 `armor_stand`（`Invulnerable`、`NoGravity`、`Invisible`），位置为 `^±0.25 ^0.8 ^1` 与 `^±0.75 ^0.8 ^1`。
- `clear_test` 在 `last_using_time` 小于 -2 时清除屏障；`props_tick` 把屏障 2 格内箭的 `PierceLevel` 设为 0。
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/common/red/defensive_matrix.mcfunction`
```

[← 返回道具大全](../index.md)
