# 死亡、遗体与尸检

玩家死亡后会在原地留下遗体。遗体可以被搬动、搜索与尸检，尸检结果是一份可出示的线索。

## 死亡判定

- 生命值归零后先经过魔法、道具与饰品的死亡前判定，任一判定生效就不会死亡。
- 没有参与对局的玩家不会被判定死亡。
- 免死类效果会拦截这次死亡，并消耗一次免死次数。

```dev
- `deadtest` 是 `deathCount` 积分项。`game_progress` 每刻对准备且存活、`deadtest` 为 1 的玩家调用 `dead_condition`。
- `dead_condition` 依次执行魔法、道具（`props`、`props_tiroaw`、`props_anan`、`props_mtiao`）与饰品的死亡前检测。任一检测失败则终止，不触发死亡效果。
- 通过全部检测且 `undead` 为 0 时，以玩家 NBT 为参数调用 `dead_effect`。
- `dead_effect` 在游戏未开始或玩家不是准备且存活状态时直接返回。未参与对局的玩家 `deadtest` 每 5 刻被锁定为 0。
```

## 死亡效果

- 重置移动速度、跳跃高度、体型与最大生命值，并移除钝伤效果。
- 播放死亡音效，出现血粒子。
- 5 格内的预备魔女压力值上升 30；5 格内的共犯与杀意魔女压力值下降 15。
- 在原地留下遗体。
- 显示死亡标题与副标题「在下一次开庭之前，请先随意逛逛吧~」。
- 记录最后被玩家伤害的时间、凶手、当前天数与任务计时，5 刻后同步数据并写入全局记录与死亡播报。
- 玩家被传回大厅出生点，设置出生点，清空物品栏。
- 未开庭或处于调查阶段时，5 s 后检查一次是否满足结局条件。

```dev
- 重置为移动速度 0.1、跳跃力度 0.42、体型 1、最大生命值 20，并移除钝伤修饰符。
- 遗体由 `dead_effect` 生成，生成细节见下一节。
- 记录内容为最后被玩家伤害的时间、凶手 UUID、当前天数与任务计时。
- 玩家 `dead` 设为 1，被传送到大厅 -7 0 -198。死亡数据延迟 5 刻同步。
```

## 遗体生成

- 在死亡位置生成一具人形遗体，外观、体型与朝向取自死亡的玩家，姿态为倒地，无敌、静音、不显示名称。
- 遗体骑乘一只容器矿车，保存死者的物品并提供调查入口，见下文「遗体容器与调查」。
- 遗体记录死亡时刻与玩家号数，头顶名字显示为号数。
- 遗体旁会掉落 6 个骨头。
- 处刑过程中死亡时生成的遗体带处刑标记，不能调查，演出结束时清除。

```dev
- 实体为 `mannequin`，标签 `Corpse`，姿态 `fall_flying`。
- 遗体带两个 `interaction` 乘客（高度 -0.9 与 0.1），用于右键交互；`Execution` 遗体不带乘客。
- 记录死亡时刻 `dead_time`（游戏刻）与玩家号数 `num`，`CustomName` 设为号数，加入 `Corpse` 队伍，`discovered` 设为 0。
- 生成时读取死亡玩家当前的体型，调用 `scale_synchronize` 把遗体 `scale` 设为同值；伤害记录在 5 刻后由 `data_synchronize` 复制到遗体与静态数据实体。
```

## 遗体状态

| 状态 | 说明 |
|---|---|
| 未确认死亡 | 还没被上报。开庭前用放大镜调查可以选择是否上报 |
| 已发现 | 上报后发光 80 s，调查阶段结束时清除 |
| 过期 | 开庭时所有遗体都被加上过期标记；开庭后才发现的遗体属于上轮已确认死亡的玩家 |

- 开庭前发现遗体并上报会触发调查阶段。
- 开庭后发现新遗体只做标记，不再触发调查阶段。
- 发现过期遗体时提示「你发现了一具上轮已确认死亡玩家的尸体...」。
- 三种情况都会给发现者加 1 案件数与 150 积分，发现者是预备魔女时压力值上升 10。

```dev
| 状态 | 标记 |
|---|---|
| 未确认死亡 | `discovered` 为 0，`Corpse` 队伍 |
| 已发现 | `discovered` 为 1，`Corpse_discovered` 队伍 |
| 过期 | `overdate` 标签，`Corpse_overdate` 队伍 |

- 开庭前发现遗体走 `corpse_discovered`，并触发调查阶段；开庭后（`judging` 为 1）走 `corpse_discovered_again`；过期遗体走 `corpse_discovered_overdate`。
- 三种情况都给发现者 `case` 加 1、`score` 加 150，预备魔女 `dwitchProg` 加 10。
```

