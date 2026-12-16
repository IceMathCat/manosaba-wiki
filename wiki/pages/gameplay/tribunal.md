# 魔女审判

魔女审判是发现遗体并完成调查阶段后召开的审判庭环节。存活玩家被传唤到审判庭，通过讨论、发言与投票决定被处刑的人选。

## 触发条件

- 遗体被上报后进入调查阶段，调查阶段持续 260 s，计时剩 1 s 时开庭。
- 调查阶段被投票跳过时也仍在 1 s 后开庭。
- 开庭后再次发现新遗体不会重新开庭，只做标记。整体流程见[游戏流程](flow.md)。

```dev
- 调查阶段计时 `surveyT` 为 260 s。计时到 1 时，`survey_progress` 调用 `tribunal_start`。
- 调查阶段被跳过时，`surveyT` 被直接设为 3，仍在 1 s 后开庭。
```

## 阶段

| 阶段 | 名称 | 时长 | 规则 |
|---|---|---|---|
| 开庭展示 | ◈ 开庭 ◈ | 540 刻（27 s），结束后 3 s 进入讨论环节 | 昼夜循环停止，存活玩家获得无限抗性，魔力值暂存并清空，全体定身；约 3 s 后传送到审判庭，约 9 s 后解除定身；典狱长说明投票与处刑规则 |
| 讨论环节 | 讨论环节 | 90 s | 自由讨论，剩 30 s 时投票；可投票跳过 |
| 投票 | 投票时间 | 30 s，结束后 6 s 公布结果 | 见下文「投票规则」 |
| 初次审问 | 初次审问 | 90 s，结束后 15 s 进入自由辩论 | 针对上一轮得票最高的玩家讨论，剩 30 s 时投票；可投票跳过 |
| 自由辩论 | 自由辩论 | 900 s（15 min） | 发放发言道具，可发起发言或打断；计时结束进入最终投票 |
| 发言 | 发言 · 审问、梳理、推论 | 90 s | 发起者发言，剩 30 s 时投票 |
| 打断 | 打断 · 反驳、驳论 | 60 s | 终止当前发言环节，改由打断者发言，剩 30 s 时投票 |
| 认罪坦白 | 坦白环节 | 60 s | 被票出处刑的玩家选择认罪后进入；可投票跳过 |
| 处刑环节 | 处刑环节 | 55 s | 装置出现、开始处刑、轮流处刑 |
| 处刑 | 处刑 · 装置名 | 600 刻（30 s） | 具体装置演出，见下文「处刑装置」 |

- 投票产生被处刑者后先询问是否认罪；不认罪时直接进入处刑环节，认罪时插入 60 s 的坦白环节。

- 投票出现在讨论环节、初次审问、每次发言与打断环节的最后 30 s，以及自由辩论计时结束时的最终投票。
- 初次审问结束后若已触发处刑，则不进入自由辩论。
- 自由辩论的计时第一案为 921 s，之后各案为 903 s，进度条上限显示 900 s。

```dev
| 阶段 | 相关函数 |
|---|---|
| 开庭展示 | `tribunal_start`、`tribunal_title`、`tribunal_warden_said`、`tribunal_tele` |
| 讨论环节 | `discuss/discuss_start`、`discuss/discuss_progress` |
| 投票 | `vote/vote_start`、`vote/vote_progress`、`vote/vote_statistic`、`vote/vote_result` |
| 初次审问 | `first_judge/judge_start`、`first_judge/judge_progress` |
| 自由辩论 | `debate/debate_start`、`debate/debate_progress`、`debate/debate_overtime` |
| 发言 | `debate/acts/speech/judge/`、`debate/acts/speech/organize/`、`debate/acts/speech/infer/` |
| 打断 | `debate/acts/interrupt/refute/`、`debate/acts/interrupt/derivate/` |
| 处刑环节 | `execution/execution_start`、`execution/execution_progress`、`execution/execution_start_again` |
| 处刑 | `execution/anim/<编号>/` |

- 自由辩论计时为 `debateT`，第一案为 921 s，之后各案为 903 s，进度条上限为 900 s。
- 开庭展示计时 `tribunalT` 为 540 刻：剩 481 刻时传送，剩 360 刻时解除定身，剩 2 刻时 3 s 后进入讨论环节。
```

## 投票规则

### 投票方式

- 投票开始 3 s 后，存活玩家收到面板：按号数 1 至 20 各一行「玩家名 [投票]」，点击即投给该号数的玩家。面板另有「[弃票]」与「[改票]」。
- 投票后提示「你已票选玩家 X」，此时可以改票。
- 弃票：提示「操作成功，你已弃票！」。
- 改票：把票清零，可以重新投。
- 投给已经死亡的玩家时提示「您的投票将被视为无效票」，这一票不计入任何人的得票。

