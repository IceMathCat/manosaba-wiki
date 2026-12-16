# 魔法使（魔法 4）

雾雨魔理沙的魔法，以「炼能」把副手道具转化为魔力，凭「驭帚」骑扫帚飞行，再用「八卦炉」释放高阶能量激光。通常术与联携术在分配魔法时取得，解放术需魔女化达到 50 后右键解锁槽位。

| 项目 | 内容 |
|---|---|
| 编号 | 4 |
| 角色 | 雾雨魔理沙（魔法使） |
| 通常术 | 炼能 |
| 联携术 | 驭帚 |
| 解放术 | 八卦炉 |
| 解锁条件 | 魔女化达到 50 后右键解锁槽位（成功时标记为已解锁） |

## 通常术：炼能

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 0 MP |
| 冷却 | 10 s |
| 吟唱 | 2.0 s |
| 效果 | 把副手的单个道具转化为魔力值 |

- 冷却结束后右键施放，吟唱 2 s 后消耗副手物品并增加 MP。
- 起手时副手必须恰有 1 个物品。副手为空、物品堆叠数不为 1，或物品为带特殊标记的可疑炖菜、矮草时，施放失败并显示提示，该次冷却变为 3 s。
- 转换量只取决于副手物品自定义名称的颜色：白 5 MP、绿 10 MP、蓝 15 MP、紫（深紫）25 MP、橙（金色）35 MP、红 55 MP。
- 源码只匹配以上六种颜色字段。青绿、浅紫、黄色等其他名称颜色的物品不会匹配到转换分支，素材是否另有处理待确认。
- 物品 lore 写「食物不能作为转化的材料」；源码显式排除的食物只有带特殊标记的可疑炖菜，其他食物能否转化仍取决于其名称颜色，待确认。
- 转化所得先记入待结算魔力，每 tick 转入 1 点实际 MP。

固有被动「炼法大盗」：

- 魔法使无法自然回复 MP。分配魔法时自然回复被关闭，只能通过炼能转化获得 MP。
- 主手为空且潜行时，每秒检查一次 2 格内最近的、未死亡且非魔法使的玩家。成功或失败都会使被动进入 180 s 冷却。
- 成功概率按源码取值：魔女化为 0 至 25 时为「魔女化 + 25」；魔女化为 26 及以上时为「魔女化」本身。以 1 至 100 的随机整数不大于该值判定成功。25 到 26 处概率不连续，是否有意待确认。
- 成功后从目标的快捷栏第 1 至 4 格或副手中随机抽取一格；若该格为空则重抽，五格皆空判为本次失败。抽中则把该格物品移到魔法使主手并清空原格，不取快捷栏第 5 格以后及装备栏。

