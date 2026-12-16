# 侦探（魔法 11）

佐藤英理对应的角色魔法。通常术鉴定重伤玩家与尸体的伤情，联携术让侦探短时间看见周围的打斗、魔力与足迹痕迹，解放术在庭审中推选『有罪对象』并增加其得票。

| 编号 | 角色 | 通常术 | 联携术 | 解放术 | 解锁条件 |
|---|---|---|---|---|---|
| 11 | 侦探（佐藤英理） | 鉴伤 | 察痕 | 有罪推定 | 魔女化达到 40 后右键解锁 |

通常术与联携术在开局时发放，分别位于快捷栏第 6、7 格；第 8 格初始放置通用的解放术解锁物品，解锁后获得解放术。魔女与共犯开局已解锁解放术，预备魔女自动解锁。

## 通常术：鉴伤

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 25 MP |
| 冷却 | 60 s |
| 施法时间 | 3.0 s 吟唱（60 tick 参数） |
| 选取距离 | 准星前方 1 至 9 格 |
| 目标 | 当前处于「重伤」的 1 名玩家，或 1 具尸体 |
| 效果 | 对重伤玩家显示详细伤情；对尸体显示伤情与初步推定的死因 |

- 右键吟唱 3.0 s；吟唱结束时重新计算全场存活玩家的「重伤」状态，再以准星选取前方 1 至 9 格内的一名重伤玩家或尸体。
- 「重伤」的判定：当前生命值不高于最大生命值的一半。物品 lore 写为生命值低于最大生命值的 50%；源码对正好一半的情况也判为重伤。
- 未处于重伤状态的玩家不会进入候选；准星指向这类玩家时视为没有符合条件的目标。
- 未命中任何符合条件的玩家或尸体时，鉴定失败：动作栏提示「魔法释放失败」，不产生报告。物品 lore 称失败会返还一半的魔法冷却时长；按当前源码的调用路径，失败时没有实际返还魔力或缩短冷却，是否应返还待确认，详见开发者备注。
- 对存活的重伤玩家：聊天栏显示「伤情状况」、玩家名、其大于 0 的各伤害分项、对应严重度与伤害值；人为伤害还会列出体表的利器与钝器伤害痕迹数量。
- 对尸体：聊天栏显示「尸体状况」、死者名、同样的伤情分项，并追加一条初步推定的死因。
- 报告只列出分项分值大于 0 的伤害类型；休克征的伤害值以 2 倍标注。

### 伤情报告的分档

分档依据是对应伤害计分项的分值，不是当前生命值。

| 报告项目 | 严重度分档（对应分值） |
|---|---|
| 坠落伤 | 极度轻微 1–2；较为轻微 3–7；中等程度 8–12；较为严重 13 及以上 |
| 冲击伤 | 极度轻微 1–3；中等程度 4–11；较为严重 12 及以上 |
| 电灼伤 | 较为轻微 1–3；中等程度 4–11；较为严重 12 及以上 |
| 烧灼伤 | 极度轻微 1–4；较为轻微 5–8；中等程度 9–14；较为严重 15 及以上 |
| 霜冻伤 | 极度轻微 1–4；较为轻微 5–8；中等程度 9–14；较为严重 15 及以上 |
| 溺水伤 | 极度轻微 1–2；较为轻微 3–8；中等程度 9–14；较为严重 15 及以上 |
| 窒息伤 | 极度轻微 1–2；较为轻微 3–8；中等程度 9–14；较为严重 15 及以上 |
| 挤压伤 | 极度轻微 1–3；较为轻微 4–8；中等程度 9–12；较为严重 13 及以上 |
| 人为伤害 | 较为轻微 1–4；中等程度 5–10；较为严重 11 及以上 |
| 弹射伤 | 较为轻微 1–4；中等程度 5–10；较为严重 11 及以上 |
| 休克征 | 极度轻微 1–15；较为轻微 16–24；中等程度 25–32；较为严重 33 及以上；伤害值标注为 2 倍 |
| 未知的伤害 | 1 及以上 |

- 人为伤害额外显示体表痕迹：利器痕迹数量为 1 处时显示「有一处明显的利器伤害痕迹」，2 至 3 处时显示「有三两处」，4 处及以上显示「有多处」；钝器痕迹使用同样的三档文案。
- 尸体的初步死因按固定顺序逐项判定，命中第一项即停止：窒息、溺水、灼伤、震荡、挤压、坠伤、冻伤、弹射伤、触电、失血、特殊、「???」。判定依据为死者的对应死亡原因计分项大于 0，而不是伤情报告中的伤害类型。

