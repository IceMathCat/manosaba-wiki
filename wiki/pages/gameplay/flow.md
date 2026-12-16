# 游戏流程

《囚庭演定》一局游戏从进入大厅到复盘重置的完整过程。计时与判定条件以数据包为准。

## 阶段总览

| 阶段 | 触发条件 | 时长 | 玩家经历的事 |
|---|---|---|---|
| 进入大厅 | 进入世界且还没登记 | 无 | 传送到大厅出生点，显示标题，播放大厅音乐 |
| 准备与开始 | 至少 4 名玩家准备后使用开始道具 | 倒计时 15 s | 统计准备人数，锁定准备名单 |
| 分配身份与魔法 | 开始道具的倒计时结束 | 约 25 s | 分配号数、阵营身份、血型与魔法种类；天赋模块暂未启用 |
| 开局 | 开场展示结束 | 无 | 解除定身，发放魔法道具，刷新场景武器 |
| 任务循环 | 开局后 8 s，或每天天亮后 30 s | 每天 4 个任务，每个 150 s 有效时间加 20 s 缓冲 | 分配并计时任务，结束后收押，进入夜晚 |
| 玩家死亡 | 生命值归零且通过死亡前判定 | 无 | 留下遗体，改变周围玩家的压力值，传回大厅 |
| 发现遗体 | 靠近遗体右键打开遗体背包，点击上报图标并确认 | 播报 23 s | 任务计时暂停，遗体标记为已发现 |
| 调查阶段 | 遗体播报结束 | 260 s | 勘察现场，禁止直接攻击，可投票跳过 |
| 魔女审判 | 调查阶段结束 | 开庭展示 27 s；讨论 99 s、投票 30 s、初次审问 93 s、自由辩论 921 s（第二案起 903 s） | 传唤至审判庭，讨论、投票、审问、辩论 |
| 认罪与坦白 | 投票结果确定被处刑者后 | 询问 10 s；认罪后坦白最多 60 s，可被投票跳过 | 被票选者选择是否认罪；认罪进入坦白环节，否则直接进入处刑 |
| 处刑 | 认罪询问结束、坦白结束或被跳过 | 55 s | 随机处刑装置执行处刑，处刑台周围有空气墙 |
| 胜负判定 | 玩家死亡、审判结束、每 30 s，以及每秒一次 | 判定后 3 s 播报结局 | 按存活身份与越狱进度判定 |
| 复盘与重置 | 结局播报后 2 s | 5 s 后全局重置 | 输出本局复盘与身份名单，重置全部数据 |

```dev
| 阶段 | 相关函数 |
|---|---|
| 进入大厅 | `manosaba:player_regis`，由 `manosaba:always_run_5t` 每 5 刻检测 |
| 准备与开始 | `lobby:trigger_items/effection/ready`、`lobby:trigger_items/effection/start` |
| 分配身份与魔法 | `manosaba:game/game_start_display`，由 `manosaba:game/game_start` 启动 |
| 开局 | `manosaba:game/start_display/matches1` |
| 任务循环 | `tasks:task_frame/daily_task_start`、`tasks:task_frame/task_start`、`tasks:task_frame/task_minus` |
| 玩家死亡 | `manosaba:framework/dead/dead_condition`、`manosaba:framework/dead/dead_effect` |
| 发现遗体 | `manosaba:framework/corpse/corpse_check`、`manosaba:framework/corpse/corpse_discovered` |
| 调查阶段 | `manosaba:framework/corpse/survey_start`、`manosaba:framework/corpse/survey_progress` |
| 魔女审判 | `manosaba:framework/tribunal/tribunal_start` |
| 处刑 | `manosaba:framework/tribunal/execution/execution_start`、`manosaba:framework/tribunal/execution/execution_progress` |
| 胜负判定 | `manosaba:game/game_end/game_end_detect` |
| 复盘与重置 | `manosaba:game/game_end/game_reset`、`manosaba:scoreboard/scoreboard_init` |
```

## 进入大厅