```dev
- 点击按号数执行 `/trigger vote set -N`，N 为被投者的号数。`repo_distribution` 把 `vote` 设为被投者的号数并启用改票。
- 弃票把 `vote` 记为 -22。改票执行 `/trigger changevote set -1`，把 `vote` 归零并重新启用投票。
```

### 得票计算

- 每名存活玩家的得票等于投给他的票数。
- 同时佩戴「二阶堂希罗的遗物」与「莲见蕾雅的遗物」两个饰品的投票者，这一票额外加 1。
- 得票最高的玩家获得最高票标记，平票时多人同时获得。
- 公布最高得票者与票数，并按号数列出票型（投票者 ---> 被投者）与弃票者。

```dev
- `vote_statistic` 按投票者的 `vote` 值给对应号数的存活玩家 `votedC` 加 1。
- `vote_compare` 逐个比较存活玩家的 `votedC`，得到最高票 `voteM`。所有 `votedC` 等于 `voteM` 的玩家获得 `votemax` 标签。
- `vote_result_macro` 公布最高得票者与票数。
```

### 处刑判定

- 常规投票：被投为最高票的玩家最高票计数加 1；计数达到 2 的玩家被处刑，99 刻后进入处刑环节。
- 最终投票：本次得票最多的玩家直接被处刑。
- 全员弃票时，常规投票继续下一环节；最终投票则所有存活玩家受到 6 点荆棘伤害并额外损失 6 点生命值，6 s 后闭庭。若本次庭审期间有玩家离线，则取消终审弃票的惩罚，提示后 6 s 直接闭庭。
- 佩戴「典狱长的残骸」饰品的玩家在处刑判定时会被饰品拦截。