```dev
- 炼能：`magic:effection/4/a/magic_a_main` 先做失败检查后调用 `magic:api/chant/magic_chant_api {tick:40,slot:a}`；吟唱结束由 `magic:effection/4/a/magic_a_chantover` 复查空副手、`stew:1b`、`clue:1b` 后按 `minecraft:custom_name.color` 分发到 `color/*_trans`。
- 六色转量：white `dMP +5`；green `+10`；blue `+15`；`dark_purple` `+25`；gold `+35`；red `+55`；成功后把 `weapon.offhand` 替换为空气。
- 失败函数 `trans_failed`、`trans_failed_multi` 设置 `actionbar_block 20` 与 `cd1 3`。起手的数量检查为 `unless data entity @s {equipment:{offhand:{count:1}}}`；吟唱结束不再复查数量。
- 固有被动：`magic:effection/4/loop/magic_loop_start` 设置 `canMPRegen 0`；`effection/4/loop/passive_loop_1sec` 每秒以 `ready=1,dead=0,MagicSort=4`、潜行、主手为空为条件，选取 `distance=..2` 的非魔法使玩家。
- 偷窃：`passive/steal_check` 与 `steal_success_check` 使用 `m4_stealProb`：`witchProg` 0..25 时另存为 `witchProg+25`，26 及以上直接取 `witchProg`；`random value 1..100` 不大于该值即成功。每次尝试后 `m4_steal_cd=180`，每秒减 1。
- `passive/steal/stolen_check` 在槽位 0..4 中随机抽取，重抽至找到非空槽；0..3 对应 `hotbar.0` 至 `hotbar.3`，4 对应 `weapon.offhand`。`stolen_eff` 用 `item replace ... weapon.mainhand from ...` 复制到魔法使主手并清空原槽。
- 给予与 lore：`datapacks/manosaba/data/magic/function/give/4/magic_a.mcfunction`。
```

## 联携术：驭帚

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 起手预扣 15 MP，飞行中继续消耗；物品 lore 标为 15.0 至 40.0 MP |
| 冷却 | 15 s；撞到实体或障碍物时额外增加 15 s |
| 吟唱 | 无 |
| 效果 | 召唤魔法扫帚并骑乘飞行，持续消耗 MP |

- 施放即在当前位置召唤扫帚并骑乘，每 tick 沿施法者当前视线方向前进 1 格。
- 起手先预扣 15 MP，逐 tick 结算。飞行期间每 4 tick 再追加 1 MP 的消耗。
- 当追加消耗累计到 25 MP，或当前 MP 不大于 1 时，飞行停止。因此单次总消耗上限为 40 MP，满额追加需要 100 tick（5 s）。
- 撞到不可穿透的方块，或撞到其他存活玩家时，扫帚立即消失并触发撞击效果。
- 撞击时所有在撞击点 2.5 格内的、非魔法使的存活玩家受到眩晕；眩晕时长为「已追加消耗的 MP 数 × 4 + 20」tick。撞击可发生的追加计数为 0 至 24，对应 20 至 116 tick（1 至 5.8 s）；计数到 25 时先按正常耗尽结束，不走撞击分支。
- 撞击时魔法使自己固定受到 40 tick（2 s）的「眩晕并封锁吟唱」效果。
- 撞击会使联携术当前冷却额外增加 15 s。追加消耗达 25 点或 MP 不足导致的正常结束不触发眩晕，也不增加额外冷却。

```dev
- 触发入口：`magic:effection/4/b/magic_b_main`；召唤：`magic:effection/4/b/magic_b_broom`；逐 tick 飞行与判定：`broom_flying`，1 tick 自调用循环 `broom_loop`。
- 扫帚为骑乘用的 `item_display`（tag `m4_broom`）加承载它的 `armor_stand`；`broom_flying` 每 tick `tp @n[type=armor_stand,tag=m4_broom] ^ ^ ^1`，并由 `ride ... mount` 载起玩家。
- 消耗：`magic_b_main` 设 `m4_broom_mp 0`、`m4_mp_minus 4`；每 tick 减 `m4_mp_minus`，到 0 时 `dMP -1`、`m4_broom_mp +1` 并重置为 4。`m4_broom_mp=25` 或 `MP<=1` 时进入 `broom_over`。通用施法检查已在起手时把 `dmp2=15` 记入 `dMP`。
- 撞击：`broom_flying` 检查玩家前方 0.5 格方块、玩家 0.7 格内的其他存活玩家；`crush_test` 检查前方 1.8 格处方块（`unless block ~ ~ ~ #api:pointer_bypasses`）及 1.2 格内其他存活玩家，命中则 `broom_crush`。
- `broom_crush`：`cd2 +15`；对最近魔法使执行 `api:control_effect/stun_block/stun_blockchant_api {tick:40}`；对 2.5 格内非魔法使存活玩家执行 `effect_other`。`effect_other_macro` 把目标眩晕设为 `m4_broom_mp*4+20` tick（`stun_blockchant_api`）。
- 伤害结算源码未出现在 4b；撞击不造成直接伤害。给予：`give/4/magic_b.mcfunction`。
```

## 解放术：八卦炉

| 项目 | 内容 |
|---|---|
| 魔力消耗 | I 阶 100 MP、II 阶 200 MP、III 阶 300 MP、IV 阶 400 MP |
| 冷却 | 120 s |
| 吟唱 | 2.0 s |
| 效果 | 向正前方释放注入八卦炉的魔力，按施放时可用 MP 决定 I 至 IV 阶效果 |

- 施放时先预扣 100 MP，再以扣除后的可用魔力定阶：可用 0 至 99 为 I 阶，100 至 199 为 II 阶，200 至 299 为 III 阶，300 及以上为 IV 阶。加上基础的 100 MP，对应总需求 100、200、300、400 MP。
- II、III、IV 阶在吟唱结束时分别把额外 100、200、300 MP 记入待结算消耗，所以总消耗与上表一致。
- 四个阶级的效果名依次为魔符「星尘」、星符「流星雨」、恋符「极限火花」、魔炮「究极火花」，下文保留原文。

### I 阶：魔符「星尘」

- 向正前方连续射出星屑弹幕，共 25 加「魔女化除以 5 后向下取整」波，每 3 tick 一波，每波 1 枚弹射物。
- 每枚弹射物的弹射物伤害为 0.65，最多存在 40 tick，落地即消失。
- 射击期间移动速度降低 0.045（加法调整），最后一波射出后恢复。
- 魔女化 0 时 25 波，魔女化 100 时 45 波。

### II 阶：星符「流星雨」

- 向正前方同时散射 7 个方向的星屑弹幕，共 10 加「魔女化除以 10 后向下取整」波，每 10 tick 一波，每波 7 枚弹射物。
- 每枚弹射物的弹射物伤害为 0.2，最多存在 40 tick，落地即消失。
- 星屑碎裂时对碎裂点周围 1.4 格见方的其他存活玩家造成 0.5 点灼烧伤害。
- 射击期间移动速度降低 0.05（加法调整），最后一波射出后恢复。
- 本阶另加 100 MP 消耗，总消耗 200 MP。

### III 阶：恋符「极限火花」

- 吟唱结束时从眼部向正前方铺设激光标记，最多 40 个，间距 1 格；遇到不可穿透方块即停止。
- 蓄能阶段：蓄能计数每 tick 增加 1 直至 20。每个标记点以其周围「当前计数 × 0.05」格为半边长，对范围内其他存活玩家每 tick 造成 1.5 点高温伤害，并随计数扩张范围。
- 蓄能完成瞬间：每个标记点以周围 1 格为半边长，对范围内其他存活玩家造成「魔女化除以 10 后向下取整再加 5」点高温伤害。
- 持续阶段：每 5 tick 结算一次，每个标记点以周围 1 格为半边长，对范围内其他存活玩家造成 1 点灼烧伤害。持续计数初值 16，每次结算减 1，减至 0 后清除激光，约持续 80 tick（4 s）。
- 物品 lore 写激光需要 2 s 蓄能到最大范围；源码的扩张计数上限为 20 且每 tick 加 1，按源码约 20 tick（1 s），两者不一致，待确认。
- 总消耗 300 MP。

### IV 阶：魔炮「究极火花」

- 标记铺设规则与 III 阶相同：自眼部起最多 40 个、间距 1 格，受射线路径上不可穿透方块阻挡。
- 蓄能阶段：蓄能计数每 tick 增加 1 直至 20。每个标记点以其周围「当前计数 × 0.1」格为半边长，对范围内其他存活玩家每 tick 造成 2.5 点高温伤害。
- 蓄能完成瞬间：每个标记点以周围 2 格为半边长，对范围内其他存活玩家造成「魔女化除以 10 后向下取整再加 5」点高温伤害。该瞬时伤害公式与 III 阶相同。
- 持续阶段：每 5 tick 结算一次，每个标记点以周围 2 格为半边长，对范围内其他存活玩家造成 1.5 点灼烧伤害。持续计数初值 28，每次结算减 1，减至 0 后清除激光，约持续 140 tick（7 s）。
- 与 III 阶一样，物品 lore 写 2 s 蓄能，源码计数约 20 tick，待确认。
- 总消耗 400 MP。

```dev
- 入口：`magic:effection/4/c/magic_c_main`。取 `m4_mp = MP + dMP`（`dMP` 已包含起手 `dmp3=100`），按 `m4_mp` 的 0..99、100..199、200..299、300.. 写入 `m4_stage` 1..4，再调用 `magic:api/chant/magic_chant_api {tick:40,slot:c}`；吟唱结束的 `magic_c_chantover` 按 `m4_stage` 分发。
- 额外消耗：`ii/stage2_main` 追加 `dMP -100`；`iii/stage3_main` 追加 `dMP -200`；`iv/stage4_main` 追加 `dMP -300`；`i/stage1_main` 不追加。
- I 阶：`i/stage1_main` 置 `m4_bullet_count = 25 + witchProg/5`（整数除法），加 `magics:m4_stage1` 的 `movement_speed -0.045 add_value`；`i/bullet_shot_loop` 立即射击后每 3 tick 调度一次，每次调用 `i/bullet_summon`（`entity_number:1, damage:0.65, regular_dispersion:100`）并减计数，到 0 时移除属性、设 `m4_stage 0`。`i/bullet_summon` 用 `alive 40`，`i/loop_operation` 每 tick 递减并在 `arrow_inground` 或 `alive=0` 时清除。
- II 阶：`ii/stage2_main` 置 `m4_bullet_count = 10 + witchProg/10`，加 `magics:m4_stage2` 的 `movement_speed -0.05 add_value`；`ii/bullet_shot_loop` 立即后每 10 tick，每次 `ii/bullet_summon`（`entity_number:7, damage:0.2, regular_dispersion:155`），到 0 时移除属性。`ii/bullet_crush` 以 `positioned ~-0.7 ~-0.7 ~-0.7 as @a[dx=1.4,dy=1.4,dz=1.4]` 对非魔法使玩家 `damage @s 0.5 damage:passcd_burn`。
- III / IV 阶的射线由 `iii/marker_summon`、`iv/marker_summon` 生成 `marker`，递归步进函数为各自的 `marker_step`；`stage3_main` / `stage4_main` 置 `m4_ray_step 40`、`m4_rayT 16` / `28`、`m4_ray_spawnT 0`，自 `anchored eyes positioned ^ ^ ^1` 起铺点。停止条件为步数归零，或下一格 `unless block ~ ~ ~ #api:pointer_bypasses`。
- 蓄能伤害：`ray_ptc` 把 `m4_ray_spawnT` 按系数存入 storage，`ray_ptc_macro` 对每个标记点按 expanding cube 调用 `dmg/spawning_dmg`（III `1.5 hot_floor`，IV `2.5 hot_floor`）。`stage3_spawn_loop` / `stage4_spawn_loop` 每 tick 给 `m4_ray_spawnT` 加 1，到 20 时调用对应 `stageN_sus_start`。
- 完成瞬间：`stage3_sus_start` / `stage4_sus_start` 对每个标记点调用 `ray_spawn_ptc`，范围分别为 `~-1` 起 `dx=2` 与 `~-2` 起 `dx=4`；调用 `dmg/spawn_dmg` 计算 `witchProg/10 + 5` 并写入 storage，`spawn_dmg_macro` 执行 `damage @s <值> hot_floor by @p[MagicSort=4]`。
- 持续伤害：`stage3_sus_loop` / `stage4_sus_loop` 先对每个标记点 `ray_sus_ptc`（范围 III `~-1,dx=2` / IV `~-2,dx=4`，分别调用 `dmg/sus_dmg` 造成 `1` / `1.5` 点伤害，类型 `damage:passcd_burn`），再给 `m4_rayT` 减 1，为 0 时 `ray_over`。循环每 5 tick 调度；`ray_over` 移除 `m4_ray` marker 并置 `m4_stage 0`。
- `dmg/spawning_dmg` 与 `dmg/sus_dmg` 均以 `by @p[scores={ready=1,dead=0,MagicSort=4}]` 归属施法者，并登记 `manosaba:api/dead_reason/murder/murder_reason_api {type:1,num:2}`（III）或 `{type:1,num:3}`（IV）。
- 给予与 lore：`datapacks/manosaba/data/magic/function/give/4/magic_c.mcfunction`；数值来源：`datapacks/manosaba/data/magic/function/magic_properties.mcfunction`（编号 4：`cd1 10, dmp1 0`；`cd2 15, dmp2 15`；`cd3 120, dmp3 100`；`unlock_value 50`）。
```
