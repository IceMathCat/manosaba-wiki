# 三略

**稀有度：** 绿 · 堪用之品　**来源：** [Songbing](../pack-songbing.md#%E4%B8%89%E7%95%A5)

[← 返回道具大全](../index.md)

使用后获得 30 秒跳跃提升 III。

- 攻击命中或受到伤害时效果立即消失。
- 游戏内说明为「可合成：东方宗师(1/3)」，但数据包里没有以它为材料的配方。

## 获取途径

当前页面记录：物资点（博物馆·中档）。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 博物馆·中档 | 11.11% | 1 | 11.11% | — |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 使用：进度 `props_songbing:three` 触发 `effection/three/three`，给予 30 s 跳跃提升（amplifier 2）并添加 `three` 标签。
- 清除：进度 `props_songbing:three_attack`、`props_songbing:three_hurt` 触发 `three_check`。
- 给予函数：`datapacks/manosaba/data/props_songbing/function/give/common/green/three.mcfunction`
```

[← 返回道具大全](../index.md)
