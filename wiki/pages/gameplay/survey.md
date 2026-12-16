# 调查与线索

发现遗体后进入调查阶段。这段时间里玩家用放大镜搜查房间、物品与遗体，拿到的线索可以在魔女审判时出示。

## 调查阶段怎样开始

发现还没过期的未确认遗体后，聊天栏出现「要上报该尸体吗?」与【确定】/【取消】按钮；开庭前用放大镜对准遗体，或打开遗体容器点击「调查遗体」，都会触发这个询问。点【确定】即上报，之后有一段约 20 s 的过场，典狱长在剩余 11 s、8 s、5 s、2 s 时各播报一句，过场结束后调查阶段开始。

```dev
- 上报判定：`manosaba:framework/corpse/corpse_check` 对首次发现启用 `/trigger corpse_report`；聊天栏的【确定】把它设为 1，【取消】设为 0。
- `game_progress_5t` 每 5 刻检查到 `corpse_report=1` 时调用 `manosaba:framework/corpse/corpse_discovered`：`judging` 置 1、`discoverT` 置 23，尸体交 `corpse_discovered_operate` 标记 `discovered=1`、发光并设置定位栏。
- `corpse_display` 逐秒播报典狱长台词（剩余 14、11、8、5、2 s）。`discoverT` 减到 1 时调用 `manosaba:framework/corpse/survey_start`。
```

## 调查阶段的时长与规则

| 规则 | 内容 |
|---|---|
| 时长 | 260 s（4 分 20 s），从上报过场结束时开始 |
| 进度条 | 屏幕顶部显示调查进度，剩余 260 至 181 s 为绿色，180 至 91 s 为黄色，90 至 1 s 为红色 |
| 禁止互相攻击 | 开始 25 s 后玩家之间无法造成伤害，直到本阶段结束 |
| 投票跳过 | 开始约 25 s 后可以投票跳过。存活玩家中有三分之二投票时，本阶段只剩 3 s 就结束 |
| 任务计时 | 调查阶段与审判期间任务倒计时暂停，见[任务系统](tasks.md) |
| 背景音乐 | 开始 25 s 时切换为低沉的背景音乐 |
| 现场保留 | 进入审判庭时，没有被发现的遗体 20 格范围内的血迹与线索掉落物保留，其余清除 |
| 定位栏 | 调查阶段开启定位栏。已上报的遗体显示路径点，每 0.5 s 在白色与所在楼层色之间切换：B1F 灰绿、1F 红、2F 橙、3F 黄；其余玩家的路径点不显示 |
| 结束 | 时间归零后进入魔女审判，见[魔女审判](tribunal.md) |

```dev
- 计时：`survey_start` 把 `manosaba:data surveyT` 置 260，并把所有玩家的 `waypoint_transmit_range` 设为 0、开启 `gamerule locatorBar true`、调用 `waypoint/flash_white`；`waypoint/flash_red` 与 `flash_white` 每 10 tick 交替，按 `waypoint/color_assign` 的楼层色刷新已发现遗体路标。`corpse_discovered_operate` 把上报遗体的 `waypoint_transmit_range` 设为 10000、发光 80 s、`discovered=1`。`survey_progress` 每秒减 1 自调用；减到 1 时调用 `manosaba:framework/tribunal/tribunal_start`。
- 进度条：bossbar `survey`，`surveyT` 260 时显示、1 时隐藏；181 至 260 绿，91 至 180 黄，1 至 90 红。
- 禁止攻击：`surveyT=235` 时给存活玩家加 `attack_damage` 修饰符 `survey:forbid_pvp`（-999.9），`surveyT=1` 时移除。
- 跳过投票：`manosaba:interactive_props/effection/skip_condition.mcfunction` 在 `surveyT` 4 至 234 时统计票数，达到存活玩家的 2/3 后由 `skip_act.mcfunction` 把 `surveyT` 置 3。
- 任务计时：`tasks:task_frame/task_minus` 仅在 `judging=0` 时续接自调用。
- 音乐：`surveyT=235` 时播放 `manosaba:bg_gloomy`，按音量档位播放。
- 现场保留：`manosaba:framework/tribunal/tribunal_start.mcfunction` 保留未发现尸体 20 格内的血迹与线索掉落物。
```

