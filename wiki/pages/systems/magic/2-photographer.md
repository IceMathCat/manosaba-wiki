# 摄影家（魔法 2）

摄影家是霜见汐影的魔法。她在现实与相中位面之间往返，用捕光为全场玩家拍摄映像，再用映相结合梭影牵制对手。

| 项目 | 内容 |
|---|---|
| 编号 | 2 |
| 角色 | 霜见汐影 |
| 通常术 | 梭影 |
| 联携术 | 捕光 |
| 解放术 | 映相 |
| 解锁条件 | 魔女化达到 75 后右键解锁 |

## 通常术：梭影

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 20 MP |
| 冷却 | 5 s |
| 进入位面吟唱 | 2 s |

机制说明：

- 场上不存在相中位面时，提示「当前不存在相中位面!」，返还 20 MP，不产生其他效果；冷却仍进入 5 s。
- 存在相中位面且摄影家在现实世界时：吟唱 2 s 后进入相中位面，并获得 3 s 黑暗 III。
- 摄影家已在相中位面内时：立即脱离，无需吟唱，脱离时同样获得 3 s 黑暗 III。
- 位面内：自然魔力回复暂停；每秒消耗 1 MP 并累计停留时间。
- 强制脱离：停留时间达到 60 s，或 MP 降至 19 及以下时（吟唱中除外），立即被逐出位面并触发错乱。
- 每次脱离都记 1 次离开次数（含强制脱离）。第 2 次离开时，相中位面立即销毁：行动条提示「相中位面已销毁」，位面内的映像一并清除；之后需要重新施放捕光生成位面。
- 错乱在强制脱离后约 0.1 s 触发：
  - 摄影家受到 6 点真实伤害，被眩晕 3 s，并获得 5 s 黑暗、5 s 失明与 3 s 发光。
  - 摄影家自身 0.75 格内的其他玩家受到 100 点真实伤害（记入摄影家的击杀记录）。
  - 通常术冷却变为 30 s；联携术冷却在当前基础上增加 120 s；并额外损失 19 MP（逐点扣除）。

```dev
- 入口：`magic:api/ask/magic_a/magic_a.mcfunction` → `magic_cost.mcfunction`（`dmp1=20`，`cd1=5`、`cd1d=0`）→ `magic:effection/2/a/magic_a_main.mcfunction`。
- `magic_a_main.mcfunction` 三分支：`m2_photocraftExist != 1` → `a/photocraft_noexist.mcfunction`（提示、`mp_return_api {sort:1}`、`actionbar_block=20`；不改写 `cd1`，仍为 5 s）；`m2_in_photocraft != 1` → `magic:api/chant/magic_chant_api {tick:41,slot:a}`，吟唱完成 `a/magic_a_chantover.mcfunction` → `a/magic_a_enter.mcfunction`；`m2_in_photocraft=1` → `a/magic_a_leave.mcfunction`。
- `magic_a_enter.mcfunction`：`effect give @s darkness 3 2`、`canMPRegen=0`、`m2_photocraftT=0`、`tag m2_tele_enter`，`schedule tele/tele_enter 1t`；`tele_enter.mcfunction` 对带标签者 `tp @s ~-22 ~-26 ~-10072`、`m2_in_photocraft=1`。
- `magic_a_leave.mcfunction`：`effect give @s darkness 3 2`、`tag m2_tele_leave`、`schedule tele/tele_leave 1t`；`m2_photocraftLeaveC += 1`、`canMPRegen=1`；若 `m2_photocraftLeaveC` 为 2.. 则执行 `photocraft_destroy.mcfunction`。`tele_leave.mcfunction` 执行 `tp @s ~22 ~26 ~10072` 并置 `m2_in_photocraft=0`。
- `photocraft_destroy.mcfunction`：`kill @e[type=mannequin,tag=Mirror]`、提示「相中位面已销毁」、`m2_photocraftLeaveC=0`、`m2_photocraftExist=0`、`m2_photocraftT=0`。
- 位面内：`loop/passive_loop_1sec.mcfunction` 每秒对 `m2_in_photocraft=1` 的玩家执行 `loop/in_photocraft.mcfunction`（`MP -= 1`、`m2_photocraftT += 1`）；`m2_photocraftT>=60` 或 `MP<=19` 且 `chantingT` 不在 1.. 时执行 `a/magic_a_leave_force.mcfunction`。
- `magic_a_leave_force.mcfunction`：先调 `magic_a_leave`，加 `tag m2_craft_mistake`，`dMP -= 19`，置 `cd1=30, cd1d=0`，`cd2 += 120, cd2d=0`，`m2_in_photocraft=1`，并 `schedule a/craft_mistake_schedule 2t`。
- `a/craft_mistake_schedule.mcfunction` 对带 `m2_craft_mistake` 的玩家执行 `a/craft_mistake.mcfunction` 后移除标签。`craft_mistake.mcfunction`：对执行者 `glowing 3 255`、`darkness 5 255`、`blindness 5 255`、`api:control_effect/stun/stun_api {tick:60}`、`damage @s 6 out_of_world by @s`；对 0.75 格内 `MagicSort != 2` 的其他存活玩家调用 `manosaba:api/dead_reason/murder/murder_reason_api {type:1,num:1}`，对其中 `role != -1` 者 `damage @s 100 out_of_world by @p[scores={ready=1,MagicSort=2}]` 并置 `beHurtT=100`。
```

