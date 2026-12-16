# 电磁学家（魔法 7）

电磁学家的魔法以正负极性、稳态电磁锚与磁源电磁锚构成磁场：通常术「稳态锚」布置可被磁场推动的锚，联携术「磁源锚」发射磁场源，解放术「磁感应」标记目标并在第二次施放时引爆或推动它。角色名栏为空，属性表中的角色名为电磁学家。通常术与联携术在分配魔法时取得，解放术需魔女化达到 60 后右键解锁槽位。

| 项目 | 内容 |
|---|---|
| 编号 | 7 |
| 角色 | 电磁学家 |
| 通常术 | 稳态锚 |
| 联携术 | 磁源锚 |
| 解放术 | 磁感应 |
| 解锁条件 | 魔女化达到 60 后右键解锁槽位（成功时标记为已解锁） |

## 通常术：稳态锚

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 15 MP |
| 冷却 | 3 s |
| 吟唱 | 无 |
| 效果 | 在准星指向处放置一枚与自身当前极性相同的稳态电磁锚；潜行使用可拆除视线内的稳态锚 |

极性与被动：

- 电磁学家被分配该魔法时为正极，此后每 2 s 自动变更一次极性，在正极与负极之间交替。
- 手持冷却已就绪的通常术或联携术时，动作栏显示当前极性。等待显示期间极性仍按 2 s 周期变更。
- 固有被动「交变电流」的受击部分：当通常术仍位于快捷栏第 6 格时，若有玩家直接伤害电磁学家，攻击者受到 1 点闪电伤害。非玩家实体攻击不触发该被动。

布置与拆除：

- 未潜行时右键：从眼部沿视线检查 0.34、1、2、3、4、5 格处。第一个不是可穿透方块的位置即放置点；若到 5 格仍全部可穿透，则放在眼前 5 格处。
- 放置的是与当前极性相同的稳态电磁锚。稳态锚在未被磁源激活前固定不动，也不产生磁力。
- 冷却 3 s，消耗 15 MP。
- 按住潜行键使用：沿视线选定约 6 格内最近的、可拆除的稳态锚（不含已成为磁源的锚）并拆除。
- 拆除成功时源码连续返还两次，每次 15 MP，共返还 30 MP；因为本次起手已扣 15 MP，相对施放前净增 15 MP。同时冷却被改写为 2.5 s，并提示「锚点回收成功」。
- 物品 lore 写返还「布置时所消耗的 MP 值」，源码实际为调用两次共 30 MP，是否预期待确认。潜行使用但未命中任何稳态锚时不返还，仍消耗 15 MP 并进入 3 s 冷却。

