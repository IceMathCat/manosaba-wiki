# 架构总览

主数据包 `manosaba` 位于 `datapacks/manosaba/`，`pack.mcmeta` 记录的数据包格式为 88。游戏逻辑全部由函数实现，没有使用命令方块（待确认）。

## 命名空间

| 命名空间 | 作用 | 函数数 |
|---|---|---|
| manosaba | 游戏主框架：开局、玩家属性、死亡与遗体、调查、审判庭、交互点、地点与导航、物品栏、观战 | 748 |
| magics | 魔法 | 402 |
| props_tiroaw | Tiroaw 的道具包 | 201 |
| minigames | 小游戏“悖演间憩” | 183 |
| tasks | 任务、收押、随机事件的触发 | 170 |
| props | 通用道具 | 157 |
| props_skadi | Skadi 的道具包 | 139 |
| talent | 天赋 | 138 |
| props_myc | Myc 的道具包 | 110 |
| damage | 伤害与异常状态 | 97 |
| props_mtiao | Mtiao 的道具包 | 89 |
| plugins | 饰品 | 87 |
| props_songbing | Songbing 的道具包 | 84 |
| api | 通用接口：镜头震动、爆炸、禁快捷栏、毒气、判定箱、出界、投影 | 50 |
| props_anan | Anan 的道具包 | 44 |
| supplies | 物资点 | 42 |
| general_props | 物资池道具，按稀有度分目录 | 40 |
| lobby | 大厅、准备、教程 | 38 |
| magic | 早期的一套魔法实现，与 magics 并存 | 36 |
| destructible | 可破坏物 | 31 |
| props_rain | Rain 的道具包 | 31 |
| clues | 线索 | 27 |
| appearance | 外观装饰 | 26 |
| wreckage | 残骸，未启用 | 22 |
| enchantment_skadi | 自定义附魔 | 2 |
| guide | 游戏内图鉴，只有进度，没有函数 | 0 |

全部函数见[函数索引](../reference/function-index.md)。

## 资源

| 资源类型 | 数量 | 说明 |
|---|---|---|
| 进度 | 1861 | 其中 1481 个在 `minecraft` 命名空间，内容为空，用来禁用原版进度 |
| 配方 | 1389 | 其中 1370 个在 `minecraft` 命名空间，内容为空，用来禁用原版配方；自定义配方 19 个 |
| 谓词 | 65 | 物品损坏检测、伤害判定等 |
| 物品修饰器 | 17 | 小游戏与外观 |
| 标签 | 29 | 函数标签 11 个，另有方块、伤害类型、物品标签 |
| 战利品表 | 8 | 小游戏与魔法 |
| 伤害类型 | 3 | `damage:extra_damage`、`props_tiroaw:soul_damage`、`props_anan` 下一个 |
| 附魔 | 3 | magics 两个，enchantment_skadi 一个 |

## 启动

数据包加载时运行 `minecraft:function/load` 标签中的四个函数。`minecraft:function/tick` 标签为空，没有每刻常驻的入口。

| 函数 | 作用 |
|---|---|
| `manosaba:framework/load_report` | 设置三条游戏规则，在聊天栏提示数据包已加载 |
| `lobby:trigger_items/inv_test_progress` | 检验大厅道具是否存在 |
| `manosaba:always_run_5t` | 启动每 5 刻一次的常驻循环 |
| `lobby:tutorials/offline_exit_test` | 教程中的离线检测 |

## 运行循环

对局中的进程由 `manosaba:game/game_start` 启动，条件都是 `manosaba:data Gaming` 为 1，到时后用 `schedule` 再次调用自己。

| 进程 | 频率 | 主要内容 |
|---|---|---|
| `manosaba:always_run_5t` | 每 5 刻 | 玩家注册、大厅规则、离线检测，不受对局状态影响 |
| `manosaba:game/game_progress` | 每刻 | 死亡检测，调用 `#manosaba:tick_running` |
| `manosaba:game/game_progress_3t` | 每 3 刻 | 意志力变化量结算 |
| `manosaba:game/game_progress_5t` | 每 5 刻 | 遗体上报等 |
| `manosaba:game/game_progress_1s` | 每秒 | 任务、夜晚、审判庭各环节的计时 |
| `manosaba:game/game_progress_5s` | 每 5 秒 | 胜负判定 |
| `manosaba:game/game_progress_30s` | 每 30 秒 | 压力值检测、短期离线计数清零 |
| `#manosaba:tick_running` | 每刻 | 六个道具包的 `props_tick` 与 `magics:magic_tick` |
| `#api:tick_running` | 每刻 | 毒气 `api:gas/gas_tick` |
| 审判庭各环节 | 每秒 | 讨论、投票、辩论、处刑的进度函数，各自自调用 |