## 联携术：捕光

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 55 MP |
| 冷却 | 180 s |
| 吟唱 | 3 s |
| 范围 | 场上所有存活玩家 |

机制说明：

- 吟唱 3 s。吟唱开始时，所有存活玩家的行动条提示「摄影家即将摄制相中位面」；吟唱完成时全场出现闪光与快门音效。
- 完成后清除原有映像，并在相中位面内为场上每名存活玩家生成 1 个对应的映像；同时把场上遗体生成仅供观赏的映像（不能被映相选中）。
- 映像记录拍摄时的位置与朝向、外观与姿势、护甲与主副手物品、体型，以及生命、魔力与各类受伤状态。映像不会随本人的后续行动而变化。
- 每次完成捕光都会重置位面的离开次数，此后摄影家可用梭影进入该位面。
- 道具说明注明「只有处于现实世界时才能使用」；源码中存在失败处理（提示「不可在当前位面使用」、冷却改为 5 s、返还 55 MP），但未找到调用入口。位面内能否再次施放待确认。

```dev
- 入口：`magic:api/ask/magic_b/magic_b.mcfunction` → `magic_cost.mcfunction`（`dmp2=55`，`cd2=180`、`cd2d=0`）→ `magic:effection/2/b/magic_b_main.mcfunction`。
- `magic_b_main.mcfunction`：`magic_chant_api {tick:61,slot:b}`；随后对所有 `ready=1,dead=0` 玩家置 `actionbar_block=20` 并显示「摄影家即将摄制相中位面」。
- `b/magic_b_chantover.mcfunction`：全体 `manosaba:photoshot` 音效；`title @a times 3 1 5`、`title @a title {text:"\u0001",font:"manosaba:flash"}`（15 tick 后由 `magic_b_title_back.mcfunction` 恢复 `title times`）；执行 `b/photocraft/magic2b_photocraft.mcfunction`；置 `m2_photocraftLeaveC=0`、`m2_photocraftExist=1`。
- `magic2b_photocraft.mcfunction`：先 `kill` 旧的 `mannequin[tag=Mirror]` 与 `mannequin[tag=Mirror_Corpse]`；对每名存活玩家在 `positioned ~-22 ~-26 ~-10072` 处调 `magic2b_player_cast.mcfunction`（经 `magic2b_mannequin.mcfunction` 生成 `mannequin[tag=Mirror]`，复制 UUID、`player_scale`、潜行/飞行/游泳/站立姿势、护甲与主副手、`Rotation`；调用 `magic2b_stat_save.mcfunction` 记录 `HPsave`、`HPmax`、`MP` 以及 `fall_*`、`playerdmg_*`、`projectile_*`、`explode_*`、`burn_*`、`freeze_*`、`drown_*`、`inwall_*`、`shock_*`、`bleed_*` 等 `*_stat`/`*_degree`、`fall_damage` 等分值）；对每个 `mannequin[tag=Corpse]` 调 `magic2b_corpse_cast.mcfunction` 生成 `mannequin[tag=Mirror_Corpse]`。
- `magic2b_corpse_cast.mcfunction` 末尾有 `execute as @e[type=mannequin,tag=Mirror,tag=summon]` 调用 `scale_synchronize.mcfunction`（其实际作用对象是玩家映像）。
- 映射采用固定坐标偏移：现实位置 `(x, y, z)` 对应的位面坐标为 `(x-22, y-26, z-10072)`；映像放在该偏移处，映相时再相对传送 `~22 ~26 ~10072` 回到现实坐标。
- `b/magic_b_failed.mcfunction`：提示「不可在当前位面使用」、`cd2=5`、`cd2d=0`、返还 55 MP；全包 `grep` 未找到调用，实际拦截逻辑待确认。
```

## 解放术：映相

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 30 MP |
| 冷却 | 120 s |
| 吟唱 | 1 s |
| 目标 | 10 格内最近的一个玩家映像 |

机制说明：

