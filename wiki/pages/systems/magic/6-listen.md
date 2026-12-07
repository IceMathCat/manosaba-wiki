# 聆听（魔法 6）

以失明换取他人魔法种类情报的侦查魔法。

| 项目 | 内容 |
|---|---|
| 编号 | 6 |
| 通常技 | 聆听（快捷栏第 7 格） |
| 解放技 | 凝视（快捷栏第 8 格） |
| 解锁条件 | 压力值大于 60 后右键「未解锁」解锁 |

## 通常技：聆听

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 30 MP |
| 冷却 | 30 s |
| 效果 | 以失明 20 秒为代价，持续聆听附近 8 格内玩家的魔法种类 |

- 右键使用后，自己获得黑暗、失明与夜视，各 20 s。
- 之后每 4 s 一轮，最多六轮，共约 24 s。每轮播放一次监守者心跳声。
- 每轮给 8 格内的每名玩家累计一次进度；其中的冒险模式玩家会在聊天栏提示「聆听魔法中：<玩家> 当前进度: x/6」。
- 某名玩家累计到 6 时，提示「心听为实…<玩家> 灵魂中的魔法是：<魔法名>」。
- 六轮后聆听结束，失明等效果自然到期。
- 编号 17 的魔法在游戏内显示为「毒药」，与[吸血鬼](17-vampire.md)页的名称不一致。

```dev
- 使用判定 `magics:use/6_listen/magic_6a_ask`：`MP ≥ 30`、`cd1 = 0`；`MP -= 30`、`cd1 = 30`。
- `magic6a`：`darkness`、`night_vision`、`blindness` 各 20 s，加 `tag=magic6a_listening`，`raycast_distance = 0`。
- `magic6a_80tick` 每 80 刻调用一次 `magic6a_80tick_update`：`@a[distance=0.01..8,scores={magic6a_times=..6}]` 各加 1 点 `magic6a_times`，播 `entity.warden.heartbeat`，满 6 后停止。
- `magic6a_times_6_at` 按 `MagicSort` 输出魔法名，取值 1 至 24 依次为冰霜、医生、幻视、猫咪、折射、聆听、火焰、隐身、转向、烟花、灰尘、魔阵、怪力、重力、诅咒、浮空、毒药、光炮、通灵、幽灵、洞察、因子、念动、传送门。
```

## 解放技：凝视

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 60 MP |
| 冷却 | 120 s |
| 效果 | 对附近 8 格内的角色施加 1 s 虚弱 VI；若你已知其魔法，延长到 5 s |

- 右键使用，8 格内除自己以外的角色获得虚弱 VI 1 s。
- 聆听进度已满 6 的玩家改为获得虚弱 VI 5 s，并出现试炼刷怪笼侦测粒子。
- 使用需要已解锁解放技。

```dev
- 使用判定 `magics:use/6_listen/magic_6b_ask`：`MP ≥ 60`、`cd2 = 0`、`magic2 = 1`；`MP -= 60`、`cd2 = 120`。
- 解锁判定 `magics:use/6_listen/magic6_unlock`：`witchProg=61..` 时 `magic2` 置 1、`cd2` 置 10，并调用 `magics:effection/2_doctor/magic2b_tick`。
- `magic6b`：`effect give @a[distance=0.01..8] weakness 1 5`（amplifier 5 即虚弱 VI）。
- `magic6a_times=6..` 的玩家额外执行 `magic6b_at`：`weakness 5 5` 与 `particle trial_spawner_detection`。
- 给予：`datapacks/manosaba/data/magics/function/magic_give/6/`
- 使用判定：`datapacks/manosaba/data/magics/function/use/6_listen/`
- 效果：`datapacks/manosaba/data/magics/function/effection/6_listen/`
- 重新给予：`datapacks/manosaba/data/magics/function/magic_regive/6_listen/`
```
