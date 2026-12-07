# 地雷

**稀有度：** 紫 · 难遇之珍　**来源：** [通用道具](../common.md#%E5%9C%B0%E9%9B%B7)

[← 返回道具大全](../index.md)

游戏内标注为「weapon」。丢弃以部署地雷，可以把人炸飞。

- 丢到地上后变成一个标记，1.5 格内有存活玩家时爆炸。
- 爆炸对 1.5 格内的玩家造成 6 点伤害，并附加 10 s 失明、15 s 缓慢 V、20 s 虚弱 V。
- 爆炸范围包括丢出者自己。

## 获取途径

当前页面记录：当前地图里没有查到发放途径（物品池里预置在屋外的高档，但屋外没有放置物资点）。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 当前页面记录 | — | 1 | — | 当前地图里没有查到发放途径（物品池里预置在屋外的高档，但屋外没有放置物资点）。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 部署：`props_tick` 对落地且 `item_model` 为 `manosaba:landmine` 的掉落物调用 `effection/common/landmine/summon_landmine`，清除掉落物并召唤 `landmine` 标签的 marker。
- 爆炸：`props_tick` 检测到 1.5 格内有 `ready=1`、`dead=0` 的玩家时调用 `landmine_boom`，造成 6 点伤害并给予失明 10 s、缓慢 15 s（amplifier 4）、虚弱 20 s（amplifier 4）。
- 给予函数：`datapacks/manosaba/data/props/function/give/common/landmine/landmine.mcfunction`
```

[← 返回道具大全](../index.md)
