# 汲血人（魔法 10）

以血型与「凝集簇」为核心的魔法组：通常术吸取周围血迹并储存为凝集簇，联携术从选中的玩家身上汲取血液，解放术把凝集簇注入目标，血型匹配则治疗，不匹配则造成伤害并触发排异反应。

| 编号 | 角色 | 通常术 | 联携术 | 解放术 | 解锁条件 |
|---|---|---|---|---|---|
| 10 | 汲血人 | 驭血 | 汲血 | 注血 | 魔女化达到 75 后右键解锁 |

通常术与联携术在开局时发放，分别位于快捷栏第 6、7 格；第 8 格初始放置通用的解放术解锁物品，解锁后获得解放术。魔女与共犯开局已解锁解放术，预备魔女自动解锁。

游戏中的血型共 5 种：A 型、B 型、O 型、AB 型与「???」型。

## 通常术：驭血

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 20 MP |
| 冷却 | 5.5 s |
| 施法时间 | 约 1.2 s 吟唱（25 tick 参数） |
| 吸取范围 | 自身周围 5 格内的血迹 |
| 效果 | 吸取周围血迹并按血型储存，每累计 20 点生成 1 个对应类型的「凝集簇」 |

- 施放开始即吸取自身 5 格内的血迹，按其血型分别记入施术者；吟唱完成后才按累计点数生成凝集簇。
- 同一血型每累计 20 点生成 1 个该血型的「凝集簇」；每种血型最多持有 4 个，达到上限后提示「该类型凝集簇存量已达到上限」。
- 吟唱结束后，聊天栏会列出当前持有的 A、B、O、AB 型凝集簇数量（各上限 4 个）；持有「???」型时额外列出其数量。
- 「凝集簇」以环绕施术者身周的粒子环显示，并随施术者移动。
- 固有被动：拥有凝集簇时，若受到伤害后已损失生命值超过 2 点，会立即消耗 1 个随机类型的凝集簇并回复 4 点生命；若回复后仍损失超过 2 点且还有凝集簇，则每 0.2 s 再消耗 1 个并回复 4 点，直到损失不超过 2 点或凝集簇耗尽。损失不超过 2 点时不会消耗凝集簇。

```dev
- 属性：`datapacks/manosaba/data/magic/function/magic_properties.mcfunction` 中 `magic_base.10`：`role_name=汲血人`，`name` 为空，`unlock_value=75`，`cd1=5`、`cd1d=5`、`dmp1=20`，`cd2=120`、`dmp2=60`，`cd3=2`、`dmp3=35`。物品 lore 的 5.5 s、120 s、2.0 s 与属性一致。
- 起手：`datapacks/manosaba/data/magic/function/effection/10/a/magic_a_main.mcfunction` 记录施术者坐标，调用 `magic_chant_api {tick:25,slot:a}`，随后 `as @e[type=block_display,tag=blood,distance=..5]` 执行 `store.mcfunction`：把血迹实体的 `bloodStack` 加到最近的汲血人 `m10_type$(blood_type)`，播放拖尾粒子并移除血迹显示。
- 结算：`magic_a_chantover.mcfunction` 对 `m10_type1` 至 `m10_type5` 分别检查是否满足 `20..`，满足则调用 `passive/blood_ball_summon.mcfunction {type:X}`；随后显示 `a/message.mcfunction` 计数并把 `bloodyT` 置 0。
- `passive/blood_ball_summon.mcfunction`：没有 `marker[tag=m10_effect]` 时先执行 `passive/init.mcfunction`（生成环绕标记 `data`，启动 `passive/detect.mcfunction`，给施术者加 `m10_on`）；然后执行 `passive/add.mcfunction`：每次从最近汲血人的 `m10_typeX` 扣 20，若仍大于等于 20 则递归；若标记的 `m10_typeX` 已达 4 则提示「该类型『凝集簇』存量已达到上限」并返回；否则把标记的 `m10_typeX` 加 1、`data.num` 加 1。
- 环绕：`passive/detect.mcfunction` 每 tick 执行 `passive/update.mcfunction`，把 `marker[tag=m10_effect]` 移到最近汲血人的 `~ ~1 ~` 并以 `data` 运行 `api:particle_ring/execute/core`；没有存活的汲血人时执行 `passive/end.mcfunction` 移除标记。标记数据在 `init.mcfunction` 中初始化，`data.num` 记录凝集簇总数。
- 被动治疗：`datapacks/manosaba/data/magic/advancement/m10/be_attack.json` 在带有 `m10_on` 标签的玩家受伤时执行 `magic:effection/10/passive/regeneration/be_attack.mcfunction`。该函数撤回 advancement，计算 `general_sum = 最大生命×10 − 当前生命×10`（即已损失生命值×10），`..20`（损失不超过 2 点）时返回；否则在 `data.num > 0` 时执行 `effect.mcfunction`：`data.num -= 1`，对最近汲血人 `effect give @p[scores={MagicSort=10}] instant_health 1 0`，再调用 `random_remove.mcfunction` 在 1 至 5 中随机取血型并扣除 1 个（该类型为 0 时继续随机直到扣除成功），播放粒子并 `schedule detect 4t`。`detect.mcfunction` 再调用 `be_attack.mcfunction`，实现每 4 tick 一次、逐滴消耗的连续恢复。
```

