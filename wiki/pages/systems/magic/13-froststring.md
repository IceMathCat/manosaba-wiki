# 霜弦使（魔法 13）

霜弦使以冲刺凝造「清凌绝弦」，用冰弓射出「霜镝」，并通过『雪祝』为箭矢附加落点效果。拥有通常术「凝弧」、联携术「雪祝」、解放术「霜舞」。

| 项目 | 内容 |
|---|---|
| 编号 | 13 |
| 角色 | 霜弦使 |
| 通常术 | 凝弧 |
| 联携术 | 雪祝 |
| 解放术 | 霜舞 |
| 解锁条件 | 魔女化进度达到 70 后右键解锁 |

## 通常术：凝弧

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 30 MP |
| 冷却 | 60 s 基础；冰弓消失时开始计算，按魔女化进度每 10% 减少 3 s |
| 效果 | 向前冲刺，落地时凝造「清凌绝弦」，持续 30 s |

机制：

- 施放后向视线方向冲刺，落地时在通常术槽位凝造冰弓「清凌绝弦」，通常术槽位在 30 s 内显示为该弓。
- 冰弓持续 30 s 后消失，通常术恢复可用并开始冷却；因此冷却从冰弓消失时起算，而非从施放时起算。
- 实际冷却为 60 − 3 × floor(魔女化进度 ÷ 10) s，最低 30 s：魔女化进度 0 至 9 时为 60 s，90 至 100 时为 33 至 30 s。
- 冰弓存在期间不能再次施放凝弧。

```dev
- 技能说明：`datapacks/manosaba/data/magic/function/give/13/magic_a.mcfunction`。`magic_properties` 中 13 的 `cd1:0, cd1d:-1, dmp1:30` 为占位；有效冷却在 `bowsus_over.mcfunction` 写入。
- 入口：`datapacks/manosaba/data/magic/function/effection/13/a/magic_a_main.mcfunction`、`onground_test.mcfunction`、`onground_over.mcfunction`、`bowsus_loop.mcfunction`、`bowsus_over.mcfunction`。
- `magic_a_main` 加 `m13_a_displacement`、`fbd_skill_api`，4 tick 后开始每 tick 检查落地；本地动量参数为 `api:explosion_motion/local_motion_core {x:0,y:0.25,z:0.7}`。`onground_over` 清位移、写 `m13_bowT=0`、调用 `give/13/bow/bow_give` 与 `bowsus_loop`。
- `bowsus_loop` 每秒给 `m13_bowT<=29` 的玩家加 1，并通过 `sustime_get` 重写冰弓（`damage=bowT`，`max_damage=30`）；达到 30 时调用 `bowsus_over`。
- `bowsus_over` 写 `cd1 = 60 − 3 × floor(witchProg ÷ 10)`（先乘 3 再相减，最低 30 s），`cd1d=0`，重置 `m13_bowT=0`、`m13_multi=0`，若 `m13_bstat` 为 1..4 则调用 `b_over`，最后重给通常术物品。
```

## 联携术：雪祝

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 首次进入雪祝 40 MP；已处于雪祝时切换效果不再消耗 |
| 冷却 | 90 s，自冰弓消失、雪祝状态结束时开始计算 |
| 持续时间 | 持续到本次冰弓状态结束，最长 30 s |
| 效果 | 进入雪祝状态并选择箭矢特效；状态内再次使用可依次切换四种效果 |

机制：

- 只能在冰弓存在期间使用；否则提示「当前未处于通常术状态，无法施法」。施放时需要当前可用魔力达到 40 MP，进入「霜雨」状态并扣除 40 MP。
- 已处于雪祝状态时，每次使用按「霜雨」→「雪盲」→「风行」→「华散」→「霜雨」的顺序切换，不再次扣除魔力。
- 雪祝状态随本次冰弓消失而结束，随后重置状态并进入 90 s 冷却。冰弓存在 30 s，所以完整持续时状态结束后再过 90 s 才能再次启动雪祝。
- 状态生效期间由冰弓射出的箭矢在发射时记录当前雪祝类型，落地时触发对应效果。雪祝结束后待处理的箭矢效果仍会按已记录的类型结算。
- 各类型效果如下。表中「强化」指霜舞滞空期间赋予的强化，详见解放术与固有被动。