```dev
- 属性：`datapacks/manosaba/data/magic/function/magic_properties.mcfunction` 中 `magic_base.11`：`name=佐藤英理`、`role_name=侦探`、`unlock_value=40`、`cd1=60`、`cd1d=0`、`dmp1=25`、`cd2=120`、`dmp2=50`、`cd3=30`、`dmp3=0`。物品 lore 数值与属性一致。
- 起手：`datapacks/manosaba/data/magic/function/effection/11/a/magic_a_main.mcfunction` 仅调用 `magic_chant_api {tick:60,slot:a}`。
- 重伤判定：`magic_a_chantover.mcfunction` 第 2 行对 `@a[scores={ready=1,dead=0}]` 调用 `passive/injury_calc.mcfunction`：先把 `m11_heavy_injury` 置 0，置 `$10 alive=10`，`execute store result score m11_maxHP alive run attribute @s max_health get`，再 `m11_maxHP alive /= @s HP`，结果满足 `2..` 时把 `m11_heavy_injury` 置 1。即 `floor(max_health / HP) >= 2`，等价于生命值不高于最大生命值的一半。
- 选取：`magic_a_chantover.mcfunction` 在 `predicate manosaba:looking_player` 与 `looking_interaction` 下沿视线做射线判定；候选为 `1..9` 格内的 `ready=1,dead=0,m11_heavy_injury=1` 的玩家（排除施术者 `m11_a_user`）或 `mannequin[tag=Corpse]`，命中 2×2×2 包围盒后加 `m11_a_eff`。
- 分发：`a_select_assign.mcfunction` 给施术者加 `m11_a_eff_checking`，对 `@p[tag=m11_a_eff]` 调用 `check_player.mcfunction`，对 `@n[type=mannequin,tag=Corpse,tag=m11_a_eff]` 调用 `check_corpse.mcfunction`；随后移除临时标签。
- 失败：`magic_a_chantover.mcfunction` 第 18 行在无 `tag=m11_a_eff` 时调用 `magic:effection/7/c/select_failed`，该函数只设置 `actionbar_block=20`、播放 `manosaba:illegal` 并在动作栏显示「魔法释放失败」。`magic:effection/11/a/select_failed.mcfunction` 会执行 `mp_return_api {sort:1}`、`cd1=30` 并提示「没有符合条件的目标」，但全数据包没有调用它的位置。
- 报告：`check_player.mcfunction` 输出标题「伤情状况」，`check_corpse.mcfunction` 输出标题「尸体状况」并额外调用 `dead_reason.mcfunction`；两者其余内容相同。每个分项以对应计分项 `fall_damage`、`explode_damage`、`shock_damage`、`burn_damage`、`freeze_damage`、`drown_damage`、`inwall_damage`、`crush_damage`、`player_damage`、`projectile_damage`、`bleed_damage`、`other_damage` 是否大于 0 决定是否输出，严重度分段见文件内的 `execute if entity @s[scores={...}]` 行。`drown_damage=15..` 的文案在源码中写为「较为严重的霜冻伤」，疑似复制错误，待确认。
- 痕迹数量：`check_player.mcfunction` 还按 `sharpC`（利器）与 `bluntC`（钝器）的 1、2..3、4.. 三档输出对应文案。
- 初步死因：`dead_reason.mcfunction` 按 `inwall_stat`、`drown_stat`、`burn_stat`、`explode_stat`、`crush_stat`、`fall_stat`、`freeze_stat`、`projectile_stat`、`shock_stat`、`bleed_stat`、`special_stat`、`other_stat` 的顺序，命中第一个 `1..` 即 `return run tellraw`。
```

## 联携术：察痕

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 50 MP |
| 冷却 | 120 s |
| 施法时间 | 3.0 s 吟唱（61 tick 参数） |
| 持续时间 | 30 s（物品 lore 写为 60 s，待确认） |
| 效果 | 在持续时间内以光点与粒子向侦探显示周围的打斗痕迹、魔力波动与凶手足迹，可用放大镜调查 |