## 联携术：汲血

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 60 MP |
| 冷却 | 120 s |
| 目标 | 准星选中的 10 格内一名其他存活玩家 |
| 效果 | 吸取目标血液并储存为对应血型的凝集簇；物品 lore 称还会对目标施加缓慢与反胃 |

- 需要先用准星选中 10 格内的一名其他存活玩家。手持联携术物品且冷却就绪时，把准星对准目标即可锁定，目标头顶会出现红色粒子提示；目标离开施术者 11 格以上会失去锁定。
- 未锁定目标时施放失败：提示「未锁定目标」，冷却改为 1 s，并返还 55 点魔力（净消耗 5 点）。
- 锁定成功后，目标身上会持续飘出 10 滴血液并飞向施术者，每滴到达时给施术者记入 3 点目标血型的血液，共 30 点。
- 10 滴血液全部到达后，按「驭血」的规则结算：把储存的血液按每 20 点生成凝集簇，并显示当前持有数量。对满血状态的目标，30 点恰好够生成 1 个对应血型的凝集簇并余 10 点。
- 物品 lore 称施放时会「对目标位置玩家施加缓慢与反胃效果」；当前魔法效果函数中未找到对应指令，是否实际生效待确认。

```dev
- 目标锁定：`datapacks/manosaba/data/magic/function/api/pointer/10/magicb_pointer.mcfunction` 由 `cd2_display.mcfunction` 在手持联携术物品且冷却就绪时调用。它在施术者 `m10_pointer` 临时标签下，对 1 至 10 格内可被准星射线命中的其他存活玩家加 `m10_select`，再把其中离施术者最近的设为 `m10_target`；目标上方 `~ ~2.8 ~` 显示红色 `dust_color_transition` 粒子。
- 失败：`effection/10/b/magic_b_main.mcfunction` 先 `tag @a[distance=11..] remove m10_target`，若没有 `@p[tag=m10_target]` 则调用 `b/return_mp.mcfunction`：提示「未锁定目标」、`cd2=1`、`dMP += 55`。属性 `dmp2=60`，所以净消耗 5 MP，且冷却由 120 s 改为 1 s。
- 吸血：`magic_b_main.mcfunction` 对目标执行 `absorb_start.mcfunction`：目标 `m10_b_timer=10`，提示目标血型（`tellraw @s`，A/B/O/AB/???），`schedule effect_tick 1t`。`effect_tick.mcfunction` 每 4 tick 运行：对 `ready=1,dead=0,m10_b_timer=1..` 的目标调用 `effect.mcfunction` 生成 `marker[tag=m10_b_blood_effect]`、令目标 `m10_b_timer -= 1`；所有血滴标记通过 `locate.mcfunction` 每 4 tick 朝最近汲血人移动 0.8 格；到达（`dx=0.1,dy=0.1,dz=0.1`）时 `kill.mcfunction` 给汲血人 `m10_type$(type) += 3`，播放拾取音效并移除标记。
- `effect.mcfunction` 每滴还执行 `damage @s 0.05 out_of_world`。`effect_tick.mcfunction` 在没有血滴与计时器时，对 `@p[scores={MagicSort=10}]` 调用 `a/magic_a_chantover.mcfunction` 完成凝集簇结算。
- 血型记号：目标 `blood_type` 的 1 至 5 分别对应 A、B、O、AB、???；源码中每滴记 3 点、10 滴共 30 点。物品 lore 提到的缓慢、反胃在本模块内没有对应 `effect give` 指令，待确认。
```

