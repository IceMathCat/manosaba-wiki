# 武器

武器是本局可以拾取、也会损坏的近战与远程道具。beta 2.5.0 重做了武器系统：当前共有 30 种武器，每把武器自带附魔，附魔效果在局内第一次拾起时与进度界面展示。

## 出现与数量

- 每局开始时，场景里固定生成烛台的 13 个点位和弩枪的 1 个点位。
- 其余 28 种武器进入随机池，每局从中不重复抽取 19 种；被抽中的每种武器只在全图保留 1 个点位。
- 旧版按存活人数决定点位数量的规则已不再使用。源码仍会统计存活人数，但该计数没有参与分配。
- 所有武器展示点位都会持续发出电火花粒子。旧版按所需点数着色的彩色粒子在源码中已注释停用，常规分配也不会给展示实体加发光；拾取失败提示仍称稀有度会以颜色粒子标识，这一点与实际表现不符，待确认。
- 每局重置会清除全部武器展示实体，并把玩家的武器点数与脱手相关计数归零。

```dev
- 入口：`datapacks/manosaba/data/manosaba/function/game/start_display/matches1.mcfunction` 调用 `manosaba:weapon/main/assign/assign_main.mcfunction`。
- `assign_main.mcfunction` 先清除 `weapon_display` 展示实体并统计存活人数，再调用 `assign_weapon_id.mcfunction` 写入候选表，设 `global weaponNumber=20`、`all weaponNumber=27`，以 `id[0]` 的占位项 `init` 启动 `assign_macro.mcfunction`。
- 候选表 `assign_weapon_id.mcfunction` 有 28 个真实武器 id（1..28）加一个占位项 `init`。`assign_macro` 每步调用 `<weapon>_random`、从表里移除该项、把 `global weaponNumber` 减 1，并在剩余项里用 `random value 0..$(weapon_number)` 抽取下一项。`init` 没有对应的 `init_random`，但占用一次循环。
- 按源码推演：初始 `weaponNumber=20`，`init` 占 1 次后只剩 19 次真实抽取，故每局随机武器为 19 种，不是 20 种；`all weaponNumber` 结束时还剩 7，与剩余 9 项不一致。占位项及初始 `weapon_number:24` 是否为实现遗留或缺陷，待确认。
- `*_random.mcfunction` 先调用 `*_all.mcfunction` 生成该武器全部点位，再随机保留 1 个 `weapon_active` 点位并清除其余；因此随机武器每种只留 1 个点位。烛台与弩枪直接调用 `candlestand_all`、`crossbow_all`，不经过随机函数。
- 展示实体来自 `main/summon/<武器>/`，携带 `weapon_display` 与武器名标签及 `data:{"cost":N}`；`assign_main.mcfunction` 按 `custom_name.color` 把实体加入 `cost1..cost5` 队伍并加 `weaponCost2..6` 标签。该标签只用于记录，不再驱动彩色粒子。
- 粒子：`manosaba/function/game/game_progress_1s.mcfunction` 对 `weapon_display` 播放 `electric_spark`；同文件的 `weaponCost2..5` 彩色 `dust` 行均为注释。`weapon_all.mcfunction` 末尾的 `Glowing:1b` 与调试全量生成只在手动调试时使用。
- 重置：`manosaba:weapon/weapon_reset.mcfunction` 清除展示实体；`player_reset.mcfunction` 把 `weaponCost`、`weaponDropProb` 置 0。
```

## 怎么拿到

用放大镜搜索武器点位。拿取时按以下顺序判定，任何一条不满足都拿不到：

1. 身份：预备魔女看得见武器却拿不到。魔女化进度在 0 至 40、41 至 60、61 至 79 时分别提示「看起来很危险，你决定留意它的位置...」「心中想悄悄占有的念头仅产生了一瞬便被你否决了...」「你犹豫了一下，鬼使神差的想伸出手...但最终还是打消了念头...」。
2. 附近：预备魔女周围 10 格内有任何其他存活玩家时不能拿取；共犯或魔女周围 10 格内有预备魔女或杀意魔女时不能拿取；杀意魔女周围 10 格内有任何其他存活玩家时不能拿取。提示「你的附近有别人，现在还不能直接拿...」。
3. 已有武器：任意快捷栏格或副手已经有一件武器时不能拿取，提示「你身上已经有武器了，再持有一把会过于显眼...」。
4. 没地方放：快捷栏前 4 格全部被占用时不能拿取，提示「你身上貌似没有地方可以藏了...」。
5. 点数不够：武器点数不足时提示「需要完成任务（当前 / 需求）」并播放失败音效；点数足够则扣除对应点数。

