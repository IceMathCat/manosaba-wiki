# 染血的铃铛

**稀有度：** 紫 · 难遇之珍　**来源：** [Rain](../pack-rain.md#%E6%9F%93%E8%A1%80%E7%9A%84%E9%93%83%E9%93%9B)

[← 返回道具大全](../index.md)

游戏内标注为「主动天赋道具」。在遗体附近长按使用，获知凶手当前离你的大致距离。

- 使用耗时 1 s，物品冷却 90 s。
- 3 格内必须有遗体，否则提示「附近没有死亡的气息……」。
- 凶手距你 30 格以内，提示「血腥的气息萦绕在附近……」。
- 凶手距你 30 至 60 格，提示「血腥的气息若即若离……」。
- 凶手距你 60 格以上，提示「血腥的气息微弱难寻……」。
- 凶手已死亡，提示「血腥的气息已消散殆尽……」，位置无法确定。
- 遗体不是被玩家直接杀死时，提示「摇动铃铛，并未传来回响……」。
- 只有天赋「通灵残响」的持有者能使用。其他人使用提示「你尝试着晃动铃铛，不知是由于铃铛太过破旧还是你不懂技巧，铃铛损坏了……」，铃铛不会回到手中。

## 获取途径

当前页面记录：由天赋「通灵残响」发放。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 天赋 | 天赋发放 | — | 1 | — | 由天赋「通灵残响」发放。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 使用：`props_rain:effection/killer_tracker/killer_tracker` 先检查 `TalentSort` 是否为 19，不满足时直接返回并提示铃铛损坏，此时不会排入重新给予。
- 遗体：要求 3 格内有 `Corpse` 标签的盔甲架 mannequin，读取其 `num`，再取该编号玩家的 `beKilledBy` 作为凶手编号。
- 距离档位：`killer_locate` 按 `distance=..30`、`31..60`、`61..` 分三档提示，`dead=1` 时提示无法确定，`killer_num` 为 0 时提示没有回响。
- 给予函数：`datapacks/manosaba/data/props_rain/function/give/common/purple/killer_tracker.mcfunction`
- 重新给予：`datapacks/manosaba/data/props_rain/function/regive/common/killer_tracker_mainhand.mcfunction`、`killer_tracker_offhand.mcfunction`
- 天赋发放：`datapacks/manosaba/data/talent/function/effection/19_addition_tracker/give.mcfunction`
```

[← 返回道具大全](../index.md)
