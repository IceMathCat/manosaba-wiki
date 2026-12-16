# 戏心人（魔法 8）

戏心人的魔法围绕「心魔值」与临时魔女化进度循环：通常术吸取周围玩家的魔女化，联携术消耗储存的心魔值召唤梦魇实体，解放术把附近玩家拖入梦魇领域。

| 编号 | 角色 | 通常术 | 联携术 | 解放术 | 解锁条件 |
|---|---|---|---|---|---|
| 8 | 戏心人 | 疏导 | 惧影 | 心域 | 魔女化达到 80 后右键解锁 |

通常术与联携术在开局时发放，分别位于快捷栏第 6、7 格；第 8 格初始放置通用的解放术解锁物品，解锁后获得解放术。魔女与共犯开局已解锁解放术，预备魔女自动解锁。

本节魔耗与冷却按实际结算的魔法属性填写。惧影与心域的物品 lore 标注数值与此不同，见各节说明。

## 通常术：疏导

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 10 MP |
| 冷却 | 30 s |
| 施法时间 | 0.5 s 吟唱（10 tick 参数） |
| 作用范围 | 自身周围 0.1 至 5 格内的其他存活玩家 |
| 效果 | 最多削减每名目标 5 点魔女化，把吸取量转为自身的心魔值与临时魔女化进度 |

- 右键后吟唱 0.5 s，结束时对自身 5 格内除自己以外的存活玩家生效；魔女阵营的玩家不会被吸取。
- 每名目标减少 5 点魔女化，并按扣除后的魔女化值结算吸取量：剩余 5 点及以上记 5 点，剩余 1 至 4 点记对应点数，剩余 0 点及以下不计。
- 所有目标的吸取量合并记入施术者的「心魔值」，心魔值上限为 20，不会随时间自然衰减。
- 吸取量同时记入施术者的临时魔女化进度，并在吟唱结束时加到施术者自身的魔女化上。
- 临时魔女化进度每 10 s 衰减 1 点，同步从施术者的魔女化中扣除 1 点；衰减期间每点临时魔女化进度使施术者移动速度提高 1%。

```dev
- 属性来源：`datapacks/manosaba/data/magic/function/magic_properties.mcfunction` 中 `magic_base.8`：`cd1=30`、`cd1d=0`、`dmp1=10`、`cd2=60`、`dmp2=30`、`cd3=150`、`dmp3=70`、`unlock_value=80`、`role_name=戏心人`，`name` 为空。
- 开关：`datapacks/manosaba/data/magic/function/effection/8/a/magic_a_main.mcfunction` 调用 `magic:api/chant/magic_chant_api {tick:10,slot:a}`；`magic_a_chantover.mcfunction` 以 `@a[distance=0.1..5,scores={ready=1,dead=0}]` 选出目标，`unless score @s role matches 3` 排除魔女，然后执行 `player_effect.mcfunction`。
- `player_effect.mcfunction`：先 `scoreboard players remove @s witchProg 5`，再按扣除后 `witchProg` 的 1 至 4、5.. 分别给所有 `MagicSort=8` 玩家的 `m8_inner_demon` 与 `m8_temp_witchProg` 加对应点数；`m8_inner_demon` 达到 20 后归为 20。`magic_a_chantover.mcfunction` 末尾执行 `scoreboard players operation @s witchProg += @s m8_temp_witchProg`。
- 衰减：`datapacks/manosaba/data/magic/function/effection/8/loop/temp_witch_prog_200t.mcfunction` 每 200 tick 对有临时进度的戏心人各扣 1 点 `witchProg` 与 `m8_temp_witchProg`，并以 `0.01 × m8_temp_witchProg` 为值刷新 `minecraft:movement_speed` 的 `magic_8` 修正（`add_multiplied_total`）；`magic_loop_start.mcfunction` 启动该循环。
```

## 联携术：惧影

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 30 MP（物品 lore 写为 80 MP，待确认） |
| 冷却 | 60 s（物品 lore 写为 180 s，待确认） |
| 召唤距离 | 指针方向最远约 10 格 |
| 效果 | 清空心魔值与临时魔女化进度，在指针处召唤一只「梦魇实体」 |

