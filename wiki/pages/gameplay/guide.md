# 新手引导与提示

新手引导分两处：大厅里的「囚庭演定」教程影片，以及局内只出现一次的操作提示。

## 进入教程

- 大厅快捷栏第 8 格有一本书「观看教程」，右键使用。书是消耗品，使用冷却 3 s。
- 已经就绪且仍存活时不能进入，会提示先取消准备，同时播放一下错误提示音。
- 进入后物品栏被清空，玩家被传送到教程起点，获得 7 s 失明与黑暗，影片全长约 108 s。
- 教程书用掉后会自动补发。

```dev
- 道具在快捷栏第 8 格，说明为「右键使用以观看『囚庭演定』教程」，触发进度 `lobby:tutorial1`，调用 `lobby:trigger_items/effection/tutorial1` 与 `lobby:tutorials/tutorial_1/tutorial1_start`。
- 已就绪且存活（`ready` 为 1 且 `dead` 为 0）时返回失败并播放 `manosaba:illegal`。
- 进入时清空物品栏，加入 `tutorial1` 队伍（名称前缀「[教程-1]」），传送到 0 0 0，给予 7 s 失明与黑暗，停止当前声音，`tutorialT` 置 36。
- 大厅物品栏在 `lobby:trigger_items/lobby_inv` 检测到变动时由 `lobby_inv_effect` 重新填充，教程书随之补发。
```

## 教程播放

教程以旁观视角播放，分 5 个镜头，每个镜头约 15 至 27 s。

| 镜头 | 时长 | 讲的内容 |
|---|---|---|
| 镜头 1 | 约 27 s | 三个阵营与胜利目标：魔女阵营（魔女与共犯）、预备魔女阵营、杀意魔女阵营；魔女 3 min 后获得「仪礼剑」，共犯没有自带攻击手段 |
| 镜头 2 | 约 27 s | 基本属性：随机且不重复的魔法、第二技能与魔女化解锁、魔力值消耗与每秒 4 点自然恢复（上限 100）、天赋三选一、魔女化过高的影响与魔法强化 |
| 镜头 3 | 约 27 s | 探索系统：手持地图查看并右键切换位面、日常任务与奖励、放大镜长按右键调查交互点、搜索遗体、饰品栏与线索栏 |
| 镜头 4 | 约 15 s | 调查阶段与魔女审判：遗体被发现后暂停任务并进入 4 min 调查阶段，开庭后讨论与投票，累积最高票两次或超时投票最高票者被处刑 |
| 镜头 5 | 约 12 s | 结局观战与大厅内容：出局后观赏「悖演」，在大厅参与「悖演间憩」获取「悖演残响」，购买「超自然力量」干涉局内玩家 |

- 镜头 3 会在画面上用染色粒子标出地图、放大镜、搜索遗体与线索道具的位置；镜头 1 用染色粒子标出阵营模型。
- 教程影片在本版本没有随规则重录，片中部分说法已与当前版本不符：镜头 2 仍讲「每秒恢复 4 点 MP」「天赋三选一」并使用「意志力」一词，而当前实际为每 2 秒恢复 1 点魔力（魔力上限 100）、天赋模块已暂时移除、意志力已改称魔女化进度；镜头 3 演示的仍是旧版遗体搜索流程，当前版本改为靠近遗体后右键打开遗体背包，再点击其中的「调查遗体」图标。
- 台词里的关键名词带下划线，悬停可以看注释。例如『仪礼剑』的注释为「冷却3分钟，主动激活后可作为武器使用10秒，20攻击力，有攻击冷却」。
- 片尾显示标题「缘梦织绘 出品」与副标题「Acacia 原著」，3 s 后自动回到大厅。

```dev
- `tutorial1_progress` 每 3 s 自调用一次，每次把 `tutorialT` 减 1，一个计数约合 3 s，全片约 108 s。
- 镜头对应 `tutorialT`：镜头 1 为 36 至 28，镜头 2 为 27 至 19，镜头 3 为 18 至 10，镜头 4 为 9 至 5，镜头 5 为 4 至 1。
- `tutorialT` 为 35 时切旁观，随后用 `spectate` 跟随带 `tutorial1` 标签与对应镜头标签的牛实体；为 34 时播放 `manosaba:opening`，每句台词伴随 `manosaba:owl` 音效，台词以 tellraw 输出。
- `tutorialT` 为 1 时显示片尾，并加上 `BackHubDelay` 标签，3 s 后 `back_hub` 移出队伍并调用 `manosaba:spectator/spectator_hub`。
- 教程文本：`datapacks/manosaba/data/lobby/function/tutorials/tutorial_1/txt.md`。
```

## 退出教程

- 播放期间动作栏持续显示「输入 /trigger hub 以退出教程」，输入后立即回到大厅。
- 片尾结束后也会自动回到大厅。
- 教程播放中不能准备或取消准备。

```dev
- `/trigger hub` 的启用、动作栏提示与返回处理已从 `tutorial1_progress` 移到非游戏状态常驻组件 `manosaba:game/always/no_gaming`；触发后移出队伍并调用 `manosaba:spectator/spectator_hub`：`hub` 与 `tutorialT` 归零、停止开场音效、切回冒险模式、重置位置。片尾 `back_hub` 会自动返回并把玩家加入 `unready` 队伍。
- `lobby:tutorials/offline_exit_test` 每 4 s 检查一次：`tutorialT` 与上一次记录相同（进度没有推进）时把玩家送回大厅。该检测的具体用途待确认。
- `lobby:trigger_items/effection/ready` 与 `unready` 在 `tutorialT` 大于 0 时直接返回失败。
```

