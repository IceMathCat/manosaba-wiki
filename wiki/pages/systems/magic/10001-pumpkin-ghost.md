# 南瓜幽灵（魔法 10001）

南瓜幽灵是「万圣惊魂夜」活动的专属身份，对应魔法编号 10001。它不参与普通对局的 1–15 随机抽取，只在万圣惊魂夜对局中随南瓜幽灵身份一同赋予；三件技能物品开局全部发放，无需解锁。

| 项目 | 内容 |
|---|---|
| 编号 | 10001 |
| 构体代号 | 南瓜幽灵 |
| 角色 | 无 |
| 魔法特质 | 万圣惊魂夜专属 |
| 悖演繁度 | ★ |
| 第 6 格 | 聆听（辅助技能） |
| 第 7 格 | 闪现（辅助技能） |
| 第 8 格 | 置锚（辅助技能） |
| 获取方式 | 仅万圣惊魂夜活动，随南瓜幽灵身份由事件直接赋予 |
| 解锁 | 无需解锁；事件初始化时三件技能全部发放 |
| 固有被动 | 异相猎手（说明写在「聆听」的物品说明中） |

## 活动限定

- 10001 只出现在「万圣惊魂夜」对局，与南瓜幽灵身份绑定。普通对局不会抽到，也不能通过魔女化进度或解锁道具取得。
- 事件初始化时直接把魔法编号设为 10001、标记解放术已解锁，并发放三件技能物品，不经过普通的解锁流程。
- 三件技能物品均标注为「辅助技能」，依次占用快捷栏第 6、7、8 格。
- 本页只介绍魔法技能组；南瓜幽灵在活动中的身份数值、追击与胜负规则不属于魔法条目。

```dev
- 事件入口：`datapacks/manosaba/data/manosaba/function/game/mod/cele_1th/game/frame/pumpkin/tele/pumpkin_warden.mcfunction` 调用 `pumpkin/init/pumpkin_init.mcfunction`。初始化依次写入 `MagicSort=10001`、`magic3=1`，调用 `magic:effection/10001/loop/magic_loop_start.mcfunction`，再直接调用 `magic_a_regive`、`magic_b_regive`、`magic_c_regive`。
- 普通分配 `datapacks/manosaba/data/manosaba/function/game/operation/magic/magic_assign.mcfunction` 与 `sort_random.mcfunction` 只处理 1..15，不会产生 10001。
- 给予：`datapacks/manosaba/data/magic/function/give/10001/magic_a.mcfunction`、`magic_b.mcfunction`、`magic_c.mcfunction`。三件物品本体均为煤，`item_model` 分别为 `magenta_dye`、`yellow_dye`、`orange_dye`；名称分别为「聆听」「闪现」「置锚」，类型均写作「辅助技能」。
- 数值：`datapacks/manosaba/data/magic/function/magic_properties.mcfunction` 的 10001 项为 `cd1 45, dmp1 30`；`cd2 90, dmp2 50`；`cd3 60, dmp3 50`；`unlock_value 70` 不参与，事件直接置 `magic3=1`。
```

## 辅助技能：聆听

| 项目 | 内容 |
|---|---|
| 技能类型 | 辅助技能 |
| 魔力消耗 | 30 MP |
| 冷却 | 45 s |
| 吟唱 | 1.0 s |
| 聆听时长 | 5 s |
| 效果 | 短暂吟唱后进入聆听状态，标记做出特定行为的其他存活玩家 |

- 施放后先吟唱 1.0 s，全场动作栏提示「南瓜幽灵即将开始聆听」。吟唱完成后进入 5 s 聆听状态；整个吟唱与聆听期间，自身无法移动、攻击或使用技能。
- 聆听期间，其他存活玩家做出下列任一行为时会被标记：
    - 按下跳跃键。
    - 在非潜行状态下于地面移动；潜行移动不会触发这一条。
    - 使用各种道具或搜索物资。
    - 使用任意魔法技能。
    - 使用或点击八卦炉。
- 被标记的玩家获得 3 s 发光（轮廓可透过方块看见）和缓慢 II 3 s，同时听到钟声，并在屏幕中央看到「位置暴露」字幕。重复触发会刷新 3 s 的持续时间。
- 聆听期间所有玩家的动作栏显示「南瓜幽灵正在聆听」及逐步推进的警示进度。
- 冷却 45 s 从施放时开始计算；聆听结束后不再检测上述行为。

