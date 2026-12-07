# 浮空（魔法 16）

关闭自身重力来滞空，或把浮空状态按到别人头上的魔法。通常技只作用于自己，解放技指向一名玩家。

| 项目 | 内容 |
|---|---|
| 编号 | 16 |
| 通常技 | 浮空形态（快捷栏第 7 格） |
| 解放技 | 浮空诅咒（快捷栏第 8 格） |
| 解锁条件 | 压力值大于 50 后右键「未解锁」物品 |

## 通常技：浮空形态

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 50 MP |
| 冷却 | 4 s |
| 持续时间 | 2 s 漂浮 |
| 效果 | 在浮空形态与正常形态之间来回切换 |

- 第一次使用：重力关闭，获得 2 s 漂浮，聊天栏提示「[浮空] 已启用浮空模式」。
- 再使用一次：重力恢复，获得 2 s 缓降，提示「[浮空] 已禁用浮空模式」。
- 每次切换都是 50 MP、4 s 冷却，来回切要算好魔力。
- 漂浮只有 2 s，想停在半空得反复切换，中间会掉一段高度。

```dev
- 开启：重力基数置 0，给 `levitation` II 2 s，状态 `fly_state` 记为 1。
- 关闭：恢复默认重力，给 `slow_falling` II 2 s，状态归 0。
- 切换入口 `magic16a.mcfunction`，分支走 `magic16a_enable` 与 `magic16a_disable`。
- 效果函数：`datapacks/manosaba/data/magics/function/effection/16_fly/`
```

## 解放技：浮空诅咒

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 50 MP |
| 冷却 | 8 s |
| 持续时间 | 10 s |
| 效果 | 指向 30 格内的玩家，使其浮空 10 s |

- 沿准星最多 30 格，遇到方块或命中玩家即停止。
- 命中后目标收到「[浮空] 被施加了浮空诅咒！」，重力关闭并获得 2 s 漂浮。
- 10 s 后目标恢复重力，收到「[浮空] 浮空诅咒已解除」。
- 施放要求魔力不低于 40，实际扣除 50 MP，与游戏内说明的 50 MP 一致。

```dev
- 从眼睛上方 1.6 格沿视线推进射线，最多 30 格（`magic16b_cast_step`、`magic16b_cast_at`）。
- 命中后把目标重力基数置 0、给 `levitation` II 2 s，并打标记在 10 s 后由 `magic16b_end` 恢复重力。
- 使用判定：`datapacks/manosaba/data/magics/function/use/16_fly/`
- 解锁：`datapacks/manosaba/data/magics/function/use/16_fly/magic16b_unlock.mcfunction`，判定 `witchProg` ≥ 51。
- 使用判定只要求 MP ≥ 40，实际扣 50 MP。
- 给予：`datapacks/manosaba/data/magics/function/magic_give/16/`
- 重新给予：`datapacks/manosaba/data/magics/function/magic_regive/16_fly/`
```