## 放大镜

放大镜在快捷栏第 9 格，外观是煤，名称「放大镜」，稀有度橙。物品说明写明对着可交互点长按右键进行交互；可交互点附着在可交互方块附近时，按住 shift 即可正常使用。

- 长按右键 1.3 s 触发。
- 第一次使用时收到提示：不要离可调查点太近，把放大镜对准掉落物使用。

```dev
- 物品：煤，`item_model` 为 `manosaba:magnify`。
- 使用：`consumable={animation:bow,consume_seconds:1.3}`，触发进度 `manosaba:magnify`（`consume_item`），回调 `manosaba:framework/survey/magnify_used`。
- 首次提示：`manosaba:cue/tips/magnify_text`。
- 给予函数：`datapacks/manosaba/data/manosaba/function/interactive_props/give/magnify.mcfunction`。
- 统一快捷栏：实际写入 `hotbar.8`（第 9 格），`item_name="hotbar_function_button"`，由 `function_switch=0` 时切为放大镜。
```

### 判定范围与顺序

放大镜从玩家的眼睛沿视线方向判定，最远约 4 格：依次在 0.5、1、2、4 格处检测，命中后立刻停止，不再往后判定。距离越近越容易命中。

手上没有本轮任务时，任务调查点与团体任务点不参与判定，只有物资点、武器展示和掉落物会被检测到。

判定顺序（先命中先算）：物资点、任务调查点、团体任务点、武器展示、普通掉落物、线索掉落物。

- 遗体优先：3 格内有遗体且视线指向它时，直接进入遗体调查流程（开庭前未确认遗体会询问是否上报）。
- 打中本轮任务的调查点但不是自己的那一个，或者打中团体任务点但不是提交点时，提示「未发现有价值的信息/物品...」。
- 打中其他可调查的调查点时，提示「似乎找错了地方...」。
- 什么都没打中时没有提示。

```dev
- 判定函数：`manosaba:framework/survey/magnify_ray/survey`。给玩家加临时标签 `eye_detect`，在玩家位置生成隐形、无重力、`Marker`、`scale` 0.1 的盔甲架（标签 `eye_detect`），放到玩家前方 4 格并朝回玩家，作为视线基准点。
- `ray_cast_test` 从玩家眼睛出发，依次沿视线推进 0.5、1、2、4 格，每次把 `eye_detect` 盔甲架转向玩家并检查 0.6 格内的目标，命中即 `return`。
- 命中后 `survey.mcfunction` 把 `taskNum`、`num` 存入 `manosaba:survey`，以 `eye_detect` 位置执行 `magnify_ray/check`。
- 收尾：杀死 `eye_detect` 盔甲架，移除玩家标签。
- 未命中反馈：`magnify_ray/check.mcfunction` 第 13、21、25 行。
- 遗体判定：玩家 3 格内有 `tag=Corpse` 且视线指向时调用 `manosaba:framework/corpse/corpse_check`。
```

### 可调查的目标

| 目标 | 在游戏里的样子 | 结果 |
|---|---|---|
| 物资点 | 被点亮的物资点 | 打开搜索界面，随机获得 2 至 4 件物资（模拟模式 6 至 8 件） |
| 任务调查点 | 本轮调查任务的目标点 | 完成本轮调查任务 |
| 团体任务点 | 集体任务的提交点 | 计入集体任务进度 |
| 武器展示 | 场景中展示的武器 | 拾取该武器 |
| 普通掉落物 | 地上的普通掉落物 | 掉落物被吸到身上 |
| 线索掉落物 | 冒白星粒子的掉落物 | 得到一条线索 |
| 遗体 | 遗体 | 尸检 |