- 还没登记的玩家走进大厅出生点 100 格内（创造模式除外）会被传送到出生点，看到标题、听到大厅音乐，并获得 7 s 失明与 8 s 黑暗。
- 待在大厅里的玩家持续获得饱和效果，不会饿。
- 游戏未进行时，不在对局中也不在教程中的玩家被设为冒险模式并送回大厅。
- 教程进行中不能准备。

```dev
- 登记由 `manosaba:always_run_5t` 每 5 刻检测：大厅出生点 -7 0 -198 附近 100 格内、未注册（`isRegis` 为 0）的非创造模式玩家执行 `manosaba:player_regis`。
- `player_regis` 把玩家传送到 -7 0 -198，给予 7 s 失明与 8 s 黑暗，显示标题，播放大厅音乐，并调用 `manosaba:framework/reset/player_reset`。
- 大厅区域为 x=-49 y=19 z=-98 起，dx=63 dy=-29 dz=-128；区域内的玩家每 5 刻获得 3 s 饱和 255。
- 教程由 `lobby:tutorials/tutorial_1` 负责，教程进行中（`tutorialT` 大于 0）不能准备。
```

## 准备与开始

- 准备：使用准备道具。游戏进行中或教程中无效。
- 取消准备：使用取消准备道具，仅在游戏还没开始时生效。
- 开始：使用开始道具。游戏进行中或倒计时期间无效。
- 准备人数少于 4 人时使用开始道具，提示「至少需要四名玩家才可开始游戏！」。
- 准备队列满 20 人时，使用准备道具提示「加入失败，准备队列已满！」。
- 大厅设置可以开启管理员限制：开启后操作准备与开始的人必须是管理员，并在提示中点击确认。
- 倒计时 15 s，每秒显示标题。倒计时期间可以用取消开始道具中止。
- 倒计时结束时显示「『囚庭演定』即将开始！」，对局开始。

```dev
- `lobby:game_start/minus_start` 把 `lobby_minus` 设为 15，每秒递减并显示标题，倒计时期间可用取消开始道具中止。
- 倒计时剩 2 s 时 `manosaba:data Gaming` 设为 -1，剩 1 s 时调用 `manosaba:game/game_start`。
- `game_start` 记录本局玩家数到 `manosaba:data ready`，显示「『囚庭演定』即将开始！」，对准备玩家执行 `player_start` 与伤害重置，把 `Gaming` 设为 1、`Playing` 设为 1。
- `player_start` 重置移动速度 0.1、跳跃力度 0.42、安全坠落距离 4，清空物品与状态效果，并把体型设为 1.15 至 1.50 之间的随机值（`player_scale` 为 1150 至 1500）。
- `game_start` 启动各游戏进程（每刻、每秒、每 3 刻、每 5 刻、每 5 s、每 30 s），重置任务、道具、饰品与可破坏物，开启昼夜循环并把时间设为 0。
- 管理员限制：`manosaba:data needAdmin` 为 1 时，操作者需要 `isAdmin` 为 1，并在提示中点击确认。
```

## 分配身份与魔法

开场展示约 25 s。展示期间玩家被定住，并按号数送进各自的牢房。下表的时间是展示开始后的秒数，事件按顺序发生。

| 展示开始后 | 玩家经历 |
|---|---|
| 1 s | 获得 22 s 失明、22 s 黑暗、22 s 缓慢 II、339 s 抗性 IX；提示「你感到意识模糊...」；随机分配号数 1 至 20 |
| 3 s | 全体定身，不能移动与跳跃 |
| 4 s | 按号数传送到牢房出生点，视角拉近 |
| 5 s | 提示「...你是谁？」；清理上一轮遗体与线索 |
| 6 s | 分配阵营身份 |
| 10 s | 分配血型 |
| 11 s | 调整共犯与魔女的护甲基值，发送魔女阵营内部名单；告知魔女仪礼剑将在第二个任务结束后解禁 |
| 13 s | 提示「你将饰演...」 |
| 16 s | 分配魔法种类 |
| 22 s | 解除定身，进入开局 |
| 25 s | 按号数提示牢房号：1 至 2 号为 1 号牢房，每两号一间，到 10 号牢房为止 |

