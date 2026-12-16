# 挥鸿客（魔法 15）

挥鸿客以阴、阳两种附着标记玩家，触发交感反应，并每隔两次施放切换自身属性。拥有通常术「挥毫」、联携术「两仪」、解放术「太虚」；自身初始为阳。

| 项目 | 内容 |
|---|---|
| 编号 | 15 |
| 角色 | 挥鸿客 |
| 通常术 | 挥毫 |
| 联携术 | 两仪 |
| 解放术 | 太虚 |
| 解锁条件 | 魔女化进度达到 50 后右键解锁 |

## 通常术：挥毫

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 15 MP |
| 冷却 | 10 s |
| 吟唱 | 通常使用无吟唱；潜行使用吟唱 2.05 s（41 tick） |
| 效果 | 向前划出一道由 11 支箭矢组成的笔画，命中玩家时施加与施放时自身相同的阴阳附着；潜行时改为吟唱中自行绘制并蓄箭 |

机制：

- 通常使用：立即在眼前生成 11 支箭矢，排成一道斜向笔画，沿施放时的视线方向直线散开。箭矢无重力、可穿透至多 10 个目标，命中玩家时按施放时的自身属性施加阳或阴附着；命中已有附着的玩家时改为触发交感反应。箭矢直接伤害极低，仅用于触发附着判定，不靠箭伤输出。
- 两种笔画方向交替出现：第 1、3、5……次施放使用由左上斜向右下的一种斜排，第 2、4、6……次使用镜像的另一种斜排；实际方向均跟随施放时的视线。
- 潜行使用：进入 41 tick（约 2.05 s）吟唱并开始绘制。吟唱期间约每 2 tick 在眼前 3 格处生成一支悬停箭矢，并记录生成时的视线方向；新的绘制还会把施术者 5 格内的悬停箭矢重新计时为 30 tick。
- 潜行吟唱结束时，施术者 5 格内仍悬停的箭矢沿各自被绘制时记录的方向同时射出。若绘制过程中转动视角，各箭矢可沿不同方向飞出，形成扇形或弧形弹幕；被留在身后超过 5 格的悬停箭矢不会射出，会在 30 tick 后自行消失。
- 箭矢在命中地面或超时后消失，飞行寿命约 30 tick（1.5 s）。施术者可随时移动，但吟唱被控制效果打断时不会释放已绘制的箭矢。
- 施放时，除施术者外处于视线前方至多 30 格内、被射线扫到的玩家会临时获得鞍具附魔「弹射物免疫」，免疫弹射物伤害；本次所有箭矢消失后该附魔被清除。该效果同时保护其免受其他弹射物伤害。
- 无论通常施放还是潜行吟唱完成，都计为一次技能释放，并参与固有被动「氤氲更迭」的切换计数。