```dev
- 常规投票（`finalvote` 为 0）：`votemax` 玩家的 `voteMS` 加 1，达到 2 的玩家被标记 `executed`。
- 最终投票（`finalvote` 为 1）：本次得票最多的玩家直接被处刑。
- 全员弃票（`voteM` 为 0）：常规投票时继续下一环节；最终投票时执行一次 thorns 6 伤害与一次 -6 的生命值操作，6 s 后闭庭。源码以 `#tribunal:pass_agree alive` 记录本次庭审期间是否有玩家离线；为 1 时跳过 `vote_punish` 的惩罚并提示取消，6 s 后闭庭。
```

### 认罪与坦白环节

- 投票结果公布 5 s 后，被处刑者若仍存活，会收到「你已被众人票选为『魔女』，是否认罪？」以及可点击的【是】/【否】；认罪会进入坦白环节。
- 被询问者约 10 s 内未选择认罪即进入处刑环节。
- 选择【是】后公告认罪者，3 s 后进入 60 s 的「坦白环节」，开始时播放入场音效；进度条在剩 55 s 时初始化并开始检测跳过投票，剩 5 s 后关闭跳过。
- 坦白环节中不能发言、打断；60 s 结束后 3 s 进入处刑环节。

```dev
- 询问：`vote/vote_result.mcfunction` 在产生 `executed` 标签后 5 s 调用 `guilty/guilty_msg.mcfunction`。它关闭发言与打断、对存活且带 `executed` 的玩家执行 `/trigger guilty_trigger` 并显示可点击文本，同时把 `guilty_askT` 设为 11，调用 `guilty_ask_loop.mcfunction` 每秒递减。
- 认罪分支：`guilty_ask_loop` 发现有存活玩家 `guilty_trigger=1` 时调用 `guilty_start.mcfunction`；无人认罪时把 `guilty_askT` 设为 1，并在其为 1 时预约 3 s 后的 `execution/execution_start`。
- 坦白：`guilty_start` 公告并播放声音，显示 `guilty` 进度条，设 `guiltyT=60`，3 s 后开始 `guilty_loop`。`guilty_loop` 每秒递减 `guiltyT`，期间处理 `skip_reset`/`skip_condition_calc`/`skip_condition`；`guiltyT=1` 时 3 s 后调用 `execution_start`。
```

### 跳过投票

- 道具「投票跳过」统一放在快捷栏第 9 格快捷功能栏，可通过丢弃该格物品切换功能，使用冷却 5 s。仅在本环节可以跳过且不在投票中时有效。
- 所需人数为存活人数乘 2 除 3，取整数部分。
- 达到人数时提示「存活玩家跳过环节投票数已超总数2/3，本环节将被跳过...」，当前环节直接跳到投票：讨论环节与初次审问的计时设为 35，自由辩论的计时设为 10，各发言与打断环节的计时设为 1。
- 自由辩论被跳过时进入最终投票。
- 查看投票情况：投票提示里的「【查看投票情况】」可点击，显示未投票玩家与「投票进度>>[已投/所需]」。
- 投票后道具替换为「取消投票」，使用可撤回。
- 每个可跳过的环节开始时重新发放「投票跳过」。

```dev
- 跳过票按 `canSkip` 判定，只有 `canSkip` 为 1 且不在投票中时有效。道具位于 `hotbar.8`，`item_name="hotbar_function_button"`，物品模型为 `minecraft:bell`。
- 查看投票执行 `/trigger skipvote_list set 1`。
```

## 发言与打断

- 自由辩论进度条开始 10 s 后向存活玩家发放「发言」道具（快捷栏第 9 格快捷功能栏），此时可以发言。
- 右键「发言」后选择一类发言：

| 选项 | 环节 | 标题 |
|---|---|---|
| 审问、质问、嫌犯质询 | 审问 | 嫌犯审问 |
| 询问、引证、梳理线索 | 梳理 | 情况梳理 |
| 举证、推理、陈述推论 | 推论 | 推论陈述 |

- 发起者获得 5 s 发光，进度条显示「发言 · 审问 发起者: 玩家名」。
- 发言环节开始约 20 s 后，向其他存活玩家发放「打断」道具，环节剩余 36 s 时回收。
- 右键「打断」后选择一类打断：

| 选项 | 环节 | 标题 |
|---|---|---|
| 反驳、辩解、驳回推论 | 反驳 | 推论反驳 |
| 反驳、推理、陈述驳论 | 驳论 | 驳论陈述 |

- 打断会直接结束当前发言环节并隐藏其进度条，随后进入打断者的环节。
- 每次发言或打断环节在剩 30 s 时投票。
- 投票结束后 100 刻，若仍在自由辩论且没有进入处刑，重新发放「发言」道具。

```dev
- 三档发言写入 `speeched` 为 -1、-2、-3，分别对应审问、梳理、推论；发言道具位于 `hotbar.8`。
- 打断写入 `interrupted` 为 -1、-2，分别对应反驳、驳论。
- 发放「发言」道具时把 `canSpeech` 设为 1。
- 发言环节计时到 75（开始后 20 s）发放「打断」，计时到 36 时回收。
- 发起者获得 `speeching` 标签与 5 s 发光。
```

## 处刑

### 流程

- 处刑开始时关闭跳过与发言，把存活玩家的快捷功能栏切换为放大镜，各环节计时归零，随机选择装置，演出 55 s。

| 剩余时间 | 事件 |
|---|---|
| 55 s | 显示处刑环节进度条，播放处刑音乐，典狱长发言 |
| 50 s | 全体获得 5 s 失明与黑暗，处刑装置出现 |
| 40 s | 装置开始处刑，切换处刑音乐 |
| 11 s | 仍有存活的被处刑玩家时再次处刑 |
| 10 s | 典狱长发言，播放处刑结束音乐 |
| 7 s | 宣布闭庭，处刑台上升，清理展示实体 |
| 4 s | 提示稍后送回牢房 |
| 1 s | 6 s 后闭庭 |

- 轮流处刑：重新随机装置，把处刑交给下一名被标记的玩家，演出重新计时 51 s。

```dev
- `execution_start`：关闭跳过与发言，执行 `function_switch=0` 并调用 `interactive_props/give/magnify`，`finalvote` 归零，各环节计时设为 1，随机装置，`isExecuting` 设为 1，`executeT` 设为 55 s，随机一名带 `executed` 标签的存活玩家获得 `isExecuting` 标签。
- `execution_progress` 每秒运行，按剩余时间推进上表。
- `execution_start_again` 把 `isExecuting` 标签交给下一名 `executed` 玩家，`executeT` 设为 51 s。
```

### 处刑装置

- 装置从 10 种中随机选择。每种演出 600 刻（30 s），演出结束时恢复默认场景并清除装置实体。
- 被处刑者死亡时留下遗体，演出结束时清除。

| 编号 | 装置 | 结束时刻 | 结束方式 |
|---|---|---|---|
| 1 | 断头台 | 开始后 15 s | 闸刀落下，被处刑者死亡 |
| 2 | 铜牛 | 开始后 26.5 s | 被处刑者转为旁观并记为死亡 |
| 3 | 微波炉 | 开始后 26.5 s | 转为旁观并记为死亡；开始后 25 s 另有一次致死指令，这一指令是否仍生效待确认 |
| 4 | 学校的实验室 | 开始后 26.5 s | 同微波炉 |
| 5 | 实验性疗法 | 开始后 22 s | 转为旁观并记为死亡 |
| 6 | 动力锟压机 | 开始后 25 s | 致死并转为旁观 |
| 7 | 离心机 | 开始后 20 s | 致死并转为旁观 |
| 8 | 超级雪球发射器 | 开始后 25 s | 致死并转为旁观；被处刑者提前死亡时直接收尾 |
| 9 | 血腥祭坛 | 开始后 20 s | 被处刑者使用诅咒匕首 4 次后死亡，到时强制结束 |
| 10 | 「纸」伤难愈 | 开始后 22 s | 致死并转为旁观 |

- 铜牛、微波炉与学校的实验室在演出中定期对被处刑者造成 10 点伤害，同时给予瞬间治疗与再生。
- 血腥祭坛：被处刑者获得「诅咒匕首」，每使用一次受到 2 点伤害并叠加一层流血，第 4 次使用后死亡。
- 处刑过程中存活的预备魔女压力值上升：多数装置为 6，动力锟压机为 1，离心机与血腥祭坛为 7。

```dev
- `equipment_random` 在 1 至 10 之间随机。每个装置的演出计时 `executingT` 为 600 刻（30 s）。
- 被处刑者实际死亡时生成标签为 `Execution` 的遗体，演出结束时清除。
- 铜牛、微波炉、学校的实验室造成的 10 点伤害依次为 `fireball`、`in_fire`、`drown`。
- 处刑过程中存活的预备魔女按装置给 `dwitchProg` 加 6（动力锟压机加 1，离心机与血腥祭坛加 7）。
- 微波炉与学校的实验室在开始后 26.5 s 已把被处刑者设为旁观并标记死亡，其后 25 s 的 kill 指令是否仍会生效，待确认。
```

## 审判结束后的处理

- 闭庭时记录处刑，并检查是否满足结局条件。
- 被处刑者记为死亡并进入死亡状态，存活玩家传回牢房，观察者传送到固定位置，被收押的玩家回传。
- 恢复昼夜循环，清除抗性，返还魔力值并恢复魔力值恢复，10 s 后恢复越狱进度显示。
- 任务继续计时，收起玩家名称并恢复任务进度条，清空发言道具槽。
- 10 s 后重新生成蒲公英，恢复常加载区块，审判台复位。

```dev
`tribunal_end` 依次执行：