身份分配的规则见[阵营与身份](factions.md)。

```dev
- 展示计时 `start_displayT` 从 20 每秒减 1，到 -5 为止，共 25 s。正文表的「展示开始后」秒数等于 20 减去该计时。
- 展示由 `game_start_display` 每秒自调用一次。

| 计时 | 事件 |
|---|---|
| 19 | 给予 22 s 失明、22 s 黑暗、22 s 缓慢 II、339 s 抗性 IX；提示「你感到意识模糊...」；调用 `num_assign` 随机分配号数 1 至 20 并加入对应队伍 |
| 18 | 重置饰品 |
| 17 | 全体定身（移动速度与跳跃力度设为 0） |
| 16 | 按号数传送到牢房出生点，相机距离设为 0 |
| 15 | 提示「...你是谁？」；清理上一轮遗体与线索 |
| 14 | 调用 `role_assign` 分配阵营身份 |
| 10 | 调用 `identity_assign` 分配血型 |
| 9 | 共犯护甲基值设为 10、魔女设为 4；发送魔女阵营名单；提示魔女仪礼剑在第二个任务结束后解禁（预备魔女伤害抑制调用已被注释） |
| 7 | 提示「你将饰演...」 |
| 6 | 写入阵营日志并读取身份存储 |
| 5 | 调用 `inventory_assign_loop`；`talent:start` 调用已被注释 |
| 4 | 调用 `magic_assign` 分配魔法种类 |
| -2 | 调用 `matches1` 进入开局 |
| -5 | 按号数提示牢房号（号数 1 至 2 为 1 号牢房，每两号一间，至 10 号牢房） |
```

## 开局

- 定身解除，玩家可以移动与跳跃。
- 发放魔法道具，提示「魔力值恢复、玩家受伤将在第一次任务结束后逐步解禁，请注意...」。
- 此后每 30 s 检查一次压力值变化。
- 清理上一轮遗体与线索，刷新场景武器，流血效果启用。
- 8 s 后开始第一天的任务。

```dev
- `matches1` 调用 `majo_operation` 完成魔女阵营初始化，随后解除定身（移动速度 0.1、跳跃力度 0.42）。
- 启动压力值检测 `witchprog_check`，此后每 30 s 运行一次。
- 把 `manosaba:data day` 设为 0，8 s 后开始第一天的任务。
- 启动流血组件，刷新场景武器。
```

## 任务循环

- 每天 4 个任务，每个任务有 150 s 有效时间，另有 20 s 缓冲。
- 前 3 个任务结束后进入下一个任务；第 4 个任务结束后收押。
- 收押：玩家要回到自己的牢房，没回牢房的玩家受罚。
- 夜晚：全体定身并获得 13 s 黑暗，倒计时结束后恢复移动，时间回到清晨，30 s 后开始下一天。
- 夜晚结束时结算伤情：带伤的玩家随机不变、恶化 2 点、好转 2 点或好转 4 点。
- 审判期间任务计时暂停：发现遗体时任务条变白，开庭时任务条隐藏。
- 任务的种类、奖励与失败惩罚见[任务系统](tasks.md)。

```dev
- `tasks:task_frame/daily_task_start` 把 `day` 加 1、`taskC` 归零，并调用 `task_start`。
- `task_start` 把 `taskC` 加 1（取值 1 至 4），把 `taskT` 设为 150 s，并分配任务。
- `task_minus` 每秒把 `taskT` 减 1。`taskT` 为 0 时，`taskC` 不超过 3 进入 `task_end`，`taskC` 为 4 进入收押 `tasks:back_prison/back_end`。
- 收押后由 `back_detect` 检查玩家是否回到自己的牢房，未回牢房者受罚，随后调用 `manosaba:game/daily/night`。
- 夜晚：`nightT` 从 12 递减。开始时全体定身并给予 13 s 黑暗，倒计时结束后恢复移动、时间设为 0，30 s 后开始下一天。
- 夜晚结束时对带伤玩家执行 `injury_recovery`，随机判定伤情不变、恶化 2 点、好转 2 点或好转 4 点。
- 审判期间（`judging` 为 1）任务计时暂停。
```

