# 歌者（魔法 6）

歌者的魔法以「协唱契约」与「同调度」为核心：通常术「二重唱」寻找共演对象，联携术「咏叹调」回复对象魔力并积累同调度，解放术「安魂曲」把积累的同调度转化为伤害与眩晕。角色名栏为空，属性表中的角色名为歌者。通常术与联携术在分配魔法时取得，解放术需魔女化达到 70 后右键解锁槽位。

| 项目 | 内容 |
|---|---|
| 编号 | 6 |
| 角色 | 歌者 |
| 通常术 | 二重唱 |
| 联携术 | 咏叹调 |
| 解放术 | 安魂曲 |
| 解锁条件 | 魔女化达到 70 后右键解锁槽位（成功时标记为已解锁） |

## 通常术：二重唱

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 20 MP |
| 冷却 | 30 s；没有目标或对方拒绝时改为 2 s 或 3 s 并返还消耗 |
| 吟唱 | 无 |
| 效果 | 向前方最近的玩家发出共演邀请，对方接受后缔结「协唱契约」 |

邀请与契约：

- 直接使用时，向正前方约 2 至 3 格内最近的、尚未处于契约的存活非歌者玩家发出邀请。没有符合条件的目标时返还 20 MP，冷却变为 2 s，并提示「周围没有符合条件的目标」。
- 被邀请者收到可点击的「接受」「拒绝」选项，邀请保留 400 tick（20 s）。
- 接受后双方进入契约状态，聊天栏提示「契约缔结成功」。拒绝或超时视为未接受，返还 20 MP，歌者的通常术冷却变为 3 s。
- 已缔结契约时，潜行状态下再次使用二重唱会直接切断当前契约并通知双方，不进入邀请流程。这次施放消耗的 20 MP 不返还，歌者的通常术冷却变为 5 s。
- 同一时间只保留一份契约。契约对象远离歌者时，契约会在累计 15 次每秒判定后自动失效；失效后歌者的通常术冷却变为 5 s。
- 源码中距离判定为：对象每秒检查时，30 格内没有存活的歌者则计数加 1；回到范围内不会把已累计的计数清零，累计到 15 即解除。

固有被动「协唱」：

- 契约对象每成功施放一次魔法，若其 8 格内存在存活的歌者，则把对象当时待结算的 MP 消耗折半，由歌者承担一半。
- 对象待结算的魔力先除以 2；这一半记到契约对象的「同调度」上，同时加到歌者的待结算魔力，对象的本次 MP 支出相应减少。
- 「同调度」记在契约对象名下，上限 500。距离断契不会清空它；单局内不会归零，只有安魂曲结算时清零。
- 歌者的自然回复翻倍：正常自然回复判定时歌者额外获得 1 点待结算魔力，随后再转为 1 点 MP。源码只按歌者身份判定，不要求已有契约或处于 8 格内；若歌者正欠有待结算的消耗，这 1 点会先抵消欠账。

```dev
- 给予与 lore：`datapacks/manosaba/data/magic/function/give/6/magic_a.mcfunction`；属性表编号 6：`cd1 30, dmp1 20, unlock_value 70`。
- 入口：`magic:effection/6/a/magic_a_main`。若潜行，则对 `@a[ready=1,dead=0,m6_connect_stat=1]` 执行 `passive/m6_disconnect` 并返回；否则 `at @s positioned ^ ^ ^2 as @p[ready=1,dead=0,m6_connect_stat=0,distance=..3] unless MagicSort=6 at @s run connect_ask`；未找到目标则落入 `magic_a_return`。
- `magic_a_return`：`function magic:api/mp/return/mp_return_api {sort:1}`，`cd1 2`，动作栏提示无目标。`connect_ask`：`scoreboard players enable @s m6_accept`、`m6_accept 0`、`m6_acceptT 400`，给目标发送带 `/trigger m6_accept set 1` 与 `set -1` 的 tellraw，随后调用 `connect_check`。
- `connect_check` 每 tick：`m6_acceptT>=1` 且 `m6_accept!=0` 时调用 `ask/connect_assign`；`m6_acceptT==1` 时调用 `ask/connect_deny`；随后 `m6_acceptT -1`。`connect_accept` 先把全体 `m6_connect_stat 0`，再给目标与最近的歌者各设 1。`connect_deny`：`cd1 3`，`mp_return_api {sort:1}`；超时走同一函数。
- `passive/m6_disconnect`：tellraw 告知全体 `m6_connect_stat=1` 的玩家，若 `MagicSort=6` 则 `cd1 5`，然后清 `m6_connect_stat`、`m6_disconnectT`、`m6_accept`、`m6_acceptT`。
- `passive_loop_1sec`：对 `m6_connect_stat=1` 的非歌者存活玩家，若 30 格内没有存活歌者则 `m6_disconnectT +1`；该分数只在此函数加、在 `m6_disconnect` 与 `player_reset` 清零。`m6_disconnectT=15` 时对全体契约参与者调用 `m6_disconnect`。
- MP 分摊：`magic:api/use_magic/use_magic_trigger` 首段对 `unless MagicSort=6` 且 `m6_connect_stat=1`、8 格内有存活歌者的施法者调用 `effection/6/passive/m6_mp_share`。`m6_share = @s dMP / 2`；`@s MP -= share`；最近的歌者 `dMP += share`；`@s m6_frequency -= share`，超过 500 时置 500。调用位置在 `magic_cost` 检查通过之后、恢复 MP 之前，对象在此后用 `MP -= dMP` 恢复账面 MP，因此净支出为扣除歌者分摊后的一半。
- 歌者额外回复：`manosaba:framework/players/mp/regeneration_eff` 在通用 `MP +1` 之后，对 `MagicSort=6,canMPRegen=1,tag=!Magic_prohibition` 再执行 `dMP +1`。自然回复由 `framework/players/mp/regeneration` 每 40 tick 调度一次，条件是 `MP < MPmax`。
```