- 记录处刑：把案件数写入 `tribunal:execution`，对带 `isExecuting` 标签的玩家调用 `tribunal_log`。
- 5 s 后调用 `game_end_detect`。
- `judging`、`judge_start`、`isExecuting`、`finalvote` 归零，存活玩家 `voteMS` 归零。
- 被处刑者 `dead` 设为 1 并加入 `Dead` 队伍，随后移除 `executed` 标签。
- 恢复全部常加载区块，审判台复位。
```

## 审判记录

- 每名被处刑者写一条全局记录，内容为身份、玩家名、「被众人当作魔女处刑了...」与案件序号。
- 记录在游戏结束时按时间顺序输出，可以在复盘里看到。

```dev
- 记录由 `tribunal_log` 写入，经 `manosaba:game/logs/log_record` 存入 `game:logs`。
- 相关源码：
  - 审判庭主流程：`datapacks/manosaba/data/manosaba/function/framework/tribunal/`
  - 讨论环节：`datapacks/manosaba/data/manosaba/function/framework/tribunal/discuss/`
  - 初次审问：`datapacks/manosaba/data/manosaba/function/framework/tribunal/first_judge/`
  - 自由辩论、发言与打断：`datapacks/manosaba/data/manosaba/function/framework/tribunal/debate/`
  - 投票：`datapacks/manosaba/data/manosaba/function/framework/tribunal/vote/`
  - 处刑：`datapacks/manosaba/data/manosaba/function/framework/tribunal/execution/`
  - 审判记录：`datapacks/manosaba/data/manosaba/function/framework/tribunal/logs/`
  - 认罪与坦白：`datapacks/manosaba/data/manosaba/function/framework/tribunal/guilty/`
  - 进度条定义：`datapacks/manosaba/data/manosaba/function/framework/bossbar/bossbar_init.mcfunction`
  - 发言、打断与跳过道具：`datapacks/manosaba/data/manosaba/function/interactive_props/`
  - 模块说明：`datapacks/manosaba/docs/开发必读.md`
```