## 玩家死亡

- 生命值归零后先经过魔法、道具与饰品的死亡前判定，任一判定生效则不会死亡。
- 死亡会留下遗体，玩家被传回大厅，物品栏清空。
- 5 格内的预备魔女压力值上升 30，5 格内的共犯与杀意魔女压力值下降 15。
- 死亡 5 s 后检查一次是否满足结局条件。
- 遗体的搬动、搜索与尸检见[死亡、遗体与尸检](death.md)。

```dev
- `game_progress` 每刻检测准备且存活、`deadtest` 为 1 的玩家，调用 `dead_condition`。
- `dead_condition` 依次执行魔法、道具、饰品的死亡前检测。任一检测阻止死亡时流程终止。`undead` 大于 0 的玩家由魔法模块拦截。
- `dead_effect` 仅在 `Gaming` 为 1 且玩家为准备、存活状态时生效。
- 遗体：在死亡位置生成人形实体，标签 `Corpse`，复制玩家装备，记录死亡时间与号数。处刑过程中死亡时标签为 `Execution`。
- 玩家 `dead` 设为 1，被传回大厅 -7 0 -198，物品栏清空，显示死亡标题。
- 死亡数据延迟 5 刻同步，用于死亡播报与全局记录。
- 遗体的生成细节见[死亡、遗体与尸检](death.md)。
```

## 发现遗体

- 靠近遗体右键打开遗体背包，点击其中的上报图标；也可用放大镜对准 3 格内的遗体。附近有还没上报的新遗体时提示「要上报该尸体吗?」，点击「确定」后上报。
- 没有可上报的遗体时提示「周围没有尸体」。
- 上报后遗体发光 80 s，任务计时暂停，典狱长播报 23 s，播报中提示「魔女审判将于4分钟后举行，还请各位注意」，播报结束进入调查阶段。
- 发现者案件数加 1，积分加 150；发现者是预备魔女时压力值上升 10。
- 开庭后才发现的新遗体只做标记，不再触发调查阶段。上轮已经确认死亡的遗体另有单独提示。
- 尸检与线索的细节见[调查与线索](survey.md)。

```dev
- 新版遗体为可右键打开的遗体背包：`framework/dead/chest/interaction/report/detect` 在点击上报图标后调用 `corpse_check`；`survey/magnify_used` 用放大镜对准 3 格内遗体时也会调用它。未开庭且 3 格内有未发现的非过期遗体时，启用 `corpse_report` 触发器并发送可点击的「要上报该尸体吗?」确定／取消提示。
- 玩家确认后，`game_progress_5t` 调用 `corpse_discovered`。3 格内没有未发现遗体时提示「周围没有尸体」。
- `corpse_discovered` 把 `judging` 设为 1、`discoverT` 设为 23，遗体获得 80 s 发光并加入已发现队伍。
- 发现者：`case` 加 1、`score` 加 150，预备魔女 `dwitchProg` 加 10，获得 `discover` 标签。
- `corpse_display` 在 23 s 内由典狱长播报，结束时调用 `survey_start`。
- 开庭后再次发现新遗体时调用 `corpse_discovered_again`，只标记遗体；上轮遗留的遗体走 `corpse_discovered_overdate`。
```

## 调查阶段

- 调查阶段 260 s，显示调查阶段进度条：剩余 181 至 260 s 为绿色，91 至 180 s 为黄色，1 至 90 s 为红色。
- 剩余 235 s 时全体获得保护，直接攻击不再造成伤害，提示「调查阶段保护机制已生效，当前阶段无法进行直接攻击行为！」。
- 同一时刻起可以发起跳过投票，条件见[魔女审判](tribunal.md)。
- 剩余 1 s 时解除保护，清理已发现的遗体，进入魔女审判。

