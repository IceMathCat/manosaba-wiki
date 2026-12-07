# 重力（魔法 14）

控制型魔法。通常技让下一次攻击把目标抬到空中，解放技把前方一片玩家抛上高空再砸下来。

| 项目 | 内容 |
|---|---|
| 编号 | 14 |
| 通常技 | 重力操控（快捷栏第 7 格） |
| 解放技 | 解放技（快捷栏第 8 格，物品名称就是「解放技」） |
| 解锁条件 | 压力值大于 65 后右键「未解锁」物品（实际压力值到 61 就能解锁，以游戏内为准） |

## 通常技：重力操控

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 40 MP |
| 冷却 | 10 s |
| 效果 | 下一次攻击让目标浮空，浮空时长随压力值变长；潜行使用则让自己浮空 |

- 直接右键：先给自己附一个标记，之后第一次命中目标时让对方浮空。时长 = 0.1 ×（压力值 + 10）秒，压力值 50 时 6 s，压力值 100 时 11 s。
- 潜行右键：立刻让自己浮空。时长 = 0.5 ×（压力值 + 10）秒，压力值 50 时 30 s，压力值 100 时 55 s。
- 自己浮空期间要一直按住潜行键，松开就结束浮空，并按剩余时间获得缓降，慢慢落下。
- 两种用法的消耗与冷却相同：40 MP、10 s。

```dev
- 直接使用写标记，命中时执行 `magic14a_check` 给目标 `levitation` II，时长 `0.1 × (witchProg + 10)` 秒。
- 潜行使用走 `magic14a_self/`：`levitation_apply` 扣 40 MP、置 `cd1` 10 并给 `levitation` II `0.5 × (witchProg + 10)` 秒；`shift_detect` 每刻检测潜行，松开时 `duration_get` 取剩余时长（刻 × 0.05 得秒）并 `slow_falling_apply` 清除漂浮、改给同等秒数的缓降。
- 效果函数：`datapacks/manosaba/data/magics/function/effection/14_gravity_control/`
```

## 解放技：解放技

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 80 MP |
| 冷却 | 120 s |
| 效果 | 把前方一片玩家抛上高空，随后快速坠落，落地受到 10 点摔落伤害 |

- 沿准星前方最多 7 格、半径 1.5 格内的存活玩家全部会被抛起，一次可以抓到多人（游戏内说明写 3×8，以实际范围为准）。
- 被抛起的目标会一直悬在空中，3 s 之后开始急速下坠。
- 落地时受到 10 点摔落伤害，伤害算作施法者造成。

```dev
- 沿视线 1 至 7 格逐点检索 1.5 格内的存活玩家，打上受术标记。
- 受术目标获得无限时长的 `levitation`；3 s 后每刻检测，仍在空中则把重力基数改为 10。
- 落地执行 `magic14b_effect`，造成 10 点摔落伤害并归属施法者，随后清除重力与标记。
- 使用判定：`datapacks/manosaba/data/magics/function/use/14_gravity_control/`
- 解锁：`datapacks/manosaba/data/magics/function/use/14_gravity_control/magic14_unlock.mcfunction`，判定 `witchProg` ≥ 61。
- 给予：`datapacks/manosaba/data/magics/function/magic_give/14/`
- 重新给予：`datapacks/manosaba/data/magics/function/magic_regive/14_gravity_control/`
```
