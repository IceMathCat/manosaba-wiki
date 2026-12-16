# 医者（魔法 9）

浅野绫香对应的角色魔法。以「仁心」层数强化治疗与法阵，通常术削减目标魔女化并种下仁心，联携术展开治疗法阵，解放术把法阵转为延迟结算的流血手段。

| 编号 | 角色 | 通常术 | 联携术 | 解放术 | 解锁条件 |
|---|---|---|---|---|---|
| 9 | 医者（浅野绫香） | 抚慰 | 疗域 | 假性愈合 | 魔女化达到 75 后右键解锁 |

通常术与联携术在开局时发放，分别位于快捷栏第 6、7 格；第 8 格初始放置通用的解放术解锁物品，解锁后获得解放术。魔女与共犯开局已解锁解放术，预备魔女自动解锁。

## 通常术：抚慰

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 20 MP |
| 冷却 | 30 s |
| 施法时间 | 0.5 s 吟唱（10 tick 参数） |
| 目标 | 10 格内最近的 1 名其他存活玩家 |
| 效果 | 减少目标 2 点魔女化，给予生命恢复，并使目标获得 1 层「仁心」 |

- 0.1 至 10 格内没有其他存活玩家时施放失败：提示「释放失败：附近没有目标」，全额返还 20 MP，冷却改为 3 s。
- 目标为 10 格内最近的 1 名其他存活玩家；吟唱结束时结算。
- 目标魔女化不低于 2 时减少 2 点；低于 2 时不减少。
- 目标获得 1 层「仁心」，上限 4 层。
- 同时给予目标 2 s 生命恢复，等级与目标本次获得仁心后的层数对应：仁心 1 层为生命恢复 I，仁心 4 层为生命恢复 IV。物品 lore 写为 1 s 与「等级等同于仁心层数」，实际结算为 2 s，差异待确认。
- 「仁心」不会自然衰减，除非满足下列距离条件：拥有仁心的非医者玩家，若其 30 格内没有存活的医者，每 30 s 失去 1 层。
- 解放术解锁后，手持冷却就绪的解放术物品，把准星指向 10 格内的一名非医者玩家，可在动作栏看到该玩家的「仁心」层数。

```dev
- 属性：`datapacks/manosaba/data/magic/function/magic_properties.mcfunction` 中 `magic_base.9`：`name=浅野绫香`、`role_name=医者`、`unlock_value=75`、`cd1=30`、`cd1d=0`、`dmp1=20`、`cd2=180`、`dmp2=80`、`cd3=180`、`dmp3=80`。物品 lore 的数值与属性一致。
- 起手：`datapacks/manosaba/data/magic/function/effection/9/a/magic_a_main.mcfunction` 检查 `@p[distance=0.1..10,scores={ready=1,dead=0}]`；无目标时 `mp_return_api {sort:1}`、`cd1=3` 并提示。有目标时给最近的该玩家加 `m9_a_target`，调用 `magic_chant_api {tick:10,slot:a}`。
- 结算：`magic_a_chantover.mcfunction` 对 `tag=m9_a_target` 执行 `player_effect.mcfunction`，随后再执行一次 `m9_kindness += 1`（前提 `0..`）。`player_effect.mcfunction`：`m9_kindness` 不足 4 时先加 1；`witchProg` 满足 `2..` 时减 2；`m9_kindness` 满足 `1..` 时减 1，把该值写入 `m9.kindness.level` 并执行 `effect give @s regeneration 2 $(level) false`。因此最终层数为 `min(原层数 + 1, 4)`，生命恢复等级为最终层数减 1（amplifier 0 至 3，对应 I 至 IV），持续 2 s。物品 lore 写为 1 秒。
- 衰减：`datapacks/manosaba/data/magic/function/effection/9/loop/kindness_600t.mcfunction` 每 30 s 对 `m9_kindness=1..`、非 `MagicSort=9`、且 30 格内无 `MagicSort=9,ready=1,dead=0` 玩家的存活玩家执行 `m9_kindness -= 1`；没有存活医者时清除自身调度。
- 查看层数：`datapacks/manosaba/data/magic/function/api/cd/display/cd3_display.mcfunction` 在手持解放术物品且冷却就绪时调用 `api/pointer/magicc_pointer_assign.mcfunction`，转到 `api/pointer/9/magicc_pointer.mcfunction`；它沿准星在 `^ ^ ^0.34` 至 `^ ^ ^10` 扫描，对射线点 2 格内最近的 `ready=1,dead=0` 且非 `MagicSort=9`、`m9_kindness=0..` 的玩家调用 `show_kindness.mcfunction`，在动作栏显示其 `m9_kindness`。
```

## 联携术：疗域

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 80 MP |
| 冷却 | 180 s |
| 施法时间 | 3.0 s 吟唱（60 tick 参数） |
| 法阵范围 | 以自身为中心，半径 4 格 |
| 法阵持续时间 | 10 s |
| 效果 | 展开治疗法阵，周期性回复范围内玩家生命并给予「仁心」 |

- 吟唱 3.0 s 后在施术者当前位置生成治疗法阵，持续 10 s。
- 法阵每 2 s 触发一次：对半径 4 格内的存活玩家施加 1 s 的生命恢复 III；物品 lore 把这一效果描述为恢复 2 点生命。
- 每名玩家在同一法阵中只会触发一次首次治疗：首次被法阵脉冲覆盖时，获得 10 s 生命恢复（等级与获得仁心后的层数对应，1 层为 I，4 层为 IV）并增加 1 层「仁心」，上限 4 层。
- 首次治疗的标记会保留到场上所有治疗法阵消失为止，期间在其它重叠法阵中不会再次触发首次治疗；每 2 s 的普通脉冲仍会作用于范围内所有玩家。
- 由「疗域」生成的法阵在 10 s 后正常消散，不产生额外效果。

