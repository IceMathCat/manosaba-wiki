# 架构总览

主数据包 `manosaba` 位于 `datapacks/manosaba/`，`pack.mcmeta` 记录的数据包格式为 88。游戏逻辑全部由函数实现，没有使用命令方块（待确认）。

## 命名空间

| 命名空间 | 作用 | 函数数 |
|---|---|---|
| manosaba | 游戏主框架：开局、玩家属性、死亡与遗体、调查、审判庭、交互点、地点与导航、物品栏、观战 | 1050 |
| magic | 魔法（现行魔法模块：1–15 号魔法与活动编号 10000、10001 的 give、effection、api） | 754 |
| props_skadi | Skadi 的道具包 | 263 |
| props_tiroaw | Tiroaw 的道具包 | 218 |
| minigames | 小游戏“悖演间憩” | 202 |
| props | 通用道具 | 184 |
| tasks | 任务、收押、随机事件的触发 | 174 |
| props_myc | Myc 的道具包 | 139 |
| talent | 天赋 | 139 |
| plugins | 饰品 | 130 |
| api | 通用接口：镜头震动、爆炸击飞、禁快捷栏、控制效果、投影、粒子、数学、出界、判定箱、毒气、原版力量/虚弱修正等 | 119 |
| damage | 伤害与异常状态 | 106 |
| enchantment_skadi | Skadi 的自定义附魔（20 个附魔定义与效果函数） | 86 |
| props_songbing | Songbing 的道具包 | 84 |
| props_mtiao | Mtiao 的道具包 | 81 |
| supplies | 物资点 | 50 |
| destructible | 可破坏物 | 48 |
| props_anan | Anan 的道具包 | 44 |
| general_props | 物资池道具，按稀有度分目录 | 40 |
| lobby | 大厅、准备、教程 | 39 |
| clues | 线索 | 38 |
| props_rain | Rain 的道具包 | 33 |
| magic_book | 施术道具（魔法书与书页，由 Tiroaw 制作） | 32 |
| appearance | 外观装饰 | 26 |
| props_xlan | xlan 的道具包 | 25 |
| wreckage | 残骸，未启用 | 22 |
| food | 食物道具（按稀有度发放的 food:give 与效果、判定函数） | 18 |
| enchantment_lamiris | Lamiris 的自定义附魔（blood_feast） | 17 |
| enchantment_myc | Myc 的自定义附魔（m13、m15） | 7 |
| props_wyy | wyy 的道具包 | 5 |
| guide | 游戏内图鉴，只有进度，没有函数 | 0 |

旧版的 `magics` 命名空间已删除，魔法由 `magic` 接手；四个 NBS 音乐包已合并为 `skadi_nbs_combined.zip`（函数不在本表）。全部函数见[函数索引](../reference/function-index.md)。

## 资源

| 资源类型 | 数量 | 说明 |
|---|---|---|
| 进度 | 1976 | 其中 1481 个在 `minecraft` 命名空间，内容为空，用来禁用原版进度 |
| 配方 | 1389 | 其中 1370 个在 `minecraft` 命名空间，内容为空，用来禁用原版配方；自定义配方 19 个 |
| 谓词 | 75 | 物品损坏检测、伤害判定等 |
| 物品修饰器 | 20 | 小游戏、外观与附魔 |
| 标签 | 28 | 函数标签 11 个；其余为方块、伤害类型、附魔、物品标签 |
| 战利品表 | 6 | 小游戏与魔法 |
| 伤害类型 | 6 | `damage:extra_damage`、`damage:passcd_burn`、`damage:passcd_freeze`、`damage:passcd_shock`、`props_tiroaw:soul_damage`、`props_anan:damage` |
| 附魔 | 24 | `enchantment_skadi` 20 个、`enchantment_myc` 3 个、`enchantment_lamiris` 1 个；旧 `magics` 的两个已随命名空间删除 |

## 启动

数据包加载时运行 `minecraft:function/load` 标签中的四个函数。`minecraft:function/tick` 标签为空，没有每刻常驻的入口。

| 函数 | 作用 |
|---|---|
| `manosaba:framework/load_report` | 设置三条游戏规则，在聊天栏提示数据包已加载 |
| `lobby:trigger_items/inv_test_progress` | 检验大厅道具是否存在 |
| `manosaba:always_run_5t` | 启动每 5 刻一次的常驻循环 |
| `lobby:tutorials/offline_exit_test` | 教程中的离线检测 |

