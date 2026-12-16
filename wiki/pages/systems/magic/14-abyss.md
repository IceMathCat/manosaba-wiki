# 渊洄者（魔法 14）

渊洄者以三叉戟与自身移动生成『水渊』，在水渊中取得速度，并用水渊困住、伤害其他玩家。拥有通常术「渊流」、联携术「涌动」、解放术「梭游」。

| 项目 | 内容 |
|---|---|
| 编号 | 14 |
| 角色 | 渊洄者 |
| 通常术 | 渊流 |
| 联携术 | 涌动 |
| 解放术 | 梭游 |
| 解锁条件 | 魔女化进度达到 70 后右键解锁 |

## 通常术：渊流

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 20 MP |
| 冷却 | 15 s |
| 效果 | 向前掷出三叉戟，沿飞行路径生成水渊；命中障碍或飞行结束时爆炸 |

机制：

- 朝视线方向掷出一柄三叉戟。三叉戟飞行期间每 tick 在当前位置生成一个『水渊』，直到落地或飞行时间耗尽。
- 最大飞行时间随魔女化进度提高：源码为 7 + floor(魔女化进度 ÷ 10) tick，即 7 至 17 tick（约 0.35 至 0.85 s）。飞行距离相应随进度增加。
- 三叉戟落到地面或被判定为已落地，或飞行时间耗尽时，在当前位置爆炸。
- 爆炸对中心 4.5 格内所有存活且就绪的玩家（渊洄者自身除外）造成 3 点溺水伤害与缓慢 II 3 s。
- 生成的水渊独立计时，存在与效果见固有被动「汇渊行者」。

```dev
- 技能说明：`datapacks/manosaba/data/magic/function/give/14/magic_a.mcfunction`；`magic_properties` 中 14 的 `cd1:15, cd1d:0, dmp1:20` 与说明一致。
- 入口：`datapacks/manosaba/data/magic/function/effection/14/a/magic_a_main.mcfunction`、`trident_flying.mcfunction`、`trident_explode.mcfunction`、`explode_dmg.mcfunction`、`pool_summon.mcfunction`。
- 投掷：`magic_a_main` 调用 `api:projection/projection_core`，三叉戟带标签 `m14_trident,summon` 与 NBT `damage:2,PierceLevel:10`，初始速度参数 0.003、初位移 0.5，Owner 为施术者，并修正朝向。写入 `m14_a_alive = 7 + witchProg/10`。
- 飞行：`trident_flying` 每 tick 对尚未落地的三叉戟减 `m14_a_alive`，未到 0 则继续并调用 `pool_summon`；已落地或计数到 0 则调用 `trident_explode`。`explode_dmg` 对 4.5 格内 `dead=0,ready=1` 且 `MagicSort!=14` 的玩家执行 `damage @s 3 drown` 与 `slowness 3 1`。
- 水渊实体：`pool_summon` 在当前位置召唤带 `m14_pool` 标签的盔甲架，`alive=20`，隐藏、无敌、静音、极小缩放并受重力落地。
```

## 联携术：涌动

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 35 MP |
| 冷却 | 70 s |
| 吟唱 | 1.0 s（源码 21 tick，约 1.05 s） |
| 效果 | 吟唱后激发场上所有水渊，眩晕并击飞其中的其他玩家；自身在水渊中时获得增益 |

机制：

- 吟唱 21 tick 后，若场上不存在任何「水渊」，提示「当前不存在任何水渊，无法施法」，全额返还 35 MP，冷却改为 5 s。
- 存在水渊时，令场上每一个水渊各激发一次；水渊本身不被消耗，原有独立计时继续。
- 其他玩家：只要位于任一水渊的范围内，就会被向上击飞并眩晕 41 tick（约 2.05 s），同时受到 2.5 点溺水伤害。多个水渊范围重叠时，同一名玩家一次施放只受到一次该效果。
- 渊洄者自身：若位于任一水渊范围内，获得速度 II 3 s 与伤害吸收 II 10 s。若同时处于多个水渊范围内，每次被对应水渊重复施加同延续时间的增益，不会叠加等级。
- 本技能不伤害渊洄者自身；其他玩家不分敌我，只要不是渊洄者本人且位于水渊范围内即可被击飞、眩晕和伤害。