| 序号 | 名称 | 基础效果 | 霜舞强化 |
|---|---|---|---|
| 1 | 霜雨 | 在箭矢落地处生成持续 4 s 的霜雨，对其中目标造成弹射物伤害与缓慢 | 落地时先产生一次寒霜冲击，再生成霜雨 |
| 2 | 雪盲 | 落地 0.75 s 后闪光，致盲目视闪光的其他玩家 | 取消延迟，落地即闪光 |
| 3 | 风行 | 落地 1 s 后使周围 4 格内玩家获得速度 II 3 s | 速度提升为速度 III 3 s，并额外获得伤害吸收 V 5 s |
| 4 | 华散 | 立即对周围 4 格内其他玩家造成虚弱 II 5 s 与 3 点低温伤害 | 伤害提升为 4 点，并眩晕命中的其他玩家 21 tick |

各类型明细：

- **霜雨**：落点生成一个持续 80 tick 的霜雨区域，每 2 tick 以落点为中心旋转 10 度并生成两枚下落的寒冰箭矢。箭矢从落点周围半径 6 格、最小间距 2 格的位置上方落下，带有寒冰外观；每个结算时刻对区域附近 3 格内的其他玩家施加缓慢 II 3 s。「弹射物伤害」由这些箭矢按原版弹射物结算，源码未另写固定伤害值，具体数值待确认。
- **霜雨强化**：箭矢落地当刻，对落点 5 格内的其他玩家施加缓慢 II 5 s 并造成 3 点低温伤害，同时基础霜雨仍会生成。
- **雪盲**：落地 15 tick（0.75 s）后闪光；对落点 12 格内、视线能看到闪光的其他玩家施加失明 I 7 s、黑暗 I 7 s、缓慢 I 5 s、虚弱 II 7 s。施术者自身不受影响，墙体等遮挡会阻止闪光生效。
- **雪盲强化**：省去 15 tick 延迟，落地当刻即执行上述闪光与致盲。
- **风行**：落地 20 tick（1 s）后，对落点 4 格内的全部玩家（包括施术者）施加速度 II 3 s。
- **风行强化**：改为速度 III 3 s，并额外施加伤害吸收 V 5 s。
- **华散**：落地当刻，对落点 4 格内的其他玩家施加虚弱 II 5 s，并造成 3 点低温伤害。施术者不自伤。
- **华散强化**：虚弱仍为 II 5 s，低温伤害提高到 4 点，并额外眩晕命中的玩家 21 tick（约 1.05 s）。技能说明写眩晕 3 s，与源码的 21 tick 不一致，以源码为准，说明数值待确认。