## 联携术：咏叹调

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 40 MP |
| 冷却 | 60 s |
| 吟唱 | 0.5 s |
| 效果 | 吟唱后在 8 格内演唱，回复范围内契约对象的 MP 并增加同调度；同时随机确定一种基调影响周围 |

回复与同调度：

- 吟唱结束后，若契约对象在施法者 8 格内且存活，回复其 20 加「同调度除以 10 后向下取整」点 MP。同调度为 250 时回复 45 MP，为 500 时回复 70 MP。
- 回复量先加到对象的待结算魔力，随后每 tick 转入 1 点实际 MP。对象的同调度同步增加相同数值，上限 500。
- 同调度为 0 时，源码读取同调度的条件要求该数值至少为 1，此时回复与后续基调的计算表现待确认。

四种基调（每次演唱随机一种）：

| 基调 | 作用对象 | 普通效果 | 同调度达到 251 及以上的强化效果 |
|---|---|---|---|
| Cantabile（如歌咏叹） | 8 格内除歌者与契约对象外的存活玩家 | 缓慢 I、缓降 I | 缓慢 II、缓降 I |
| Portamento（长腔咏叹） | 同上 | 虚弱 I、挖掘疲劳 II | 虚弱 II、挖掘疲劳 III |
| Bravura（炫技咏叹） | 8 格内的歌者与契约对象 | 生命回复 I、伤害吸收 II | 生命回复 II、伤害吸收 II |
| Parlante（说白咏叹） | 8 格内的歌者与契约对象 | 速度 I、跳跃提升 I | 速度 II、跳跃提升 I |

- 每次的基调在施放时随机确定，效果持续时间为「同调度除以 50 后向下取整再加 5」秒，即 5 至 15 s。
- 计算顺序为先用回复前的同调度算出回复量，把回复量加到对象同调度后再计算持续时间并判定是否达到 251 强化。因此本次回复可能把同调度推过 251，使本次基调立刻变为强化版。
- 演唱时对周围 8 格内全部存活玩家播放对应基调的字幕。咏叹调冷却就绪时手持，可在动作栏看到本次预定的基调与契约对象的当前同调度。
- 没有契约时，歌者只为自己的施法临时标记契约状态：Bravura 与 Parlante 只作用于歌者自身；Cantabile 与 Portamento 作用于附近除歌者外的其他存活玩家。此时没有契约对象可回复 MP。

```dev
- 入口：`magic:effection/6/b/magic_b_main` 仅调用 `magic:api/chant/magic_chant_api {tick:10,slot:b}`；全部结算在 `magic_b_chantover`。属性表编号 6：`cd2 60, dmp2 40`。
- `magic_b_chantover`：若歌者 `m6_connect_stat!=1`，加临时的 tag `m6_temp_stat` 并把歌者自己的 `m6_connect_stat` 设为 1，末尾恢复为 0 并移除 tag。
- 回复量：`m6_mp_regen(dMP) = @p[scores={ready=1,dead=0,m6_frequency=1..}] m6_frequency / 10 + 20`，结果存入 `magic:data m6.regen_dmp`。对 `@a[ready=1,dead=0,m6_connect_stat=1,distance=..8] unless MagicSort=6 at @s run connect_mp_regen`：`dMP += N`、`m6_frequency += N`，到 500 即封顶；每 tick 经 `mp_change_loop` 转 1 MP。
- 时长：`m6_time = @p[...m6_frequency=1..] m6_frequency / 50 + 5`，以秒作为 `effect give` 的持续时间写入 `magic:data m6.time`。此计算位于 `connect_mp_regen` 之后。
- 基调掷骰：`execute unless score @s m6_style matches -2147483648..2147483647 store result score @s m6_style run random value 1..4`；结尾再次 `random value 1..4` 预掷下一次。`api/pointer/6/magicb_pointer` 读取 `m6_style` 与 `@p[...m6_connect_stat=1,m6_frequency=1..]` 的分数。
- Cantabile / Portamento：对 `@a[ready=1,dead=0,distance=..8] unless score @s m6_connect_stat matches 1` 执行；Cantabile 普通 `slowness $(time) 0, slow_falling $(time) 0`，强化 `slowness $(time) 1, slow_falling $(time) 0`。Portamento 普通 `weakness $(time) 0, mining_fatigue $(time) 1`，强化 `weakness $(time) 1, mining_fatigue $(time) 2`。强化入口为各函数内 `if entity @p[scores={ready=1,dead=0,m6_frequency=251..}]`。
- Bravura / Parlante：对 `@a[ready=1,dead=0,m6_connect_stat=1,distance=..8]` 执行；Bravura 普通 `regeneration $(time) 0, absorption $(time) 1`，强化 `regeneration $(time) 1, absorption $(time) 1`。Parlante 普通 `speed $(time) 0, jump_boost $(time) 0`，强化 `speed $(time) 1, jump_boost $(time) 0`。
- 给予：`give/6/magic_b.mcfunction`。
```