```dev
- 给予与 lore：`datapacks/manosaba/data/magic/function/give/7/magic_a.mcfunction`；属性表编号 7：`cd1 3, dmp1 15, unlock_value 60`。
- 入口：`magic:effection/7/a/magic_a_main`。潜行则进入 `sneaking/sneaking_eff`；否则从 `anchored eyes positioned ^ ^ ^d` 依次检查 `d=0.34,1,2,3,4,5`，遇到 `unless block ~ ~ ~ #api:pointer_bypasses` 即执行 `anchor_assign` 并返回；全可通过时在 `^ ^ ^5` 且该处仍为 `#api:pointer_bypasses` 时执行 `anchor_assign`。
- `anchor_assign`：`m7_polarity` 为 1 或 -1 调 `positive_summon`，为 2 或 -2 调 `negative_summon`。`posi_init` 设 armor_stand 的 `m7_polarity 1`、`m7_magnetic_orin 0`、`m7_actived 0` 等并加入 `m7_posi` 队伍；`nega_init` 设 `m7_polarity 2` 并加入 `m7_nega`。锚为不可见 armor_stand 加 block_display 蜡烛乘客，同 tag `m7_anchor`。
- 拆除：`sneaking_eff` 给施法者临时 tag `m7_a_sneaking`，从 `rotated as @s anchored eyes positioned ^ ^ ^-0.999` 对 `distance=1..6` 的 armor_stand 做视线碰撞盒判定；排除 `m7_magnetic_orin=1`；取最近带临时命中 tag 的锚执行 `anchor_recycle`。`anchor_recycle_player` 连续两次 `function magic:api/mp/return/mp_return_api {sort:1}`，随后 `cd1 2`、`cd1d 5`。未命中时只清理临时 tag，不返还。
- `api/mp/return/mp_return_api {sort:n}` 追加 `dMP + dmpN`；正的 `dMP` 由 `mp_plus` 每 tick 转 1 点实际 MP。
- 极性：`player_reset` 初始化 `m7_polarity 1`。`passive_loop_2sec` 每 2 s 对 `MagicSort=7` 调用 `polarity_switch_passive`：1→-2、2→-1、-1→-2、-2→-1。`api/cd/display/cd1_display`、`cd2_display` 在冷却就绪时分别调用 `api/pointer/7/magica_pointer`、`magicb_pointer` 中的 `m7_polarity_display`，后者显示 -1、2 的中间态时调用 `passive/polarity_switch`：-2→2（负极，经 `switch_p`），-1→1（正极，经 `switch_n`）。
- 受击：`magic:advancement/m7/attack_m7.json` 的 `player_hurt_entity` 条件要求受伤的 `entity` 为玩家且其 `hotbar.5` 物品 `item_model` 为 `magics:magic_7a`，奖励执行 `magic:effection/7/passive/attack_shock`。函数先撤销该 advancement，再对执行者（攻击者）`damage @s 1 lightning_bolt`。
```

## 联携术：磁源锚

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 30 MP |
| 冷却 | 30 s |
| 吟唱 | 无 |
| 效果 | 向前发射一枚磁源电磁锚；其落地后成为磁场源，对周围稳态锚施加磁力，并在磁爆条件满足时爆炸 |

发射：

- 直接使用时向正前方射出与自身当前极性相同的磁源锚，自身获得向后、向上的位移。
- 按住潜行键使用时向正前方射出与自身当前极性相反的磁源锚，自身获得向前、向上的位移。
- 磁源锚初速度与自身位移随魔女化提高：

| 魔女化 | 磁源锚初速度参数 | 自身前后位移量 |
|---|---|---|
| 0 至 33 | 0.003 | 0.65 |
| 34 至 66 | 0.005 | 0.75 |
| 67 至 100 | 0.007 | 0.85 |

- 三个档位的自身位移都带有 0.2 的向上分量；直接施放时前后分量为负（向后），潜行施放时为正（向前）。

磁源锚与磁爆（通常术、联携术、解放术共用）：

- 被射出的锚沿箭矢飞行；箭矢入土或承载甲架失去箭矢时，该锚在原位成为磁源锚并开始发光。它不再移动。
- 新磁源出现时，以其为中心 16 格内所有尚未成为磁源的锚都会被激活：各自生成一支无重力箭矢承载原锚，成为可飞行的锚，并获得一次由附近磁源共同决定的初速度。
- 受力规则为同极相斥、异极相吸；每个磁源按距离反比贡献动量，多个磁源的结果按方向相加。锚受到每个磁源的速度贡献为「1.5 除以距离」格/tick，玩家为「0.8 除以距离」格/tick。
- 飞行锚在初速度赋予后不再逐 tick 受持续加速；除非新磁源出现时再次被激活。源码中激活函数只对飞行箭矢调用一次受力计算。
- 磁爆会在以下情况触发：飞行锚的箭矢入土；存活超过约 41 tick；飞行锚靠近 1 格内极性不同的磁源；飞行锚失去所骑乘的箭矢；或磁源锚自身的存活计数达到 40 tick。
- 磁爆半径为 2.5 格。范围内所有未死亡的非电磁学家玩家各受一次 1.5 点触电伤害，并附加 10 tick（0.5 s）的触电控制；若目标已处于触电控制，则再各增加 10 tick 的眩晕与控制时长。多次磁爆的伤害与控制可叠加。
- 每次磁爆会清除附近的锚与展示实体。物品 lore 写磁爆造成 2.0 点触电伤害，源码为 1.5 点触电伤害，差异待确认。
- 磁源锚自身在激活后约 40 tick（2 s）也会从所在位置触发一次磁爆；这来自其存活计数判定，lore 未单独说明，是否预期待确认。

```dev
- 入口：`magic:effection/7/b/magic_b_main`。直接释放走主函数；`is_sneaking` 时转入 `magic_b_main_sneaking`。两路都按 `witchProg` 三档调用 `api:projection/projection_core`：`0..33` → 初速度 `0.003`；`34..66` → `0.005`；`67..100` → `0.007`。投射物 NBT 为 `Tags:["m7_bullet","summon"], damage:0.2, PierceLevel:99`，`entity_number:1, entity_initial_displacement:0.3, regular_dispersion:50`。
- 自身位移：`api:explosion_motion/local_motion_core {x:0,y:0.2,z:Z}`；三档直接释放 Z 为 `-0.65/-0.75/-0.85`，潜行释放 Z 为 `0.65/0.75/0.85`。
- 极性：`positive_summon` 生成正极锚（`block_display` 为红蜡烛，随后由 `posi_init` 设 `m7_polarity 1`）；`negative_summon` 生成负极锚（随后由 `nega_init` 设 `m7_polarity 2`）。两函数最后均以新甲架为执行者调用 `magnetic/pos_get`，把其坐标写入位置分数。`witchprog/anchor_summon` 直接释放：自身 1/-1 → 正极锚，2/-2 → 负极锚；`anchor_summon_sneaking` 取反：自身 2/-2 → 正极锚，1/-1 → 负极锚。
- 骑乘与激活：投射箭 entity tag `m7_bullet`；`bullet_loop` 对带 `m7_sort2` 且 `m7_magnetic_orin=0` 的甲架，若 0.5 格内无 `m7_bullet` 箭，或箭 `arrow_inground`，则调用 `magnetic/orin_active`，后者置 `m7_magnetic_orin 1`、令附近 `block_display` 发光、对 16 格内 `m7_magnetic_orin=0` 的甲架调用 `anchor_active`，并启动 `anchor_active_loop`。
- `anchor_active`：生成 `arrow[tag=m7_anchor]`（`NoGravity:1b, damage:0.1, Silent:1b, SoundEvent:intentionally_empty`），令其承载甲架、复制甲架极性到箭的 `m7_polarity`，对箭调用一次 `magnetic_main`，随后 `anchor_active_loop`。
- `magnetic_main`：逐个处理 16 格内 `m7_magnetic_orin=1` 的磁源（已处理过的加 `m7_pass_orin` 防止重复）。先把 1000 倍坐标取整，向量取「甲架朝向磁源 1 格处」的坐标差，除以距离得到绝对值 `1000/d` 的向量；同极 `motion_minus` 从累加量扣除，异极 `motion_plus` 加上。目标极性先归一：-1、1 → 1（正），-2、2 → 2（负）。最终 `anchor_eff` 对箭 `Motion = m7_motion × 0.0015`；`player_eff` 对玩家存 `m7_motion × 0.0008` 后经 `api:explosion_motion/absolute_motion_core` 施加。
- `anchor_active_loop`：先对每支 `m7_anchor` 箭调用 `anchor_active_crush_test`；再把箭与其承载甲架的 `alive` 各 +1；对 `m7_magnetic_orin=1,alive=40` 的甲架调用 `crush`；对 `m7_actived=1` 且 0.5 格内无 `m7_anchor` 箭的甲架调用 `crush`；只要存在 `m7_anchor` 箭、`m7_actived=1` 甲架或 `m7_magnetic_orin=1` 甲架，即每 tick 自调度。
- `anchor_active_crush_test`：最近磁源（`distance=..1`）的 `m7_polarity` 大于或小于本箭 `m7_polarity` 时 `crush`；`arrow_inground` 时 `crush`；`alive=41..` 时 `crush`。
- `anchor_active_crush`：`as @a[ready=1,dead=0,distance=..2.5] unless MagicSort=7` 加 tag `m7_dmg`；逐个 `damage @s 1.5 damage:passcd_shock by @p[ready=1,dead=0,MagicSort=7]`；登记 `murder_reason_api {type:1,num:5}`；未处于 `shockT>=1` 者调用 `api:control_effect/stun_shock/stun_shock_api {tick:10}`，已有 `shockT` 者 `stunT += 10`、`shockT += 10`。最后清除 0.7 格内 `m7_anchor` 甲架与 `m7_anchor` 展示实体并 `kill @s`。
- 给予：`give/7/magic_b.mcfunction`。
```

## 解放术：磁感应

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 40 MP；标记成功与主动取消时返还 |
| 冷却 | 120 s；标记成功或取消时改为 2 s |
| 吟唱 | 无 |
| 效果 | 首次施放标记目标；再次非潜行施放对标记目标生效，潜行再次施放则取消标记并返还魔力 |

标记阶段（阶段值为 0 时施放）：

- 起手预扣 40 MP；选中目标后返还 40 MP，冷却实际被设为 2 s，并在动作栏提示「标记该实体成功」。
- 未潜行时，从眼部沿视线在 1 至 8 格间逐层寻找目标。玩家优先：某一层前后左右上下各 1 格的范围（2×2×2 的方块区域）内若有未死亡的非电磁学家玩家，即标记该层全部这类玩家并停止寻找。
- 若 1 至 8 格内没有可标记的玩家，再检查视线方向上的稳态电磁锚：在眼部前方 0.34、1 至 8 格处寻找 0.7 格内最近的锚，排除已是磁源的锚，标记它。
- 按住潜行键施放时不再扫描视线，直接标记自己。
- 没有选中任何玩家或锚时显示「魔法释放失败」，已预扣的 40 MP 已返还，冷却仍被设为 2 s，阶段不变。
- 已被标记的目标会保持标记直到生效或被取消，没有超时计时。

生效阶段（已有标记且阶段值为 1 时再次施放）：

- 再次按住潜行键施放：取消当前标记，返还 40 MP，冷却设为 2 s，提示「取消标记成功，现在你可再次进行标记」。
- 未潜行施放：消耗 40 MP，冷却 120 s，按标记对象结算。

按标记对象结算：

- 标记其他玩家：立即把其 16 格内所有未成为磁源的锚暂时视为磁源，连同已有磁源一起结算一次磁力，把该玩家朝同极锚的反方向推离、朝异极锚的方向吸引。随后延迟 10 tick（0.5 s），在该玩家位置上方 0.75 格生成一枚与电磁学家当时极性相同的磁源锚并激活，同时给该玩家 3 s 的缓慢 V。
- 标记自己：把周围 16 格内所有未成为磁源的锚暂时视为磁源，连同已有磁源一起对电磁学家本人结算一次磁力。
- 标记稳态电磁锚：立即令其成为磁源锚、发光，并按磁源规则激活周围 16 格内的其他非磁源锚；该锚自身随后按磁源锚规则计时并触发磁爆。

与物品 lore 的差异，均待确认：

- lore 称标记其他玩家后，该玩家会「以电磁学家释放魔法时的极性」受到 16 格内所有电磁锚的磁力效应。源码在即时磁力结算时读取的是被标记玩家自己的极性值；非电磁学家的该值在重置时固定为 1（正极），不会被改写为电磁学家的极性。因此即时磁力实际把被标记玩家恒按正极处理：正极锚排斥他，负极锚吸引他。只有延迟生成的磁源锚极性读取电磁学家当时的极性。
- lore 称标记自己后还会获得短暂加速。解放术及其调用的磁力相关源码中未找到速度或加速效果，只有即时磁力位移。
- 新对局中解放术的阶段值初值为 1。按施放入口的分支，只有阶段不为 1 时才执行标记流程；阶段为 1 且未潜行时直接执行生效流程并把阶段设回 0。因此初次非潜行施放不会进入标记流程，而会消耗 40 MP、进入 120 s 冷却并执行一次空结算；下一次施放才进入标记。初次潜行施放会命中「阶段为 1 且潜行」的取消分支，返还 40 MP、把阶段设为 0 并将冷却改为 2 s。该初始化与分支的配合是否为预期行为待确认。

```dev
- 入口：`magic:effection/7/c/magic_c_main`。分支顺序：① `m7_c_stage=1` 且 `is_sneaking` → `main_cancel`；② `unless m7_c_stage=1` → `main_stage0`（其末尾 `return run` 返回本函数）；③ 其余（阶段为 1 且未潜行）→ `main_stage1`。`player_reset` 设 `m7_c_stage 1`。属性表编号 7：`cd3 120, dmp3 40, unlock_value 60`。
- `main_stage0`：先 `mp_return_api {sort:3}`（返还 `dmp3=40`）并设 `cd3 2`；若潜行给 `@s` 加 `m7_c_select`；否则调用 `main0_select`；若既无带 `m7_c_select` 的玩家也无带该 tag 的 `m7_anchor` 甲架，则 `select_failed` 并返回。成功则置 `m7_c_stage 1`、动作栏提示标记成功。
- `main0_select`：对 `^ ^ ^1` 至 `^ ^ ^8` 各执行 `positioned ~-1 ~-1 ~-1 as @a[ready=1,dead=0,dx=2,dy=2,dz=2] unless MagicSort=7 run return run tag @s add m7_c_select`；任一玩家命令成功即返回。若所有距离都没有玩家命中，再对 `anchored eyes positioned ^ ^ ^d` 的 `d=0.34,1..8` 各执行 `as @n[type=armor_stand,tag=m7_anchor,distance=..0.7] unless m7_magnetic_orin=1 run return run tag @s add m7_c_select`；命中最近锚即返回。
- `main_cancel`：置阶段 0、`mp_return_api {sort:3}`、`cd3 2`、提示，并清除 `m7_anchor` 甲架与玩家身上的 `m7_c_select`。`select_failed` 只提示。
- `main_stage1`：置阶段 0；对 `@a[ready=1,dead=0,tag=m7_c_select] unless MagicSort=7 at @s` 调 `player_eff`；对 `@e[type=armor_stand,tag=m7_anchor,tag=m7_c_select] at @s` 调 `anchor_eff`（直接调用 `magnetic/orin_active`）；对 `@s[tag=m7_c_select,ready=1,dead=0]` 调 `self_eff`；最后清除所有 `m7_c_select`。
- `player_eff` 与 `self_eff`：给 16 格内 `m7_anchor,m7_magnetic_orin=0` 的甲架加 `m7_temp_active` 并暂设 `m7_magnetic_orin 1`，调用 `magnetic/magnetic_main`，对临时源播粒子，再把 `m7_magnetic_orin` 设回 0 并移除临时 tag。`magnetic_main` 的即时速度：玩家由 `player_eff` 乘 `0.0008`，经 `absolute_motion_core` 施加。
- `player_eff` 随后按 `@p[ready=1,dead=0,MagicSort=7] m7_polarity` 给目标加延迟 tag：1/-1 → `m7_orin_delay_p`；2/-2 → `m7_orin_delay_n`；`schedule player_eff_delay 10t`。`player_eff_delay` 对带相应 tag 的 `ready=1,dead=0` 玩家执行 `player_eff_delay1`（正极）或 `delay2`（负极）：在 `positioned ~ ~0.75 ~` 调 `positive_summon` / `negative_summon`，对 `@n[type=armor_stand,tag=m7_anchor,m7_magnetic_orin=0]` 调 `orin_active`，并 `effect give @s slowness 3 4 true`（3 s，amplifier 4）。
- 即时磁力读取目标 `@s m7_polarity`：`magnetic_main` 中 `m7_self_polarity` 由 `@s m7_polarity` 归一得出。全数据包仅对 `MagicSort=7` 的玩家运行 `polarity_switch_passive`，`player_reset` 对其余玩家写入 1。
- `effection/7/c` 目录内无 `speed`、`haste`、`effect give @s speed` 等调用；效果仅见上述 `slowness`。
- 给予：`give/7/magic_c.mcfunction`。
```