```dev
- 技能说明：`datapacks/manosaba/data/magic/function/give/13/magic_b.mcfunction`。`magic_properties` 中 13 的 `cd2:0, cd2d:-1, dmp2:0` 为占位；有效消耗与冷却在 `b_start.mcfunction`、`b_over.mcfunction` 中写入。
- 入口：`datapacks/manosaba/data/magic/function/effection/13/b/magic_b_main.mcfunction`、`b_start.mcfunction`、`b_switch.mcfunction`、`b_over.mcfunction`；标题与提示在 `title/1_ice_rain.mcfunction`、`2_flash.mcfunction`、`3_speed.mcfunction`、`4_boom.mcfunction`。
- `magic_b_main`：若 `m13_bstat=0`，要求 `MP + dMP >= 40`，否则 `fail/mp_insufficient`；若 `m13_bowT` 不在 1.. 则 `fail/unbowing`。`b_start` 执行 `dMP -= 40` 并写 `m13_bstat=1`。状态 1..4 时 `b_switch` 令 1→2→3→4→1，不再收费。`b_over` 写 `m13_bstat=0, cd2=90, cd2d=0`，由 `bowsus_over` 在冰弓结束时调用。
- 箭矢标记：冰弓附魔回调 `datapacks/manosaba/data/enchantment_myc/function/m13/spectral_eff_clear.mcfunction` 给 `spectral_arrow` 加 `m13_arrow` 并按 `m13_bstat` 加 `m13_enchant1..4`，若 `m13_levi>=1` 再加 `m13_enhanced`；落地时 `enchantment_myc:m13/enchant_eff_assign` 按标签转至 `eff/1..4/main`。
- 霜雨：`eff/1/main` 召唤 `m13_a1` 盔甲架并写 `m13_a1T=80`，`loop.mcfunction` 每 2 tick 调用 `loop_eff`（减 1、旋转 10 度、生成两枚 `m13_a1_rain` 箭矢、经 `spread_macro` 散布到半径 6 最小间距 2、上移 6 格并写 `Motion:[0,-0.75,0]`）；每次给 3 格内非 13 玩家 `slowness 3 1`。`enhanced_eff` 在 5 格内给 `slowness 5 1 true` 并调用 `damage_cast`（`3 damage:passcd_freeze`）。箭矢伤害未在源码中另行指定。
- 雪盲：`eff/2/main` 写箭矢 `alive=15`，`alive_timer` 每 tick 减 1，归零后调用 `arrow_eff`；`enhanced_eff` 写 `alive=1`，紧接着的第一次 `alive_timer` 即归零并触发。`arrow_eff` 对 12 格内玩家运行 `angle_test`、`block_test`，`looking_interaction` 通过后加 `m13_flash_success` 再调用 `blind_eff`（13 返回；否则标题与音效、`darkness 7 0, blindness 7 0, slowness 5 0, weakness 7 1`）。
- 风行：`eff/3/main` 写 `alive=20`，1 s 后 `arrow_eff`；基础对所有 4 格内存活就绪玩家 `speed 3 1`；强化再给 `speed 3 2` 与 `absorption 5 4`。
- 华散：`eff/4/main` 立即对 4 格内非 13 玩家 `weakness 5 1`；强化时先 `stun_blockchant_api {tick:21}`，基础/强化再分别调用 `damage_cast`（3 点）/`enhanced_cast`（4 点）`damage:passcd_freeze`，施术者取最近 `MagicSort=13`。说明写眩晕 3 s 与 21 tick 不符。
```

## 解放术：霜舞

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 35 MP |
| 冷却 | 60 s |
| 效果 | 向后高跃滞空；存在冰弓时为其附加按魔女化进度分级的「多重射术」附魔，并强化滞空期间射出的雪祝箭矢 |

机制：

- 施放后立即向后上方跃起并获得缓降，进入滞空状态。表现上附带持续 3 s 的缓降效果与安全坠落距离修正。
- 若施放时持有冰弓，为冰弓附加一次性「多重射术」附魔；附魔等级由施放时的魔女化进度决定：

| 魔女化进度 | 附魔等级 |
|---|---|
| 0 至 80 | 多重射术 I |
| 81 至 90 | 多重射术 II |
| 91 至 100 | 多重射术 III |

- 「多重射术」会随等级提高额外弹射物数量与散布：I 级额外增加 2 枚弹射物与 6 点散布，II 级为 4 枚与 12 点，III 级为 6 枚与 18 点。
- 附魔与滞空强化只在本次腾空期间保留；落地后约 5 tick 内清除多重射术附魔并结束强化。若未持有冰弓，仍会跃起并进入滞空，之后在滞空期间凝造的冰弓可在后续刷新时获得多重射术。
- 滞空状态存在期间，由冰弓射出的雪祝箭矢获得强化；强化效果见联携术各类型。强化判定按箭矢发射时是否仍处于滞空状态决定。

```dev
- 技能说明：`datapacks/manosaba/data/magic/function/give/13/magic_c.mcfunction`；`magic_properties` 中 13 的 `cd3:60, cd3d:0, dmp3:35` 与说明一致。
- 入口：`datapacks/manosaba/data/magic/function/effection/13/c/magic_c_main.mcfunction`、`enchant_cast.mcfunction`、`onground_test.mcfunction`、`levi_over.mcfunction`；附魔定义：`datapacks/manosaba/data/enchantment_myc/enchantment/m13/multishot.json`。
- `magic_c_main`：`local_motion_core {x:0,y:0.7,z:-0.5}`，`effect give @s slow_falling 3 255 true`，写 `m13_levi=5`、加 `safe_fall_distance +999` 属性修饰，`m13_multi=1`；若 `m13_bowT>=1` 调用 `enchant_cast`；3 tick 后开始 `onground_test`。
- `enchant_cast` 按 `witchProg` 写 `enchantment_myc:m13/multishot`：`..80→1`、`81..90→2`、`91..→3`。`bow_cast` 在每秒刷新冰弓时若 `m13_multi=1` 重新设置该附魔。
- 多重射术 JSON：`projectile_count` 为 add 线性值，基础 2.0、每级 +2.0；`projectile_spread` 为 add 线性值，基础 6.0、每级 +6.0；最大等级 3。对应的游戏内名称为「多重射术」，技能说明写作「多重射击」。
- 滞空：`onground_test` 每 tick 对 `m13_levi>=1` 且满足 `on_ground` 的玩家减 1；当 `m13_levi<=0` 时调用 `levi_over`（清 `m13_levi`、`m13_multi`，把多重射术等级设为 0，移除安全坠落属性）。初始为 5，因此落地后需 5 次检测才结束；首次检测在施放 3 tick 后开始。
- 强化的箭矢判定在 `enchantment_myc:m13/spectral_eff_clear`：发射时若对应玩家 `m13_levi>=1`，给箭矢加 `m13_enhanced`。
```