## 运行循环

对局中的进程由 `manosaba:game/game_start` 启动，条件都是 `manosaba:data Gaming` 为 1，到时后用 `schedule` 再次调用自己。魔法的魔力结算与冷却循环由 `game_start` 直接启动（`magic:api/mp/change/mp_change_loop`、`magic:api/cd/decrement/cd_minus_loop`），不在下列函数标签里。

| 进程 | 频率 | 主要内容 |
|---|---|---|
| `manosaba:always_run_5t` | 每 5 刻 | 玩家注册、大厅规则、离线检测，不受对局状态影响 |
| `manosaba:game/game_progress` | 每刻 | 打断吟唱计数、重生点、`#manosaba:tick_running`、地图显示、死亡检测、回血监听、审判庭限位、道具损坏检测、副手保存等 |
| `manosaba:game/game_progress_3t` | 每 3 刻 | `dwitchProg` 偏离静默区间时结算魔女化、魔女化档案检查、物资箱内容检测 |
| `manosaba:game/game_progress_5t` | 每 5 刻 | 受击计时、狼队标记、压力值非法值重置、遗体上报、伤害模块 5 刻结算、`HPmax`/`HPsave` 同步 |
| `manosaba:game/game_progress_1s` | 每秒 | 动态提示、时间戳、线索高亮、附魔描述、角色特殊效果、场景粒子与落地武器检测等 |
| `manosaba:game/game_progress_5s` | 每 5 秒 | `companionT` 转好感度、`HPRsave` 衰减与检测、场上无玩家时自动结束 |
| `manosaba:game/game_progress_30s` | 每 30 秒 | 伤害重置、线索道具永存、常驻游戏结束判定、短期离线计数清零、旁观者回大厅提示 |
| `#manosaba:tick_running` | 每刻 | 八个道具包的 `props_tick`（无 `props_mtiao`）与 `enchantment_skadi:tick` |
| `#api:tick_running` | 每刻 | 毒气 `api:gas/gas_tick` |
| `api:save_offhand/tick` | 每刻 | 由 `game_progress` 直接调用的副手物品保存 |
| 审判庭各环节 | 每秒 | 讨论、投票、辩论、处刑的进度函数，各自自调用 |

## 函数标签

| 标签 | 内容 |
|---|---|
| `minecraft:load` | 四个启动函数 |
| `minecraft:tick` | 空 |
| `manosaba:tick_running` | 道具包与 `enchantment_skadi:tick`（见上表；不再含 `magics:magic_tick`） |
| `api:tick_running` | `api:gas/gas_tick` |
| `manosaba:props_scoreboard_init` | 九个道具包（props、myc、tiroaw、anan、mtiao、songbing、skadi、xlan、wyy）与 `enchantment_skadi:score_init` |
| `manosaba:props_reset` | 上述九个道具包与 `talent:reset` 的重置函数 |
| `manosaba:break_test` | 八个道具包与天赋的损坏检测（props、myc、mtiao、songbing、tiroaw、rain、skadi、talent） |
| `manosaba:weapon_summon` | 场景武器展示实体的生成（当前只有 `manosaba:weapon/main/summon/chisel/chisel_all`） |
| `minigames:reset` | 小游戏 1 至 4 各自的重置 |
| `minigames:minigame_reset` | 小游戏总重置与积分项初始化 |
| `minigames:player_reset` | 小游戏玩家重置 |

## 重置

`manosaba:scoreboard/scoreboard_init` 是全局重置函数，一局结束后调用，也可以在需要时手动调用。它的执行顺序是：

1. 调用 `manosaba:scoreboard/scoreboard_rmv` 移除全部积分项。
2. 重新创建主框架的积分项并设置初值。
3. 依次调用各模块的初始化与重置函数：大厅、小游戏、武器、道具、天赋、魔法、魔法书、任务、物资点、饰品、可破坏物、残骸、地点与导航、伤害、线索、附魔。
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
       ├─ 魔法（magic）与施术道具（magic_book）  ├─ 天赋（talent）  ├─ 饰品（plugins）
       ├─ 任务循环（tasks） ──→ 随机事件（manosaba:random_event）
       ├─ 道具（props*、general_props、food）      ├─ 场景武器（manosaba:weapon）
       ├─ 物资点（supplies）    ├─ 可破坏物（destructible）
       ├─ 附魔（enchantment_skadi、enchantment_lamiris、enchantment_myc）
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