- 需要 10 格内存在存活玩家的映像（捕光生成的 Mirror 人偶）。没有时提示「周围无可回溯目标!」，返还 30 MP，冷却变为 5 s。
- 选中 10 格内最近的映像，其对应玩家收到行动条提示「即将被回溯到拍摄时状态」；随后吟唱 1 s。
- 吟唱完成时若对应玩家已死亡，提示「目标已死亡,回溯失败!」，返还 30 MP，冷却变为 5 s。
- 成功后对应玩家被拉回映像所在的现实位置，朝向也恢复为拍摄时的朝向；若目标是摄影家本人，同时脱离相中位面。
- 目标的生命值变为拍摄时的生命值，魔力值变为拍摄时的魔力值，各类受伤与异常状态计数也恢复为拍摄时的记录。
- 被拉回的玩家获得 3 s 缓慢 IV 与 4 s 失明。
- 映像不会因映相而消失，同一映像可被再次选中；重新施放捕光会重建映像与拍摄记录。

```dev
- 入口：`magic:api/ask/magic_c/magic_c.mcfunction` → `magic_cost.mcfunction`（`dmp3=30`，`cd3=120`、`cd3d=0`）→ `magic:effection/2/c/magic_c_main.mcfunction`。
- `magic_c_main.mcfunction`：`unless entity @e[type=mannequin,tag=Mirror,distance=..10,limit=1]` → `c/no_object.mcfunction`（提示、`cd3=5, cd3d=0`、`mp_return_api {sort:3}`）；否则 `as @n[type=mannequin,tag=Mirror,distance=..10]` 调 `warn/magic2c_warn.mcfunction`（按人偶 `CustomName` 匹配 `num` 的玩家并调 `warn/warn_text.mcfunction`），再 `magic_chant_api {tick:21,slot:c}`。
- 吟唱完成 `c/magic_c_chantover.mcfunction`：`as @n[type=mannequin,tag=Mirror,distance=..10]` 调 `c/magic_c_lookback.mcfunction`。
- `magic_c_lookback.mcfunction`：若 `num` 对应的玩家 `dead=1` → `c/object_dead.mcfunction`（提示、`cd3=5, cd3d=0`、返还 30 MP）；否则给该玩家 `tag m2_back`、给人偶 `tag m2_back_mirror`；若 `MagicSort=2` 则置 `m2_in_photocraft=0`；把人偶位置与朝向复制给 `m2_back` 玩家，再执行 `tp @s ~22 ~26 ~10072`；施加 `blindness 4 255 true`、`slowness 3 3`、`instant_health 1 10 true`；`schedule c/magic_c_backhp 1t`；立即执行 `MP = 人偶 MP`。
- `c/magic_c_backhp.mcfunction`：计算 `minus_hp = 人偶 HPmax - HPsave`，经 `c/magic_c_dmg.mcfunction` 对 `m2_back` 玩家执行 `damage $(minus_hp) out_of_world`；随后还原人偶 `HPmax`，从人偶复制各组 `*_stat`、`*_degree` 回玩家并重算各伤害程度；最后移除 `m2_back`、`m2_back_mirror` 标签。
- `c/no_object.mcfunction` 的提示为「周围无可回溯目标!」，`c/object_dead.mcfunction` 的提示为「目标已死亡,回溯失败!」，二者均为 `actionbar_block=10` 并播放 `block.note_block.bass`。
```

## 相中位面

- 相中位面是捕光生成的镜像区域，与现实的坐标一一对应；摄影家用梭影往返，映像则是停在拍摄位置的人偶。
- 投影：只要摄影家在位面内，每 3 s 会刷新一次位置投影。
  - 位面内对应每名其他存活玩家的位置出现蓝白色粒子，摄影家可据此看到现实中各存活玩家所在的位置。
  - 现实中的摄影家对应位置出现暖白色粒子，现实坐标 16 格内的玩家可见。
- 道具说明写每 2 s、显示范围 8 m；源码循环为 3 s，可见判定为 16 格。两者不一致，待确认。

```dev
- 循环：`magic:function/effection/2/loop/passive_loop_2sec.mcfunction` 名称为 2sec，实际由 `magic_loop_start.mcfunction` 通过 `schedule ... 3s replace` 每 3 s 调用；开头 `execute unless entity @a[scores={ready=1,dead=0,MagicSort=2,m2_in_photocraft=1}] run return fail`。
- 对每名其他 `ready=1,dead=0` 玩家在 `positioned ~-22 ~-26 ~-10072` 处生成 `dust_color_transition` 蓝白粒子；对位面内的摄影家在 `positioned ~22 ~26 ~10072` 处生成暖白粒子并 `force @a[distance=..16]`。
- 道具 lore（`give/2/magic_a.mcfunction`）写「每隔2s」「显示范围8m」，与源码的 3 s、16 格不一致；待确认以哪一方为准。
```

## 说明与待确认

- 捕光在相中位面内能否再次施放：失败处理函数存在但未被调用，实际是否允许待确认。
- 位置投影的刷新间隔与显示范围：lore 与源码不一致（2 s / 8 m 对 3 s / 16 m），见相中位面一节。
- 相中位面的离开次数、强制脱离与错乱均按源码行为描述。
