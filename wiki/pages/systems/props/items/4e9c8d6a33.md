# 死亡笔记

**稀有度：** 红 · 传世之作　**来源：** [物资池道具](../general.md#%E6%AD%BB%E4%BA%A1%E7%AC%94%E8%AE%B0)

[← 返回道具大全](../index.md)

游戏内标注为「magical props」。传说中只要将名字写在上面，就会发生一些不好的事情。

- 使用后聊天栏列出在线玩家，点击［杀死］即处死目标。
- 目标受到 999 点伤害；容器里持有装饰雨伞的玩家免疫。
- 同一玩家两次使用间隔不足 5 s 时本次无效。
- 游戏内标注为「一次性」，但使用判定在开始使用时触发，物品不会被消耗。

## 获取途径

当前页面记录：物资点（图书馆（仅 100 级时全池））。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 图书馆·高档 | 11.11% | 1 | 11.11% | 仅 100 级档（1 至 26 号槽位）；唯一：被搜走后该格换成「塔罗牌」 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品本体 `minecraft:bell`，模型 `manosaba:deathbook`；进度 `props:deathbook` 按名称匹配，沿用 `props:asks/common/deathbook` 与 `props:regive/common/deathbook`。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/red/red1.mcfunction`
```

```dev
- 随机发放：`datapacks/manosaba/data/general_props/function/random/potion/random.mcfunction`（1 至 8，未知的药水）与 `datapacks/manosaba/data/general_props/function/random/green/random.mcfunction`（1 至 7，绿色道具），后者在源码里没有被调用。
- 物资点取物：`datapacks/manosaba/data/supplies/function/supply_frame/supply_reset.mcfunction` 把世界内预置箱子克隆到物资点，`datapacks/manosaba/data/supplies/function/supply_frame/supply_give.mcfunction` 按槽位取出。
```

[← 返回道具大全](../index.md)
