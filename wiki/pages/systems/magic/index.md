# 魔法

魔法是每位玩家在开局分到的角色能力组。魔法的编号与角色一一对应，每个角色有通常术、联携术、解放术三项技能。

## 分配

- 开局展示阶段，系统给尚未分到魔法的存活玩家逐个随机抽取编号，范围是 1 至 15。同一局内一个编号只发给一名玩家；抽到已被占用的编号时本次作废，下一刻重抽。
- 15 个编号全部分完而仍有未分到魔法的玩家时，剩余玩家获得溢出魔法 10000，即 [YP-01调试拟构体](10000-yp01.md)。
- [南瓜幽灵](10001-pumpkin-ghost.md)（10001）是活动「万圣惊魂夜」专属魔法，不参与随机分配。
- 分到魔法时，玩家会在聊天栏收到个人档案，列出构体代号、魔法特质与悖演繁度。

```dev
- 抽签：`datapacks/manosaba/data/manosaba/function/game/operation/magic/magic_assign.mcfunction` 自调用，每刻对 `ready=1,dead=0,MagicSort=0` 的随机一名玩家调用 `sort_random.mcfunction`，执行 `random value 1..15`。`sort_random_macro.mcfunction` 发现已有玩家持有该编号时 `return fail`，否则写入 `MagicSort`、启动该编号的 `magic:effection/<N>/loop/magic_loop_start`，并经 `access_msg.mcfunction` 发送档案。
- 调用入口：`manosaba:function/game/start_display/matches4.mcfunction`；`manosaba:data simulate_mode` 为 1 时跳过。
- 溢出：`magic_assign.mcfunction` 统计 `ready=1,MagicSort=1..` 的玩家达到 15 后，对其余 `MagicSort=0` 的玩家调用 `temp_magic_assign.mcfunction`，置 `MagicSort=10000`，并执行 `magic:effection/10000/loop/magic_loop_start`。
- 属性表：`datapacks/manosaba/data/magic/function/magic_properties.mcfunction`，列出 `role_name`、`name`、`unlock_value`、`cd1`–`cd3`、`cd1d`–`cd3d`、`dmp1`–`dmp3` 等。表内另有编号 16「武库官」，随机池只取 1..15，当前源码未见 16 的分配入口。
- 活动：`manosaba:function/game/mod/cele_1th/game/frame/pumpkin/init/pumpkin_init.mcfunction` 直接置 `MagicSort=10001`、`magic3=1` 并补发三术。
```

## 槽位与使用

| 槽位 | 技能 | 开局状态 |
|---|---|---|
| 快捷栏第 6 格 | 通常术 | 开局即持有 |
| 快捷栏第 7 格 | 联携术 | 开局即持有 |
| 快捷栏第 8 格 | 解放术 | 已解锁时为解放术；未解锁时为解放术解锁道具 |

- 三项技能都通过右键使用。技能道具外观是带名称的煤炭，不可丢弃，被移出槽位后会自动补回。
- 施放失败时不产生效果：
  - 技能在冷却中时，行动条提示「法术正在冷却中!」。
  - MP 不足时，行动条提示「魔力值不足，无法施法!」。
  - 处于禁止使用技能的状态（如眩晕、时停）时不施放。
- 部分技能需要先吟唱再生效。吟唱被打断时提示「吟唱已被打断!」，触发吟唱的技能的冷却变为 20 s，并返还该技能消耗的 MP。
- 解放术解锁前，第 8 格是解锁道具，不能当作解放术施放，见下节。

