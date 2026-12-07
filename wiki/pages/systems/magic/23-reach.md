# 念动（魔法 23）

临时拉长攻击距离与交互距离的魔法，让攻击和开箱、按按钮这类交互都能隔得更远。

| 项目 | 内容 |
|---|---|
| 编号 | 23 |
| 通常技 | 触及（快捷栏第 7 格） |
| 解放技 | 念动力（快捷栏第 8 格） |
| 解锁条件 | 魔女化值大于 50 后右键「未解锁」物品（实际魔女化值到 61 才能解锁，以游戏内为准） |

## 通常技：触及

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 50 MP |
| 冷却 | 10 s |
| 持续时间 | 5 s |
| 效果 | 瞬间增加攻击距离和交互距离 |

- 5 s 内攻击距离与交互距离各 +4 格，可以隔 4 格打人、开箱、按按钮。
- 期间身上持续有淡蓝色尘埃粒子。

```dev
- 给自身添加 +4 格的 `block_interaction_range` 与 `entity_interaction_range` 修饰符。
- 计时 100 刻后由 `magic23a_end` 移除修饰符（`magic23a_tick` 维护计时）。
- 效果函数：`datapacks/manosaba/data/magics/function/effection/23_reach/`
```

## 解放技：念动力

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 80 MP |
| 冷却 | 15 s |
| 持续时间 | 8 s |
| 效果 | 持续 8 s，攻击距离与交互距离变成约 50 格 |

- 8 s 内可以隔约 50 格攻击与交互，远处的目标也能点掉。
- 期间身上持续有粉色尘埃粒子。
- 时间一到加成自动消失，不会残留。

```dev
- 给自身添加 +49 格的 `block_interaction_range` 与 `entity_interaction_range` 修饰符，与默认值相加约 50 格。
- 计时 160 刻后由 `magic23b_end` 移除修饰符（`magic23b_tick` 维护计时）。
- 使用判定：`datapacks/manosaba/data/magics/function/use/23_reach/`
- 解锁：`datapacks/manosaba/data/magics/function/use/23_reach/magic23_unlock.mcfunction`，判定 `witchProg` ≥ 61。
- 给予：`datapacks/manosaba/data/magics/function/magic_give/23/`
- 重新给予：`datapacks/manosaba/data/magics/function/magic_regive/23_reach/`
```