## 遗体清理

- 调查阶段结束：清除已发现的遗体。
- 开庭：清除已发现的遗体、已发现的线索与无关掉落物；未发现遗体 20 格内的血迹与线索保留。
- 处刑演出结束：清除处刑留下的遗体与装置实体。
- 开局、场景重置与全局重置：清除全部遗体。

```dev
- 调查阶段结束清除 `Corpse_discovered` 队伍的遗体与失去载具的 `interaction`。
- 开庭时已发现的遗体、已发现的线索与无关掉落物被删除，未发现遗体 20 格内的血迹与线索保留。
```

## 搬动遗体

- 蹲下空手右键遗体可以抱起遗体；没蹲下时提示「下蹲以抱起尸体，若要调查请先指向别的地方使用放大镜」。
- 抱起期间遗体跟随玩家，松开蹲下即放下。
- 遗体还在流血时，搬动过程会在地面留下血迹。

```dev
- 遗体的 `bleed_stat` 大于 0 时，搬动过程生成血迹。
```

## 遗体容器与调查

- 遗体生成时骑乘一只容器矿车。右键打开后，可在容器界面直接查看、取放死者留下的物品；旧版玩家物品栏里的「搜索遗体」按钮与双向映射槽位已移除。
- 容器中放有「调查遗体」按钮。点击后会在光标上给出一份尸检报告，并重新补回按钮；一具遗体可重复调查。
- 处刑中生成的遗体带有处刑标记，主要用于演出，不能按普通遗体调查。

```dev
- 容器由 `framework/dead/chest/init.mcfunction` 写入：依次把副手、快捷栏前四格、四件盔甲、四个饰品/插件槽与两个钥匙槽中的非空物品复制到容器矿车。带 `item_name="weapon"` 的武器会在死亡时掉到遗体旁，不放进容器。
- 生成的是 `chest_minecart`，标签 `Corpse`、`undiscoverd`，名称写为「<玩家名>的遗体(右键打开)」，并骑乘在新生遗体的 `mannequin` 上。
- `chest_monitor/second` 每秒检查容器第 26 格是否缺少 `barrier[item_name="corpse_check"]`；缺少时执行 `interaction/corpse_check/detect`，读取被点击图标对应的物品到临时容器 `1029 43 999`，生成 `clue:common`，再向附近存活玩家发放报告。
- 图标由 `chest_monitor/check_corpse_icon` 写回。调查入口在 `framework/dead/chest/`。
```

## 尸检

- 打开遗体容器并点击「调查遗体」后生成尸检报告；开庭前用放大镜对准 3 格内的未确认遗体，也会进入遗体发现与上报流程。
- 报告是一份线索道具，名称为「<玩家名>的尸检报告」，可放入线索栏并在庭审时出示。
- 开庭前首次发现未确认遗体时，聊天栏会先询问「要上报该尸体吗?」并给出【确定】/【取消】；确定后才进入上报与调查阶段，取消不改动遗体状态。开庭后再次发现新遗体则直接按上轮已确认死亡处理。

```dev
- 文书生成：`interaction/corpse_check/detect` 调用 `corpse_check_macro` 写入 `clue:common`，`interaction/corpse_check/give` 调用 `corpse_check` 后把 `short_grass` 线索道具放到玩家光标，`custom_data={clue:1b}`、模型为 `paper`。
- 首次上报：`corpse_check` 在 `judging=0`、发现未过期未确认遗体时启用 `/trigger corpse_report`；`game_progress_5t` 对 `corpse_report=1` 的玩家调用 `corpse_discovered`，为 0 则取消。
- 上报后由 `corpse_discovered_operate` 把遗体加入 `Corpse_discovered` 队、发光 80 s、`discovered=1` 并设置定位栏。`corpse_discovered_again` 处理开庭后新遗体。
```

### 死亡时间

尸检报告按死亡到被发现的时间给出描述：

| 差值（刻） | 显示 |
|---|---|
| 1 至 600 | 刚刚 |
| 601 至 3000 | 一个任务内 |
| 3001 至 13200 | 一天以内 |
| 13201 至 26400 | 一天前 |
| 26401 以上 | 数天前 |

```dev
差值等于当前游戏刻与遗体 `dead_time` 的差。
```

### 伤害记录

- 每种伤害类型分别累计伤害值，并记录最近一次受伤的伤害值。
- 玩家伤害与烧烫伤的累计值上限为 20，其他类型是否封顶待确认。
- 利器与钝器的受击次数分开记录。
- 玩家死亡 5 刻后，这些数值复制到遗体，供尸检报告使用。