```dev
- `survey_start` 把 `surveyT` 设为 260 s，并显示调查阶段进度条。
- 剩 235 s 时：全体获得攻击伤害 -999.9 的修饰符 `survey:forbid_pvp`，同时初始化跳过投票。
- 剩 1 s 时：移除禁刀修饰符，调用 `tribunal_start`，并清理已发现的遗体。
- 跳过投票的判定与投票面板见[魔女审判](tribunal.md)。
```

## 魔女审判

- 开庭后昼夜循环停止，存活玩家获得无限抗性，魔力值暂存并停止恢复，越狱进度条隐藏。
- 场景清理：已发现的遗体、已发现的线索与无关掉落物被清除；未发现遗体 20 格内的血迹与线索保留。
- 开庭展示 27 s：显示「◈ 开庭 ◈」，列出存活玩家的名字，隐藏任务条并发放档案，全体定身；展示开始约 3 s 后传送到审判庭，约 9 s 后解除定身。
- 环节顺序：讨论环节、投票、初次审问、自由辩论，之后进入认罪询问与处刑。新版各环节时长为讨论 99 s、投票 30 s、初次审问 93 s、自由辩论 921 s（第二案起 903 s）。
- 投票确定处刑对象后先询问是否认罪；认罪可主动进入坦白环节，该环节最多 60 s，其他玩家可以投票跳过。拒绝认罪、询问超时或坦白结束后进入处刑。
- 各环节的规则见[魔女审判](tribunal.md)。

```dev
- `tribunal_start` 关闭昼夜循环，给予全体存活玩家无限抗性，保存并清空魔力值，停止魔力值恢复，隐藏越狱进度。
- 把 `tribunalT` 设为 540 刻、`judging` 与 `judge_start` 设为 1、`case` 加 1，显示「◈ 开庭 ◈」，全体定身，显示玩家名称，隐藏任务条，发放档案。
- `tribunal_title` 每刻运行：剩 481 刻时把存活玩家与旁观者传送到审判庭，剩 360 刻时解除定身，剩 2 刻时 3 s 后进入讨论环节。
- 自由辩论内含审问、梳理、推论、反驳、驳论五类发言。
- 新时长来源：`discuss_start` 把 `discussT` 设为 99，`judge_start` 把 `judgeT` 设为 93；`debate_start` 在首案把 `debateT` 设为 921，第二案起设为 903。
- 坦白：`vote_result` 在结果确定后 5 s 调度 `guilty/guilty_msg`，向被处刑者显示「是否认罪？」的【是】／【否】按钮并启用 `guilty_trigger`；10 s 内未选择则自动进入处刑。认罪触发 `guilty/guilty_start`，把 `guiltyT` 设为 60 并显示「坦白环节」状态条；`guilty/guilty_loop` 在剩余 55 s 起初始化跳过判定，玩家可投票跳过。拒绝、超时、结束或被跳过后 3 s 调用 `execution/execution_start`。
```

## 处刑

- 投票结果确定后约 5 s 询问被处刑者是否认罪。拒绝、10 s 询问超时，或认罪后的坦白环节结束／被投票跳过，再过 3 s 开始处刑环节，处刑阶段共 55 s。
- 处刑台周围新增空气墙，防止处刑过程中离开范围。
- 随机选择一种处刑装置。剩余 50 s 时装置出现，剩余 40 s 时开始处刑，剩余 11 s 时被处刑者仍存活则再次处刑。
- 闭庭：返还魔力值，恢复魔力值恢复与越狱进度显示，被处刑者死亡，存活玩家传回牢房，任务继续计时。
- 闭庭 5 s 后检查是否满足结局条件。
- 装置的种类与演出见[魔女审判](tribunal.md)。