```dev
- 起手：`datapacks/manosaba/data/magic/function/effection/10001/a/magic_a_main.mcfunction`。调用 `magic:api/chant/magic_chant_api {tick:21,slot:a}`（1.0 s），给所有 `ready=1,dead=0` 玩家设置 `actionbar_block=100`，并向全场输出「南瓜幽灵即将开始聆听」。
- 进入聆听：`a/magic_a_chantover.mcfunction` 置 `mode1_pumpkin_listenT=100`，调用 `api:control_effect/stun/stun_api {tick:101}`（覆盖吟唱与聆听的定身），再调用 `a/listen_loop.mcfunction`。`listen_loop` 每 tick 对 `role=-1` 玩家调用 `a/title.mcfunction` 输出动作栏进度，逐 tick 把 `mode1_pumpkin_listenT` 减 1，减到 0 后停止，共 100 刻（5 s）。
- 行为检测：`listen_loop` 每 tick 对所有存活玩家调用 `a/move_monitor.mcfunction`，其中 `unless predicate manosaba:is_sneaking if predicate api:is_moving_onground` 或 `api:keyboard/space` 触发 `listen_eff`。聆听期间还有三处对非 `role=-1` 玩家调用 `listen_eff`：`datapacks/manosaba/data/api/function/player_action/use_item_monitor.mcfunction`（使用道具）、`datapacks/manosaba/data/magic/function/api/use_magic/use_magic_trigger.mcfunction`（施法）、`datapacks/manosaba/data/manosaba/function/game/mod/cele_1th/game/frame/cauldron/interaction/click_detect.mcfunction`（八卦炉交互）。
- 标记：`datapacks/manosaba/data/manosaba/function/game/mod/cele_1th/game/frame/pumpkin/listen/listen_eff.mcfunction`：`effect give @s glowing 3 255 true`、`effect give @s slowness 3 1`、`block.note_block.bell` 音效、`title @s subtitle` 显示「位置暴露」。
- 数值与给予：`magic_properties.mcfunction` 10001 项 `cd1 45`、`dmp1 30`；`datapacks/manosaba/data/magic/function/give/10001/magic_a.mcfunction`。
```

## 辅助技能：闪现

| 项目 | 内容 |
|---|---|
| 技能类型 | 辅助技能 |
| 魔力消耗 | 50 MP |
| 冷却 | 90 s |
| 吟唱 | 无 |
| 效果 | 立即传送至指针瞄准的位置，最远 8 m，无法穿透墙体 |

- 效果与 [YP-01调试拟构体](10000-yp01.md) 的「数据跃迁」相同：无吟唱，落点由准星指向决定，最远 8 m，不能穿墙，遇到障碍停在障碍之前；传送完成后获得 1 s 缓降。
- 技能本身不造成伤害，也不影响其他玩家。
- 与数据跃迁的区别只在音效与粒子表现；指针同样显示为电火花路径。