```dev
- 技能说明：`datapacks/manosaba/data/magic/function/give/14/magic_b.mcfunction`；`magic_properties` 中 14 的 `cd2:70, cd2d:0, dmp2:35`。
- 入口：`datapacks/manosaba/data/magic/function/effection/14/b/magic_b_main.mcfunction`（`chant_api {tick:21,slot:b}`）、`b_chantover.mcfunction`、`b_eff.mcfunction`、`b_eff_self.mcfunction`、`b_eff_other.mcfunction`、`fail_no_pool.mcfunction`。
- 失败：`b_chantover` 先检查 `@e[type=armor_stand,tag=m14_pool]`；不存在则 `fail_no_pool` 写 `cd2=5, cd2d=0` 并返还 35 MP。
- 命中选择：`b_chantover` 给施术者加 `m14_b_user`，对每个水渊调用 `b_eff`：在池中心 3 格内选存活就绪玩家作为候选，再检测其是否处于池中心水平 ±4 格、垂直池位置 -1 至 +0.7 格的盒内。非 `MagicSort=14` 且未带 `m14_b_eff` 的玩家进入 `b_eff_other`；`m14_b_user` 玩家进入 `b_eff_self`。结束后清除自身标签与所有 `m14_b_eff`。
- 其他玩家：`stun_blockchant_api {tick:41}`，`absolute_motion_core {x:0,y:0.8,z:0}`，`damage @s 2.5 drown by @p[tag=m14_b_user]`，加 `m14_b_eff` 去重。自身：`speed 3 1`（速度 II 3 s）、`absorption 10 1`（伤害吸收 II 10 s）；自身分支未做去重。
```

## 解放术：梭游

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 45 MP |
| 冷却 | 150 s |
| 效果 | 进入难以命中的加速状态，沿途生成水渊；碰撞玩家并使其眩晕，结束时按碰撞人数结算 |
| 持续时间 | 源码为 floor(魔女化进度 ÷ 4) tick；技能说明写（魔女化进度 × 0.05）s，二者不一致，待确认 |

机制：

- 施放后进入「梭游」状态：体型缩放降低、移动速度提高，并获得隐形与夜视；表现上同时带有虚弱。状态结束后清除这些效果与属性修正。
- 梭游期间无法进行普通攻击但仍可移动；移动时会经过玩家并触发碰撞。技能说明称该状态难以被命中，源码没有直接给予无敌或伤害免疫。
- 状态持续时间按源码为 floor(魔女化进度 ÷ 4) tick：进度 0 至 3 时为 0 tick（当刻结束），4 至 7 时为 1 tick，100 时为 25 tick（1.25 s）。技能说明写持续 (魔女化进度 × 0.05) s，100 时本应为 5 s，与源码最大 1.25 s 明显不符，以源码记录并待确认。
- 沿途生成水渊：施放当刻在所在位置生成一个水渊，之后在状态持续的每 5 tick 于当前位置再生成一个。
- 碰撞：状态期间每 tick 检测施术者 1.2 格内的存活玩家，排除渊洄者自身与本次已碰撞过的玩家。首次碰到时，该玩家立刻进入眩晕，眩晕持续时间同步为施术者当前剩余的梭游 tick 数，因此会在梭游结束时一同解除；同时记入一次碰撞。
- 碰撞计数按本次施放中碰到的不同玩家数累计；同一名玩家一次施放只计一次。
- 状态结束时，对所有被碰撞过的玩家一次性结算溺水伤害与负面效果。结算强度按本次碰撞到的总玩家数分档；每名被撞者都按同一个总碰撞人数档位结算。

| 碰撞人数 | 溺水伤害 | 缓慢 | 虚弱 | 挖掘疲劳 |
|---|---|---|---|---|
| 1 人 | 4 点 | 缓慢 I 4 s | 虚弱 I 4 s | 挖掘疲劳 IV 4 s |
| 2 人 | 5 点 | 缓慢 II 4 s | 虚弱 II 4 s | 挖掘疲劳 IV 4 s |
| 3 人 | 6 点 | 缓慢 II 8 s | 虚弱 II 8 s | 挖掘疲劳 VI 8 s |
| 4 人及以上 | 7 点 | 缓慢 III 10 s | 虚弱 III 10 s | 挖掘疲劳 VIII 10 s |