## 解放术：安魂曲

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 20 MP |
| 冷却 | 150 s；没有契约对象时改为 2 s 并返还消耗 |
| 吟唱 | 1.0 s |
| 效果 | 短暂吟唱后诅咒契约对象，按同调度造成伤害与眩晕，并清空其同调度 |

结算：

- 起手时若没有处于契约状态的玩家，返还 20 MP，冷却变为 2 s，并提示「周围没有符合条件的目标」。
- 吟唱 1 s 后，读取契约对象的同调度 F。若 F 不小于 1，则对其造成「F 乘 6 除以 100 后向下取整」点伤害并施加眩晕，伤害归属歌者。
- 眩晕 tick 数为「F 除以 50 后向下取整，再乘以 20」。F 为 100 时造成 6 点伤害、眩晕 40 tick（2 s）；F 为 250 时造成 15 点伤害、眩晕 100 tick（5 s）；F 为 500 时造成 30 点伤害、眩晕 200 tick（10 s）。
- 结算后对象的同调度清零，需重新通过协唱或咏叹调积累。F 低于 50 时眩晕为 0 tick；F 低于 17 时伤害取整为 0。
- 同调度为 0 时不会执行到有效目标，本次不结算伤害与眩晕，冷却仍会进入 150 s，待确认是否为预期。
- 解放术冷却就绪时手持，动作栏会显示当前契约对象的同调度具体数值。

与物品 lore 的差异，均待确认：

- lore 称「切断同其的契约」。当前源码的安魂曲相关函数只清零对象的同调度，没有清除任何一方的契约状态。施放后契约关系仍保留，双方仍视为契约参与者。
- lore 称施法时周围 8 m 内具有同调度的对象会获得缓慢与缓降。安魂曲相关源码内未找到施加减速或缓降的语句，目前只实现上述单目标伤害、眩晕与清零。

```dev
- 入口：`magic:effection/6/c/magic_c_main`。`execute at @s as @a[scores={ready=1,dead=0,m6_connect_stat=1}] unless MagicSort=6 at @s as @p[MagicSort=6] run return run magic_chant_api {tick:20,slot:c}`；没有满足条件的目标时继续执行 `magic_c_return`。
- `magic_c_return`：`mp_return_api {sort:3}`（返还 `dmp3=20`）、`cd3 2`、提示无目标、`actionbar_block 10`。属性表编号 6：`cd3 150, dmp3 20, unlock_value 70`。
- `magic_c_chantover`：以 `m6_frequency=100`、`6`、`3`、`20` 做临时常量。先读 `@p[scores={ready=1,dead=0,m6_frequency=1..,m6_connect_stat=1}] m6_frequency`，乘 6 除 100 存入 `magic:data m6.frequency`（伤害量）；再除以 3 乘 20 存入 `magic:data m6.stunT`。随后对 `@p[scores={ready=1,dead=0,m6_frequency=1..,m6_connect_stat=1}]` 执行 `eff_macro`。
- `eff_macro`：把目标 `m6_frequency` 置 0；`damage @s $(frequency) out_of_world by @p[scores={ready=1,dead=0,MagicSort=6}]`；`beHurtT 100`；`manosaba:api/dead_reason/murder/murder_reason_api {type:1,num:4}`；`api:control_effect/stun/stun_api {tick:$(stunT)}`。`stun_api` 在目标已有更长 `stunT` 时不会缩短，否则写入新值，并禁用攻击、技能、移动与附加失明。
- 契约未被清除：全数据包中写入 `m6_connect_stat 0` 的只有 `passive/m6_disconnect`、`ask/connect_accept`（先清全体再加新契约）与 `player_reset`；`eff_macro` 只写 `m6_frequency 0`。`effection/6/c` 下也无 `slowness`、`slow_falling` 调用。
- 预览：`api/pointer/6/magicc_pointer` 在 `cd3` 就绪时由 `api/cd/display/cd3_display` 调用；先判断存在 `m6_frequency=1..` 的存活玩家，再显示 `@p[ready=1,dead=0,m6_connect_stat=1,m6_frequency=1..]` 的 `m6_frequency`。
- 给予：`give/6/magic_c.mcfunction`。
```