```dev
- 给予：`manosaba:function/framework/players/magic/magic_props_give.mcfunction` → `magic_props_give_macro.mcfunction`，依次执行 `magic:give/<N>/magic_a`、`magic_b`；`magic3=1` 时执行 `magic_c`，否则执行 `magic:give/unlock/magic_unlock_prop`。
- 技能物品均为 `coal`：`item_name="magic_a|b|c"`，`item_model="magics:magic_<N>a|b|c"`，`consumable`（`consume_seconds:0`），`max_stack_size=1`，`custom_data={"noDrop":1b}`，`use_cooldown={seconds:0.25,cooldown_group:"magic:use"}`。右键由 `magic:advancement/ask/magic_a|b|c.json` 的 `consume_item` 触发器调用 `magic:api/ask/magic_a|b|c/magic_a|b|c.mcfunction`。
- 判定：`forbidSkill 1..` 时直接 `return fail`；冷却中由 `cd_running.mcfunction` 提示；MP 不足由 `mp_insufficient.mcfunction` 提示并返还；具体数值与写入见 `magic_cost.mcfunction`。
- 槽位维护：`manosaba:function/framework/players/inventory/slot_limit/item_test.mcfunction` 发现槽位为空或不是对应物品时调用 `item_drop/item_drop5|6|7.mcfunction`，再经 `magic_a|b|c_regive.mcfunction` 补发。
- 吟唱：`magic:api/chant/magic_chant_api.mcfunction`（参数 `tick`、`slot`）在调用时设置 `chantingT=tick`、给玩家上眩晕并打上 `chanting_a|b|c`；`magic_chant_loop.mcfunction` 每 tick 递减，`chantingT=1` 时由 `magic_trigger_macro.mcfunction` 执行 `magic:effection/<N>/<slot>/magic_<slot>_chantover`。`chantingT=2..` 且 `blockChanting=1..` 时走 `chant_failed.mcfunction`；`chant_failed_macro2.mcfunction` 把对应技能的 `cd` 置 20，并把 `dmpN` 加回 `dMP`。
```

## 解放术解锁

