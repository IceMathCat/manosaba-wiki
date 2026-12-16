# 反演枢机（魔法 5）

佩塔莉娜的魔法，围绕重力方向做文章：用「反重力模式」升空，用「粒子模式」投射混乱气流，以「重力反转」生成大范围反重力场。通常术与联携术在分配魔法时取得，解放术需魔女化达到 60 后右键解锁槽位。物品 lore 正文将佩塔莉娜写作「洁尔佩塔」。

| 项目 | 内容 |
|---|---|
| 编号 | 5 |
| 角色 | 佩塔莉娜（反演枢机） |
| 通常术 | 反重力模式 |
| 联携术 | 粒子模式 |
| 解放术 | 重力反转 |
| 解锁条件 | 魔女化达到 60 后右键解锁槽位（成功时标记为已解锁） |

## 通常术：反重力模式

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 起手 1 MP；腾空时每 5 tick 再耗 1 MP（约 4 MP/s） |
| 冷却 | 属性表为 10 s；物品 lore 标为 2.0 s，二者不一致，待确认。主动关闭时源码设为 9.5 s |
| 吟唱 | 无 |
| 效果 | 切换型魔法。开启后进入反重力模式，可自由飞行，最长 15 s；再次使用可关闭 |

- 首次使用开启模式，再使用会关闭。关闭也要通过通常术的冷却检查，冷却未就绪时无法主动关闭。
- 开启后聊天栏显示「反重力模式开启」，关闭时提示关闭。
- 腾空时按住跳跃键上升，按住潜行键下降，松开移动键时垂直速度被持续衰减至近似悬停。在地面时按跳跃键起飞。
- 每次进入腾空状态后，每 5 tick 扣除 1 MP 并累计一次计时；累计 60 次（15 s）或 MP 不大于 1 时自动关闭。站在地面上的时间不计入 15 s，也不持续扣魔。
- 关闭时恢复重力、跳跃力与移动效率，并清除计时。主动关闭会把通常术冷却设为 9.5 s。

固有被动「缓冲」：

- 源码在分配该魔法时即把安全摔落距离基础值设为 1000，整个反演枢机持有期间生效，不限于处于反重力模式时。物品 lore 写「进入反重力模式后免疫摔落伤害」，实际覆盖范围更宽。

```dev
- 入口：`magic:effection/5/a/magic_a_main`。若已有 tag `magic5_a_on` 则调用 `magic_a_end` 关闭，否则输出提示、挂 tag、把 `jump_strength` 基础值设为 0，启动 `magic_a_tick`，5 tick 后启动 `magic_a_second`。
- 飞行判定：`magic_a_tick` 每 tick 对带 `magic5_a_on` 的存活玩家调用 `api:creaive_fly/judge`。`api:creaive_fly` 在跳跃键与潜行键间选择 `jump` / `sneck`，否则 `normal`，通过 `attribute gravity base set` 调整垂直运动；落地走 `land`（重力 0.08、跳跃 0.42、移动效率 0）。`jump` 在地面时调用 `fly_start`（重力 -0.1、移动效率 1）。
- 计时与耗魔：`magic_a_second` 每 5 tick 对带 `magic5_a_on` 且 `unless predicate manosaba:on_ground` 的玩家执行 `on_ground`。其中有 tag `effect_by_m5_domain` 时直接返回；否则 `MP -1`、`m5_timer +1`；`m5_timer>=60` 或 `MP<=1` 时 `magic_a_end`。
- 关闭：`magic_a_end` 移除 tag，恢复 `gravity 0.08`、`jump_strength 0.42`、`movement_efficiency 0.0`，清 `m5_timer`，设 `cd1 9`、`cd1d 5`，并清除 `magic_a_tick` 的调度。
- 摔落被动：`magic:effection/5/loop/magic_loop_start` 调用 `passive/fall_distance`，执行 `attribute @s safe_fall_distance base set 1000`。
- 数值来源：`magic_properties.mcfunction` 编号 5 的 `cd1 10, dmp1 1`；`unlock_value 60`。给予：`give/5/magic_a.mcfunction`。
```

## 联携术：粒子模式

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 30 MP |
| 冷却 | 1.5 s |
| 吟唱 | 1.0 s |
| 效果 | 短暂吟唱后向前发射一道空气流，命中或落地时对附近玩家造成伤害并施加混乱 |

- 吟唱 1 s 后，自眼前向前射出一枚气流弹，初速度约 0.2 格/tick，不受重力影响；箭矢本身不造成直接伤害。
- 当承载的核心脱离箭矢时，以其所在位置为落点。落点 3 格内所有未死亡的、非魔法使玩家各受到 1 点魔法伤害，并陷入 30 点计数的混乱。
- 混乱期间目标移动速度与跳跃力各被降低 100 点，实体交互距离降低 0.5 点。
- 混乱计数只在目标按住移动键时每 tick 减 1，并同时施加一次随机位移：水平方向各取 -0.08 至 0.08，垂直方向为 -0.03。计数归零后解除混乱并恢复属性。若不按移动键，计数不会减少。
- 混乱是控制而非伤害；目标仍需依靠移动键随机挣脱。

