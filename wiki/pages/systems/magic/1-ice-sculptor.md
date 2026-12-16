# 冰塑师（魔法 1）

冰塑师是秋山织雪的魔法。它以冰花与霜令叠加寒冷层数，冻结目标后再用刻凌将其击碎。

| 项目 | 内容 |
|---|---|
| 编号 | 1 |
| 角色 | 秋山织雪 |
| 通常术 | 晶蕊 |
| 联携术 | 霜令 |
| 解放术 | 刻凌 |
| 解锁条件 | 魔女化达到 70 后右键解锁 |

## 通常术：晶蕊

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 15 MP |
| 冷却 | 0.3 s |
| 施放距离 | 最远 7 格 |
| 冰花储存 | 最多 3 朵；单朵存在 8 s |

机制说明：

- 施放消耗 1 朵已储存的冰花。没有冰花时提示「冰花数量不足，无法释放!」，返还 15 MP，冷却变为 3 s。
- 沿视线方向寻找落点，在第一个非可穿透位置生成一朵冰花，最远 7 格。
- 冰花生成时，周围 5 格内除冰塑师外的玩家获得 3 s 缓慢 I，并增加 4 层寒冷。
- 冰花每秒对周围 5 格内除冰塑师外的未冻结玩家增加 1 层寒冷；存在 8 s 后自行碎裂，碎裂不造成伤害。
- 冰花初始为 0 朵，最多储存 3 朵。充能计时从 20 开始每秒减 1，归零后的下一次整秒结算时冰花 +1，即首朵约在获得魔法后 20 s，此后约每 21 s 一朵。施放不重置计时；满 3 朵时计时照常循环。
- 冰花数量 +1 时，行动条提示「通常术冰花数量 +1」。
- 道具说明在冰花为 1–3 朵时把冷却写为 1.0 s，属性表与施放实际写入的冷却为 0.3 s。