## 解放术：注血

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 35 MP |
| 冷却 | 2.0 s |
| 目标 | 准星选中的 10 格内一名其他存活玩家 |
| 效果 | 向目标发射 1 个选中血型的凝集簇；血型相同则治疗，不同则造成 2 点伤害并随机触发一种排异反应 |

- 需要先用准星选中 10 格内的一名其他存活玩家（与汲血相同的锁定方式）。未选中目标时施放失败，不发射，返还 30 点魔力并把冷却改为 1 s（净消耗 5 点）。
- 下蹲右键可切换当前选中的凝集簇类型：不发射、不消耗凝集簇，返还 30 点魔力并把冷却改为 1 s，然后切换到下一种持有的类型并在聊天栏提示「已切换至 X 型」。
- 没有可使用的凝集簇时，施放或切换会提示「没有可使用的凝集簇」。
- 正常情况下消耗 1 个选中类型的凝集簇，向目标发射一枚追踪血弹；弹体未命中前会持续追踪，目标死亡后消失。
- 命中时若目标的血型与凝集簇类型相同，则对目标施加治疗：基础给予瞬间治疗 I；已损失生命值达到 10 点时额外给予瞬间治疗 II；达到 16 点时再额外给予瞬间治疗 III。
- 命中时若血型不同，则对目标造成 2 点伤害（伤害来源记为汲血人），并按 1 至 14 的随机数触发一种排异反应：1 至 3 为专注失调，4 至 8 为神经退行，9 至 13 为血肉畸变，14 为造血障碍。
- 专注失调：获得 6 层自动施法计数。此后手持魔法物品时，界面刷新会消耗 1 层计数并自动尝试施放当前手持的魔法。
- 神经退行：5 s 内无法移动与交互（源码为缓慢、虚弱、跳跃力与交互距离修饰）。物品 lore 写为 8 s，实际持续 5 s，待确认。
- 血肉畸变：最大生命值与攻击伤害减半，攻击速度翻倍（攻击间隔减半）。源码中未找到提前解除的指令，效果持续到玩家重置。
- 造血障碍：生命值未满时每 0.5 s 扣 1.1 点生命，直到玩家死亡；期间即使回满血，状态仍保留，再次损失生命时会继续扣血。物品 lore 称 AB 型血玩家不会产生该反应，但当前随机判定未见血型限制，待确认。
- 若当前选中的类型已耗尽，会提示「选中类型凝集簇已耗尽」并改用下一种仍有存量的类型发射。