```dev
- 入口：`datapacks/manosaba/data/magic/function/effection/10001/b/magic_b_main.mcfunction`，判定逻辑与 10000 的 `b/magic_b_main.mcfunction` 相同：从 `anchored eyes` 沿视线检查 `^ ^ ^0.34` 与 `^ ^ ^1` 至 `^ ^ ^8`，遇到第一个不满足 `#api:pointer_bypasses` 的位置时退回 1 格执行 `b/flash_main.mcfunction`；8 格处仍可通过则落在 8 格处。
- `b/flash_main.mcfunction`：铃、木琴、守卫者与末影螨等音效及羊毛/染色玻璃粒子，随后 `effect give @s slow_falling 1 255 true` 与 `tp @s ~ ~ ~`。
- 指针：`datapacks/manosaba/data/magic/function/api/pointer/10001/magicb_pointer.mcfunction`（同样显示 `electric_spark`）。
- 数值与给予：`magic_properties.mcfunction` 10001 项 `cd2 90`、`dmp2 50`；`datapacks/manosaba/data/magic/function/give/10001/magic_b.mcfunction`。
```

## 辅助技能：置锚

| 项目 | 内容 |
|---|---|
| 技能类型 | 辅助技能 |
| 魔力消耗 | 50 MP |
| 冷却 | 60 s |
| 吟唱 | 放置锚点：无；传送至锚点：3.0 s |
| 效果 | 潜行时在当前位置放置南瓜锚点；未潜行时在吟唱后传送至已放置的南瓜锚点 |

- 潜行使用：立即在当前位置放置一枚可见的南瓜锚点，并清除此前放置的锚点，因此场上最多同时存在 1 枚。此次施放正常消耗 50 MP 并进入 60 s 冷却。
- 未潜行使用：若场上没有锚点，施放失败，返还 50 MP 并仅进入 3 s 冷却，同时提示「未检测到可用的锚点」。
- 若已有锚点，则原地吟唱 3.0 s 后传送至锚点所在位置，距离不限。传送不会消耗锚点，可反复使用；传送后获得 1 s 缓降。
- 南瓜锚点每 5 s 触发一次位置暴露：锚点周围直线距离 8 m 内的所有其他存活玩家获得 3 s 发光（轮廓可透过方块看见）与缓慢 II 3 s，并听到钟声、看到「位置暴露」字幕。
- 锚点的周期高亮不需要南瓜幽灵处于聆听状态，潜行也无法避免。它与聆听的标记效果相同，重复触发只刷新时长。

```dev
- 入口：`datapacks/manosaba/data/magic/function/effection/10001/c/magic_c_main.mcfunction`。先读 `manosaba:is_sneaking`；为真时调用 `c/anchor_place.mcfunction`：先 `kill` 带有 `mode1_pumpkin_anchor` 标签的旧 `armor_stand` 与 `item_display`，再召唤一个 `armor_stand`，其 Passenger 为南瓜 `item_display`。
- 非潜行无锚点：`unless entity @e[type=armor_stand,tag=mode1_pumpkin_anchor]` 时调用 `c/teleport_failed.mcfunction`：显示「未检测到可用的锚点」、`magic:api/mp/return/mp_return_api {sort:3}` 返还 50 MP、设 `cd3=3` 与 `actionbar_block=40`。
- 非潜行有锚点：在锚点处播放粒子与音效，调用 `magic:api/chant/magic_chant_api {tick:61,slot:c}`（3.0 s）；吟唱完成由 `c/magic_c_chantover.mcfunction` 以锚点为执行位置调用 `b/flash_main.mcfunction`，即传送到锚点并给 1 s 缓降；锚点保留。
- 周期高亮：`datapacks/manosaba/data/magic/function/effection/10001/loop/magic_loop_start.mcfunction` 调用 `loop/passive_loop_5sec.mcfunction`；该循环每 5 s 对每个锚点周围 `ready=1,dead=0,distance=..8` 且非 `role=-1` 的玩家调用 `listen_eff`。没有南瓜幽灵存活时循环自行清除；锚点实体会在 `magic:function/magic_reset.mcfunction` 中清除。
- 数值与给予：`magic_properties.mcfunction` 10001 项 `cd3 60`、`dmp3 50`；`datapacks/manosaba/data/magic/function/give/10001/magic_c.mcfunction`。
```

## 固有被动：异相猎手

「异相猎手」写在「聆听」的物品说明中，但它是整个 10001 技能组的固有被动，与是否使用聆听无关。

- 击败玩家后，获得 50 点待回复魔力，每刻转入 1 点实际 MP，约 2.5 s 全部到账；同时使三个技能的剩余冷却各减少 30 s。
- 冷却结算按源码分两步：先把不少于 30 s 的冷却秒数减 30，再把不足 30 s 的置 0。两步连续执行，因此结算前剩余冷却不足 60 s 时会直接被清零（只可能残留不足 1 s 的十分位读秒），60 s 及以上才恰好减少 30 s。物品说明写的是「减少自身所有技能 30.0 s 冷却」，超过 30 s 的额外清零是否为预期行为待确认。
- 使用任意技能后，获得 1 s 的极高等级急迫。

```dev
- 击败奖励：`datapacks/manosaba/data/manosaba/function/game/mod/cele_1th/game/frame/goal/mode1_killed_player.mcfunction` 在击杀者为 `role=-1` 时调用 `role1n_kill.mcfunction`：`scoreboard players add @s dMP 50`；随后对 `cd1`、`cd2`、`cd3` 分别执行 `if matches 30.. remove 30`，再执行 `if matches ..29 set 0`。`cd1d/cd2d/cd3d` 不参与，故可残留十分位零头。`dMP` 由 `magic:api/mp/change/mp_change_loop.mcfunction` 每 tick 调 `mp_plus.mcfunction` 转入 1 点 `MP`。
- 施法加速：`datapacks/manosaba/data/magic/function/api/use_magic/use_magic_trigger.mcfunction` 末尾 `execute if score @s MagicSort matches 10001 run effect give @s haste 1 255 true`。通用 `magic_cost.mcfunction` 在 MP 检查通过后调用该函数，故任意技能施放都会触发，包括潜行放置锚点。
- 名称来源：仅 `datapacks/manosaba/data/magic/function/give/10001/magic_a.mcfunction` 的物品说明写有「固有被动：异相猎手」。
```