- 拿取成功后，武器以掉落物的形式出现在该点位，1 刻后即可拾取，同时播放拾取音效，漂浮的模型消失。
- 玩家丢出的武器落地后会变回带同样物品数据的展示实体，可以再次拾取。
- 失败提示的悬浮说明仍称稀有度从白开始每级加 1 点任务（白、绿、蓝、紫、橙、红），而实际扣除为绿 1 点、蓝 2 点、紫 3 点、橙 4 点、红 5 点。提示文字与实际数值相差 1 点，原因待确认。

```dev
- 放大镜系统给正在观察的玩家打上 `eye_detect` 标签，`manosaba:weapon/api/weapon_get.mcfunction` 以该玩家为目标执行。判定顺序：`role=1` 的身份门槛 → 附近玩家 → `predicate manosaba:carried_weapon` → 快捷栏 `hotbar.0..3` 是否全非空 → `weaponCost` 与展示实体 `data.cost` 比较。
- 身份：`role=1` 且 `witchProg` 为 0..40、41..60、61..79 时分别进入 `api/fail_repos/role1.mcfunction`、`role2.mcfunction`、`role3.mcfunction` 并返回；81 及以上不再被身份拦截。
- 附近：`role=1` 检查 `distance=..10,tag=!eye_detect` 的其他存活玩家；`role=2..3` 检查 `role=1` 或 `role=4`；`role=4` 检查 `distance=..10,tag=!eye_detect` 的其他存活玩家。
- 已有武器：`manosaba:predicate/carried_weapon.json` 检查 `hotbar.*` 全部格及副手是否带 `item_name=weapon` 组件。满格：检查 `hotbar.0..3`。费用：`api/cost_operation.mcfunction` 要求 `weaponCost >= data.cost`，通过后扣除。
- 发放：`api/weapon_summon.mcfunction` 以玩家 UUID 为 Owner、`PickupDelay:1` 召唤掉落物并写 `weapon_log`；随后清除展示实体。`api/drop/drop_test.mcfunction` 与 `drop_effect.mcfunction` 处理玩家丢弃武器落地后转回展示实体。
- 费用与提示：`api/fail_repos/cost.mcfunction` 的悬浮文字仍写「从 1 开始每级 +1（白、绿、蓝、紫、橙、红）」；实际展示实体的 `data.cost` 为绿 1、蓝 2、紫 3、橙 4、红 5，与 `weaponCost2..6` 标签差 1。
```

## 武器点数

- 完成任务可增加武器点数。当前源码中的任务奖励每次加 1 点，最多到 7 点；达到 7 点后提示「武器获取进度已达到上限」。
- 共犯、魔女、杀意魔女可以直接获得任务给予的武器点数。预备魔女需要魔女化进度高于 80（即达到 81）后才能获得。
- 转化为杀意魔女时，会按当前天数补发武器点数：第 1 天 1 点、第 2 天 3 点、第 3 天 5 点、第 4 天及以后 6 点。