## 固有被动：霜莹雪烁

- 凝弧凝造的冰弓「清凌绝弦」占据通常术槽位，最大耐久 30，使用冷却 1.5 s。游戏内标注为「独特远程」，攻击显示为「3.0 ~ 5.0」，攻速间隔 1.5 s。
- 冰弓自带附魔「皓雪箭术 I」：箭矢可穿透 10 个目标，弹射物伤害降低 1.3，命中玩家后对其施加缓慢 II 3 s 与缓降 II 3 s。箭矢自身伤害因此低于普通弓。
- 每 30 s 获得一支「霜镝」，最多积攒 5 支；初始获得倒计时为 30 s。若已达 5 支，倒计时到点后不会继续增加，但重新开始 30 s 倒计时。
- 「霜镝」是烈毒箭外观的箭矢道具，最大堆叠 5，说明为「由魔法所凝造出的冰霜箭，貌似亦能够作为特定魔力的载体」「似乎只会被特定的武器消耗...」。由「清凌绝弦」射出箭矢时，若霜镝数量大于 0 则消耗一支并刷新道具堆叠。
- 只有由冰弓射出的霜镝会参与雪祝落点效果与霜舞强化判定；普通箭矢不带这些后续效果。

```dev
- 冰弓给予与刷新：`datapacks/manosaba/data/magic/function/give/13/bow/bow_give.mcfunction`、`bow_cast.mcfunction`、`sustime_get.mcfunction`。物品为 `bow`，`item_model="magics:m13_bow"`，`max_damage=30`，`enchantments={"enchantment_myc:m13/snow_archery":1}`，`use_cooldown={seconds:1.5,cooldown_group:"magic:m13_bow"}`。每个 `bowsus_loop` 周期用 `damage=bowT` 重写。
- 皓雪箭术：`datapacks/manosaba/data/enchantment_myc/enchantment/m13/snow_archery.json`。`item_damage` 设为 0，`projectile_piercing` +10，`damage` -1.3（条件为攻击者属于箭头标签），`projectile_spawned` 运行 `enchantment_myc:m13/spectral_eff_clear`，`post_attack` 对受害者运行 `basic_victim_effect`（`slowness 3 1`、`slow_falling 3 1`）。
- 霜镝计时：`datapacks/manosaba/data/magic/function/effection/13/loop/magic_loop_start.mcfunction` 写 `m13_arrowCD=30`；每秒 `passive_loop_1sec` 对 13 玩家调用 `passive/arrowcd_timer.mcfunction`，正数时减 1，到 0 调用 `arrowc_add.mcfunction`：`m13_arrowC<5` 时加 1，重置 `m13_arrowCD=30`，播放音效粒子并调用 `give/13/arrow/arrowc_get.mcfunction`。
- 道具堆叠：`give/13/arrow/arrow_cast.mcfunction` 用 `item replace entity @s container.34 with spectral_arrow[...]` 写入，数量为 `m13_arrowC`，`max_stack_size=5`，`item_model="magics:m13_arrow"`，带 `intangible_projectile={}` 与 `enchantment_glint_override=1b`。
- 消耗：`spectral_eff_clear` 在箭矢生成时对 13 玩家执行：若 `m13_arrowC>=1` 则减 1，随后调用 `arrowc_get` 刷新堆叠；给箭矢加 `m13_arrow` 并启动 `track_ptc/basic_ptc_loop`。
```