```dev
- 伤害模块为每种伤害类型记录两个积分项：`xxx_damage` 为累计伤害值，`xxx_stat` 为最近一次受伤的伤害值。
- 每次受伤时 `xxx_stat` 取 `HPsave` 与 `HP` 的差值，并累加到 `xxx_damage`。玩家伤害与烧烫伤的累计值上限为 20，其他类型是否封顶待确认。
- 玩家死亡后再次结算时，若该类型的累计值为 0，则把 `HPsave` 记为该类型的伤害值。
- 利器与钝器的受击次数分别记在 `sharpC` 与 `bluntC`，实现写在 `datapacks/manosaba/data/damage/function/`。
```

### 死因描述

尸检报告按累计伤害值分档，把数值转成体表描述，每种类型最多给出一条。

| 类型 | 分档（累计伤害值） |
|---|---|
| 坠伤 | 1 至 2、3 至 7、8 至 12、13 以上 |
| 震荡 | 1 至 3、4 至 11、12 以上 |
| 触电 | 1 至 3、4 至 11、12 以上 |
| 灼伤 | 1 至 4、5 至 8、9 至 14、15 以上 |
| 冻伤 | 1 至 4、5 至 8、9 至 14、15 以上 |
| 溺水 | 1 至 2、3 至 8、9 至 14、15 以上 |
| 窒息 | 1 至 2、3 至 8、9 至 14、15 以上 |
| 玩家伤害 | 1 至 4、5 至 10、11 以上 |
| 弹射物伤害 | 1 至 4、5 至 10、11 以上 |
| 休克 | 1 至 15、16 至 24、25 至 32、33 以上 |
| 其他 | 1 以上 |

- 分档由低到高对应轻微、中度、重度描述。
- 玩家伤害大于 0 时另附利器与钝器描述：受击次数 1 为一处，2 至 3 为三两处，4 以上为多处。
- 存在其他伤害时，提示无法直接确认的受伤因素。
- 报告末尾附发现时间（天数与任务序号）与线索槽说明。

```dev
| 类型 | 积分项 |
|---|---|
| 坠伤 | `fall_damage` |
| 震荡 | `explode_damage` |
| 触电 | `shock_damage` |
| 灼伤 | `burn_damage` |
| 冻伤 | `freeze_damage` |
| 溺水 | `drown_damage` |
| 窒息 | `inwall_damage` |
| 玩家伤害 | `player_damage` |
| 弹射物伤害 | `projectile_damage` |
| 休克 | `bleed_damage` |
| 其他 | `other_damage` |

- 分档与描述文案写在 `corpse_check_macro`。
```

## 死亡播报与记录

- 死亡播报包含：死者的身份与名字（活动模拟模式的南瓜幽灵显示为独立身份）；最后被玩家伤害过时，写出凶手的身份与名字与相应的凶杀描述；死因文本；异常状态；死亡时的天数、任务序号与任务剩余秒数。
- 同一条消息发给已死亡玩家与未参与对局的玩家。
- 处刑过程中不生成死亡播报。
- 异常状态按累计伤害值分档：

| 异常状态 | 分档 |
|---|---|
| 休克 | 16 至 24、25 至 32、33 以上 |
| 灼伤 | 5 至 8、9 至 14、15 以上 |
| 冻伤 | 5 至 8、9 至 14、15 以上 |
| 溺水 | 3 至 8、9 至 14、15 以上 |
| 窒息 | 3 至 8、9 至 14、15 以上 |
| 坠伤 | 3 至 7、8 至 12、13 以上 |
| 震荡 | 1 至 3、4 至 11、12 以上 |
| 挤压 | 1 至 3、4 至 11、12 以上 |
| 触电 | 1 至 3、4 至 11、12 以上 |
| 玩家伤害 | 1 以上 |
| 弹射物伤害 | 1 以上 |

- 有出血等级且最近一次出血伤害大于 0 时，还会显示「浅表出血 I」「浅表出血 II」「静脉出血」或「大出血」。

```dev
- `dead_broadcast` 在非处刑阶段（`isExecuting` 不为 1）生成记录，死因文本由 `dead_reason` 按最近一次受伤类型生成；凶杀播报由 `murder_reason` 按凶手最后造成的伤害类型套用专属描述。
- 出血等级：`bleed_degree` 1 至 4 且 `bleed_stat=1..` 时依次播报浅表出血 I、浅表出血 II、静脉出血、大出血；挤压按 `crush_damage` 1..3、4..11、12.. 分三档。
- 其他模块可用 `manosaba:api/dead_reason` 注册自定义通常死亡或凶杀播报。
| 异常状态 | 积分项 |
|---|---|
| 休克 | `bleed_damage` |
| 灼伤 | `burn_damage` |
| 冻伤 | `freeze_damage` |
| 溺水 | `drown_damage` |
| 窒息 | `inwall_damage` |
| 坠伤 | `fall_damage` |
| 震荡 | `explode_damage` |
| 触电 | `shock_damage` |
| 玩家伤害 | `player_damage` |
| 弹射物伤害 | `projectile_damage` |

- 记录写入 `game:logs`。
```