```dev
- 触发与吟唱：`magic:effection/5/b/magic_b_main` 在眼前偏下位置召唤 `armor_stand` 核心 `gas_core`，调用 `magic_chant_api {tick:20,slot:b}`，并启动 `gather_effect/core` 每 tick 做聚气粒子。`magic_b_chantover` 把施法者朝向复制给核心后调用 `shoot/init_core`。
- 投射：`shoot/init_core` 在核心位置生成 `arrow`（tag `gas_core`，`NoGravity:1b, damage:0, Invulnerable:1b, life:1199`），以 `marker` 计算朝向一格的向量并乘以 `0.0002` 写入 `Motion`；`shoot/init` 计算该速度。箭矢载着 `launch_with_gas` 标记甲架；`shoot/tick` 每 tick 做粒子，并用实体谓词检测甲架是否仍骑在箭矢上。
- 结算：`shoot/land` 执行大范围 `gust_emitter_large` 粒子，并对 `distance=..3,dead=0,ready=1` 且 `unless MagicSort=5` 的玩家调用 `shoot/apply_effect`。`apply_effect` 执行 `passive/chaos/apply {tick:30}` 与 `damage @s 1 magic by @p[scores={MagicSort=5}]`。
- 混乱：`passive/chaos/apply` 写入 `chaos` 计数，添加 `entity_interaction_range -0.5 add_multiplied_total`、`movement_speed -100 add_value`、`jump_strength -100 add_value` 三项修饰，并启动 `chaos/tick`。每 tick 仅当 `unless predicate api:keyboard/unmoving` 时执行 `chaos/random_moving`。
- `random_moving`：`chaos y=-0.03`，`x/z` 为 `random value -8..8` 乘 0.01，经 `api:explosion_motion/absolute_motion_core` 施加；随后 `chaos -1`，归零时 `chaos/remove` 移除三项修饰、重置分数并显示「混乱解除」。
- 给予：`give/5/magic_b.mcfunction`；属性表 `cd2 1.5`（`cd2 1, cd2d 5`）、`dmp2 30`。
```

## 解放术：重力反转

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 60 MP |
| 冷却 | 360 s |
| 吟唱 | 2.0 s（源码约 2.05 s） |
| 效果 | 吟唱后在施放点生成大范围反重力场，降低其他玩家的护甲并施加反向重力 |

- 吟唱结束后在施放位置生成反重力场，水平半径 16 格，从施放点向外扩散。持续 30 s。
- 场内的其他未死亡玩家：获得无限时长、隐藏粒子的漂浮 V，护甲属性降低 80%。
- 反演枢机本人在场内：获得无限时长、隐藏粒子的抗性提升 II；在反重力模式下处于场内时，通常术既不扣 MP，也不累计 15 s 计时。
- 场内的其他玩家若世界坐标 Y 不低于 50，则每 2 tick 受到 1 点饥饿类型伤害，伤害归属最近的魔法使。物品 lore 描述为「持续虚空伤害」，源码实际使用的是饥饿伤害类型，判定条件是 Y 坐标不低于 50（不是相对施放者高度），待确认是否与设计一致。
- 离开 16 格范围或领域结束时，上述漂浮、抗性提升与护甲削减立即被清除，领域标记被移除。

```dev
- 入口：`magic:effection/5/c/magic_c_main` 调用 `magic_chant_api {tick:41,slot:c}` 并在施法者上方生成冲击波粒子。`magic_c_chantover` 在 `execute at @s summon marker run function create` 创建唯一 tag `magic_5_c` 的 marker；`create` 清旧 marker，把 `data.motion` 设为 `0 0.2 0`，并执行 `api:particle_ring/core`。
- 领域循环：`in_domain/tick` 每 2 tick 对 `marker[tag=magic_5_c]` 执行 `in_domain/main`。`main` 先对全部 `ready=1,dead=0` 玩家调用 `in_domain/detect`，再对失去 `in_m5_domain` 的玩家调用 `leave`，随后结算高处伤害、清除本 tick 的 `in_m5_domain`、`m5_c_timer +1`，到 300 时执行 `domain_end`。
- 入域检测：`in_domain/detect` 先把 marker 的 `Pos[1]` 设为该玩家 Y 坐标；若 marker 距离 16 内则给玩家加 `in_m5_domain`；已带 `effect_by_m5_domain` 则返回；否则加 `effect_by_m5_domain`。若 `MagicSort=5`，仅执行 `effect give @s resistance infinite 1 true` 后返回；其他玩家执行 `attribute @s minecraft:armor modifier add m5_vulnerable -0.8 add_multiplied_total` 与 `effect give @s minecraft:levitation infinite 4 true`。
- 离域：`in_domain/leave` 移除 `effect_by_m5_domain`；`MagicSort=5` 清除 `resistance`；其他玩家清除 `levitation` 并移除 `m5_vulnerable` 护甲修饰。`domain_end` 对全体执行 `leave` 后清除 marker。
- 高处伤害：`in_domain/main` 对 `tag=in_m5_domain`、非魔法使且 `@s[y=50,dy=1000]` 的玩家执行 `damage @s 1 starve by @p[scores={MagicSort=5}]`，每次领域循环（2 tick）一次。
- 通常术联动：`magic:effection/5/a/on_ground` 对带 `effect_by_m5_domain` 的玩家直接返回，因此既不执行 `MP -1` 也不增加 `m5_timer`。
- 给予：`give/5/magic_c.mcfunction`；属性表 `cd3 360`、`dmp3 60`、`unlock_value 60`。
```