## 局内操作提示

局内提示整局只出现一次：触发时聊天栏出一行斜体提示，并播放提示音。抱起遗体与取餐另有 3 s 冷却，冷却期间再次交互会失败。

| 提示 | 触发时机 | 内容 |
|---|---|---|
| 血迹 | 身上第一次溅上血渍 | 身上貌似溅上了血渍，或许可以去浴室冲个澡来洗去身上的血渍 |
| 线索道具 | 6 格内出现可调查的掉落物 | 冒白星粒子的掉落物能够使用放大镜调查；得到的线索道具能够在魔女审判时出示，需放入背包线索槽 |
| 遗体 | 4 格内出现尸体 | 靠近尸体打开背包点击搜索遗体能够搜索遗体物品；使用放大镜能够查看尸检信息并选择是否上报；蹲下空手右键尸体能够搬起尸体 |
| 首日引导 | 首日任务开始时 | 餐厅方向的指路文字，以及「绿点标注的地图部件都可以试试右键」 |
| 首日任务 | 同一时刻 | 「会客厅」方向的指路文字，指向一层会客厅 |
| 食物 | 第一次进入食堂 | 餐厅取餐处的蘑菇煲空手右键能够获取食物 |
| 放大镜 | 第一次使用放大镜 | 放大镜使用时不要离可调查点太近；将放大镜对准掉落物使用或许会有意想不到的效果 |
| 异常状态恢复 | 短期内恢复生命值过多引发「恢复综合征」 | 短期内恢复的生命值过多时将引发『恢复综合征』，因身体调用过多资源修复损伤引起暂时性虚损，短时间内恢复越多症状越严重，状态随时间自然解除 |
| 审判 | 讨论开始 5 s 后 | 庭审有多个发言环节，暂时没有嫌疑对象可以先弃票；庭审环节累积得票两次才会处刑，超时投票为一次定处刑对象 |
| 武器 | 第一次用放大镜瞄准场景武器时 | 武器稀有度以颜色粒子标识，需要完成一定数量的任务才能拾起；不同稀有度所需的完成数从 1 开始每级加 1（绿、蓝、紫、橙、红）；场景中的武器正常的预备魔女无法交互 |

- 异常状态恢复这条现在不会出现：数据包里的触发调用被注释停用，是否另有入口待确认。
- 首日引导与首日任务两条显示在场景里的路牌文字上，任务结束时清除。

```dev
- 提示模块为 `manosaba:cue/`。`cue/score_init` 建立 `isTipMagnify`、`isTipBloody`、`isTipFood`、`isTipClue`、`isTipTribunal`、`isTipCorpse`、`isTipWeapon`、`isTipRegen` 等计分项；每条提示在对应计分项为 0 时显示一次并置为 1，整局不再重复，`manosaba:framework/reset/player_reset` 调用 `cue/reset` 清零。
- `game_progress_1s` 每秒调用 `cue/condition_test`（线索、遗体两条动态检测）与 `cue/cooldown_decrement`（两个交互冷却计时）。
- 每条提示播放 `manosaba:notice` 音效，并以 `*` 开头的斜体行输出。
- 交互冷却：抱起遗体的 `isTipCorpseCarryT` 与取餐的 `isTipFoodTakeT`，触发时设为 3，每秒减 1，大于 0 时再次交互失败并给出简短说明；其余提示没有冷却。
- 各提示对应的计分项与触发条件：血迹 `isTipBloody`（沾上 `bloody_body` 血渍）、线索道具 `isTipClue`（6 格内出现带 `clue_tip` 标签的可调查掉落物）、遗体 `isTipCorpse`（4 格内出现带 `Corpse` 标签的人形实体）、食物 `isTipFood`（地点编号 8，标题动画播放到第 1 帧）、放大镜 `isTipMagnify`、异常状态恢复 `isTipRegen`、审判 `isTipTribunal`（`discussT` 到 85）、武器 `isTipWeapon`（首次用放大镜瞄准 `weapon_display`）。
- 异常状态恢复的触发调用在 `datapacks/manosaba/data/damage/function/regens/regen_debuff_test.mcfunction` 中被注释停用。
- 首日两条提示由 `text_display` 生成，没有对应计分项，任务结束时由 `frist_task_finish` 清除。

源码位置：

- 教程入口与道具：`datapacks/manosaba/data/lobby/function/trigger_items/`、`datapacks/manosaba/data/lobby/advancement/tutorial1.json`
- 教程影片：`datapacks/manosaba/data/lobby/function/tutorials/tutorial_1/`
- 提示模块：`datapacks/manosaba/data/manosaba/function/cue/`
- 提示触发点：`datapacks/manosaba/data/clues/function/api/bloody_body/`、`datapacks/manosaba/data/manosaba/function/framework/survey/magnify_used.mcfunction`、`datapacks/manosaba/data/manosaba/function/weapon/api/weapon_get.mcfunction`、`datapacks/manosaba/data/manosaba/function/location/location_titles/anim/1f/canteen.mcfunction`、`datapacks/manosaba/data/manosaba/function/framework/tribunal/discuss/discuss_progress.mcfunction`
- 首日路标：`datapacks/manosaba/data/manosaba/function/cue/tips/firstdayguide.mcfunction`、`datapacks/manosaba/data/manosaba/function/cue/tips/firstdaytask.mcfunction`
```