```dev
| 目标 | 判定条件 | 结果 |
|---|---|---|
| 物资点 | 盔甲架带 `tag=supply`、`surveyenable=1` | 由 `supplies:supply_frame/searching_chest` 的点击监听与更新函数执行新版物资搜索 |
| 任务调查点 | 盔甲架 `tag=surveyN`（N 为 `taskNum`）且带 `surveyP` | 结算该调查任务 |
| 团体任务点 | 盔甲架带 `groupP` | 结算团体任务 |
| 武器展示 | `item_display` 带 `tag=weapon_display` | 调用 `manosaba:weapon/api/weapon_get` 拾取 |
| 普通掉落物 | `item`，`PickupDelay` 不为 32767 且无 `surveyable:1b` | 掉落物被传送到玩家身上 |
| 线索掉落物 | `item` 带 `custom_data={surveyable:1b}` | 调用 `clues:api/common/common_get` 生成线索 |
| 遗体 | `mannequin` 带 `tag=Corpse`，3 格内 | 进入 `corpse_check`：生成报告并处理上报 |
```

## 线索的种类

### 通用线索

调查带可调查标记的掉落物会得到线索道具：外观是矮草，保留原掉落物的外观与名称，说明里加上发现时间（第 N 天、任务 N），以及三条提示：

- 「该物品能够放入线索槽」
- 「庭审时单击线索槽中线索即可出示」
- 「丢弃以永久删除此条线索(不可找回)」

线索掉落物会发光、漂浮、不受重力影响，只有调查它的玩家能捡起。被调查的原掉落物会锁定，不再能被拾取。

```dev
- API：`clues:api/common/common_get` 读取物品的 `custom_name`、`lore`、`item_model`，追加发现记录后由 `common_summon` 生成线索掉落物。
- 线索物：矮草，`custom_data={clue:1b}`，保留原 `item_model` 与名称；`PickupDelay=0`、`Age=5900`、`Invulnerable`、`Glowing`、`NoGravity`、`Owner` 为调查者 UUID，加入 `Clue` 队。
- 原掉落物：`discovered=1`、`PickupDelay=32767`、`Glowing=1b`、`Age=-32768`。
- lore 追加：`clues:api/common/lore_append`。
```

### 损坏物品线索

损坏的道具可以做成可调查对象。线索物是紫水晶碎片，说明固定写「线索」「该道具掉落物状态可被调查」，同时只能持有一个。

```dev
- API：`clues:api/broken_item`，`custom_data={surveyable:1b}`，`max_stack_size=1`。

| 函数 | 作用 |
|---|---|
| `broken_summon` | 在当前位置生成线索掉落物（`PickupDelay=32767`、`tag=clue_tip`） |
| `broken_replace` | 把线索替换到执行者主手 |
| `broken_replace_offhand` | 把线索替换到执行者副手 |
| `multiple_lines/broken_summon` | 同上，但用 `item_name=special_clue` 与 `max_damage=行数` 支持多行描述 |
```

### 尸检报告

尸检后得到纸质线索道具，名称为「<死者>的尸检报告」，内容包括死亡时间、各类损伤描述、利器与钝器痕迹数量等。

```dev
- 生成：`clues:api/autopsy_report`。
- lore 来自 `manosaba:framework/corpse/corpse_check` 的判定结果。
```

### 血迹与溅血

- 流血与尸体出血会在地上留下血滴。
- 血滴落进水里只留红色粒子后消失；落在方块上变成血迹，大小与朝向随机。
- 利器造成的溅血会随机抛出 5 至 7 滴血，从坐标上方约 2 格抛出，落地同样变成血迹。
- 血滴 0.35 格内的存活玩家会沾上血渍，并收到提示可以去浴室冲澡。

```dev
- 生成血滴：`clues:blood/drop/blood_summon`，在脚下生成盔甲架，载着 `nether_wart_block` 的 `item_display`，标签 `blood_dropping`。调用方为 `damage:damages/bleed_damage/bleeding` 与 `manosaba:interaction/corpse/bleed`。
- `blood_dropping` 每秒检测：落水只留红色 dust 粒子后清除；落地生成 `block_display` 血迹（`redstone_wire` 贴地），随机大小 75 至 155（乘 0.01）、随机朝向 -50 至 50（乘 0.01），标签 `blood`、`clues`。
- 溅血：`clues:api/blood/splash/blood_splash_assign` 随机取 5 至 7 滴。
```

### 身上的血渍

