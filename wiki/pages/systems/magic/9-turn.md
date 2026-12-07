# 转向（魔法 9）

用指向射线把目标转向、或与自己交换位置的干扰魔法。

| 项目 | 内容 |
|---|---|
| 编号 | 9 |
| 通常技 | 转（快捷栏第 7 格） |
| 解放技 | 换（快捷栏第 8 格） |
| 解锁条件 | 压力值大于 50 后右键「未解锁」解锁 |

## 通常技：转

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 30 MP |
| 冷却 | 8 s |
| 效果 | 对指向的目标造成短暂缓慢，使其朝向反转 |

- 右键使用，从眼睛高度沿视线方向射出一条射线，最多 30 格，遇到方块停下。
- 射线每前进 1 格，检查该点周围 0.5 格内是否有冒险模式玩家。命中时对方获得缓慢 I 2 s，朝向反转 180 度。
- 命中后射线立即停止，一次只作用一名目标。
- 射线沿途留下一条烟雾，能看到它走到哪里、停在谁身上。
- 施放时 30 格内的玩家都会听到附魔台音效，附近的人可能因此察觉。

```dev
- 使用判定 `magics:use/9_turn/magic_9a_ask`：`MP ≥ 30`、`cd1 = 0`；`MP -= 30`、`cd1 = 8`。
- `magic9a` 从 `positioned ~ ~1.6 ~` 起逐格推进 `magic9a_cast_step`，每格发一个 `smoke` 粒子；`raycast_distance` 累计到 30 或遇到非空气方块停下。
- 命中判定 `dx=0,dy=0,dz=0`、`gamemode=adventure`、`DeathTime:0s`、`tag=!cast_user`，命中后 `raycast_distance += 128` 直接结束射线。
- `magic9a_cast_at`：`effect give @s slowness 2 0`，`tp @s ~ ~ ~ ~180 ~`。
- 音效 `block.enchantment_table.use`，对 `@a[distance=..30]` 播放。
```

## 解放技：换

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 60 MP |
| 冷却 | 120 s |
| 效果 | 与指向的 30 格内的目标进行位置互换 |

- 右键使用，射线规则与通常技相同，最多 30 格，遇到方块或命中玩家停止。
- 命中后双方互换位置，两人身上各出现 20 个传送门粒子，并播放末影人传送音效。

```dev
- 使用判定 `magics:use/9_turn/magic_9b_ask`：`MP ≥ 60`、`cd2 = 0`（不检查 `magic2`）；`MP -= 60`、`cd2 = 120`。
- 解锁判定 `magics:use/9_turn/magic9b_unlock`：`witchProg=51..` 时 `magic2` 置 1、`cd2` 置 10。
- `magic9b_cast_at` 用两个 `marker` 记录双方位置，再分别 `tp` 交换，随后清除标记。
- 特效 `particle portal`（各 20 个），音效 `entity.enderman.teleport`。
- 给予：`datapacks/manosaba/data/magics/function/magic_give/9/`
- 使用判定：`datapacks/manosaba/data/magics/function/use/9_turn/`
- 效果：`datapacks/manosaba/data/magics/function/effection/9_turn/`
- 重新给予：`datapacks/manosaba/data/magics/function/magic_regive/9_turn/`
```
