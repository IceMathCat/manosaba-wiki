# 猫咪（魔法 4）

以哈气范围攻击与兽化变形构成的近战向魔法。

| 项目 | 内容 |
|---|---|
| 编号 | 4 |
| 通常技 | 哈气（快捷栏第 7 格） |
| 解放技 | 兽化（快捷栏第 8 格） |
| 解锁条件 | 压力值大于 50 后右键「未解锁」解锁 |

## 通常技：哈气

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 40 MP |
| 冷却 | 8 s |
| 持续时间（自身加速） | 3 s |
| 效果 | 向前方哈气造成眩晕，并提升自身速度 |

- 右键使用，对前方 6 格内的非猫目标造成伤害，并让它们获得缓慢 III 3 s。物品说明把这个效果写作「眩晕」。
- 伤害：未解锁解放技时 2 点，已解锁解放技时 4 点。
- 自己获得永久夜视，并有 3 s 的移动速度提升。
- 已解锁解放技时，每次使用还会让兽化的冷却减少 5 s（最低减到 1 s）。
- 物品说明里的被动「哈气后获得永久夜视」与游戏内一致。

```dev
- 使用判定 `magics:use/4_cat/magic_4a_ask`：`MP ≥ 40`、`cd1 = 0`；`MP -= 40`、`cd1 = 8`。
- 目标范围为 `rotated ~37 0` 后由多段 `positioned` 与 `distance` 组合构成，实际几何形状待确认；判定排除 `tag=4a` 与 `type=cat`。
- `magic4a_damge_1`：`damage 2 player_attack`、`slowness 3 2`；`magic4a_damge_2`：`damage 4 player_attack`、`slowness 3 2`。
- `effect give @s night_vision infinite 0`；`attribute movement_speed modifier add magic_4a 0.05`，3 s 后由 `magic4a_speed` 移除。
- `magic2 = 1` 时 `cd2 -= 5`，低于 1 时置 1。
- 特效 `angry_villager` 粒子，音效 `entity.cat.hiss`。
```

## 解放技：兽化

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 80 MP |
| 冷却 | 180 s |
| 持续时间 | 15 至 30 s（按压力值） |
| 效果 | 变成猫咪。猫咪状态下无敌，体型大大减小，速度大大提升，完全失去近战能力 |

- 右键使用后外观变成一只红猫，期间无敌、隐身，移动速度提升，近战攻击几乎无法造成伤害。
- 速度与持续时间随压力值提升：

| 压力值 | 移动速度加成 | 持续时间 |
|---|---|---|
| 60 及以下 | +0.05 | 15 s |
| 61 至 70 | +0.0625 | 18.75 s |
| 71 至 80 | +0.075 | 22.5 s |
| 81 至 90 | +0.0875 | 26.25 s |
| 91 至 100 | +0.1 | 30 s |

- 结束时隐身、抗性与虚弱一并清除，猫消失。

```dev
- 使用判定 `magics:use/4_cat/magic_4b_ask`：`MP ≥ 80`、`cd2 = 0`（不检查 `magic2`）；`MP -= 80`、`cd2 = 180`。
- 解锁判定 `magics:use/4_cat/magic4b_unlock`：`witchProg=51..` 时 `magic2` 置 1、`cd2` 置 10，并启动 `magic4b_tick`。
- `magic4b_summon` 召唤 `variant:"minecraft:red"` 的猫，`Health:20`、`Invulnerable:1b`、`NoAI:1b`、`Tags:["4b_cat"]`，并 `team join` 到施法者所在队伍；`magic4b_tick` 每刻把它传送到施法者位置。
- `effect give` 隐身 30 s、抗性提升 100 级 30 s、虚弱 100 级 30 s；`attribute scale modifier add magic_4b -0.85`。
- 速度与时长按 `witchProg` 五档分别写 `movement_speed` 与 `schedule ... magic4b_end`。
- `magic4b_end` 清除三种效果与两个属性修饰符，并 `kill` 猫。
- 给予：`datapacks/manosaba/data/magics/function/magic_give/4/`
- 使用判定：`datapacks/manosaba/data/magics/function/use/4_cat/`
- 效果：`datapacks/manosaba/data/magics/function/effection/4_cat/`
- 重新给予：`datapacks/manosaba/data/magics/function/magic_regive/4_cat/`
```
