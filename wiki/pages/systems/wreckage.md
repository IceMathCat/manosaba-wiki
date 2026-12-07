# 残骸

残骸是杀意魔女转化之后的形态：玩家本人变成旁观者，改为操纵一只外形像残骸的怪物行动。这个模块目前没有接入游戏，玩家在现在的版本里不会变成残骸，也不会遇到被操纵的残骸怪。

下面把设计上的设想与数据包里实际写好的部分分开写。

## 当前状态

- 一局游戏开始时残骸模块不会被启动：不计时、不按概率转化、不接管操作。
- 因此设计中的转化与操纵流程，玩家现在都遇不到。

```dev
- `manosaba/function/game/game_start.mcfunction` 与 `manosaba/function/debug/playing_status.mcfunction` 中，`wreckage:wreckage_reset`、`wreckage:wreckage_tick`、`wreckage:wreckage_sec` 三行调用均被注释。
- `wreckage_tick` 与 `wreckage_sec` 自身的自循环以 `manosaba:data Gaming` 为条件，需要手动调用才会运行。
- 以下机制均按源码实际写法记录，不代表当前可玩版本中会出现。
```

## 转化条件

设计上，转化按下面的节奏判定：

- 杀意魔女存活时每秒累计计时，满 2 分钟（120 秒）算一轮：魔女化进度增加 15 点，计时归零。
- 若此时魔女化进度已达到 70 点，就进入转化抽取。
- 每次抽取让转化计数加 1，再随机 1 至 4，随机值不超过计数就转化。

| 转化计数 | 转化概率 |
|---|---|
| 1 | 1 / 4 |
| 2 | 2 / 4 |
| 3 | 3 / 4 |
| 4 及以上 | 必定转化 |

转化时屏幕显示标题「必须……杀掉……所有人……」，副标题「你有更高的概率变成残骸，杀人以降低概率」。

转化计数还会带来持续增益，计数越高增益越多：1 级每秒获得 1 秒饱和，2 级另加 2 秒速度，3 级再加 2 秒力量。

```dev
- `wreckage_sec` 每秒执行一次：对 `role=4`（杀意魔女）且已开局、未死亡的玩家，`wreckage_time` 每秒加 1；达到 120 时 `dwitchProg` 加 15 并把计时归零。
- `witchProg` 达到 70 时调用 `wreckage_add`：`wreckage_count` 加 1，再随机 1 至 4 决定是否转化。
- 每秒增益按 `wreckage_count` 分级，见 `effect/` 下的函数。
```

## 转化结果

- 玩家本人：体型缩到 0.3 倍，并切换为旁观模式。
- 玩家原地生成一只残骸怪，属性如下。

| 属性 | 数值 |
|---|---|
| 生命值 | 60 |
| 攻击力 | 6 |
| 体型 | 1.2 |
| 移动速度 | 0（不会自行移动） |
| 跳跃力 | 0（不会自行跳跃） |

- 生成后会立刻对残骸怪施加一次 10 级瞬间伤害，用途待确认。
- 怪物类型由调用处指定，不同的调用可以生成不同的怪。

```dev
- `turn_to_wreckage` 对玩家执行三步：把 `role` 设为 5、把体型 `scale` 设为 0.3、切换到旁观模式，然后在原地生成被操纵的怪。
- 怪由 `object/summon.mcfunction` 生成，另带 `Silent`、`PersistenceRequired` 与 `wreckage`、`wreckage<编号>` 标签。
- 怪物类型由调用方写入 `manosaba:wreckage` 的 `object_id` 决定。
```

## 操作

- 玩家骑在残骸怪身上，水平朝向跟随玩家，俯仰角固定为 0。
- 玩家只负责移动，攻击仍由怪物自己的 AI 执行。

| 输入 | 位移 | 效果 |
|---|---|---|
| 前进 | 前方 0.5 格 | 水平速度 +0.5 |
| 后退 | 后方 0.3 格 | 水平速度 -0.3 |
| 左移 | 左侧 0.4 格 | 水平速度 +0.4 |
| 右移 | 右侧 0.4 格 | 水平速度 -0.4 |
| 跳跃 | 上方 0.5 格 | 竖直速度 +0.5，只在坐着时着地才生效 |

- 找不到对应的残骸怪时，交给死亡效果处理。

```dev
- `wreckage_tick` 每刻对 `role=5` 的玩家调用 `player/transit`，进而由 `player/control` 完成操纵。
- 玩家骑乘该怪；每刻把玩家的水平朝向写入坐骑，俯仰角固定为 0。
- 读取玩家的按键输入，用标记实体在玩家前方取一点，把该点相对玩家的位移写入坐骑的 `Motion`。
```

## 设想与实际

| 设计上的设想 | 游戏里的现状 |
|---|---|
| 杀意魔女会转化为残骸，条件暂未想好 | 计时加概率的转化判定已写好，但模块没启用 |
| 变成残骸的玩家变为旁观 | 已写好：切换旁观并缩小体型 |
| 操纵一只外形覆盖成残骸的怪 | 骑乘与按键映射已写好；模型覆盖没有实现 |
| 怪物本身不能移动，靠玩家输入映射速度 | 已写好：怪物基础移动速度为 0，速度由输入写入 |
| 打人让怪物 AI 自己打，伤害调高 | 攻击力写为 6；是否算「调高」在数据里看不出来 |
| 杀人以降低转化概率 | 没有实现，降低概率的效果没有触发来源 |

降低概率的效果本身已经写好：提示「变成残骸的概率降低了」，把转化计数减 1，最低减到 0。缺的是触发条件。

```dev
- 未实装：`wreckage/advancement/kill_player.json` 整段被注释，`effect/wreckage_remove` 没有触发来源。
```

## 还没做完的地方

- 生成残骸怪时有一处参数没有写入，生成可能直接失败，实际表现待确认。
- 设计文档里提到的抗性与隐身两种效果没有启用。
- 调试用的复原指令能把玩家改回杀意魔女并清除残骸怪，正常游戏中不会出现。

```dev
- `effect/wreckage_add` 调用 `turn_to_wreckage` 时没有写入 `object_id`，而 `object/summon` 需要该参数，生成指令可能因缺少参数失败，待确认。
- `turn_to_wreckage` 直接调用 `object/transit`，只传入了编号。
- 文档中的两处效果（抗性与隐身）在源码中被注释，`debug/remove_wreckage` 却会清除这两个效果。
- 复原调试：`debug/remove_wreckage` 把目标改回 `role=4`、体型 1.5，并清除 `wreckage<编号>` 的怪。

文件位置：

- 说明：`datapacks/manosaba/data/wreckage/wreckage.md`
- 转化与主循环：`datapacks/manosaba/data/wreckage/function/turn_to_wreckage.mcfunction`、`datapacks/manosaba/data/wreckage/function/wreckage_tick.mcfunction`、`datapacks/manosaba/data/wreckage/function/wreckage_sec.mcfunction`
- 概率与增益：`datapacks/manosaba/data/wreckage/function/effect/`
- 生成与操纵：`datapacks/manosaba/data/wreckage/function/object/`、`datapacks/manosaba/data/wreckage/function/player/`
- 未启用的进度：`datapacks/manosaba/data/wreckage/advancement/kill_player.json`
```
