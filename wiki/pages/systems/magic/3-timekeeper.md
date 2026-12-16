# 时司（魔法 3）

时司是朝仓时雨的魔法。她以短促的加速与闪避为起点，用锚点回溯位置，再借时间停滞领域限制范围内的其他玩家。

| 项目 | 内容 |
|---|---|
| 编号 | 3 |
| 角色 | 朝仓时雨 |
| 通常术 | 循流 |
| 联携术 | 溯流 |
| 解放术 | 滞流 |
| 解锁条件 | 魔女化达到 85 后右键解锁 |

## 通常术：循流

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 15 MP |
| 冷却 | 20 s |
| 施放 | 无吟唱 |

机制说明：

- 施放后获得 1 s 速度 VIII、1 s 抗性提升 I 与 4 s 反胃；约 0.35 s 后速度与抗性提升被提前清除，实际持续约 0.35 s。
- 施放后进入持续 0.5 s 的闪避状态（规则见「固有被动：闪避」）。
- 说明文本写「隐去身形并向移动方向快速移动一段距离」，但当前源码没有传送或位移语句，隐身效果语句也被注释；实际只有极短的速度提升。该差异待确认。

```dev
- 入口：`magic:api/ask/magic_a/magic_a.mcfunction` → `magic_cost.mcfunction`（`dmp1=15`，`cd1=20`、`cd1d=0`）→ `magic:effection/3/a/magic_a_main.mcfunction`。
- `magic_a_main.mcfunction`：`tag @s add m3_a_dodge_use`；`effect give @s speed 1 7 true`（速度 VIII，1 s）、`nausea 4 0 true`、`resistance 1 0 true`；`tag @s add m3_dodge`、`schedule clear magic3_dodge_end` 后 `schedule magic3_dodge_end 10t`；`m3_dodge_health = HPmax - HP`；`schedule a/magic_a_speed_end 7t`；蜂巢剪切与工作音效。
- `magic_a_main.mcfunction` 中 `# effect give @s invisibility 1 1 true` 与 `magic_a_speed_end.mcfunction` 中清除 `invisibility` 的行均被 `#` 注释；主函数及其余 a 目录没有 tp 或 velocity 语句。
- `a/magic_a_speed_end.mcfunction`：先对所有 `MagicSort=3` 玩家 `effect clear @s speed`；若 `manosaba:data` 的 `day=1` 且 `taskC=1..2` 则 `return fail`（此时保留抗性提升）；否则再 `effect clear @s resistance`。该分支只影响抗性提升是否提前清除，用途待确认。
```

## 联携术：溯流

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 30 MP |
| 冷却 | 45.5 s |
| 吟唱 | 0.5 s |

机制说明：

- 吟唱 0.5 s；吟唱期间处于闪避状态，并获得 1 s 抗性提升 I。
- 吟唱完成时获得 4 s 反胃，并回到约 5 s 前记录的位置。
- 位置每秒记录一次；传送目标是最旧的一枚记录点，实际回退约 4–5 s。刚获得魔法不足约 5 s 时可能没有可用的最旧记录点，此时传送不生效（待确认）。

```dev
- 入口：`magic:api/ask/magic_b/magic_b.mcfunction` → `magic_cost.mcfunction`（`dmp2=30`，`cd2=45`、`cd2d=5`，即 45.5 s）→ `magic:effection/3/b/magic_b_main.mcfunction`。
- `magic_b_main.mcfunction`：`tag @s add m3_b_dodge_use`、`tag @s add m3_dodge`、`schedule clear/schedule magic3_dodge_end 10t`、`m3_dodge_health = HPmax - HP`、`effect give @s resistance 1 0 true`、`magic_chant_api {tick:10,slot:b}`。
- `b/magic_b_chantover.mcfunction`：蜂巢音效；`nausea 4 0 true`；`tp @s @e[sort=nearest,limit=1,type=minecraft:marker,name="m3_ancher",scores={m3_ancher_times=5}]`；再次蜂巢音效。
- 锚点：`passive/magic3_ancher_loop_tick.mcfunction` 每 1 s（自排 `1s`）对所有 `MagicSort=3` 玩家执行 `magic3_ancher_loop.mcfunction`：在当前位置 `summon marker {CustomName:["m3_ancher"]}`；随后对所有 `m3_ancher` 的 `m3_ancher_times += 1`，并 `kill` `m3_ancher_times=6` 的标记。新标记初始为 1，`times=5` 的标记是约 4–5 s 前采样的位置，因此传送目标写作「约 5 s 前」，实际回退约 4–5 s。
- 若不存在 `times=5` 的标记（如获得魔法不足约 4 s 或标记被清除），`tp` 的目标选择器为空，传送不会发生；该边界情况待确认。
```

## 解放术：滞流

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 100 MP |
| 冷却 | 180 s |
| 吟唱 | 3 s |
| 领域范围 | 以施放位置为圆心，半径 12 格 |
| 领域持续 | 约 5 s |

机制说明：

- 吟唱 3 s。吟唱期间在施放位置先后出现两圈冲击波粒子，并在中途播放一次蓄力音效；这些效果只用于提醒附近玩家。
- 吟唱完成后，以施放时的位置为中心生成时间停滞领域，持续约 5 s。领域位置固定，不随施放者移动。
- 领域内除时司外的所有存活玩家在每次领域结算时被定身（每 0.25 s 重新判定一次）：无法移动、位置被锁定；无法使用魔法；正在进行的吟唱被打断；移动速度、攻击速度与重力下降，击退抗性提高。离开领域 12 格后，下一次结算即解除。
- 时司本人不受领域影响，可自由移动与施放。领域不造成伤害。
- 说明文本写「吟唱时范围内玩家将收到提示信息」；源码中提示语句被注释，当前只有粒子与音效，没有文字提示，待确认。

```dev
- 入口：`magic:api/ask/magic_c/magic_c.mcfunction` → `magic_cost.mcfunction`（`dmp3=100`，`cd3=180`、`cd3d=0`）→ `magic:effection/3/c/magic_c_main.mcfunction`。
- `magic_c_main.mcfunction`：`m3_clock_chant_times=0`；`magic_chant_api {tick:61,slot:c}`；调用 `c/magic_c_chant_warn_loop_tick.mcfunction`（每 tick 调 `magic_c_chant_warn_loop.mcfunction`）与 `api:particle_shock_wave/execute/core {storage:magic_3_c2}`。
- `magic_c_chant_warn_loop.mcfunction`：`m3_clock_chant_times += 1`；`20` 时调冲击波 core `{storage:magic_3_c2}`；`40` 时播放 `entity.warden.sonic_charge`；`50` 时调 core `{storage:magic_3_c1}`；`60..` 时 `schedule clear` 自身。显示「所处区域的时间即将停滞」的 `actionbar_block`、`title` 两行被 `#` 注释。
- `c/magic_c_chantover.mcfunction`：对所有 `MagicSort=3` 玩家在其位置 `summon minecraft:marker {CustomName:["m3_clock"]}`；调用 `magic_c_clock_loop_tick.mcfunction`。
- `magic_c_clock_loop_tick.mcfunction`：若有 `MagicSort=3,ready=1,dead=0` 的玩家则 `schedule ... 5t`；对所有 `m3_clock` marker 执行 `magic_c_clock_loop.mcfunction`。
- `magic_c_clock_loop.mcfunction`（@s 为 marker）：`m3_clock_times += 1`；清所有玩家的 `m3_clock_stop`；对 `@a` 执行 `magic_c_clock_loop_att_reset.mcfunction`（移除 `magics:m3_speed_stop`、`m3_gravity_stop`、`m3_attack_speed_stop`、`m3_knockback_resistance_stop`，置 `forbidSkill=0`、`blockChanting=0`）；给距 marker 12 格内 `ready=1,dead=0` 的玩家加 `m3_clock_stop`；对带该标签者执行 `magic_c_clock_loop_att.mcfunction`：`MagicSort=3` 直接 `return 0`，其余 `movement_speed -0.1`、`gravity -0.08`、`attack_speed -4`、`knockback_resistance +1`（均为 `add_value`），`forbidSkill=1`、`blockChanting=2`。
- `magic_c_clock_loop_particle.mcfunction` 生成四向 `enchant` 与 `dust_color_transition` 粒子并让 marker 旋转；`magic_c_clock_loop_tp_loop.mcfunction` 自排每 1 tick，对 `m3_clock_stop` 且 `MagicSort=..2` 或 `4..` 的玩家 `tp @s @s`；`m3_clock_times=20` 时清除 `magic_c_clock_loop_tick`、`magic_c_clock_loop_tp_loop` 的排程，对 `@a` 再执行一次 `att_reset`，并 `kill` marker。20 轮、每轮间隔 5 tick，共约 5 s。
```

## 固有被动：闪避

- 施放通常术「循流」或联携术「溯流」后，时司进入持续 0.5 s 的闪避状态；再次施放会重新计时。
- 闪避状态期间受到玩家造成的未被格挡伤害时触发：
  - 生命值回到本次施放该技能时的数值。
  - 获得 5 s 速度 II。
  - 使触发本次闪避的技能冷却清零：循流刷新通常术冷却，溯流刷新联携术冷却。每段闪避只会清零一次。
- 闪避状态在施放后 0.5 s 结束；触发闪避不会延长这 0.5 s，但同一窗口内再次受到玩家伤害仍会再次把生命值恢复到施放时的数值。
- 闪避的恢复量不随受击刷新：无论受到多少次伤害，基准都是施放技能时的已损生命值。

```dev
- 施放时：`a/magic_a_main.mcfunction` 与 `b/magic_b_main.mcfunction` 均给玩家 `tag m3_dodge`，并 `schedule clear` 后 `schedule passive/magic3_dodge_end 10t`；`magic3_dodge_end.mcfunction` 对所有 `MagicSort=3` 玩家移除 `m3_dodge`、`m3_a_dodge_use`、`m3_b_dodge_use`。
- 受击判定：`magic:advancement/player_attack_taken/player_attack_taken.json`（`entity_hurt_player`，`blocked=false`，伤害类型属于 `minecraft:is_player_attack`）的奖励函数 `passive/magic3_dodge_damage_taken.mcfunction`：为 `MagicSort=3` 的玩家加 `tag m3_dodge_damage_taken`，并 `schedule .../magic3_dodge_damage_taken_end 1t`；结束函数移除该标签。
- `passive/magic3_dodge_loop_tick.mcfunction` 每 1 tick 自排，只对带 `m3_dodge` 的 `MagicSort=3,ready=1,dead=0` 玩家调用 `magic3_dodge_loop.mcfunction`；后者在其带 `m3_dodge_damage_taken` 时执行 `passive/magic3_dodge.mcfunction`。因此只在 0.5 s 窗口内响应。
- `magic3_dodge.mcfunction`：`effect give @s instant_health 1 10 true`；`schedule passive/magic3_dodge_dmg_before 1t`；移除 `m3_dodge_damage_taken`；给 `speed 5 1 true`；若带 `m3_a_dodge_use` 则 `cd1=0`、`cd1d=0`；若带 `m3_b_dodge_use` 则 `cd2=0`、`cd2d=0`；粒子与音效；移除 `m3_a_dodge_use`、`m3_b_dodge_use`。
- `magic3_dodge_dmg_before.mcfunction` 用 `magic:data get.m3_dodge_health` 调用 `magic3_dodge_dmg.mcfunction` 的宏 `damage @s $(m3_dodge_health) minecraft:out_of_world`。`m3_dodge_health` 在施放时记录为 `HPmax - HP`，不随受击刷新；先回满再扣去该已损生命，净结果为施放时的生命值。
- 触发一次后 `m3_a_dodge_use`、`m3_b_dodge_use` 已被移除，因此同一窗口内的后续触发不再清零冷却。
```

## 说明与待确认

- 通常术循流：说明写隐身并位移，源码没有位移且隐身语句被注释；实际只有约 0.35 s 的速度 VIII 与抗性提升 I，以及 4 s 反胃。
- 溯流：说明写回到 5 s 前的位置；锚点每秒采样，传送目标实际是约 4–5 s 前的最旧记录点。
- 滞流：说明写吟唱时范围内玩家会收到提示；源码中文字提示被注释，当前仅有粒子与音效。
- 在特定剧情流程下，循流的抗性提升会被保留而不被提前清除；该分支的用途待确认。