## 函数标签

| 标签 | 内容 |
|---|---|
| `minecraft:load` | 四个启动函数 |
| `minecraft:tick` | 空 |
| `manosaba:tick_running` | 各道具包的 `props_tick`、`magics:magic_tick` |
| `api:tick_running` | `api:gas/gas_tick` |
| `manosaba:props_scoreboard_init` | 七个道具包与天赋的积分项初始化 |
| `manosaba:props_reset` | 九个道具包与天赋的重置函数 |
| `manosaba:break_test` | 九个模块的道具损坏检测 |
| `manosaba:weapon_summon` | 场景武器展示实体的生成 |
| `minigames:reset` | 六个小游戏各自的重置 |
| `minigames:minigame_reset` | 小游戏总重置与积分项初始化 |
| `minigames:player_reset` | 小游戏玩家重置 |

## 重置

`manosaba:scoreboard/scoreboard_init` 是全局重置函数，一局结束后调用，也可以在需要时手动调用。它的执行顺序是：

1. 调用 `manosaba:scoreboard/scoreboard_rmv` 移除全部积分项。
2. 重新创建主框架的积分项并设置初值。
3. 依次调用各模块的初始化与重置函数：大厅、小游戏、武器、道具、天赋、魔法、任务、物资点、饰品、可破坏物、残骸、地点与导航、伤害、线索。
4. 重置玩家静态记录实体、审判庭展示实体与遗体。
5. 调用 `manosaba:framework/reset/data_reset`、`player_reset`、`entity_reset`、`schedule_reset`。
6. 重建队伍与进度条。

`manosaba:debug/reload` 会强制执行全局重置。

## 数据存放

| 数据 | 位置 |
|---|---|
| 积分项 | 全部列在[积分榜](scoreboards.md) |
| 命令存储 | 全部列在[数据存储](storage.md) |
| 全局状态 | 虚拟玩家 `manosaba:data` |
| 玩家静态记录 | 带 `playerdata` 标签的盔甲架，记录号数、身份与字符串数据 |
| 遗体物品 | 坐标 (1000, 42, 999 + 号数) 的容器 |
| 队伍 | `num1` 至 `num20`；遗体队伍 `Corpse`、`Corpse_discovered`、`Corpse_overdate`；`Dead`、`Disconnect` |

## 模块关系

```
大厅（lobby）
  └─ 开始 ─→ 开局与身份（manosaba:game、framework/players）
       ├─ 魔法（magics）      ├─ 天赋（talent）      ├─ 饰品（plugins）
       ├─ 任务循环（tasks） ──→ 随机事件（manosaba:random_event）
       ├─ 道具（props*、general_props）      ├─ 场景武器（manosaba:weapon）
       ├─ 物资点（supplies）    ├─ 可破坏物（destructible）
       ├─ 交互点与放大镜（manosaba:interaction、framework/survey）
       ├─ 伤害（damage） ──→ 死亡（framework/dead） ──→ 遗体与尸检（framework/corpse、clues）
       ├─ 调查阶段 ──→ 魔女审判（framework/tribunal） ──→ 处刑
       └─ 胜负判定（game/game_end） ──→ 复盘（game/logs） ──→ 全局重置
死亡玩家 ─→ 大厅 ─→ 小游戏（minigames）
```

## 目录约定

数据包按 `data/<命名空间>/<资源类型>/` 组织。用到的资源类型有 `function`、`advancement`、`predicate`、`item_modifier`、`loot_table`、`recipe`、`tags`、`damage_type`、`enchantment`。

## 文件位置

- `datapacks/manosaba/pack.mcmeta`
- `datapacks/manosaba/data/`
- `datapacks/manosaba/docs/开发必读.md`
