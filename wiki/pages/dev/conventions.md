# 开发约定

本页整理自 `datapacks/manosaba/docs/开发必读.md` 和源码中的常见写法。

## 模块登记

- 每个独立命名空间有一个 `scoreboard_init`（或 `score_init`）函数，用来创建本命名空间用到的积分项。
- 每个命名空间还有一个重置函数（常见名 `xxx_reset`、`reset`），用来恢复积分项、标签和 `schedule` 调用，让模块回到游戏开始前的样子。
- 重置函数必须登记到 `manosaba:scoreboard/scoreboard_init`，否则全局重置时不会执行。登记方式有两种：在 `scoreboard_init` 中直接调用，或加入函数标签 `#manosaba:props_reset`、`#manosaba:props_scoreboard_init`。
- 2.5 的魔法与施术道具分别用 `magic:score_init`、`magic_book:score_init` 创建积分项，并由 `manosaba:scoreboard/scoreboard_init` 直接调用（`manosaba:function/scoreboard/scoreboard_init.mcfunction` 第 349–355 行附近）；旧版 `magics:scoreboard/score_init`、`magics:magic_reset` 已随 `magics` 命名空间删除。道具包（含新增的 `props_xlan`、`props_wyy`）与 `enchantment_skadi` 的登记见 `manosaba/tags/function/props_scoreboard_init.json`、`props_reset.json` 与 `tick_running.json`。

## 性能

- 非必要不使用每刻常驻运行的函数。有循环需求的功能用自调用结构实现：`start` 调用 `progress`，`progress` 在终止条件满足时用 `schedule` 再次调用自己。
- `schedule` 的延迟取不影响功能的最大间隔。
- 地图上的展示实体很多，使用 `@e` 选择器时必须加 `type` 参数限制，并避免高频运行。

## 积分项

- 计算用到的常量必须在数据包中声明并赋值，保证全局重置后函数仍能正常运行。
- 全局数据存放在虚拟玩家 `manosaba:data`，也可以用其他虚拟玩家。
- `HPmax` 是只读积分项，不要修改。
- 修改玩家魔女化时只改 `dwitchProg`，不要直接改 `witchProg`，否则玩家收不到魔女化变化提示。

## 常用状态积分项

| 积分项 | 持有者 | 含义 |
|---|---|---|
| `Gaming` | `manosaba:data` | 0 游戏未开始，1 游戏已开始 |
| `judging` | `manosaba:data` | 0 未发现遗体，1 从发现遗体到审判结束 |
| `surveyT` | `manosaba:data` | 大于 0 表示调查阶段正在进行 |
| `ready` | `manosaba:data` | 本局玩家总数 |
| `Playing` | 玩家 | 0 不在游戏中，1 正在游戏 |
| `ready` | 玩家 | 0 已准备，1 未准备 |
| `dead` | 玩家 | 0 存活，1 死亡 |
| `deadtest` | 玩家 | 死亡检测器，变为 1 后进入死亡判定 |
| `num` | 玩家 | 玩家号数 1 至 20，对应队伍 `num1` 至 `num20` |
| `cd1`、`cd2`、`cd3` | 玩家 | 通常术、联携术、解放术的冷却（秒）；`cd1d`、`cd2d`、`cd3d` 记录十分之一秒 |
| `MP` | 玩家 | 魔力值 |
| `witchProg`、`dwitchProg`、`dwitchProgMulti` | 玩家 | 魔女化进度、变化量、结算倍率 |
| `MagicSort` | 玩家 | 魔法种类 |
| `HP` | 玩家 | 当前生命值 |

完整的积分项列表见[积分榜](scoreboards.md)。

## 常见事件入口

| 事件 | 入口函数 | 条件 |
|---|---|---|
| 玩家死亡 | `manosaba:framework/dead/dead_effect` | 游戏中的玩家 `deadtest` 为 1，用 `with entity` 传入玩家数据 |
| 遗体与尸检 | `manosaba:framework/corpse/corpse_check` | 用放大镜调查遗体 |
| 审判庭 | `manosaba:framework/tribunal/tribunal_start` | 调查阶段结束 |
| 胜负判定 | `manosaba:game/game_end/game_end_detect` | 玩家死亡后、审判结束后 |
| 全局记录 | `manosaba:game/logs/log_record` | 把文本组件存入 `game:logs` 的 `msg` 键后调用，无需传参 |
| 自定义死亡播报 | `manosaba:api/dead_reason/` | 见 `manosaba/function/api/dead_reason/README.md`，分凶杀播报与通常死亡播报 |

## 物品约定

- 物品名称的颜色表示稀有度，从低到高为灰、白、绿、蓝、紫、橙、红。
- 场景武器的 `item_name` 必须是 `weapon`。
- 利器物品带 `custom_data={sharp:1b}`，钝器物品带 `custom_data={blunt:1b}`。伤害模块和线索模块按这两个标签触发流血、钝伤和溅血。
- 道具损坏检测：在命名空间下创建 `break_test.mcfunction`，并加入标签 `manosaba:break_test`。
- 通用线索生成用 `clues:api/broken_item`，分 `summon` 与 `replace` 两种方式。

## 目录命名习惯

源码中常见的目录名：

| 目录 | 用途 |
|---|---|
| `scoreboard/`、`score/` | 积分项初始化 |
| `api/` | 对外接口 |
| `give/`、`regive/` | 发放道具、重新发放道具 |
| `effection/` | 道具或魔法生效时的效果 |
| `asks/` | 道具使用时向玩家提问或检测条件 |
| `main/` | 模块主流程 |
| `frame/` | 任务框架 |

## 注释

开发必读要求简单注释代码。源码中的注释多为中文，常用 `#` 分隔的小标题说明一段功能。

## 调试入口

| 入口 | 作用 |
|---|---|
| `manosaba:debug/reload` | 强制执行全局重置 |
| `manosaba:debug/playing_status` | 强制调用全部游戏进程 |
| 坐标 (1036, 42, 1007) 的拉杆 | 通电时跳过胜负判定 |
| `manosaba:game/game_end/game_end_detect_force` | 无视拉杆强制判定胜负 |

## 文件位置

- `datapacks/manosaba/docs/开发必读.md`
- `datapacks/manosaba/data/manosaba/function/scoreboard/scoreboard_init.mcfunction`