- 魔女与共犯在身份分配后直接持有解放术。预备魔女需要自行解锁：第 8 格开局为解放术解锁道具，右键使用。
- 解锁条件是当前魔女化达到该魔法的解锁需求，数值见[魔法一览](#魔法一览)。达到需求时解锁成功，聊天栏出现提示与音效，第 8 格变为解放术。
- 未达到需求时提示「暂时还无法解锁解放术! ( 当前领悟进度 X%)」，其中 X 为魔女化占解锁需求的百分比，向下取整；解锁状态不变。
- 解锁道具有 60 s 冷却：右键使用后无论成功与否，60 s 内不能再次使用。未成功时道具会被要回，玩家重新持有解锁道具。

```dev
- 解锁道具：`magic:function/give/unlock/magic_unlock_prop.mcfunction`。`coal`，`item_name="magic_unlock"`，`item_model="magics:magicb_unlock"`，`consumable`（`consume_seconds:0`），`max_stack_size=1`，`custom_data={"noDrop":1b}`，`use_cooldown={seconds:60,cooldown_group:"magic:unlock"}`；lore 首行写 `60.0s`。这 60 s 是道具组件的使用冷却，不是 `cd1`–`cd3`。
- 右键由 `magic:advancement/ask/magic_unlock.json` 触发 `magic:api/ask/magic_unlock/magic_unlock.mcfunction` → `unlock_check.mcfunction`：`execute if score @s witchProg matches $(unlock_value)..` 时执行 `unlock_success.mcfunction`，置 `magic3=1` 并发送解锁文本、按 `volume` 调整音量的 `manosaba:savedata` 音效；否则按 `floor(witchProg * 100 / unlock_value)` 计算 `percent`，由 `witchprog_insufficient.mcfunction` 显示。解锁成功不写 `cd3`。
- 自动补发：道具被消耗后，`item_test.mcfunction` → `item_drop/item_drop7.mcfunction` → `manosaba:function/framework/players/magic/magic_c_regive.mcfunction` → `magic_c_give_macro.mcfunction`；`magic3=1` 时执行 `magic:give/<N>/magic_c`，否则重新执行 `magic:give/unlock/magic_unlock_prop`。
- 身份解禁：`manosaba:function/framework/players/role/role_assign/majo_operation.mcfunction` 中 `scoreboard players set @a[scores={ready=1,role=2..3}] magic3 1`，并把 `role=3` 的 `witchProg` 置 100。`role=2` 为共犯，`role=3` 为魔女；预备魔女（`role=1`）走解锁道具流程。
```

## 魔力值

- 开局魔力值为 0，上限 100。
- 每 2 s 自然回复 1 MP，只在 MP 未满且处于可回复状态时生效。进入部分技能状态（如摄影家的相中位面）会暂停自然回复；被施加禁止魔力回复的状态时也不回复。
- 施放技能时先检查 MP 是否足够；足够才写冷却并产生效果，不足则施放失败。
- 技能的 MP 消耗在施放后的一小段时间内逐点扣除：每游戏刻扣 1 MP，直到扣满该技能的消耗。因此施放后短暂时间内，行动条上显示的 MP 还会继续下降。
- 部分技能在失败时会返还所消耗的 MP，见各技能页。

```dev
- `magic:function/score_init.mcfunction` 创建 `MP`、`dMP` 等目标；`magic:function/player_reset.mcfunction` 置 `MP=0`、`dMP=0`、`canMPRegen=1`；`manosaba:function/framework/reset/player_reset.mcfunction` 置 `MPmax=100`。
- 自然回复：`manosaba:function/framework/players/mp/regeneration.mcfunction` 以 `schedule ... 40t` 循环，对 `ready=1,dead=0` 且 `MP < MPmax`、`canMPRegen=1` 的玩家调用 `regeneration_eff.mcfunction`，每次 `MP +1`（执行对象另带 `tag=!Magic_prohibition`）。即每 40 tick（2 s）回复 1 MP。`canMPRegen` 会被技能改写，`Magic_prohibition` 由击飞按钮、禁闭惩罚等添加或移除。
- 扣除与试算：`magic:api/ask/magic_a|b|c/magic_cost.mcfunction` 先 `dMP -= dmpN`、`MP += dMP`，若 `MP` 为负则 `mp_insufficient.mcfunction` 恢复试算值并 `dMP += dmpN`；成功时 `MP -= dMP` 还原试算值。实际扣除由 `magic:api/mp/change/mp_change_loop.mcfunction` 每 tick 执行：对 `dMP>0` 的玩家 `MP += 1`、`dMP -= 1`，对 `dMP<0` 的玩家 `MP -= 1`、`dMP += 1`（`MP` 最低为 0）。因此 MP 在施放后按每 tick 1 点扣除，期间可与自然回复叠加。
- 返还：`magic:api/mp/return/mp_return_api.mcfunction {sort:N}` 读取 `magic_base.<MagicSort>.dmpN`，经 `return_macro.mcfunction`、`return_back.mcfunction` 加回 `dMP`。
```

## 冷却与行动条显示

- 每个技能的冷却独立计时。冷却未结束时再次右键不施放，并提示「法术正在冷却中!」。
- 冷却结束时提示「通常术 已就绪!」「联携术 已就绪!」或「解放术 已就绪!」。
- 手持技能时，快捷栏上方的行动条显示该技能的剩余冷却与当前魔力值：
  - 「⌚ [秒数]」：剩余冷却，保留一位小数（如 12.5）；就绪时显示「⌚ [✔]」。
  - 「🔮 [MP]」：当前魔力值。
- 冷却中、MP 不足、吟唱打断、技能就绪等提示会暂时占用行动条。部分角色还有专属行动条信息：冰塑师的通常术在行动条前段显示冰花充能计时，冰花满 3 朵时显示 max。

```dev
- 冷却写入：`magic_cost.mcfunction` 在施放成功后执行 `cdN = cdN`、`cdNd = cdNd`，数值来自 `magic_properties.mcfunction`；`magic_a|b|c_main` 或效果函数可再次改写。`cdN` 为整秒，`cdNd` 为 0.1 s 位；`cdNd=-1` 表示不进入冷却（编号 13 的通常术与联携术）。
- 递减：`magic:api/cd/decrement/cd_minus_loop.mcfunction` 每 2 tick 对 `ready=1,dead=0` 的玩家执行 `cd1_execute`、`cd2_execute`、`cd3_execute`（另有魔女的 `mcd1`、`mcd2`）。`cdNd=0` 且 `cdN>=1` 时由 `cdN_minus.mcfunction` 执行 `cdN -= 1`、`cdNd=9`；`cdN=0` 且 `cdNd=0` 时由 `cdN_ping.mcfunction` 提示就绪。随后 `cdNd` 减到 -1，表示就绪。
- 显示：`magic:api/cd/display/cd1_display.mcfunction`、`cd2_display.mcfunction`、`cd3_display.mcfunction` 输出 `⌚ [cdN.cdNd]` 或 `⌚ [✔]` 以及 `🔮 [MP]`；`actionbar_block` 大于 0 时跳过。各编号的 pointer 函数可追加内容，例如 `magic:api/pointer/1/magica_pointer.mcfunction` 显示 `m1_aStack_cd`、`m1_aStack_count` 与 `cd1`、`MP`。
```

## 魔法一览

| 编号 | 角色 | 角色名 | 通常术 | 联携术 | 解放术 | 解放术解锁需求 |
|---|---|---|---|---|---|---|
| [1](1-ice-sculptor.md) | [冰塑师](1-ice-sculptor.md) | 秋山织雪 | 晶蕊 | 霜令 | 刻凌 | 70 |
| [2](2-photographer.md) | [摄影家](2-photographer.md) | 霜见汐影 | 梭影 | 捕光 | 映相 | 75 |
| [3](3-timekeeper.md) | [时司](3-timekeeper.md) | 朝仓时雨 | 循流 | 溯流 | 滞流 | 85 |
| 4 | 魔法使 | 雾雨魔理沙 | 炼能 | 驭帚 | 八卦炉 | 50 |
| 5 | 反演枢机 | 佩塔莉娜 | 反重力模式 | 粒子模式 | 重力反转 | 60 |
| 6 | 歌者 | — | 二重唱 | 咏叹调 | 安魂曲 | 70 |
| 7 | 电磁学家 | — | 稳态锚 | 磁源锚 | 磁感应 | 60 |
| 8 | 戏心人 | — | 疏导 | 惧影 | 心域 | 80 |
| 9 | 医者 | 浅野绫香 | 抚慰 | 疗域 | 假性愈合 | 75 |
| 10 | 汲血人 | — | 驭血 | 汲血 | 注血 | 75 |
| 11 | 侦探 | 佐藤英理 | 鉴伤 | 察痕 | 有罪推定 | 40 |
| 12 | 信使 | — | 地址确认 | 快速投递 | 饱和投射 | 70 |
| 13 | 霜弦使 | — | 凝弧 | 雪祝 | 霜舞 | 70 |
| 14 | 渊洄者 | — | 渊流 | 涌动 | 梭游 | 70 |
| 15 | 挥鸿客 | — | 挥毫 | 两仪 | 太虚 | 50 |
| 10000 | [YP-01调试拟构体](10000-yp01.md) | — | 见专页 | 见专页 | 见专页 | 50 |
| 10001 | [南瓜幽灵](10001-pumpkin-ghost.md) | — | 见专页 | 见专页 | 见专页 | 70 |

- 角色列为角色的代号（对应属性表的 role_name）；角色名为角色对应的姓名，属性表留空时写 —。
- 解放术解锁需求是魔女化下限：当前魔女化达到该数值时，右键使用解锁道具即可解锁。魔女与共犯直接持有解放术，不需要解锁。
- 编号 10000、10001 不在 1–15 随机池中，详细技能与数值见各自专页。

```dev
- 角色名、技能名与数值逐项取自 `magic_properties.mcfunction` 与 `magic:function/give/<N>/magic_a|b|c.mcfunction` 的 `custom_name`；上表已去掉 `❆`、`📷`、`🕛` 等装饰符号。
- 10000、10001 的属性也在 `magic_properties.mcfunction` 中；随机分配只覆盖 1..15。
```

## 消耗与冷却

下表为各技能的基础 MP 消耗与冷却，格式为「MP / 冷却」。施放失败或特定状态可能改写冷却或返还 MP，以各角色页为准。

| 编号 | 角色 | 通常术 | 联携术 | 解放术 |
|---|---|---|---|---|
| 1 | 冰塑师 | 15 MP / 0.3 s | 35 MP / 60.0 s | 35 MP / 180.0 s |
| 2 | 摄影家 | 20 MP / 5.0 s | 55 MP / 180.0 s | 30 MP / 120.0 s |
| 3 | 时司 | 15 MP / 20.0 s | 30 MP / 45.5 s | 100 MP / 180.0 s |
| 4 | 魔法使 | 0 MP / 10.0 s | 15 MP / 15.0 s | 100 MP / 120.0 s |
| 5 | 反演枢机 | 1 MP / 10.0 s | 30 MP / 1.5 s | 60 MP / 360.0 s |
| 6 | 歌者 | 20 MP / 30.0 s | 40 MP / 60.0 s | 20 MP / 150.0 s |
| 7 | 电磁学家 | 15 MP / 3.0 s | 30 MP / 30.0 s | 40 MP / 120.0 s |
| 8 | 戏心人 | 10 MP / 30.0 s | 30 MP / 60.0 s | 70 MP / 150.0 s |
| 9 | 医者 | 20 MP / 30.0 s | 80 MP / 180.0 s | 80 MP / 180.0 s |
| 10 | 汲血人 | 20 MP / 5.5 s | 60 MP / 120.0 s | 35 MP / 2.0 s |
| 11 | 侦探 | 25 MP / 60.0 s | 50 MP / 120.0 s | 0 MP / 30.0 s |
| 12 | 信使 | 5 MP / 10.0 s | 20 MP / 0.3 s | 90 MP / 240.0 s |
| 13 | 霜弦使 | 30 MP / 60 s 基础（随魔女化进度最低 30 s） | 首次 40 MP / 90 s | 35 MP / 60.0 s |
| 14 | 渊洄者 | 20 MP / 15.0 s | 35 MP / 70.0 s | 45 MP / 150.0 s |
| 15 | 挥鸿客 | 15 MP / 10.0 s | 25 MP / 15.0 s | 50 MP / 120.0 s |

```dev
- 数值由 `magic_properties.mcfunction` 的 `dmp1`–`dmp3`、`cd1`–`cd3`、`cd1d`–`cd3d` 换算：冷却秒数 = `cdN.cdNd`（`cdNd` 只有一位，为 -1 时表示无冷却）。
- 1 号通常术：`cd1=0, cd1d=3` 即 0.3 s；`give/1/magic_a.mcfunction` 在冰花为 1–3 朵时把道具 lore 的冷却写为 `1.0s`，与属性表及 `magic_cost` 实际写入的 0.3 s 不一致，实际以 0.3 s 为准（待确认是否为笔误）。
- 1 号联携术：`cd2=60, cd2d=0` 即 60 s；`give/1/magic_b.mcfunction` 的 lore 写 `48.0s`，实际 `magic_cost` 写入 60 s，待确认。
- 2 号通常术、联携术、解放术与 3 号三项技能的属性表冷却分别为 5.0 s、180.0 s、120.0 s、20.0 s、45.5 s、180.0 s；技能内的失败分支或闪避会改写冷却，见对应角色页。
- 13 号：属性表里的 `cd1d=-1`、`cd2d=-1`、`dmp2=0` 是占位，不代表实际无冷却或免费。有效数值在 `effection/13/a/bowsus_over.mcfunction`（凝弧：30 MP，冰弓消失后开始 60 − 3×floor(`witchProg`÷10) s，最低 30 s）、`b_start.mcfunction`（首次进入雪祝扣 40 MP）与 `b_over.mcfunction`（雪祝结束写 90 s 冷却）中写入，详见[霜弦使页](13-froststring.md)。
```