## 死亡玩家的状态

- 死亡后玩家被传回大厅，物品栏清空，并获得持续的饱和效果。
- 物品栏维持为两件道具：快捷栏第 5 格为「观看演定」，第 8 格为「参与间憩」（小游戏未进行时）。
- 「观看演定」把玩家设为旁观并附身一名随机存活玩家。只在已确认死亡时可用；未确认死亡时提示「您当前为未确认死亡状态，无法进入观战状态，耐心等到下次开庭吧~」。
- 开庭时所有死亡玩家进入已确认死亡状态，被处刑者在闭庭时进入。
- 旁观状态有限制：进入方块内部时会被传回记录的位置。
- 旁观者可以返回大厅，提示每秒显示，返回用的触发器每 30 s 重新启用。
- 死亡玩家会收到死亡播报与全局记录消息。

```dev
- 物品栏由 `inv_noplaying` 维持；每 5 刻给予饱和。
- 「观看演定」仅在 `Dead` 队伍中可用，旁观限制由 `spectator_limit` 实现。
- 返回大厅执行 `/trigger hub`，提示由 `limit_progress` 每秒显示，`game_progress_30s` 每 30 s 重新启用触发器。
- 旁观与返回写在 `datapacks/manosaba/data/manosaba/function/spectator/`。
```

## 断线重连

- 庭审阶段离线：提示「你于庭审阶段离线，已自动离开对局」，并退出对局。
- 其他对局中离线的玩家按离线时长处理：30 s 以内算短时间离线，31 s 及以上算长时间离线。
- 短时间离线：前三次提示并移出对局，第四次做完整重置。计数每 30 s 清零。
- 长时间离线：直接退出对局。
- 退出对局时如果游戏正在进行，会把玩家记为断线。
- 小游戏中的离线玩家按小游戏重置处理；未参与对局的离线玩家按退出处理。

```dev
- `offline_test` 每 5 刻运行一次。`isLeave` 每 5 刻对所有玩家置 1、再对在线玩家置 0，因此 `isLeave` 为 1 表示玩家当前离线。
- 短时间离线按 `offlineC` 计数：前三次执行 `player_reset_playing`，第四次执行 `player_reset`。长时间离线直接执行 `player_reset`。
- 离线时长取玩家 `gameSec` 与全局 `gameSec` 的差值：-30 以内为短时间离线，-31 及以下为长时间离线。
- `player_reset` 在游戏进行中把玩家加入 `Disconnect` 队伍。
- 相关源码：`datapacks/manosaba/data/manosaba/function/game/offline_reset/`。
```

## 游戏结束检测

- 每秒检查一次。玩家死亡后 5 s、审判结束后 5 s 以及每 30 s 的常驻检测也会检查。
- 开局第一天的任务开始前不判定。
- 判定条件与四种结局见[游戏流程](flow.md)。

```dev
- `game_end_detect` 每秒自调用一次，另有 5 s 与 30 s 的调用。
- `day` 小于 1 时不判定。坐标 1036 42 1007 的拉杆通电时跳过判定（调试用）。
- 调试用 `game_end_detect_force` 可无视拉杆强制判定。
- 相关源码：
  - 死亡判定与效果：`datapacks/manosaba/data/manosaba/function/framework/dead/`
  - 遗体、尸检与遗体物品：`datapacks/manosaba/data/manosaba/function/framework/corpse/`
  - 遗体交互：`datapacks/manosaba/data/manosaba/function/interaction/corpse/`
  - 物品栏与遗体槽位：`datapacks/manosaba/data/manosaba/function/framework/players/inventory/`
  - 遗体容器：`datapacks/manosaba/data/manosaba/function/framework/dead/chest/`
  - 死亡播报接口：`datapacks/manosaba/data/manosaba/function/api/dead_reason/`
  - 放大镜入口：`datapacks/manosaba/data/manosaba/function/framework/survey/magnify_used.mcfunction`
  - 伤害记录：`datapacks/manosaba/data/damage/function/`
  - 尸检报告生成：`datapacks/manosaba/data/clues/function/api/autopsy_report.mcfunction`
  - 旁观与返回大厅：`datapacks/manosaba/data/manosaba/function/spectator/`
  - 断线重连：`datapacks/manosaba/data/manosaba/function/game/offline_reset/`
  - 游戏结束检测：`datapacks/manosaba/data/manosaba/function/game/game_end/`
  - 模块说明：`datapacks/manosaba/docs/开发必读.md`
```