- 沾上血后有 1 至 4 级浓度，每次沾血都会累积，时间过去等级会逐步下降，最低 1 级。
- 血渍按等级显示红色粒子，1 级时粒子数量最多。
- 道具包 tiroaw 的 luminol 效果会让 3 格内玩家的血渍立刻消失，粒子同时停止。

```dev
- 三个积分项：`bloodyLvl`（浓度 1 至 4）、`bloodyDisplay`（粒子播放计数）、`bloodyT`（残留值）。每次沾血 `bloodyT` 加 100；`bloodyT` 为 0 时 `bloodyLvl` 置 4，否则逐级下降，最低 1。
- `bloody_body_progress` 每 5 刻按等级渲染红色 dust 粒子。
- luminol：`props_tiroaw/effection/luminol/effect` 把 3 格内 `bloodyLvl` 不超过 4 的玩家置为 `bloodyLvl=5`、`bloodyT=0`。
- 入口：`clues:api/bloody_body/bloodstain`。
```

## 线索栏与出示线索

线索栏是快捷栏之外的 9 个槽位，依次命名为「线索槽1」至「线索槽9」，空位显示为淡蓝色玻璃板。

- 调查阶段结束、审判开始后，把光标上的线索放进任意线索槽即可出示。
- 出示时线索从光标移入槽位，全体玩家听到提示音并看到「*  玩家  出示了证物:  『名称』  (指针悬浮以查看)」，把指针悬停在名称上可以查看线索内容。
- 每条线索只占一个物品，放进槽位后一直留在线索栏里。
- 丢弃线索会永久删除该条线索，无法找回。
- 审判开始时已发现的线索实体与已发现的遗体都会被清除。

```dev
- 槽位：`container.9` 至 `container.17`，占位物为屏障，`custom_data={slotLimit:1b}`，`item_model` 为淡蓝色染色玻璃板。
- 放入条件：`judging=1`、`surveyT=0`、`isExecuting=0`，且光标持有矮草带 `clue:1b`。放入即触发 `clues:show_clue/show_clue {slot:N}`。
- 出示文本与音效：`clues:function/show_clue/show_clue_macro.mcfunction`。

| 函数 | 参数 | 说明 |
|---|---|---|
| `clues:api/common/common_get` | `with entity <掉落物>` | 由放大镜调用，生成通用线索 |
| `clues:api/common/common_summon` | `with storage clue:common` | 按 storage 内的 `item_model`、`custom_name`、`lore`、`UUID` 生成线索 |
| `clues:api/broken_item/broken_summon` | `name`、`color`、`desc`、`item_model` | 生成损坏物品线索掉落物 |
| `clues:api/broken_item/broken_replace` | 同上 | 替换主手 |
| `clues:api/broken_item/broken_replace_offhand` | 同上 | 替换副手 |
| `clues:api/autopsy_report` | `with storage clue:common` | 生成尸检报告 |
| `clues:api/blood/splash/blood_splash_assign` | 需要位置上下文 | 溅血 |
| `clues:blood/drop/blood_summon` | 需要位置上下文 | 单滴血 |
| `clues:api/bloody_body/bloodstain` | `as <玩家>` | 给玩家沾血渍 |
| `clues:show_clue/show_clue` | `slot` | 出示线索 |

- 积分项与清理：`clues:score_init`、`clues:clue_reset`，在 `manosaba:framework/scoreboard/scoreboard_init` 与 `game/game_scene_reset` 中调用。

文件位置：

- 调查阶段：`datapacks/manosaba/data/manosaba/function/framework/survey/`
- 线索流程：`datapacks/manosaba/data/manosaba/function/framework/corpse/`
- 提示文本：`datapacks/manosaba/data/manosaba/function/cue/tips/`
- 放大镜道具：`datapacks/manosaba/data/manosaba/function/interactive_props/give/magnify.mcfunction`
- 线索模块：`datapacks/manosaba/data/clues/function/`
- 线索槽：`datapacks/manosaba/data/manosaba/function/framework/players/inventory/slot_limit/`
- 跳过投票：`datapacks/manosaba/data/manosaba/function/interactive_props/effection/`
```
