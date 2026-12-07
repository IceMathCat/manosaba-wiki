# 灰尘（魔法 11）

召唤尘土前进，并据其位置传送或骑乘的位移型魔法。

| 项目 | 内容 |
|---|---|
| 编号 | 11 |
| 通常技 | 尘（快捷栏第 7 格） |
| 解放技 | 灵尘（快捷栏第 8 格） |
| 解锁条件 | 压力值大于 50 后右键「未解锁」解锁 |

## 通常技：尘

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 40 MP |
| 冷却 | 10 s |
| 效果 | 召唤一团尘向前移动，3 秒后传送到其位置。如果期间下蹲，尘会爆炸并对周围角色造成负面效果 |

- 右键使用，面前 2 格出现一团尘，每刻前进 0.3 格，最多存在 60 刻（3 s）。
- 尘停下、撞到方块或计时结束时，你被传送到尘所在位置的上方 1 格。
- 传送前能看到尘走的方向，可以据此判断落点是否安全。
- 期间下蹲，尘立即爆炸：3 格内的冒险模式玩家获得失明、虚弱、缓慢各 2 s，尘随即消失，自己不会被传送。

```dev
- 使用判定 `magics:use/11_ash/magic_11a_ask`：`MP ≥ 40`、`cd1 = 0`；`MP -= 40`、`cd1 = 10`。
- `magic11a` 在 `anchored eyes` 前方 2 格召唤 `marker`，`data.lifetime:60`，并把玩家 `Rotation` 与 `num` 抄给 marker。
- `magic11a_update`：`predicate=manosaba:is_sneaking` 时调用 `magic11a_back`；否则每刻 `tp @s ^ ^ ^0.3`，寿命归零、`unless block ^ ^ ^1` 或 `unless block ~ ~ ~` 时调用 `magic11a_teleport`。
- 传送按 `num` 相同的玩家执行；`magic11a_back` 给 `@a[distance=..3,gamemode=adventure]` 失明、虚弱、缓慢各 2 s，并播放 `entity.generic.explode`。
- 粒子 `dust`（棕色）与 `smoke`，音效 `block.sand.break`。
```

## 解放技：灵尘

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 80 MP |
| 冷却 | 60 s |
| 效果 | 召唤灵尘并骑乘，持续 30 秒 |

- 右键使用，眼前出现一块灰色的灵尘，自己骑上去。
- 右键使用，眼前出现一块 1.3 × 0.2 格的灰色灵尘，自己骑上去。
- 灵尘沿你当前视线方向前进，每刻 0.4 格，最多持续 30 s（600 刻）。
- 下方 0.4 格或上方 1 格不是空气，或时间到时，会被强制下车，灵尘消失。
- 下车时会出现一次烟尘爆炸与幻翼死亡音效。

```dev
- 使用判定 `magics:use/11_ash/magic_11b_ask`：`MP ≥ 80`、`cd2 = 0`（不检查 `magic2`）；`MP -= 80`、`cd2 = 60`。
- 解锁判定 `magics:use/11_ash/magic11b_unlock`：`witchProg=51..` 时 `magic2` 置 1、`cd2` 置 10。
- `magic11b` 召唤 `block_display`，`block_state:gray_concrete_powder`，`transformation` 的 `scale` 为 `[1.3f,0.2f,1.3f]`，`data.lifetime:600`，随后 `ride @s mount`。
- `magic11b_update`：每刻用乘客视线方向定位后 `tp @s ^ ^ ^0.4`；寿命归零、`unless block ~ ~-0.4 ~`、`unless block ~ ~1 ~` 时调用 `magic11b_dismount`。
- `magic11b_dismount`：`ride @s dismount`、`particle explosion`、`entity.phantom.death`，然后 `kill @s`。
- 给予：`datapacks/manosaba/data/magics/function/magic_give/11/`
- 使用判定：`datapacks/manosaba/data/magics/function/use/11_ash/`
- 效果：`datapacks/manosaba/data/magics/function/effection/11_ash/`
- 重新给予：`datapacks/manosaba/data/magics/function/magic_regive/11_ash/`
```
