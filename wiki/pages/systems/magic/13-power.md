# 怪力（魔法 13）

强化型魔法，用来把一次近身攻击打得更重。通常技把加成留到下一次命中，解放技直接给一段时间的力量增益。

| 项目 | 内容 |
|---|---|
| 编号 | 13 |
| 通常技 | 怪力（快捷栏第 7 格） |
| 解放技 | 绝对怪力（快捷栏第 8 格） |
| 解锁条件 | 压力值大于 60 后右键「未解锁」物品 |

## 通常技：怪力

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 60 MP |
| 冷却 | 30 s |
| 效果 | 10 s 内下一次攻击附带额外伤害与击退，命中一次后结束 |

- 施放后有 10 s 时间，这期间第一次命中目标就结算加成，加成随即消失。
- 10 s 内一直没打到人，加成同样到期失效，需要重新施放。
- 打出的伤害被对方吸收或被抗性削减也算命中，一样会消耗这次加成。
- 游戏内说明写攻击力 +4，实际加成是 +8，以游戏内为准。

```dev
- 施放写标签 `power13a` 并清零计时 `power13a_timer`，每刻递增，到 200 刻执行 `magic13a_end`。
- 属性修饰符：`minecraft:attack_knockback` +4（`magic_13a_knockback`）、`minecraft:attack_damage` +8（`magic_13a_damage`）。
- 命中判定读 `damage_dealt`、`damage_dealt_absorbed`、`damage_dealt_resisted`，任一 ≥ 1 即执行 `magic13a_hit`。
- 效果函数：`datapacks/manosaba/data/magics/function/effection/13_power/`
```

## 解放技：绝对怪力

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 90 MP |
| 冷却 | 120 s |
| 效果 | 获得 30 s 力量 II |

- 只给这一段力量增益，没有其他附加效果。
- 第 8 格还是「未解锁」物品时无法施放。

```dev
- 使用判定要求 `magic2` 为 1，即已解锁。
- 给予 `strength` II 30 s（600 刻），无其他效果。
- 使用判定：`datapacks/manosaba/data/magics/function/use/13_power/`
- 解锁：`datapacks/manosaba/data/magics/function/use/13_power/magic13_unlock.mcfunction`，判定 `witchProg` ≥ 61。
- 给予：`datapacks/manosaba/data/magics/function/magic_give/13/`
- 重新给予：`datapacks/manosaba/data/magics/function/magic_regive/13_power/`
```