```dev
- 起手：`datapacks/manosaba/data/magic/function/effection/9/b/magic_b_main.mcfunction` 播放聚集粒子与音效，调用 `magic_chant_api {tick:60,slot:b}`。
- 生成：`magic_b_chantover.mcfunction` 在施术者位置 `summon minecraft:block_display` 两个粉色潜影盒模型的圆形显示实体，标签 `m9b_magic_circle`（其中 `m9b_magic_circle_core` 为旋转的整圆），随后调用 `magic_circle_1t.mcfunction` 与 `magic_circle_40t.mcfunction`。
- 1 tick 循环：`datapacks/manosaba/data/magic/function/effection/9/loop/magic_circle_1t.mcfunction` 对核心 `at @s` 给 4 格内存活玩家 `m9_heal_time += 1`（累计停留 tick）；所有法阵实体每 tick 旋转 5 度、`m9_magic_circle_age += 1`，达到 200 时运行 `magic_circle_judge.mcfunction`；当场上不存在 `tag=m9b_magic_circle` 时清除所有玩家的 `m9b_affected` 并停止循环。
- 2 s 循环：`magic_circle_40t.mcfunction` 每 40 tick 对核心调用 `magic_circle_pulse.mcfunction`。脉冲先对 `ready=1,dead=0,tag=!m9b_affected,distance=0..4` 的玩家运行 `heal.mcfunction`，再对 `ready=1,dead=0,distance=0..4` 的所有玩家执行 `effect give ... regeneration 1 2 true`（1 s、amplifier 2，即生命恢复 III）。
- `heal.mcfunction`：不足 4 层时先加 1；满足 `1..` 时减 1 并写入 `m9.kindness.level`，调用 `regeneration_macro.mcfunction` 执行 `effect give @s regeneration 10 $(level) false`；随后再加 1 层并加 `m9b_affected` 标签。最终层数为 `min(原层数 + 1, 4)`，恢复等级为最终层数减 1，持续 10 s。
- `magic_circle_judge.mcfunction`：若存在 `MagicSort=9,tag=m9_vicious` 的玩家则转 `magic_circle_vicious.mcfunction`；否则播放 `end_rod` 粒子与 `block.conduit.deactivate`，重置所有玩家的 `m9_heal_time`，`kill @s` 结束法阵。
- 物品 lore 的 80 MP、180 s、3.0 s 吟唱与属性表 `cd2=180`、`dmp2=80` 一致；lore 中「每 2 秒恢复 2 点生命」对应源码的 1 s 生命恢复 III 而非直接治疗指令。
```

## 解放术：假性愈合

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 80 MP |
| 冷却 | 180 s |
| 施法时间 | 3.0 s 吟唱（60 tick 参数） |
| 法阵范围 | 以自身为中心，半径 4 格 |
| 法阵持续时间 | 10 s |
| 效果 | 展开与疗域相同的治疗法阵；法阵结束时对停留过的其他玩家施加与其仁心层数、停留时间对应的流血与震慑 |

- 吟唱 3.0 s，在施术者当前位置生成与「疗域」相同的治疗法阵：半径 4 格、持续 10 s，每 2 s 脉冲与首次治疗的规则均相同。
- 法阵结束时，对所有在法阵内累计停留至少 1 tick 的非医者玩家结算：其流血等级等于当时的「仁心」层数（1 至 4 层），流血持续时间由其在法阵内累计停留的时间决定，停留越久持续时间越长。
- 同一批目标还会受到 30 tick（1.5 s）的震慑，期间无法移动、攻击与使用技能。
- 仁心层数为 0 的玩家被赋值 0 级流血，不会进入流血状态，但仍会受到震慑。

```dev
- 起手：`datapacks/manosaba/data/magic/function/effection/9/c/magic_c_main.mcfunction` 先给施术者加 `m9_vicious`，再给 80 MP、180 s 冷却后调用 `magic:effection/9/b/magic_b_main.mcfunction`，因此吟唱、法阵显示、循环与「疗域」共用同一套函数。
- 结算：`magic_circle_judge.mcfunction` 检测到 `m9_vicious` 后调用 `magic_circle_vicious.mcfunction`。该函数先移除所有医者的 `m9_vicious`；对 `@a[scores={m9_heal_time=1..}]` 且非 `MagicSort=9` 的玩家依次执行：`stun_shock_api {tick:30}`、`bleed_degree = m9_kindness`、`bleed_stat = m9_heal_time`，最后 `kill @s` 结束法阵。
- 流血结算不在魔法模块内：`bleed_degree` 与 `bleed_stat` 由 `datapacks/manosaba/data/damage/function/damages/bleed_damage/` 读取；`bleed_degree` 为 1 至 4 级，`bleed_stat` 作为持续时间计数被消耗。0 级不进入流血判定。
- `m9_heal_time` 由 `magic_circle_1t.mcfunction` 每 tick 对核心 4 格内存活玩家加 1；正常结束的法阵会在 `magic_circle_judge.mcfunction` 中重置所有人的 `m9_heal_time`。
- 震慑调用 `datapacks/manosaba/data/api/function/control_effect/stun_shock/stun_shock_api.mcfunction`，内部调用 `stun_api {tick:30}` 并设置 `blockChanting=4`。
```