```dev
- 给予：`datapacks/manosaba/data/magic/function/give/1/magic_a.mcfunction`。右键入口：`magic:api/ask/magic_a/magic_a.mcfunction` → `info_cast.mcfunction` → `magic_cost.mcfunction`（`dmp1=15`，`cd1=0`、`cd1d=3`）→ `magic:effection/1/a/magic_a_main.mcfunction`。
- 层数与充能：`m1_aStack_count`（上限 3）、`m1_aStack_cd`。`magic:function/effection/1/loop/magic_loop_start.mcfunction` 置 `m1_aStack_cd=20` 并立即调用 `loop/passive_loop_1sec.mcfunction`；`a/stack/stack_main.mcfunction` 在 `m1_aStack_cd>0` 时减 1 并返回，为 0 且层数小于 3 时层数 +1、提示、重置为 20 并执行 `give/1/magic_a.mcfunction`。初始化置 20 后当次调用即减 1，故首朵约 20 s，之后每 21 s 一朵。
- 数量不足：`a/count_insufficient.mcfunction` 调 `api/mp/return/mp_return_api {sort:1}` 返还 15 MP、提示、置 `cd1=3`。`magic_a_main.mcfunction` 先检查 `m1_aStack_count` 为 1..3，消耗 1 层后继续。
- 落点：`magic_a_main.mcfunction` 在 `anchored eyes positioned ^ ^ ^` 上依次检查 0.34、1、2……7 格；遇到第一个 `unless block ~ ~ ~ #api:pointer_bypasses` 的位置即调用 `magic_a_eff.mcfunction`（内部为 `positioned ~ ~1 ~` 的 `a/flower_summon.mcfunction`）。第 7 格另有一条 `if block ~ ~ ~ #api:pointer_bypasses` 的兜底调用。
- 冰花：`flower_summon.mcfunction` 召唤 `armor_stand[tag=m1_magica]` 与 `item_display`，置 `alive=8`，对 5 格内 `MagicSort != 1` 的玩家 `effect give slowness 3 0`，并调用 `flower_eff_loop.mcfunction`（每秒对 `alive>=0` 的实体 `alive -= 1`，`alive=-1` 时调用 `flower_crush.mcfunction` 清除，不造成伤害）。`magic_a_eff.mcfunction` 对 5 格内 `MagicSort != 1` 的玩家 `m1_coldvalue += 4`，此处未排除已冻结玩家。
- lore 差异：`give/1/magic_a.mcfunction` 为 1–3 朵冰花单独生成的道具 lore 写 `1.0s`，但 `magic_properties.mcfunction` 的 `cd1=0, cd1d=3`，`magic_cost.mcfunction` 写入 0.3 s；以实际写入的 0.3 s 为准，lore 是否笔误待确认。
```

## 联携术：霜令

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 35 MP |
| 冷却 | 60 s |
| 符令落地减速 | 9 格内除冰塑师外的玩家，3 s 缓慢 IV |
| 法阵范围 | 9 格；存续 10 s，每 2 s 生效一次，共 5 次 |

机制说明：

- 向正前方射出一枚冰晶符令。符令落地时，落点 9 格内除冰塑师外的玩家获得 3 s 缓慢 IV。
- 落地约 2 s 后法阵开始生效，此后每 2 s 一次，共 5 次，合计 10 s。每次对法阵中心 9 格内除冰塑师外的未冻结玩家造成 1 点冰冻伤害、增加 4 层寒冷，并施加 3 s 缓慢 I。
- 法阵第一次生效时，在范围内每名玩家（含冰塑师本人）脚下生成一朵冰花。
- 场上存在符令（飞行中）或法阵时，冰塑师本体『高冷』的累加范围由 2 格提高到 5 格。
- 道具说明写的冷却为 48.0 s；属性表与施放时实际写入的冷却为 60 s。

```dev
- 入口：`magic:api/ask/magic_b/magic_b.mcfunction` → `magic_cost.mcfunction`（`dmp2=35`，`cd2=60`、`cd2d=0`）→ `magic:effection/1/b/magic_b_main.mcfunction`。`magic_b_main.mcfunction` 用 `api:projection/projection_core` 生成 `arrow`（`damage:0`，`Tags=["m1_magicb"]`）与乘客 `armor_stand[Tags=["m1_magicb","summon"]]`，给盔甲架置 `m1_magicbT=6`、移除 `summon`，并调用 `magic_b_loop.mcfunction`、`magic_b_onground.mcfunction`。
- `magic_b_onground.mcfunction` 每 tick 处理：`arrow[tag=m1_magicb]` 满足 `manosaba:arrow_inground` 时清除；`armor_stand[tag=m1_magicb]` 满足 `manosaba:on_ground` 时加 `onground` 标签；直至全部带标签实体落地。
- `magic_b_loop.mcfunction` 每 2 s：`m1_magicbT=6` 且有 `onground` → `b/magic_b_spawn.mcfunction`；`m1_magicbT=1..5` 且有 `onground` → `b/magic_b_eff.mcfunction`；随后对带 `onground` 的实体 `m1_magicbT -= 1`；`m1_magicbT=0` → `b/magic_b_clear.mcfunction`（kill 相关实体）；若仍有 `m1_magicbT>=1` 则再排 2 s。
- `magic_b_spawn.mcfunction`：对 9 格内 `MagicSort != 1` 的玩家 `effect give slowness 3 3`（缓慢 IV），并生成 `area_effect_cloud` 粒子效果。
- `magic_b_eff.mcfunction`：`m1_magicbT=5` 时对 9 格内所有玩家执行 `a/flower_summon.mcfunction`；对 9 格内 `m1_freezestat != 1` 且 `MagicSort != 1` 的玩家调用 `b/magic_b_dmg.mcfunction`：`damage @s 1 freeze by @p[scores={ready=1,MagicSort=1}]`、`m1_coldvalue += 4`、`effect give slowness 3 0`。
- 时间线：落地当次循环 `T=6→5` 生成法阵（施加缓慢 IV）；之后 `T=5、4、3、2、1` 各结算一次（共 5 次脉冲，约在落地后 2、4、6、8、10 s）；第 5 次结算的同一 tick 内 `T→0` 并 `magic_b_clear`。
- 5 格范围：`passive/coldvalue.mcfunction` 在无 `armor_stand[tag=m1_magicb]` 时对本体 2 格内、存在时对 5 格内累加。该标签在符令的盔甲架上从发射起就存在，因此判定从发射起即为 5 格，而 lore 写「法阵存在时」，两者有出入，待确认。
- 冷却差异：`magic_properties.mcfunction` 中 `cd2=60, cd2d=0`；`give/1/magic_b.mcfunction` 的 lore 写 `48.0s`。`magic_cost.mcfunction` 写入 `cd2=60`，以 60 s 为准，待确认 lore 是否为旧值。
```

## 解放术：刻凌

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 35 MP |
| 冷却 | 180 s |
| 目标 | 自身 10 格内最近的至多 2 名冻结中的玩家 |
| 施放 | 无吟唱 |

机制说明：

- 选中自身 10 格内最近的至多 2 名冻结中的玩家并击碎其冻结。
- 每名目标先结算解冻：受到 4 点冰冻伤害，并获得 3 s 缓慢 II。
- 随后目标获得 30 s 虚弱 II、30 s 缓慢 I 与 30 s 挖掘疲劳 IV，并进入『浅表出血 II』；若目标已处于 3 级或 4 级出血则不降级，出血计时重设为 160。
- 冰塑师获得 15 s 速度 II。
- 目标的最大生命值下调，下调量为碎冰时目标已损的生命值（含本次解冻伤害）。该下调在玩家重置前持续；再次被刻凌命中时，先移除旧下调，再按本次命中时的已损生命重算。
- 自身 10 格内没有被冻结的玩家时不生效：返还 35 MP，冷却变为 2 s，提示「周围没有符合条件的目标!」。

```dev
- 入口：`magic:api/ask/magic_c/magic_c.mcfunction` → `magic_cost.mcfunction`（`dmp3=35`，`cd3=180`、`cd3d=0`）→ `magic:effection/1/c/magic_c_main.mcfunction`。
- `magic_c_main.mcfunction`：`execute as @a[scores={ready=1,dead=0,m1_freezestat=1},limit=2,sort=nearest,distance=..10] at @s run return run function magic:effection/1/c/magic_c_eff`，随后 `function magic_c_return`。无目标时 `magic_c_return.mcfunction` 执行 `mp_return_api {sort:3}`、`cd3=2`、提示并阻止后续。
- `magic_c_eff.mcfunction`（@s 为目标）：`passive/freeze_off.mcfunction` → `m1_freezeT=0`；`effect give @s weakness 30 1`、`slowness 30 0`、`mining_fatigue 30 3`；`@p[scores={ready=1,dead=0,MagicSort=1}]` 获得 `speed 15 1`；`unless bleed_degree matches 3..4` 时置 `bleed_degree=2`，并置 `bleed_stat=160`；随后移除 `magics:m1_magicc` 属性修饰符，读取当前 `max_health`，经 `magic_c_calc.mcfunction` 与 `magic_c_calc2.mcfunction` 计算 `(max_health - HP)` 并执行 `attribute @s max_health modifier add magics:m1_magicc -(max_health - HP) add_value`。
- `magic_c_return.mcfunction`：`mp_return_api {sort:3}`、`cd3=2`、`actionbar_block=10`，提示「周围没有符合条件的目标!」。
```

## 固有被动：高冷

冰塑师的被动『高冷』按秒给周围玩家叠加寒冷层数，达到 20 层时将其冻结。

- 以下来源每秒各给范围内的其他玩家增加 1 层寒冷，可叠加；已冻结的玩家不再被每秒累加：
  - 冰塑师本体：2 格内的其他玩家；场上存在霜令的符令或法阵时，范围提高到 5 格。
  - 每朵冰花：5 格内的其他玩家。
- 玩家离开冰塑师与所有冰花 5 格以外后，每秒减少 1 层寒冷。无符令时处在冰塑师 2–5 格之间不会增加，也不会减少。
- 寒冷层数降低移动速度：

| 寒冷层数 | 移动速度修正 |
|---|---|
| 5–10 | -0.01 |
| 11–15 | -0.02 |
| 16–19 | -0.03 |
| 20 及以上 | 触发冻结 |

- 寒冷达到 20 层时触发冻结，清空自身寒冷：基础冻结 2 s；超出 20 层的每 1 层延长 0.25 s；冰塑师的魔女化每满 10 点再延长 0.25 s（向下取整）。
- 冻结期间目标无法移动、攻击或使用技能，并失明；冻结期间免疫击退。
- 解冻时目标受到 4 点冰冻伤害（来源为冰塑师），并获得 3 s 缓慢 II。

```dev
- 循环：`loop/magic_loop_start.mcfunction` 调用 `loop/passive_loop_1sec.mcfunction` 与 `loop/passive_loop_5tick.mcfunction`。前者每 1 s 执行 `passive/coldvalue.mcfunction`、衰减与 `passive/coldvalue_effects/coldvalue_effect_assign.mcfunction`，并驱动冰花充能；后者每 5 tick 对 `m1_coldvalue=20..` 的玩家调用 `passive/freeze_start.mcfunction`。
- `passive/coldvalue.mcfunction`：无 `armor_stand[tag=m1_magicb]` 时，对 `MagicSort=1` 玩家 2 格内、`m1_freezestat != 1` 且 `MagicSort != 1` 的玩家 `m1_coldvalue += 1`；存在该标签实体时把距离改为 5 格。另有对每只 `armor_stand[tag=m1_magica]` 周围 5 格内同样条件的玩家 `+1`。
- 衰减在 `passive_loop_1sec.mcfunction`：对 `m1_coldvalue=1..` 的玩家，若 5 格内既无 `MagicSort=1` 的玩家也无 `tag=m1_magica` 的盔甲架，则 `m1_coldvalue -= 1`。
- `coldvalue_effect_assign.mcfunction` 按 5..10、11..15、16..19 三档调用 `cve_mild.mcfunction`、`cve_moderate.mcfunction`、`cve_severe.mcfunction`，分别以 `attribute @s movement_speed modifier add magics:m1_coldvalue -0.01|-0.02|-0.03 add_value` 施加；`cve_clear.mcfunction` 移除该修饰符。
- `passive/freeze_start.mcfunction`：`m1_freezeT = (m1_coldvalue - 20) + 8 + floor(冰塑师 witchProg / 10)`，`m1_coldvalue` 清 0；`stunT = m1_freezeT * 5`，调用 `api:control_effect/stun/stun_api`（`fbd_atk`、`fbd_skill`、`fbd_move`、`blindness`）。同时给目标 `magics:m1_freeze` 击退抗性 +999、生成 `item_display[tag=m1_ice]` 并启动 `freeze_loop.mcfunction`。`m1_freezeT` 以 5 tick 为 1 个单位；`stunT` 为 tick 数。
- `passive/freeze_loop.mcfunction` 每 5 tick：把 5 tick 内仍 `m1_freezeT>=1` 的玩家传送到冰封显示处，并将 `m1_freezeT -= 1`；在进入本次循环时 `m1_freezeT=1` 的玩家执行 `freeze_off.mcfunction`。因此眩晕持续 `freezeT*5` tick（20 层时为 40 tick，即 2 s），冻结标记在约 1.75 s 时解除并结算伤害，剩余约 0.25 s 仍处于眩晕。
- `passive/freeze_off.mcfunction`：`m1_freezestat=0`、`kill @n[type=item_display,tag=m1_ice]`、`effect give @s slowness 3 1`、移除 `magics:m1_freeze`、`damage @s 4 freeze by @p[scores={ready=1,MagicSort=1}]`。
```