```dev
- 起手：`datapacks/manosaba/data/magic/function/effection/10/c/magic_c_main.mcfunction`。下蹲分支（`predicate manosaba:is_sneaking`）转 `c/change_type/return_mp.mcfunction`（`dMP += 30`、`cd3=1`，随后调用 `change_type/start.mcfunction` 换型）；未选中 `m10_target` 时转 `c/return_mp.mcfunction`（`dMP += 30`、`cd3=1`）。属性 `dmp3=35`，两处返还后净消耗 5 MP 并把冷却改为 1 s。
- 换型：`change_type/start.mcfunction` 在无标记或 `data.num:0` 时提示「没有可使用的凝集簇」；否则先把标记的 `blood_type` 加 1（6 回绕到 1），再递归 `macro.mcfunction` 跳过存量不足的类型，直到 `m10_type$(type)` 满足 `1..` 并执行 `finish.mcfunction`，把该值写入 `data.launch_type` 并提示「已切换至 X 型」；`start` 最终 `return fail`。
- 发射：`magic_c_main.mcfunction` 在标记 `blood_type` 不满足 `1..` 时先调用 `start.mcfunction` 自动选择；随后对 `marker[tag=m10_effect]` 执行 `remain_detect.mcfunction`（以标记的 `data` 为参数）。若 `m10_type$(launch_type)` 满足 `1..`，调用 `bullet/summon.mcfunction`（参数为 `data.ring_data[-1]`）；否则提示「选中类型凝集簇已耗尽」，再调用 `start` 自动选到下一个有存量的类型（若全部耗尽则 `start` 提示「没有可使用的凝集簇」并返回成功，`remain_detect` 随即调用 `c/return_mp.mcfunction` 返还并返回）。之后仍会调用 `bullet/summon.mcfunction`，此时 `launch_type` 已指向新类型。
- 弹体：`bullet/summon.mcfunction` 先调用 `bullet/remove.mcfunction` 扣除 1 个 `m10_type$(launch_type)`、`data.num -= 1` 并刷新显示；在标记眼睛位置 `^$(x) ^ ^$(z)` 处生成 `marker[tag=m10_c_effect]`，写入 `data.blood_type=launch_type` 与目标 UUID；`bullet/tick.mcfunction` 每 tick 调用 `bullet/tp.mcfunction`：面向目标、向 `^ ^ ^0.3` 前进、画红色拖尾粒子；目标不满足 `dead=0,ready=1` 时移除；进入目标 `dx=0.01,dy=0.01,dz=0.01` 范围时调用 `bullet/attack.mcfunction`，以 `blood_type` 为参数让目标执行 `bullet/effect/judge.mcfunction`，随后移除弹体。
- 血型匹配：`judge.mcfunction` 在 `@s blood_type == $(blood_type)` 时调用 `effect/heal.mcfunction`：计算已损失生命值×10 并存入 `general_sum`，满足 `160..` 时 `instant_health 3 0 true`，满足 `100..` 时 `instant_health 2 0 true`，最后无条件 `instant_health 1 0 true`（均作用于目标）。
- 血型不匹配：`judge.mcfunction` 执行 `damage @s 2 player_attack by @p[scores={MagicSort=10}]`，再 `random value 1..14` 存入 `general_random`：`..3` 调 `type/1/apply`，`4..8` 调 `type/2/apply`，`9..13` 调 `type/3/apply`，`14..` 调 `type/4/apply`。源码另有按目标 `blood_type` 调整 `general_compute` 的两行，但后续分支未读取该值，未形成 AB 型血免疫造血障碍的限制。
- 专注失调：`type/1/apply.mcfunction` 设 `neurodegneration=6`。`api/cd/display/cd1_display.mcfunction`、`cd2_display.mcfunction`、`cd3_display.mcfunction` 在各自显示流程末尾：若 `neurodegneration` 满足 `1..`，则减 1 并调用对应 `api/ask/magic_X/info_cast` 自动施放。
- 神经退行：`type/2/apply.mcfunction` 给 `slowness 5 10 true`、`weakness 5 100 true`，给 `jump_strength` 与 `entity_interaction_range` 分别添加 `neurodegneration -999 add_multiplied_base`，延迟 5 s 后由 `type/2/clear.mcfunction` 移除修饰并提示恢复；源码实际为 5 s，物品 lore 悬停文字写为 8 s。
- 血肉畸变：`type/3/apply.mcfunction` 添加 `distortion` 修饰：`max_health ×0.5`、`attack_damage ×0.5`、`attack_speed +1.0 add_multiplied_total`（攻速翻倍）。仅 `magic/function/player_reset.mcfunction` 中移除 `distortion`，没有独立的到期清除函数。
- 造血障碍：`type/4/apply.mcfunction` 加 `Hematopoietic_disorders` 标签并 `schedule type/4/tick 10t`；`tick.mcfunction` 对带标签的存活玩家调用 `detect.mcfunction`：若 `general_sum`（已损失生命值×10）满足 `9..`，执行 `damage @s 1.1 starve by @p[scores={MagicSort=10}]`；所有带标签玩家均不存活时 `tick` 才移除标签，因此存活期间状态不会自行结束。
```