- 右键吟唱 3.0 s 后进入调查状态，动作栏提示「调查状态已开启」；调查状态按源码持续 30 s，结束时提示「调查状态已结束」。
- 调查状态下，侦探会在 16 格内看到三类痕迹的光点，4 格内能看到更明显的粒子：打斗痕迹为灰至褐色，魔力波动为紫至浅蓝色，凶手足迹为红色。
- 痕迹的来源：有存活侦探时，玩家对另一名玩家造成伤害的瞬间，在出手者所在位置留下打斗痕迹；任意玩家成功施放魔法的瞬间，在施法者所在位置留下魔力波动；凶手击杀玩家后 10 s 内每秒在其当前位置留下 1 个足迹，共 10 个，若行凶者本身是侦探则不留足迹。
- 打斗痕迹与魔力波动产生约 30 s 后消失；若痕迹 32 格内有玩家死亡，则该痕迹的消失计时会被冻结而保留下来。足迹不会随时间自然消失。
- 庭审开始时，只保留距离尚未被发现的尸体 20 格内的痕迹，其余痕迹会被清除。
- 调查状态下，用放大镜对准痕迹可得到对应描述：「貌似是打斗的痕迹…」「貌似是些许魔力流动留下的波动…」或「貌似是凶手行凶后留下的足迹…」。

```dev
- 起手：`datapacks/manosaba/data/magic/function/effection/11/b/magic_b_main.mcfunction` 调用 `magic_chant_api {tick:61,slot:b}`；`magic_b_chantover.mcfunction` 播放 `searching_ptc.mcfunction` 的粒子，设置 `m11_surveyT=60`，动作栏显示「调查状态已开启」，然后调用 `searching_loop.mcfunction`。
- 持续时间：`searching_loop.mcfunction` 每 10 tick（0.5 s）运行一次：对全部 `armor_stand[tag=m11_clue]` 执行 `m11_clue_ptc.mcfunction`，把 `MagicSort=11,m11_surveyT=1..` 的存活侦探的 `m11_surveyT` 减 1，到 0 时执行 `searching_end.mcfunction`；仍有 `1..` 时继续 `schedule searching_loop 10t`。60 次 × 10 tick = 600 tick = 30 s。物品 lore 写「发动后60s内」。
- 记录生产者（均需 `@a[scores={ready=1,dead=0,MagicSort=11}]` 存在，函数均以触发玩家为执行者 `at @s` 召唤 `armor_stand`，标签 `m11_clue` 加类型标签）：`datapacks/manosaba/data/magic/advancement/m11/attack_record.json`（`player_hurt_entity`，受击实体类型为 player）→ `record/attack_record.mcfunction`，在出手者位置加 `m11_attack`；`magic:api/use_magic/use_magic_trigger.mcfunction` 在存在存活侦探时调用 `record/magic_record.mcfunction`，在施法者位置加 `m11_magic`；`datapacks/manosaba/data/magic/advancement/m11/kill_player.json`（`player_killed_entity`，被击杀实体类型为 player）→ `record/step_track_start.mcfunction`，要求行凶者不是 `MagicSort=11`，设置 `m11_murder_trackT=10`。`loop/passive_loop_1sec.mcfunction` 每秒对 `m11_murder_trackT=1..` 的玩家调用 `step_track_eff.mcfunction`（`m11_murder_trackT -= 1` 并在 `at @s` 召唤 `m11_murder_step`）。
- 粒子：`m11_clue_ptc.mcfunction` 对 `m11_attack` 在 16 格内显示 `wax_on`、4 格内显示 `dust_color_transition`（0.81,0.81,0.81 → 0.86,0.61,0.4）；`m11_magic` 显示 0.87,0.55,1 → 0.7,0.94,1；`m11_murder_step` 显示 1,0,0 → 0.4,0,0；观看者均为 `ready=1,dead=0,MagicSort=11`。
- 寿命：`loop/m11_clue_live.mcfunction` 每 1 s 把 `tag=m11_clue,tag=!m11_murder_step` 的 `alive` 加 1，达到 30 即 `kill @s`。`datapacks/manosaba/data/manosaba/function/framework/dead/dead_effect.mcfunction` 第 16 行在玩家死亡且存在存活侦探时，把死亡点 32 格内的 `m11_clue` 的 `alive` 置为 -1，使 `m11_clue_live` 跳过它们。
- 庭审清理：`datapacks/manosaba/data/manosaba/function/framework/tribunal/tribunal_start.mcfunction` 对未发现尸体 20 格内的痕迹加 `clue_protection`，`kill` 其余 `m11_clue`，再移除保护标签。
- 放大镜调查：`datapacks/manosaba/data/manosaba/function/framework/survey/magnify_ray/ray_cast_test.mcfunction` 对 `MagicSort=11` 的施术者调用 `passive/rc_insert.mcfunction`；`rc_insert` 要求施术者 `m11_surveyT=1..`，经 `eye_detect` 射线命中 `armor_stand[tag=m11_clue]`（距离 0.6 内）后调用 `record/clue_get.mcfunction`，按 `m11_attack`、`m11_magic`、`m11_murder_step` 分别转向 `tx/attack_info.mcfunction`、`tx/magic_info.mcfunction`、`tx/step_info.mcfunction` 输出文本。
```

