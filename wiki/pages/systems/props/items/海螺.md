# 海螺

**稀有度：** 蓝 · 差可之具　**来源：** [通用道具](../common.md#%E6%B5%B7%E8%9E%BA)

[← 返回道具大全](../index.md)

使用后吹响海螺，禁锢附近 6 格内其他玩家 4 秒。

- 使用耗时 1.5 s，使用后即消耗。
- 只影响 6 格内的其他存活玩家。
- 禁锢的具体表现待确认。

## 获取途径

当前页面记录：通关画中世界小游戏（展开的绘卷）后发放。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 小游戏 | — | — | 1 | — | 通关画中世界小游戏（展开的绘卷）后发放。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 使用：进度 `props:conch` 触发 `asks/common/conch`，对 6 格内 `ready=1`、`dead=0` 且不带 `conch_check` 标签的玩家把 `pluginAnanEffect` 设为 4。
- 发放：`effection/common/scroll/scroll_escape` 在小游戏通关时调用 `props:give/common/conch/conch`。
- 给予函数：`datapacks/manosaba/data/props/function/give/common/conch/conch.mcfunction`
```

[← 返回道具大全](../index.md)