```dev
- 技能说明与属性：`datapacks/manosaba/data/magic/function/give/15/magic_a.mcfunction`；`magic_properties` 中 15 的 `cd1:10, cd1d:0, dmp1:15`。
- 入口：`datapacks/manosaba/data/magic/function/effection/15/a/magic_a_main.mcfunction`、`magic_a_sneaking.mcfunction`、`c0_eff.mcfunction`、`c1_eff.mcfunction`、`draw_loop.mcfunction`、`draw_eff.mcfunction`、`draw_over.mcfunction`。
- `magic_a_main` 若谓词 `manosaba:is_sneaking` 为真则转到 `magic_a_sneaking`。通常施放时 `m15_useC=0` 调用 `c0_eff`，`m15_useC=1` 调用 `c1_eff`。两函数各以 `anchored eyes positioned` 生成 11 支箭矢：x 为 ±0.75、±0.6、±0.45、±0.3、±0.15、0，z=1；`c0_eff` 的 y=-x/3，`c1_eff` 的 y=+x/3。随后对 5 格内仍带 `unmotion` 的 `m15_a_arrow` 运行 `bullet_motion_act` 并启动 `bullet_flying`。
- 潜行：`magic_a_sneaking` 加 `m15_drawing`，调用 `chant_api {tick:41,slot:a}`、`draw_loop` 与 `bullet_flying`。`draw_loop` 立即对 `chantingT>=1` 的绘制者调用 `draw_eff`，随后每 2 tick 重复；`chantingT=0` 时调用 `draw_over`。`draw_eff` 在 `anchored eyes positioned ^ ^ ^3` 处调用 `bullet_summon` 生成悬停箭，并把 5 格内带 `unmotion` 的箭 `alive` 重置为 30。`draw_over` 把施术者 5 格内带 `unmotion` 的箭全部 `bullet_motion_act`，移除 `m15_drawing` 并调用 `status_switch_check`。
- 箭矢：`datapacks/manosaba/data/magic/function/effection/15/a/bullet/summon/bullet_summon.mcfunction` 使用 `summon arrow {Silent:1b,shake:0,damage:0.00000001,LeftOwner:0b,NoGravity:1b,PierceLevel:10,pickup:2,Tags:["m15_a_arrow","summon","unmotion"]}`，把当前 `m15_attachment` 复制到箭矢 `m15_attachment` 分数并把 `alive` 设为 30；`bullet_motion_edit` 由 `@s at @s` 记录施术者视线方向到箭矢的 `posX/posY/posZ`，`bullet_motion_act` 再按 0.00001 系数写回 `Motion` 并移除 `unmotion`。`bullet_flying` 每 tick 播放轨迹、对谓词 `manosaba:arrow_inground` 成立或超时的箭执行 `bullet_inground` 并最终 `kill @s`。吟唱被控制效果打断时 `chantingT` 不会正常走到 0，故不执行 `draw_over`。
- 附着触发：`datapacks/manosaba/data/advancement/m15/magic_a_arrow.json` 以 `entity_hurt_player` 为触发条件，伤害源实体须为带 `m15_a_arrow` 的箭；奖励运行 `effection/15/a/attachment_cast`，读取最近命中箭矢的 `m15_attachment`：1 调用 `passive/attachment/posi_att`，2 调用 `nega_att`。极低伤害与穿透等级、拾取限制均见箭矢 NBT。
- 弹射物免疫：`magic_a_main` 与 `draw_eff` 以视线做 30 格射线筛选存活就绪玩家（不含自己），给命中者加 `m15_a_protect`，再运行 `projectile_bypass`：`item replace entity @s saddle with saddle[enchantments={"enchantment_myc:m15/projectile_bypass":255}]`。附魔定义见 `datapacks/manosaba/data/enchantment_myc/enchantment/m15/projectile_bypass.json`：仅可附鞍具、对 `minecraft:is_projectile` 伤害增加 100 点基础保护且每级再加 20。`bullet_flying` 在 `m15_a_arrow` 全部消失后对所有仍带保护标签者运行 `bypass_clear` 清除鞍具附魔。
- 施放计数：`status_switch_check` 在通常施放的 `magic_a_main` 末尾或潜行绘制的 `draw_over` 中调用；被控制打断的潜行施放不计。
```

## 联携术：两仪

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 25 MP |
| 冷却 | 15 s |
| 吟唱 | 1.0 s（源码 21 tick，约 1.05 s） |
| 效果 | 吟唱后激发自身 8 格内已有阴阳附着的玩家，按当前附着给予增益或减益，并反转其附着 |

机制：

- 吟唱完成后，以施术者为中心选取 8 格内的存活就绪玩家；仅处理已带阴阳附着、附着冷却已归零且不是挥鸿客的玩家。没有附着的玩家不受影响。
- 当前为阳的玩家：获得速度 II 9 s、力量 II 9 s、急迫 III 9 s；随后其附着翻转为阴，附着时长刷新为 30 s，并进入短暂附着冷却。
- 当前为阴的玩家：获得缓慢 I 9 s、虚弱 II 9 s、挖掘疲劳 III 9 s；随后其附着翻转为阳，附着时长刷新为 30 s，并进入短暂附着冷却。
- 仅按目标当前附着决定效果，与施术者自身当前是阴还是阳无关。效果读取的是吟唱完成时的目标状态。
- 无论是否命中任何玩家，只要吟唱正常完成，这次施放就计入自身的两次切换计数，并可能触发自身附着切换。

```dev
- 技能说明与属性：`datapacks/manosaba/data/magic/function/give/15/magic_b.mcfunction`；`magic_properties` 中 15 的 `cd2:15, cd2d:0, dmp2:25`。`magic_b_main` 仅调用 `api/chant/magic_chant_api {tick:21,slot:b}`。
- 吟唱完成：`datapacks/manosaba/data/magic/function/effection/15/b/magic_b_chantover.mcfunction`。先对 `@a[scores={ready=1,dead=0,m15_attachment=1,m15_attachmentCD=0},distance=..8]` 且非 15 者执行 `active_effs/posi_act`；对 `m15_attachment=2` 同条件者执行 `active_effs/nega_act`；最后调用 `passive/switch/status_switch_check`。
- `posi_act`（目标当前为阳、状态 1）：`speed 9 0`、`strength 9 1`、`haste 9 2`，然后写 `m15_attachment=2`、`m15_attachmentT=30`、`m15_attachmentCD=5`。`nega_act`（目标当前为阴、状态 2）：`slowness 9 0`、`weakness 9 1`、`mining_fatigue 9 2`，然后写 `m15_attachment=1`、`m15_attachmentT=30`、`m15_attachmentCD=5`。两者均不调用自身附着切换。
```