## 解放术：有罪推定

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 0 MP |
| 冷却 | 30 s |
| 施法时间 | 立即 |
| 选择时限 | 15 s |
| 效果 | 指定 1 名玩家为『有罪对象』；该玩家在投票中实际得票不少于 1 时，最终得票数额外加 1 |

- 右键后，聊天栏会列出所有仍存活的非死亡队伍玩家，每名玩家后附可点击的「[推定]」；在 15 s 内点击其中一项即完成选择。
- 超过 15 s 未选择则提示「推定选择已超时」，本次选择结束，不会清除此前已经生效的推定对象。
- 庭下使用（未处于庭审阶段）：选择完成后只有侦探自己收到提示「你已推定 X 为『有罪对象』」，不会向全场广播；可以再次施放以切换对象。
- 庭上使用：在庭审阶段且本次庭审尚未使用过时，选择完成后会向全场广播「侦探已推定 X 为『有罪对象』」，并记录本次庭审已使用；同一场庭审内再次使用会失败并提示「本次庭审你已进行过有罪推定」，冷却改为 5 s。
- 投票进行中无法使用：提示「不可在投票进行中使用」，冷却改为 5 s。
- 投票结算时，若被推定的玩家实际获得至少 1 票，其总票数额外加 1；若该玩家没有获得任何票，不加票。
- 庭审结束时清除『有罪对象』标记与本次庭审的已使用记录。

```dev
- 起手：`datapacks/manosaba/data/magic/function/effection/11/c/magic_c_main.mcfunction`。`manosaba:data judge_start=1` 且 `@s m11_tribunalC=1` 时转 `failed_tribunal.mcfunction`（动作栏「本次庭审你已进行过有罪推定」、`cd3=5` 并返回）；`manosaba:data voteT=1..` 时转 `failed_voting.mcfunction`（动作栏「不可在投票进行中使用」、`cd3=5` 并返回）。随后给施术者加 `m11_list`，把 `m11_presume` 置 0、`m11_presumptionT` 置 15，调用 `list/select_list.mcfunction`、`list/choose_loop.mcfunction`、`list/choose_cast_loop.mcfunction`，最后移除 `m11_list`。
- 列表：`select_list.mcfunction` 执行 `scoreboard players enable @s m11_presume`，再按 `num=1` 至 `num=20` 对 `@a[team=!Dead,scores={ready=1,num=N}]` 生成一条 `tellraw @a[scores={ready=1,dead=0},tag=m11_list]`，每条附带 `click_event:{action:run_command,command:"/trigger m11_presume set N"}`。`m11_list` 只存在于施术者，所以列表仅发给侦探。
- 选择：`choose_cast_loop.mcfunction` 每 tick 运行，当 `m11_presumptionT=1..` 且 `m11_presume=1..20` 时调用 `choose_cast.mcfunction`；`choose_loop.mcfunction` 每 1 s 把 `m11_presumptionT` 减 1，到 0 时调用 `choose_overtime.mcfunction`（重置 `m11_presume`、提示超时并播放音效）。
- 生效：`choose_cast.mcfunction` 把 `m11_presume` 存入 `m11.presume`，执行 `choose_cast_macro.mcfunction`：`scoreboard players reset * m11_presumption`、`m11_presumptionT=-1`、给 `@a[scores={ready=1,dead=0,num=$(presume)}]` 置 `m11_presumption=1`；若 `judge_start` 不为 1，则只向 `@s` 输出私有提示并重置 `m11_presume`。之后若 `judge_start=1`，设置 `m11_tribunalC=1` 并 `tellraw @a` 全局公告；若不为 1 则 `return fail` 结束。
- 加票：`datapacks/manosaba/data/manosaba/function/framework/tribunal/vote/vote_statistic.mcfunction` 第 32 行：`execute as @a[scores={ready=1,dead=0,m11_presumption=1,votedC=1..}] run scoreboard players add @s votedC 1`。`votedC` 先按实际投票统计得出，只有至少 1 票的存活被推定玩家会被加 1。
- 清理：`datapacks/manosaba/data/manosaba/function/framework/tribunal/tribunal_end.mcfunction` 第 97 行调用 `magic:effection/11/c/tribunal_end_insert.mcfunction`，重置所有玩家的 `m11_presumption`、`m11_tribunalC`、`m11_presume`。
- 物品 lore 写「本魔法可在庭上使用一次，并告知所有人被推定的对象」「庭下使用可选择/切换推定对象，不会触发全局提示」，与源码一致；`0 MP`、`30 s` 与属性表 `dmp3=0`、`cd3=30` 一致。
```
