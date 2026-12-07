# 死亡笔记

**稀有度：** 红 · 传世之作　**来源：** [通用道具](../common.md#%E6%AD%BB%E4%BA%A1%E7%AC%94%E8%AE%B0)

[← 返回道具大全](../index.md)

直接远程杀死任意一名玩家。

- 使用后提示「你……想写下谁的名字？」，聊天栏列出在线玩家，点击［杀死］即处死目标。
- 目标受到 999 点伤害；容器里持有装饰雨伞的玩家免疫。
- 同一玩家两次使用间隔不足 5 s 时本次无效。
- 游戏内标注为「一次性」，但使用判定在开始使用时触发，物品不会被消耗。

## 获取途径

当前页面记录：物资点（图书馆（100 级时全池））。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 图书馆·高档 | 11.11% | 1 | 11.11% | 仅 100 级档（1 至 26 号槽位）；唯一：被搜走后该格换成「塔罗牌」 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 使用：进度 `props:deathbook`（`using_item`）触发 `asks/common/deathbook`，用 `PropsTime` 与 `BookUse` 限制间隔 100 tick，列出 `ready=1`、`num` 为 1 至 20 的玩家，点击后用 trigger 设定 `Book`。
- 处死：`props_tick` 在 `Book` 大于 0 时调用 `regive/common/deathbook/deathbook` 与 `book_kill`，对目标造成 999 点 `generic_kill` 伤害；目标容器内有 `oxidized_copper_door` 时不造成伤害。
- 给予函数：`datapacks/manosaba/data/props/function/give/common/deathbook/deathbook.mcfunction`
```

[← 返回道具大全](../index.md)
