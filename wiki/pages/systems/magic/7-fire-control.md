# 火焰（魔法 7）

把近战攻击改为火焰伤害、并焚毁现场痕迹的魔法。

| 项目 | 内容 |
|---|---|
| 编号 | 7 |
| 通常技 | 火焰操控（快捷栏第 7 格） |
| 解放技 | 解放技（快捷栏第 8 格，物品名称即为「解放技」） |
| 解锁条件 | 压力值大于 50 后右键「未解锁」解锁；物品说明写作「压力值大于 65」 |

## 通常技：火焰操控

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 100 MP |
| 冷却 | 150 s（物品说明写作 60 s） |
| 效果 | 攻击改为造成火焰伤害，持续时间随压力值增加；激活时焚毁周边掉落物及血迹 |

- 右键使用，进入激活状态，持续 0.2 ×（压力值 + 25）s。压力值 0 时 5 s，压力值 100 时 25 s。
- 激活瞬间清除 5 格内的掉落物与血迹。
- 激活期间近战命中按火焰伤害结算：伤害等于（攻击力 + 1）点乘以倍率。目标在地面时倍率 1，在空中时 1.5；已解锁解放技时分别为 1.5 与 2。
- 命中时目标身上出现火焰粒子，解锁解放技后改成灵魂火粒子。
- 物品说明写的冷却为 60 s，实际冷却为 150 s。

```dev
- 使用判定 `magics:use/7_fire_control/magic_7a_ask`：`MP ≥ 100`、`cd1 = 0`；`MP -= 100`、`cd1 = 150`。
- `magics:effection/7_fire_control/magic7a`：`storage magic:data duration` 取 `0.2 × (witchProg + 25)` 的整数，存入 `general_magic_duration`，再 `schedule .../effect/tick 1s` 递减。
- `effect/activatied`：`kill @e[type=item,distance=..5]` 与 `kill @e[type=block_display,tag=blood,distance=..5]`。
- `effect/damage_get`：先加 `temp_add` 的 `attack_damage` +1，取 `attack_damage` 后按 `OnGround` 与 `magic2` 乘 1、1.5 或 2，再 `damage ... in_fire by @p[tag=attack_from]`。
- `effect/damage_apply`：`magic2=0` 用 `flame` 粒子，`magic2=1` 用 `soul_fire_flame` 粒子。
```

## 解放技：解放技

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 无 |
| 冷却 | 无限 |
| 效果 | 解锁后自动生效，使通常技造成的伤害提升 50%，且通常技激活时有机会焚毁尸体（若焚毁失败则会令尸体严重烧伤） |

- 解锁后自动生效，没有可再施放的主动效果。
- 通常技激活时对 5 格内的尸体判定：一半概率彻底焚毁，聊天栏提示「尸体焚毁成功」；另一半概率只让尸体严重烧伤，记为 10 点焚毁伤害。
- 焚毁成功时尸体被移到上方 100 格后清除。

```dev
- 解锁判定 `magics:use/7_fire_control/magic7b_unlock`：`witchProg=51..` 时 `magic2` 置 1、`cd2` 置 999。
- 冷却递减只处理 1 至 998，`cd2` 不会归零；`magic_7b` 也只重新给予物品，不调用任何效果。
- `activatied` 中 `magic2=1` 时 `random value 1..2`：为 2 时给 `@e[type=mannequin,tag=Corpse,distance=..5]` 加 10 点 `burn_damage`；否则 `tellraw`「尸体焚毁成功」、`tp ~ ~100 ~` 后 `kill`。
- 给予：`datapacks/manosaba/data/magics/function/magic_give/7/`
- 使用判定：`datapacks/manosaba/data/magics/function/use/7_fire_control/`
- 效果：`datapacks/manosaba/data/magics/function/effection/7_fire_control/`
- 重新给予：`datapacks/manosaba/data/magics/function/magic_regive/7_fire_control/`
```
