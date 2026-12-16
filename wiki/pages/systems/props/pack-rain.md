# 道具包：Rain

本包只有三件道具，稀有度都是紫。本快照的物资点与任务奖励实抽表里没有这三件道具。残破的圆盾与染血的铃铛原由旧版角色特性「守护之意」「通灵残响」发放，这两项特性已在 beta2.5.0 暂时移除；追溯指针的旧版物资点／任务奖励记载也未在新版实抽表中出现。因此当前三件都没有查到正常获取途径，包内也没有合成表。任务奖励里“仅××”的身份按任务提示的随机数上限写；任务提示有一半概率改用通用提示，这时共犯能多取一格、魔女能取到第 13 至 17 格，见[任务系统](../../gameplay/tasks.md)。

<!-- filter: 稀有度 -->
| 名称 | 稀有度 | 效果摘要 |
|---|---|---|
| [残破的圆盾](#残破的圆盾) | 紫 | 1 s 内格挡伤害，未格挡成功则僵直 1 s |
| [染血的铃铛](#染血的铃铛) | 紫 | 在遗体附近使用，获知凶手距你的距离档位 |
| [追溯指针](#追溯指针) | 紫 | 刷新指针指向选定玩家，冷却 120 s |

## 紫

### 残破的圆盾

右键举起圆盾，在 1 秒内格挡受到的伤害。

- 格挡窗口 1 s。窗口内受伤即判定格挡成功，本次格挡结束。
- 未能在 1 s 内挡下伤害：僵直 1 s，并附带 2 s 失明，同时清除身上的伤害吸收。
- 单次挡下的伤害达到 20 点时圆盾损坏，提示「由于一次性抵挡了过多的伤害，你的盾牌不堪重负，损坏了……」。
- 物品冷却 5 s，使用后圆盾会回到手中。
- 拥有天赋「守护之意」时，格挡成功会把攻击者主手的武器打落，并使攻击者 1 s 内无法移动、虚弱、失明、挖掘疲劳。
- 同一条件下自己获得 3 s 速度 II，游戏内说明写的是 4 s。
- 获取途径：当前地图里没有查到发放途径。旧版可由已移除的角色特性「守护之意」发放；旧页所列的物资点与任务奖励未出现在 beta2.5.0 实抽表中。

```dev
- 使用：`props_rain:effection/parry/parry` 把 `parry_time` 加 20，并给予 1 s 抗性提升（amplifier 4）。
- 格挡判定：进度 `props_rain:damage_parry` 要求 `parry_time` 不小于 1 且身上有抗性提升 amplifier 4，奖励 `parry_success`。
- 失败：`parry_tick` 把 `parry_time` 减到 -1 时调用 `parry_fail`，给予缓慢 1 s（amplifier 255）、失明 2 s（amplifier 10），并清除伤害吸收。
- 损坏：进度 `props_rain:parry_break` 额外要求单次伤害不小于 20，奖励 `parry_break`，清除主手或副手的圆盾。
- 天赋加成：`parry_success` 在 `TalentSort=1` 时以攻击者为执行者调用 `parry_bonus`，对攻击者给予缓慢 1 s（255）、虚弱 1 s（100）、失明 1 s、挖掘疲劳 1 s，并调用 `parry_knockoff` 打落其主手武器（拾取延迟 40 tick）；速度 II 3 s 给了所有 `TalentSort=1` 的玩家。
- 给予函数：`datapacks/manosaba/data/props_rain/function/give/common/purple/parry.mcfunction`
- 重新给予：`datapacks/manosaba/data/props_rain/function/regive/common/parry_mainhand.mcfunction`、`parry_offhand.mcfunction`
- 天赋发放：`datapacks/manosaba/data/talent/function/effection/1_addition_parry/give.mcfunction`
```

### 染血的铃铛

游戏内标注为「主动天赋道具」。在遗体附近长按使用，获知凶手当前离你的大致距离。

- 使用耗时 1 s，物品冷却 90 s。
- 3 格内必须有遗体，否则提示「附近没有死亡的气息……」。
- 凶手距你 30 格以内，提示「血腥的气息萦绕在附近……」。
- 凶手距你 30 至 60 格，提示「血腥的气息若即若离……」。
- 凶手距你 60 格以上，提示「血腥的气息微弱难寻……」。
- 凶手已死亡，提示「血腥的气息已消散殆尽……」，位置无法确定。
- 遗体不是被玩家直接杀死时，提示「摇动铃铛，并未传来回响……」。
- 只有天赋「通灵残响」的持有者能使用。其他人使用提示「你尝试着晃动铃铛，不知是由于铃铛太过破旧还是你不懂技巧，铃铛损坏了……」，铃铛不会回到手中。
- 获取途径：当前地图没有查到发放途径。
- 旧版角色特性「通灵残响」已在 beta2.5.0 暂时移除，当前没有途径获得。

```dev
- 使用：`props_rain:effection/killer_tracker/killer_tracker` 先检查 `TalentSort` 是否为 19，不满足时直接返回并提示铃铛损坏，此时不会排入重新给予。
- 遗体：要求 3 格内有 `Corpse` 标签的盔甲架 mannequin，读取其 `num`，再取该编号玩家的 `beKilledBy` 作为凶手编号。
- 距离档位：`killer_locate` 按 `distance=..30`、`31..60`、`61..` 分三档提示，`dead=1` 时提示无法确定，`killer_num` 为 0 时提示没有回响。
- 给予函数：`datapacks/manosaba/data/props_rain/function/give/common/purple/killer_tracker.mcfunction`
- 重新给予：`datapacks/manosaba/data/props_rain/function/regive/common/killer_tracker_mainhand.mcfunction`、`killer_tracker_offhand.mcfunction`
- 天赋发放：`datapacks/manosaba/data/talent/function/effection/19_addition_tracker/give.mcfunction`
```

### 追溯指针

站立使用刷新指针方向，下蹲使用选定追踪的目标。

- 站立使用：把指南针指向已选定玩家的当前位置，冷却 120 s。冷却中只提示「罗盘没有反应……（当前冷却中）」。
- 下蹲使用：聊天栏提示「选择你要追踪的目标……」并列出可选玩家，点击名字即锁定。名单 0.5 s 后失效。
- 选目标不受 120 s 冷却限制。
- 物品冷却 1 s，使用后指针会回到手中。
- 获取途径：当前地图里没有查到发放途径。旧页所列的物资点与任务奖励未出现在 beta2.5.0 实抽表中。

```dev
- 站立使用：`props_rain:effection/compass/compass` 读取 `tracking` 积分项作为目标编号，`compass_cd` 大于 0 时提示冷却中，否则调用 `tracking` 写入坐标并把 `compass_cd` 设为 120。
- 冷却递减：`datapacks/manosaba/data/manosaba/function/game/game_progress_1s.mcfunction` 每秒把 `compass_cd` 减 1。
- 下蹲使用：进度 `props_rain:compass_change` 触发 `compass_change`，列出 `ready=1`、`dead=0`、`num` 为 1 至 20 的玩家，点击后用 trigger 设定 `tracking`；名单在 10 tick 后由 `compass_end` 清除。
- 坐标写入：`mainhand_track`、`offhand_track` 把坐标写进指南针的 `lodestone_tracker` 组件。
- 给予函数：`datapacks/manosaba/data/props_rain/function/give/common/purple/compass.mcfunction`
- 重新给予：`datapacks/manosaba/data/props_rain/function/regive/common/compass_mainhand.mcfunction`、`compass_offhand.mcfunction`
```
