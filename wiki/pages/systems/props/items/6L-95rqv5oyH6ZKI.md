# 追溯指针

**稀有度：** 紫 · 难遇之珍　**来源：** [Rain](../pack-rain.md#%E8%BF%BD%E6%BA%AF%E6%8C%87%E9%92%88)

[← 返回道具大全](../index.md)

站立使用刷新指针方向，下蹲使用选定追踪的目标。

- 站立使用：把指南针指向已选定玩家的当前位置，冷却 120 s。冷却中只提示「罗盘没有反应……（当前冷却中）」。
- 下蹲使用：聊天栏提示「选择你要追踪的目标……」并列出可选玩家，点击名字即锁定。名单 0.5 s 后失效。
- 选目标不受 120 s 冷却限制。
- 物品冷却 1 s，使用后指针会回到手中。

## 获取途径

当前页面记录：物资点（杂物间·高档）；任务奖励（探索 1「庭中漫步」、探索 9「午间小憩-2」，仅预备魔女、杀意魔女；探索 12「午间小憩-4」、探索 13「午间小憩-5」）。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 杂物间·高档 | 11.11% | 1 | 11.11% | — |
| 任务奖励 | 探索 1「庭中漫步」 | 6.67% | 1 | 6.67% | 身份：杀意魔女；奖励桶：中庭 |
| 任务奖励 | 探索 13「午间小憩-5」 | 3.33% | ×3 | 9.99% | 身份：杀意魔女；奖励桶：二楼客厅 |
| 任务奖励 | 探索 12「午间小憩-4」 | 3.33% | ×3 | 9.99% | 身份：杀意魔女；奖励桶：一楼会客厅 |
| 任务奖励 | 探索 9「午间小憩-2」 | 3.33% | ×2 | 6.66% | 身份：杀意魔女；奖励桶：半地下接客室 |
| 任务奖励 | 探索 1「庭中漫步」 | 6.67% | 1 | 6.67% | 身份：预备魔女；奖励桶：中庭 |
| 任务奖励 | 探索 12「午间小憩-4」 | 3.33% | 1 | 3.33% | 身份：预备魔女；奖励桶：一楼会客厅 |
| 任务奖励 | 探索 12「午间小憩-4」 | 3.33% | ×3 | 9.99% | 身份：共犯 / 魔女；奖励桶：一楼会客厅 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 站立使用：`props_rain:effection/compass/compass` 读取 `tracking` 积分项作为目标编号，`compass_cd` 大于 0 时提示冷却中，否则调用 `tracking` 写入坐标并把 `compass_cd` 设为 120。
- 冷却递减：`datapacks/manosaba/data/manosaba/function/game/game_progress_1s.mcfunction` 每秒把 `compass_cd` 减 1。
- 下蹲使用：进度 `props_rain:compass_change` 触发 `compass_change`，列出 `ready=1`、`dead=0`、`num` 为 1 至 20 的玩家，点击后用 trigger 设定 `tracking`；名单在 10 tick 后由 `compass_end` 清除。
- 坐标写入：`mainhand_track`、`offhand_track` 把坐标写进指南针的 `lodestone_tracker` 组件。
- 给予函数：`datapacks/manosaba/data/props_rain/function/give/common/purple/compass.mcfunction`
- 重新给予：`datapacks/manosaba/data/props_rain/function/regive/common/compass_mainhand.mcfunction`、`compass_offhand.mcfunction`
```

[← 返回道具大全](../index.md)