- 需要至少 1 点心魔值。心魔值为 0 时施放失败：提示「召唤失败：你没有任何心魔值」，全额返还 30 MP，冷却改为 3 s。
- 施放成功时清空全部心魔值；现有临时魔女化进度也会一并清空，并从施术者魔女化中扣除等量数值。
- 在指针指向处召唤 1 只「梦魇实体」。源码沿视线在约 0.34 至 10 格之间寻找可召唤的位置。
- 梦魇实体隐形、无敌，外观为放大到 2 倍的灾厄村民，头部为玩家头颅。
- 持续时间等于消耗前的心魔值一半秒数：每 1 点心魔值折合 0.5 s，最高 20 点对应 10 s。
- 梦魇实体锁定最近的其它存活玩家并持续追踪；目标死亡或持续时间耗尽后，梦魇实体消失。
- 梦魇实体存在期间，施术者持续获得抗性提升 I。
- 梦魇实体的攻击按物品 lore 造成 2 点伤害；在「梦魇领域」中召唤时攻击力提升至 4 点。实际伤害与属性设置的对应关系待确认，见开发者备注。

```dev
- 失败分支：`datapacks/manosaba/data/magic/function/effection/8/b/magic_b_main.mcfunction` 在 `m8_inner_demon` 不满足 `1..` 时调用 `magic:api/mp/return/mp_return_api {sort:2}` 全额返还 `dmp2=30`，将 `cd2` 置 3，并提示「召唤失败：你没有任何心魔值」。
- 召唤：`magic_b_main.mcfunction` 先给施术者加 `m8_summoned`，再在 `anchored eyes` 下从 `^ ^ ^0.34` 到 `^ ^ ^10` 逐点检查，遇到非 `#api:pointer_bypasses` 方块时调用 `nightmare_summon.mcfunction`。召唤 `vindicator`，标签 `m8_nightmare`，`Invulnerable:1b`、隐形、装备玩家头颅；`attributes` 中 `scale=2`、`attack_damage=0.75`。
- 伤害提升：`nightmare_summon.mcfunction` 中 `execute positioned 8000 100 8000 if entity @s[distance=0..100] at @s run data modify entity ... attack_damage ... set value 2.75f`，即以施术者位于 8000 100 8000 的 100 格内为条件，把基础攻击伤害改为 2.75；领域内召唤的判定实际走这一分支。物品 lore 标称的 2 点与 4 点如何由该属性换算待确认。
- 目标：`nightmare_entity_target.mcfunction` 取 `@p[scores={ready=1,dead=0},tag=!m8_summoned]` 的 UUID；`nightmare_entity_tick.mcfunction` 每 tick 把该 UUID 写入 `last_hurt_by_player`、`last_hurt_by_mob`，把 `follow_range` 设为 1024，并在 3 格内出现戏心人时把实体向后推。目标死亡时 `m8_nightmare_life` 置 1，下一 tick 进入 `nightmare_entity_killed.mcfunction` 移除。
- 持续时间：`nightmare_summon.mcfunction` 用 `m8_nightmare_life = m8_inner_demon × 10` 写入梦魇实体，`nightmare_entity_tick.mcfunction` 每 tick 减 1；`nightmare_entity_1t.mcfunction` 逐 tick 调度。召唤完成后施术者的 `m8_inner_demon` 重置，`witchProg -= m8_temp_witchProg`，`m8_temp_witchProg` 重置。
- 抗性：`nightmare_entity_tick.mcfunction` 每 tick 执行 `effect give @a[scores={ready=1,dead=0,MagicSort=8}] resistance 1 0 true`。
- 物品 lore 的数值为 180.0 s、80.0 MP；实际结算读取 properties 的 `cd2=60`、`dmp2=30`。
```

## 解放术：心域

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 70 MP（物品 lore 写为 80 MP，待确认） |
| 冷却 | 150 s（物品 lore 写为 180 s，待确认） |
| 施法时间 | 约 2.0 s 吟唱（40 tick 参数） |
| 作用范围 | 施放时 10 格内的存活玩家（含自身） |
| 效果 | 把范围内玩家拉入持续约 30 s 的「梦魇领域」 |

- 0.1 至 10 格内没有其他存活玩家时施放失败：提示「传送失败：附近没有目标」，全额返还 70 MP，冷却改为 3 s。
- 施放瞬间对自身及 10 格内的存活玩家施加 2 s 失明与反胃，并把这些玩家记为传送对象。
- 吟唱结束时，传送对象被传送到领域内随机的落点，随后施术者被传送到领域中心并获得 30 s 速度 II；施术者以外被拉入的玩家在领域期间无法使用魔法。
- 领域持续约 30 s。领域内所有玩家每 2 s 增加 1 点魔女化，上限 100。
- 领域内的非戏心人玩家会听到心跳声，距离施术者越近节奏越密集；领域计时接近结束时会有环境音提示。
- 领域期间，施术者第 8 格的解放术物品会被替换为近战武器「残骸之影」。
- 领域结束时，仍在领域范围内的玩家传送回进入前记录的位置，解除无法使用魔法的限制，施术者取回解放术。

### 残骸之影

- 仅在「梦魇领域」期间替换施术者的解放术槽位，领域结束后恢复为解放术。
- 近战武器。物品 lore 标注 8.0 攻击、0.5 攻击速度、4.0 交互距离。
- 攻击命中后自身进入硬直并获得无敌。物品 lore 写为 3 秒硬直；源码为约 2.3 s 硬直与 3 s 抗性提升 V，差异待确认。

```dev
- 失败分支：`datapacks/manosaba/data/magic/function/effection/8/c/magic_c_main.mcfunction` 在 `@a[scores={ready=1,dead=0},distance=0.1..10]` 不存在时调用 `mp_return_api {sort:3}`，`cd3=3`，提示「传送失败：附近没有目标」。
- 起手：同文件对 `@a[scores={ready=1,dead=0},distance=0..10]`（含施术者）给予 `nausea 2 0`、`blindness 2 0` 并加 `m8_teleport`；调用 `magic_chant_api {tick:40,slot:c}`。物品 lore 的施法时长一栏写 3.0 s、效果正文写吟唱 1.5 s，与源码 40 tick 参数（按 API 约定为 39 tick，约 1.95 s）不一致，待确认。
- 吟唱结束：`magic_c_chantover.mcfunction` 记录 `m8_teleport` 玩家的位置到 `m8_posX/Y/Z`，逐个随机传送到 `armor_stand[tag=m8c_spawnpoint]`，再把施术者传送到 `8000.5 111 8000.5` 并给予 `speed 30 1`。非施术者的传送对象 `forbidSkill=1`；`global m8_nightmare_realm=30`；施术者第 8 格替换为 `残骸之影`（`magic:give/8/shadow_wreckage`）；启动 `nightmare_realm_1t`、`nightmare_realm_20t`、`nightmare_realm_40t`。
- 计时：`nightmare_realm_20t.mcfunction` 每 20 tick 将 `global m8_nightmare_realm` 减 1，降到 0 时调用 `nightmare_realm_return.mcfunction`。`nightmare_realm_40t.mcfunction` 对 `8000 100 8000` 的 100 格内玩家每 40 tick 令 `witchProg` 加 1（仅在 `..99` 时，故上限 100），并播放 `manosaba:ear_ringing`。
- 心跳：`nightmare_realm_20t.mcfunction` 按非戏心人玩家与 8000 100 8000 的距离（`@a[scores={MagicSort=8},distance=...]`）判定：15 至 25 格播放心跳；8 至 14 格与 0 至 8 格增加不同音调与更密集的 `entity.warden.heartbeat` 及 `heartbeat_*` 调度。`nightmare_realm_1t.mcfunction` 绘制红色粒子环。
- 返回：`nightmare_realm_return.mcfunction` 把 `forbidSkill` 还原为 0，并按记录的位置传送；三个坐标都为 0 时使用默认点 `441.5 5.0 407.5`，仅对位于 8000 100 8000 的 100 格内的玩家生效。`nightmare_realm_return_macro.mcfunction` 把 `global m8_nightmare_realm` 置 0，并重新给予所有戏心人 `magic:give/8/magic_c`。
- 残骸之影：`datapacks/manosaba/data/magic/function/give/8/shadow_wreckage.mcfunction` 给予 `item_model=manosaba:jailer_sickle`、`item_name=magic_c` 的物品；`attribute_modifiers` 为 `attack_damage +7`、`entity_interaction_range +1`、`attack_speed -3.5`；lore 标注「8.0 攻击 / 0.5 攻速 / 4.0 交互距离」与「攻击后将进入 3 秒硬直，期间无敌」。
- 命中触发：`datapacks/manosaba/data/magic/advancement/m8/wreckage_shadow.json` 在 `player_hurt_entity` 且主手物品满足 `item_model=manosaba:jailer_sickle`、`item_name=[magic_c]` 时执行 `magic:effection/8/c/wreckage_shadow_stun.mcfunction`：`stun_api {tick:46}`、`effect give @s resistance 3 4 true`，随后撤回 advancement。硬直按源码为 46 tick（约 2.3 s），与 lore 的 3 秒存在差异。
```