```dev
- `vote_result` 确定被处刑者后 5 s 调度 `guilty/guilty_msg` 进入认罪询问；`guilty/guilty_ask_loop` 在玩家选择、询问超时后调度 3 s 后的 `execution/execution_start`。认罪则先进入 `guilty/guilty_loop`，其结束后同样在 3 s 后开始处刑。
- `execution_start` 随机选择处刑装置，把 `isExecuting` 设为 1、`executeT` 设为 55 s，并给被处刑者加上 `isExecuting` 标签。
- `execution_progress` 每秒运行：剩 50 s 时装置出现，剩 40 s 时开始处刑，剩 11 s 时被处刑者仍存活则调用 `execution_start_again` 重新处刑，剩 1 s 时 6 s 后调用 `tribunal_end`。
- `tribunal_end` 返还魔力值，恢复魔力值恢复与越狱进度显示，把 `judging` 设为 0，被处刑者 `dead` 设为 1 并加入死亡队伍。
```

## 胜负判定

判定每秒进行一次，玩家死亡与审判结束后也会各检查一次。下表从第一行往下依次检查，先满足者生效。存活人数只统计已准备且未死亡的玩家。

| 条件 | 结果 | 结局 |
|---|---|---|
| 越狱进度达到 100 | 预备魔女胜利 | HAPPY END |
| 场上没有存活的共犯、魔女与杀意魔女，且有存活的预备魔女 | 预备魔女胜利 | HAPPY END |
| 场上没有存活的预备魔女与杀意魔女，且存活人数大于 0 | 魔女阵营胜利 | BAD END |
| 只剩一名存活玩家，且这名玩家是杀意魔女 | 杀意魔女胜利 | TRUE END? |
| 存活人数为 0 | 无人生还 | HAPPY END? |

- 开局第一天的任务开始前不判定胜负。
- 判定成立后 3 s 播报对应结局。

```dev
- `game_end_detect` 在 `day` 小于 1 时不判定。坐标 1036 42 1007 的拉杆通电时跳过判定（调试用）。
- 越狱进度存储在 `manosaba:data exitProg`，达到 100 时判预备魔女胜利。
- 判定成立后 3 s 调用对应的 `game_end_1` 至 `game_end_4`。
- 场上没有存活玩家时，`game_progress_5s` 会在 5 s 后调用一次判定。
- 调试用 `game_end_detect_force` 可无视拉杆强制判定。
```

## 复盘与重置

- 结局确定后停止全部声音，显示结局标题与副标题，给予 9 s 黑暗，2 s 后输出本局复盘。
- 复盘按时间顺序列出本局事件，再列出本局玩家名单：魔女、共犯、杀意魔女、预备魔女。
- 5 s 后全局重置：清空记录，重置场景、玩家数据与实体，回到初始状态。

```dev
- `game_end_1` 至 `game_end_4` 停止全部声音，显示结局标题与副标题，给予 9 s 黑暗，2 s 后调用 `game_reset`。
- `game_reset` 给予 7 s 失明，调用 `log_check` 输出「本局复盘」与按时间顺序的事件记录，随后输出本局玩家名单（魔女、共犯、杀意魔女、预备魔女）。
- 5 s 后调用 `manosaba:scoreboard/scoreboard_init` 做全局重置：清除全部积分项与调度，重置各模块、玩家数据与实体。
- 相关源码：
  - 大厅与准备：`datapacks/manosaba/data/lobby/function/`
  - 开局与进程：`datapacks/manosaba/data/manosaba/function/game/`
  - 死亡与遗体：`datapacks/manosaba/data/manosaba/function/framework/dead/`、`datapacks/manosaba/data/manosaba/function/framework/corpse/`
  - 审判庭与处刑：`datapacks/manosaba/data/manosaba/function/framework/tribunal/`
  - 结局与复盘：`datapacks/manosaba/data/manosaba/function/game/game_end/`、`datapacks/manosaba/data/manosaba/function/game/logs/`
  - 全局重置：`datapacks/manosaba/data/manosaba/function/scoreboard/scoreboard_init.mcfunction`
```