## 解放术：太虚

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 50 MP |
| 冷却 | 120 s |
| 吟唱 | 2.0 s（源码 41 tick，约 2.05 s） |
| 效果 | 向前射出符令；按路径上命中的玩家已有附着分别触发反应，无附着者则施加与施术时自身属性相同的附着，再触发一次联携术激发 |

机制：

- 吟唱 41 tick 后，从眼前 2.5 格处生成一枚符令，沿完成吟唱时的视线方向直线飞行；符令移动不受方块阻挡，约飞行 40 格。
- 符令每 tick 前移 1 格，检测当前位置下方 0.5 格为中心、3 格范围内的所有存活就绪玩家（挥鸿客自身除外）。命中不会使符令停止，路径上可先后处理多名玩家。
- 同一名玩家若尚在附着冷却中，本次符令不会对其生效。
- 目标已有阳：直接触发「敛阳」——施加黑暗 I 6 s、失明 I 6 s，并造成真实伤害，随后清空其附着。
- 目标已有阴：直接触发「透翳」——解除其控制与负面效果，随后清空其附着。
- 目标没有任何附着：先把符令记录的属性赋予目标，随后对其执行一次两仪激发的效果，并把目标附着翻转为相反属性：
  - 吟唱完成时施术者为阳：目标先获得阳附着，随后获得速度 II 9 s、力量 II 9 s、急迫 III 9 s，附着翻转为阴并刷新至 30 s。
  - 吟唱完成时施术者为阴：目标先获得阴附着，随后获得缓慢 I 9 s、虚弱 II 9 s、挖掘疲劳 III 9 s，附着翻转为阳并刷新至 30 s。
- 符令记录的是吟唱完成瞬间、施术者自身切换之前的状态；随后施术者与其他技能一样按两次施放计数处理自身附着切换。这次施放本身计入一次释放。

```dev
- 技能说明与属性：`datapacks/manosaba/data/magic/function/give/15/magic_c.mcfunction`；`magic_properties` 中 15 的 `cd3:120, cd3d:0, dmp3:50`。`c/magic_c_main` 调用 `chant_api {tick:41,slot:c}`。
- 生成：`datapacks/manosaba/data/magic/function/effection/15/c/magic_c_chantover.mcfunction` 在 `anchored eyes positioned ^ ^ ^2.5` 处调用 `ray_main`。`ray_main` 召唤隐形无敌无重力、缩放 0.01、标签 `m15_c,summon` 的盔甲架，复制施术者朝向与 `Rotation`，把 `alive` 设为 40，把施术者的 `m15_attachment` 分数复制给符令，然后调用 `status_switch_check` 与 `ray_loop`。
- 飞行与判定：`ray_loop` 每 tick 对带 `m15_c` 的盔甲架执行 `ray_eff` 并在仍有符令时 `schedule ... 1t replace`。`ray_eff` 在 `alive<=0` 时先 `kill @s`，随后 `tp @s ^ ^ ^1`、播放三角符粒子，再 `execute positioned ^ ^-0.5 ^ as @a[scores={ready=1,dead=0},distance=..3] unless score @s MagicSort matches 15 at @s run hit_eff`，最后把 `alive` 减 1。`alive` 初值 40，每 tick 前移 1 格；代码未对射线路径做方块碰撞检测。
- 命中：`hit_eff` 先对 `m15_attachmentCD>=1` 的玩家返回。若目标 `m15_attachment=1` 调用 `passive/reaction/pn_eff`，若为 2 调用 `np_eff`。若为 0：用 `scoreboard players operation @s m15_attachment = @n[type=armor_stand,tag=m15_c] m15_attachment` 复制符令属性，若为 1 则 `at @s` 调用 `b/active_effs/posi_act`，为 2 则调用 `nega_act`。因此无附着分支实际沿用联携术的激发函数及其 9 s 增益/减益、30 s 附着与 CD 5。
- 切换顺序：`ray_main` 先复制 `m15_attachment` 再调用 `status_switch_check` 切换施术者；符令保存的是切换前的属性。
```

## 固有被动：氤氲更迭

- 挥鸿客自身始终带有阴或阳附着，初始为阳。自身附着不会随时间自然消失，也不会因敌人的反应而清除；每完成两次技能释放，便在第 2、4、6……次释放后切换为相反属性。通常挥毫、潜行挥毫吟唱完成、两仪、太虚各计一次；吟唱被打断不计。
- 其他玩家被附着后，附着持续 30 s，到期自动清空；被附着或触发反应后会获得短暂的再次附着冷却，冷却期间新的附着不生效。
- 其他玩家在已有附着时再被阳性质单独附着，不会叠加或刷新为同属性，而是立即进入交感反应并清空附着。反应由「已有附着属性」与「新增附着属性」共同决定。
- 每次技能命中造成的附着或符令直接触发的反应，均遵循下表；表中顺序为「已有 → 新增」。