```dev
- 任务加点：`tasks/function/task_frame/weapon_point/reward.mcfunction {wp:1}`。先以 `role=1` 且 `witchProg matches ..80` 拒绝；再以 `weaponCost matches 7..` 拒绝并提示；否则 `scoreboard players add @s weaponCost $(wp)`。调用点包括 `tasks/task_frame/task_end.mcfunction`（`taskType=1`）、`tasks/private/explore/exploretask_success.mcfunction` 与 `tasks/private/survey/*_success.mcfunction`。
- 转化补发：`manosaba/function/framework/players/witchprog/ultra_check/trans_killer/weapon_point.mcfunction`：`day>=4` 加 6，`day=3` 加 5，`day=2` 加 3，`day=1` 加 1。
```

## 武器列表

“伤害”与“攻击速度”是物品说明第一行的面板基础值，不含锐利、沉重、影袭等附魔追加的面板伤害；这些附魔会在持有时继续改变面板。远程武器另列远程伤害与使用冷却。耐久为最大耐久。

| 名称 | 稀有度 | 点数 | 伤害 | 攻击速度 | 耐久 | 自带附魔 |
|---|---|---|---|---|---|---|
| 凿刻刀 | 绿 | 1 | 1.5 | 2.5 | 14 | 锐利 X |
| 石料 | 绿 | 1 | 4.0 | 1.0 | 8 | 沉重 IV |
| 棒球棍 | 绿 | 1 | 3.5 | 1.0 | 10 | 无 |
| 烛台 | 绿 | 1 | 3.0 | 1.1 | 8 | 沉重 V |
| 铜制短剑 | 蓝 | 2 | 1.7 | 3.0 | 20 | 锐利 VIII |
| 弩枪 | 蓝 | 2 | 远程 16.0；近战 1.5 | 远程冷却 2.0 s；近战 0.5 | 8 | 沉重 III |
| 厨刀 | 蓝 | 2 | 2.0 | 1.2 | 16 | 锐利 VI |
| 指虎 | 蓝 | 2 | 1.5 | 2.0 | 12 | 锐利 VII、双持 I、赠品 I |
| 尖头铲 | 蓝 | 2 | 1.5 | 0.8 | 15 | 锐利 VI |
| 覆碳石砖 | 蓝 | 2 | 2.0 | 1.6 | 14 | 沉重 VI |
| 台球杆 | 蓝 | 2 | 3.0 | 1.6 | 14 | 沉重 II |
| 烧火棍 | 紫 | 3 | 1.2 | 1.6 | 16 | 附火 V |
| 电吉他 | 紫 | 3 | 3.7 | 1.2 | 14 | 沉重 VI |
| 配剑 | 紫 | 3 | 1.8 | 1.6 | 17 | 锐利 XV |
| 暗影双匕 | 紫 | 3 | 1.5 | 2.0 | 11 | 双持 I、影袭 VI、赠品 I |
| 简易短矛 | 紫 | 3 | 2.2 | 1.6 | 4 | 背刺 VIII、锐利 III |
| 练习木剑 | 紫 | 3 | 3.7 | 1.6 | 14 | 双持 I |
| 魔法步枪 | 紫 | 3 | 远程 7.0；近战 1.0 | 远程冷却 1.0 s；近战 0.5 | 4 | 沉重 V |
| 消防斧 | 紫 | 3 | 2.0 | 1.0 | 13 | 沉重 IV、锐利 VIII |
| 电棍 | 橙 | 4 | 4.0（开）／2.0（关） | 4.0 | 8 | 无 |
| 匕首 | 橙 | 4 | 2.0 | 2.0 | 20 | 锐利 XIV、背刺 I、双持 I |
| 永夜之刃 | 橙 | 4 | 1.7 | 1.6 | 24 | 影袭 VIII、双持 I |
| 烽火长矛 | 橙 | 4 | 2.0 | 1.4 | 10 | 附火 VIII、猛冲 II |
| 魔法骑枪 | 橙 | 4 | 2.0 | 1.2 | 14 | 猛冲 IV、背刺 IV、锐利 III |
| 真正的手枪 | 橙 | 4 | 远程 13.0 | 远程冷却 0.3 s | 6 | 无 |
| 妖刀 | 橙 | 4 | 0.0 | 1.6 | 20 | 锐利 IV、血宴 I |
| “见证” | 红 | 5 | 0.0 | 1.6 | 15 | 易碎 I、天启 I、沉重 IV |
| “械翼” | 红 | 5 | 1.0 | 1.6 | 15 | 锐利 XX、猛冲 VII、沉重 II |
| 西洋长剑 | 红 | 5 | 1.0 | 1.8 | 15 | 锐利 I、背刺 I |
| 无星之夜 | 红 | 5 | -4.0 | 0.5 | 16 | 影袭 VI、沉重 III、爆震 I |

- 面板伤害、攻速与耐久直接取自物品说明和物品组件；“无星之夜”的说明确实显示负的 -4.0 伤害。
- 全部 30 种武器均可损坏，没有无耐久条的武器。耐久耗尽后物品损坏消失。
- 石料与西洋长剑等旧版的无耐久条设定已取消；西洋长剑当前最大耐久为 15。

```dev
- 物品定义按武器分散在 `datapacks/manosaba/data/props_skadi/function/give/`、`props_myc/function/give/`、`props_tiroaw/function/give/`、`props/function/give/`；展示实体在 `manosaba/function/weapon/main/summon/<weapon>/`，`data.cost` 即上表点数。
- 数值来自物品的 `attribute_modifiers`：面板攻击力 = 1 + `attack_damage` 的 `add_value`；攻击速度 = 4 + `attack_speed`；攻击距离 = 3 + `entity_interaction_range`。耐久为 `max_damage`；上表与物品 lore 首行一致。
- 上表不含附魔追加：锐利每级 +0.25、沉重每级 +0.5、影袭每级 +0.75 等，实际面板需叠加自带附魔。
- 30 个武器 id 与定义文件对应：`baseball_bat`→`props_skadi/.../green/baseball_bat.mcfunction`；`baton`→`props_tiroaw/.../unique/electric_baton/electric_baton_on.mcfunction`（关状态为 `electric_baton_off.mcfunction`）；`brick`→`props_myc/.../blue/carbonized_brick.mcfunction`；`burnstick`→`props_skadi/.../purple/burn_stick.mcfunction`；`chisel`→`props_myc/.../green/chisel.mcfunction`；`copper_dagger`→`props_skadi/.../blue/copper_dagger.mcfunction`；`cue`→`props_tiroaw/.../blue/cue.mcfunction`；`dagger`→`props_skadi/.../gold/dagger.mcfunction`；`electric_guitar`→`props_skadi/.../purple/electric_guitar.mcfunction`；`eternal_night`→`props_skadi/.../gold/eternal_night.mcfunction`；`fireaxe`→`props_myc/.../purple/fireaxe.mcfunction`；`foil`→`props_skadi/.../purple/foil.mcfunction`；`katana`→`props/.../bleed_katana/bleed_katana.mcfunction`；`kikai_no_tsubasa`→`props_skadi/.../red/kikai_no_tsubasa.mcfunction`；`kitchen_knife`→`props_skadi/.../blue/kitchen_knife.mcfunction`；`lance`→`props_skadi/.../gold/lance.mcfunction`；`nnk_rifle`→`props_skadi/.../unique/nnk_rifle/nnk_rifle.mcfunction`；`rapier`→`props_skadi/.../red/rapier.mcfunction`；`revolver`→`props_myc/.../unique/real_gun/realgun_give.mcfunction`；`shadow_daggers`→`props_skadi/.../purple/shadow_daggers.mcfunction`；`shortspear`→`props_skadi/.../purple/simple_short_spear.mcfunction`；`shovel`→`props_skadi/.../blue/shovel.mcfunction`；`stone`→`props_tiroaw/.../green/stone.mcfunction`；`testify`→`props_skadi/.../red/testify.mcfunction`；`trainsword`→`props_myc/.../purple/train_sword.mcfunction`；`fire_spear`→`props_skadi/.../gold/fire_spear.mcfunction`；`knuckles`→`props_skadi/.../blue/knuckles.mcfunction`；`starless_night`→`props_skadi/.../red/starless_night.mcfunction`；`candlestand`→`props_myc/.../green/candlestand.mcfunction`；`crossbow`→`props_skadi/.../blue/crossbow.mcfunction`。省略号均为 `function/give/common` 或 `function/give/unique` 下的同一相对路径。
- 另一套旧版定义仍在 `props/function/give/unique/crossbow/crossbow.mcfunction` 等文件中；当前弩枪的 `max_damage=8`、`use_cooldown.seconds=2`、`heavy:3`，与 `props_skadi` 的蓝色弩枪及运行存档的 `weapon:data save.crossbow` 一致。
```

## 特殊机制

以下机制由武器主动效果或额外组件提供，不属于通用附魔的部分已在此列出。

- 电棍：右键切换开／关，使用冷却 1 s。开状态伤害 4.0，关状态伤害 2.0；激活状态下攻击会消耗电量，伤害提升并造成电击伤害。触电会使目标暂时失能并进入严重虚弱。
- 石料：主动攻击对前方 1.8 格内的玩家造成 12 点钝器伤害；重击成功时石料直接损毁。
- 配剑：可以格挡攻击，格挡每次只消耗 1 点耐久；当次攻击伤害不高于 1 点时格挡不消耗耐久。
- 妖刀：右键对自身周围 6 格内所有玩家强制施加流血，大幅延长其流血持续时间并给予缓慢、降低跳跃等控制；自身流血等级 +1，同时刷新血宴附魔并清除休克。释放消耗 1 点耐久，冷却 0.2 s。手持时不受流血伤害。
- 西洋长剑：主动使用后可招架 2 s；招架失败会禁用后撤 4 s 并获得 4 s 虚弱 II。主手着地时潜行可消耗饱食度后撤（冷却 1 s），后撤期间摔落阈值提高。后撤后 0.5 至 0.6 s 内使用可猛冲：0.5 s 内攻击力 +20、攻击速度变为无限；此期间成功命中玩家获得 2 s 生命恢复 III；恰在 0.55 s 使用时另获得 1 s 抗性提升 III。物品使用冷却 10 s。
- 魔法步枪：远程伤害 7.0，近战伤害 1.0。子弹会额外造成当前压力值 ×0.05 的伤害；爆头额外造成 3 点伤害，该伤害视为锐器，并给予目标 2 s 失明与缓慢 IV。备弹 6 发，每天补充 1 发；备弹为 0 时可消耗全部魔力触发「耗尽射击」（伤害为正常的三分之一），魔力不满时还会额外消耗 25 点魔力上限；魔力上限为 0 时无法射击。站定不动散射减半，蹲下不动再减半；子弹可穿透多格掩体，每穿过 0.5 格伤害 -1，飞行超过 10 格后每 5 格伤害 -1。
- “械翼”：主手手持时完全免疫摔落伤害，重力减半。
- 无星之夜：主手手持时摔落阈值 +4；物品说明的面板伤害为 -4.0。

```dev
- 电棍：`props_tiroaw/function/give/unique/electric_baton/electric_baton_on.mcfunction`（`max_damage=8`、`attack_damage` +3、`custom_data.additional_damage=2`、`use_cooldown=1 s`）与 `electric_baton_off.mcfunction`（`attack_damage` +1、`damage=8`、`use_cooldown=1 s`）；切换与电量逻辑在 `props_tiroaw/function/effection/unique/electric_baton/`。
- 石料：`props_tiroaw/function/give/common/green/stone.mcfunction`，自带 `enchantment_skadi:heavy:4`；主动效果实现见 `props_tiroaw/function/` 对应 `stone` 分支。
- 配剑：`props_skadi/function/give/common/purple/foil.mcfunction` 的 `blocks_attacks={block_delay_seconds:0.2,bypassed_by:"#props:bypasses_foil",item_damage:{base:1,factor:0,threshold:1}}`；`blocks_attacks` 的 `threshold:1` 对应 lore「伤害≤1 时不耗耐久」。
- 妖刀：`props/function/give/common/bleed_katana/bleed_katana.mcfunction`（`max_damage=20`、`use_cooldown.seconds=0.2`、`sharp:4`、`blood_feast:1`）；`props/function/asks/common/bleed_katana_ask.mcfunction` 与 `props/function/effection/common/bleed_katana/bleed_katana_modifier*.mcfunction`。每次主动扣 1 点耐久（`set_damage` 加 `-0.05001`，20×0.05=1），影响 `distance=..6` 的所有 `ready=1,dead=0` 玩家。
- 西洋长剑：`props_skadi/function/give/common/red/rapier.mcfunction`（`use_cooldown.seconds=10`、`max_damage=15`、`sharp:1`、`backstabbing:1`）；实现位于 `props_skadi/function/effection/common/rapier/`；`rapier_lunge_hit.mcfunction` 给予 `regeneration 2 2`（2 s、III 级）。
- 魔法步枪：`props_skadi/function/give/unique/nnk_rifle/nnk_rifle.mcfunction`（`use_cooldown.seconds=1`、`max_damage=4`、`heavy:5`、`attribute_modifiers` 中 `attack_damage` +0、`attack_speed` -3.5）。其余为物品说明文本；实现见 `props_skadi/function/effection/unique/nnk_rifle/`。
- “械翼”：`props_skadi/function/give/common/red/kikai_no_tsubasa.mcfunction`，`fall_damage_multiplier` -1（`add_multiplied_total`）与 `gravity` -0.5（`add_multiplied_total`）。
- 无星之夜：`props_skadi/function/give/common/red/starless_night.mcfunction`，`attack_damage` -5（面板 -4.0）、`attack_speed` -3.5（0.5）、`safe_fall_distance` +4、`enchantment_skadi:knockdown:1`。
```

## 脱手

- 只对预备魔女生效。
- 每次近身命中时取一次 0 至 100 的随机数，结果不小于自己的魔女化进度时，武器脱手。
- 脱手后武器掉在脚下，300 刻（15 s）内不能捡起；同时获得 2 s 夜视与 1 s 速度 II，并提示「过于紧张，手中的武器不慎脱手了...」。

```dev
- 触发：`manosaba:player_attack` 进度命中时执行 `manosaba:weapon/main/use_limit/attack_test.mcfunction`；先撤销进度，若为 `simulate_mode=1` 且 `role=-1` 则转交活动检测。随后要求 `ready=1,dead=0` 且 `role` 不为 2..（即仅非共犯/魔女/杀意魔女的玩家，实际主要命中预备魔女）。
- 随机 `random value 0..100` 写入 `weaponDropProb`，`weaponDropProb >= witchProg` 时调用 `weapon_drop.mcfunction`：向主手位置 `~ ~1.75 ~0.32` 召唤 `PickupDelay:300` 的掉落物并清空主手，给 `night_vision 2 0`、`speed 1 1`，并清除 nnk_rifle 的再给予计划。
```

## 损坏与修补

- 武器有耐久，攻击时按原版规则消耗，耐久耗尽后物品损坏消失。当前 30 种武器全部有耐久条。
- 万用修补剂可以对主手或副手的物品使用，按比例回补耐久；它还能修复另一手持有的物品的一半耐久，移除其易碎附魔并为其附魔脆弱 I。
- 修补时可能被判为「损伤过重」或「需要特殊道具修复」（可被放大镜调查的物品），没有耐久条的物品判为「无法修复」。
- 每局重置会清掉场景里所有武器模型，并把玩家的武器点数与脱手相关计数归零。

```dev
- 武器带 `minecraft:damage: 0` 与 `max_damage` 组件；当前不再有缺少 `max_damage` 的武器。
- 修补：万用修补剂 `props_tiroaw/function/give/common/purple/repair_agent.mcfunction`；效果在 `props_tiroaw/function/effection/repair_agent/`。
- 重置：`manosaba:weapon/weapon_reset.mcfunction` 清除全部 `weapon_display` 展示实体，`manosaba:weapon/player_reset.mcfunction` 把玩家 `weaponCost` 与 `weaponDropProb` 归零。
- 武器场景说明：`datapacks/manosaba/data/manosaba/function/weapon/weapon.md`；点位与数量：`.../weapon/main/summon/`、`.../weapon/main/assign/assign_main.mcfunction`；拾取判定：`.../weapon/api/`；脱手：`.../weapon/main/use_limit/`。
```

## beta 2.5.0 pre 1.5 调整核对

以下逐项对照更新日志与当前源码：

- 妖刀：日志称使用冷却由 2 s 改为 0.3 s，并新增使用后 1 s 速度 II。当前物品组件的使用冷却为 0.2 s，物品说明也写 0.2 s；当前妖刀的主动调用链中没有找到给予速度 II 的效果，物品说明也未写该条。两项均以当前源码为准，是否在后续版本再次调整待确认。
- 西洋长剑：日志称修复部分刷新点只需 3 点即可拾取。当前所有西洋长剑点位的所需点数均为 5，未见 3 点的情况。最大耐久为 15；成功突刺攻击后获得 2 s 生命恢复 III，当前源码的突刺命中处理确实给予该效果。
- 配剑：日志称每次格挡只消耗 1 点耐久，低于 1 点的伤害不消耗耐久。当前源码的格挡耐久设置为每次消耗 1 点、伤害不高于 1 点时不消耗，与说明一致。
- 弩枪：日志称使用冷却 5 s → 1 s、耐久 5 → 7，并补全最大耐久说明。当前物品说明与组件为冷却 2.0 s、最大耐久 8、远程伤害 16.0；说明已写「最大耐久：8」。pre 1.5 之后应还有改动。
- 附火：日志称每级额外火焰伤害 50% → 25%。当前附火伤害计算以 0.25 倍已造成伤害为基数，再乘附魔等级，与说明「25%×附魔等级×造成的伤害」一致。
- 天启：日志称每级消耗魔力 4 → 2。当前天启的攻击处理连续两次扣除等同于当前天启等级的魔力值，即 2×等级，与说明一致。
- 脆弱：日志称修复部分物品附魔不生效及附魔后不耗耐久。当前脆弱处理按每级 -0.1 调整物品耐久，即额外消耗 10%×等级耐久；是否仍有边界问题未做运行验证。
- 血宴：日志称小幅提升结算倍率。当前血宴结算以血宴等级平方 ×4 × 流血强度计算后再按流血等级除以 30／15／8／4，并封顶为对方最大生命值的 70%。旧倍率未在源码保留，无法由当前快照比较提升幅度。
- 其余“武器数值大幅度调整”无逐项旧值可对；本页数值均为 beta 2.5.0 当前快照值。

```dev
- 对照来源：`datapacks/manosaba/更新日志2.5+.txt` 的 beta 2.5.0-pre 1.5「武器机制调整」「附魔调整」「附魔：附火／天启／脆弱」。
- 妖刀：`props/function/give/common/bleed_katana/bleed_katana.mcfunction` 的 `use_cooldown.seconds:0.2`；主动链 `props:asks/common/bleed_katana_ask` → `props:effection/common/bleed_katana/bleed_katana_modifier`，全文无 `speed` 效果。
- 西洋长剑：`manosaba/function/weapon/main/summon/rapier/rapier*.mcfunction` 的 `data.cost` 均为 5；`props_skadi/function/effection/common/rapier/rapier_lunge_hit.mcfunction` 第 9 行 `effect give @s regeneration 2 2 false`。
- 弩枪：`props_skadi/function/give/common/blue/crossbow.mcfunction` 的 `use_cooldown.seconds:2`、`max_damage=8`。
- 附火：`enchantment_skadi/function/ablaze/ablaze_damage_calculate.mcfunction` 的 `damage float 0.25`；`ablaze_scald.mcfunction` 为 `damage @s 0.5 in_fire`（引导函数文本写 1 点，与实际代码及 advancement 描述 0.5 点不一致，以代码 0.5 点为准）。
- 天启：`enchantment_skadi/function/apocalypse/apocalypse_attacker.mcfunction` 前两行两次 `scoreboard players operation @s MP -= @s apocalypse_level`。
- 脆弱：`enchantment_skadi/function/vulnerable/vulnerable_attacker.mcfunction` 存 `-0.1`，由 `vulnerable_macro.mcfunction` 调 `set_damage damage:$(level),add:1b`。
- 血宴：`enchantment_lamiris/function/blood_feast/bleed_settleup.mcfunction`：`BloodFeastDamage = level^2`，乘 4，乘 `bleed_stat`，按 `bleed_degree` 1/2/3/4 分别除 30/15/8/4，再与 `BleedHealth = max_health*70` 比较取小。
```