```dev
- 技能说明：`datapacks/manosaba/data/magic/function/give/14/magic_c.mcfunction`；`magic_properties` 中 14 的 `cd3:150, cd3d:0, dmp3:45` 与说明一致。
- 入口：`datapacks/manosaba/data/magic/function/effection/14/c/magic_c_main.mcfunction`、`c_loop.mcfunction`、`running.mcfunction`、`running_pool_summon.mcfunction`、`stun_other.mcfunction`、`c_over.mcfunction`、`c_result.mcfunction`、`result_lvl1..4.mcfunction`。
- `magic_c_main`：对自身施加隐藏粒子的 5 s `invisibility`、`night_vision`、`weakness 255`，写入体型与移速属性修正，执行 `scoreboard players operation @s m14_cT = @s witchProg` 再 `m14_cT /= 4`，调用 `c_loop` 与 `running_pool_summon`。
- `c_loop` 每 tick 对 `m14_cT>=1` 的 14 玩家调用 `running`，随后减 `m14_cT` 1；对 `m14_cT<=0` 的 14 玩家调用 `c_over`。因此确实按 tick 计，最大 25 tick，而不是说明写出的 5 s。`c_over` 清除状态、把 `@s m14_collisionC` 归零，然后对 `tag=m14_c_select` 的玩家执行 `c_result`。
- 水渊：`magic_c_main` 立即调用一次 `running_pool_summon`；该函数每 5 tick 对 `m14_cT>=1` 的施术者在自己位置执行 `pool_summon`，并以 `schedule ... 5t replace` 续接。
- 碰撞：`running` 每 tick 对施术者周围 1.2 格内、`tag=!m14_c_select`、非 14 的存活就绪玩家调用 `stun_other`。后者先 `stun_blockchant_api {tick:21}`，再把目标 `stunT` 设为最近的 `MagicSort=14,m14_cT>=1` 施术者的剩余 `m14_cT`，给施术者的 `m14_collisionC` 加 1，并给目标加 `m14_c_select`。
- 结算：`c_over` 以每个带 `m14_c_select` 的玩家为执行者运行 `c_result`；`c_result` 按最近的 `MagicSort=14,m14_cT=0` 施术者的 `m14_collisionC` 档位（..1、2、3、4..）调用 `result_lvl1..4`。四个结果函数均以 `damage @s N drown by @p[...MagicSort=14]` 结算，并分别施加表中 `slowness`、`weakness`、`mining_fatigue` 的对应时长与等级。没有碰撞到任何玩家时不会触发结算。
```

## 固有被动：汇渊行者

- 每个技能生成的水渊独立存在并单独计时，初始持续时间约 10 s（源码落地后约 10.5 s 才完成移除）。不同技能、同一技能连续生成的水渊互不刷新或合并。
- 水渊的判定范围为其落地位置为中心水平方向 ±4 格、垂直方向 -1 至 +0.7 格的盒形区域。
- 水渊落地后每 10 tick（0.5 s）结算并消耗一次存续计数。每次结算时：
  - 处于范围内的渊洄者获得速度 I 3 s，效果每次结算都会刷新。
  - 处于范围内的其他玩家受到 0.5 点溺水伤害与缓慢 I 1 s。
- 因此渊洄者持续停留在自家水渊中会维持速度 I；其他玩家持续停留在水渊中会反复受到伤害并被缓慢，离开范围后减速仍在短时间内保留。
- 水渊的效果只影响玩家，不影响其他生物；其他渊洄者同样不受伤害与减速，而享受速度增益。

```dev
- 初始化与循环：`datapacks/manosaba/data/magic/function/effection/14/loop/magic_loop_start.mcfunction`、`passive_loop_10t.mcfunction`、`passive_loop_1t.mcfunction`。
- 生成：`datapacks/manosaba/data/magic/function/effection/14/a/pool_summon.mcfunction` 及 `…/pool_effect.mcfunction`。水渊为带 `m14_pool` 标签的盔甲架，初始 `alive=20`；每 10 tick 对 `on_ground` 的池调用 `pool_effect`。
- 范围：`pool_effect` 先以该盔甲架位置为中心，选取 3 格内玩家，再以池为中心检测水平 ±4 格、垂直 -1 至 +0.7 格（`dx=8,dz=8,dy=1.7`、定位偏移 -4、-1、-4）的玩家。非 `MagicSort=14` 者执行 `damage @s 0.5 drown` 与 `slowness 1 0`；`MagicSort=14` 者仅在 3 格候选范围内执行 `speed 3 0 true`。随后计数减 1，计数到 0 及以下的下一次结算时销毁。
- 存续：`alive=20`，首次结算后为 19，第 20 次结算后为 0 但仍未删除，第 21 次结算开头判断 `alive<=0` 才删除。因此刚生成时距移除约 21 × 10 tick（约 10.5 s）；技能说明写 10 s。落地前不计时。
```