| 已有 | 新增 | 反应 | 效果 |
|---|---|---|---|
| 阳 | 阳 | 泰极 | 缓慢 I 5 s、虚弱 II 5 s、挖掘疲劳 V 5 s、凋零 II 3 s、眩晕 21 tick（约 1.05 s） |
| 阴 | 阴 | 否极 | 速度 II 3 s、生命恢复 III 4 s、力量 II 3 s、急迫 V 3 s、抗性提升 II 3 s |
| 阳 | 阴 | 敛阳 | 失明 I 6 s、黑暗 I 6 s，并造成真实伤害 |
| 阴 | 阳 | 透翳 | 解除眩晕与混乱控制，清除缓慢、缓降、中毒、凋零、挖掘疲劳、虚弱 |

- 敛阳的真实伤害为 (40 + floor(施术者魔女化进度 ÷ 4)) × 0.1 点：魔女化进度 0 时为 4.0 点，100 时为 6.5 点。伤害来源归给最近的挥鸿客，伤害类型为 out_of_world。
- 透翳会清除缓慢、缓降、中毒、凋零、挖掘疲劳、虚弱，把剩余不少于 2 tick 的眩晕压到 1 tick，并解除混乱；其他未列出的效果不清除。
- 任何交感反应或到期清空都会使目标的附着归零，并使目标进入短暂附着冷却。自身阴阳切换不视为对自身施加新附着，不会触发任何反应。
- 附着状态以粒子形式显示在他人的头顶，可据此分辨目标当前为阴或阳。

```dev
- 初始化与切换：`datapacks/manosaba/data/magic/function/effection/15/loop/magic_loop_start.mcfunction` 把挥鸿客的 `m15_attachment` 设为 1（阳）；`passive/switch/status_switch_check.mcfunction` 的规则为：`m15_useC<1` 时加 1 并返回；否则置 0，若当前附着为 1 则改为 2，若为 2 则改为 1，并播放音效。
- 计时与显示：`passive/loop/passive_loop_1sec.mcfunction` 每秒将非 15 玩家且 `m15_attachmentT>=1` 的附着时长减 1，归零后调用 `attachment_clear`；挥鸿客自身不参与自然倒计时。若有效附着冷却存在则启动 `cd_timer` 每 tick 递减；每秒对所有就绪玩家运行 `ptc_visible` 显示黑白/白黑过渡粒子，并通过 `status_check` 把挥鸿客自身为 0 的附着重置为 1。
- 新附着：`datapacks/manosaba/data/magic/function/effection/15/passive/attachment/posi_att.mcfunction`（新增阳，状态 1）与 `nega_att.mcfunction`（新增阴，状态 2）。两者均先检查目标 `m15_attachmentCD>=1` 则失败；若已有同属性则分别调用 `reaction/pp_eff`（阳阳）、`nn_eff`（阴阴）；若为相反属性则调用 `pn_eff`（已有阳、新增阴）、`np_eff`（已有阴、新增阳）；若无附着则写入对应属性、`m15_attachmentT=30`、`m15_attachmentCD=5` 并启动 `cd_timer`。
- 反应函数在 `datapacks/manosaba/data/magic/function/effection/15/passive/reaction/`：`pp_eff` 给 `slowness 5 0, weakness 5 1 true, mining_fatigue 5 4, wither 3 1`、`stun_blockchant_api {tick:21}`、`clear_att`；`nn_eff` 给 `speed 3 1, regeneration 4 2, strength 3 1, haste 3 4, resistance 3 1`、`clear_att`；`pn_eff` 给 `darkness 6 0, blindness 6 0`，并以 `(40 + floor(witchProg/4)) × 0.1` 对目标执行 `damage ... out_of_world`（来源为最近 `MagicSort=15`）、`clear_att`；`np_eff` 调用 `api:control_effect/clear/clear_api` 后 `clear_att`。
- 清除：`clear_att` 写 `m15_attachment=0, m15_attachmentT=0, m15_attachmentCD=10` 并启动 `cd_timer`。`clear_api` 清除缓慢、缓降、中毒、凋零、挖掘疲劳、虚弱；若 `stunT>=2` 则置 1；若 `chaos>=1` 则清零混乱。冷却因随即运行的每 tick 递减，实际保护期约 9 tick；直接附着的 CD=5 约 4 tick。
- 状态编码：1=阳，2=阴，0=无。显示粒子与音效的对应关系见 `ptc_visible`、`attachment_cast`、各反应函数。
```
