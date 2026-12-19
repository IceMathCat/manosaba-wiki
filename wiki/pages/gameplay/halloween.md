# 万圣惊魂夜

「万圣惊魂夜」是 beta2.5.0 新增的限时主题活动玩法，和默认的『囚庭演定』共用大厅、地图与开局框架，但从身份、胜负目标到可用的生存手段都换了一整套规则：**预备魔女要与同伴找到八卦炉、投入魔能燃料充能，炸开大门撤离；南瓜幽灵在黑暗的监狱里追猎；杀意魔女则要清空其他人类，争取最后一个离场。**

> 这是管理员／活动开启的玩法，不是每局随机出现的模式。普通大厅界面与「开始演定」仍按普通局写文案；活动局由外部预先把模式开关打开后开始。没有找到供普通玩家在游戏内切换模式的按钮或道具，也不要把「大厅随机」当作进入方法。

相关页面：[南瓜幽灵的三种魔法](../systems/magic/10001-pumpkin-ghost.md)、[活动物资池](../systems/props/by-source.md#万圣惊魂夜物资点)、[物资点总览](../systems/supplies.md)、[伤害与异常状态](../systems/damage.md)。

## 身份与人数

活动不使用普通局的预备魔女／共犯／魔女三分法，也没有「找魔女并审判处刑」的主线。每次开局只会分到下列三种身份之一：

| 身份 | 人数 | 要做什么 |
|---|---|---|
| 预备魔女 | 其余全部玩家 | 与同伴寻找八卦炉、搜集并投入燃料，在计时结束前从炸开的大门或最后的特殊逃离点撤离 |
| 杀意魔女 | 按参演人数计算，可能没有 | 杀死其他人类；只有自己成为场上最后一名存活人类时才能撤离，拿高额个人分 |
| 南瓜幽灵 | 恰好 1 人 | 阻止人类逃离，清理所有人类；没有任何撤离资格 |

- 默认每 **9 人**分配 1 名杀意魔女，向下取整：4–8 人局没有杀意魔女，9–17 人 1 名，18–26 人 2 名。大厅的对应设置可以改变这个基数，所以实际阵容以开局身份提示为准。
- 南瓜幽灵每局必有一名，但由系统从参演者中按各自的「魔女潜质」加权抽取；未抽中者会继续积累，已被抽中的人下一次的中选概率回落。这个概率跨局成长，不是每局独立同概率抽选。
- 身份在开局时秘密告知：预备魔女与杀意魔女会看到各自的获胜目标，南瓜幽灵会收到专属提示与技能。不要把它当成普通的魔女审判：处刑与投票不是这里的主要出口。

```dev
- `manosaba:game/game_start` 根据 `manosaba:data simulate_mode` 分发：0 为『囚庭演定』，1 为『万圣惊魂夜』。全数据包只有 `scoreboard objectives add simulate_mode dummy` 与 `data_reset` 的 `scoreboard players add ... 0`，没有任何写入 1 的函数；该值跨局保留，须由管理员／外部预先执行 `/scoreboard players set manosaba:data simulate_mode 1`。大厅「开始演定」仍硬编码普通局，开局门槛由 `lobby:trigger_items/effection/start` 检查 `ready≥4`。
- 身份：`manosaba:game/mod/cele_1th/role_assign/role_assign.mcfunction`。预备魔女 role=1，杀意魔女 role=4，南瓜幽灵 role=-1；没有 role=2/3。杀意魔女数 `floor(ready / accomplice_per_player)`，`accomplice_per_player` 默认 9（大厅设置 storage `manosaba:data`），`killer_assign` 逐个把 role=0 的随机玩家转成 4；名额为 0 时跳过。
- 南瓜幽灵：`role_assign/pumpkin_ghost/pumpkin_assign` 每次随机抽一个 `num=1..ready` 的候选，`pumpkin_check` 掷 `majoFinalize=1..100`，按其 `majoProb` 分档命中：20→1–90（90%）；17–19→1–80（80%）；14–16→1–70（70%）；11–13→1–60（60%）；8–10→1–50（50%）；5–7→1–40（40%）；1–4→1–30（30%）；未命中则 1 tick 后重新抽人。`player_reset` 把新玩家 `majoProb` 置 1；`pumpkin_operation` 令未中选且 ready 的非幽灵 `majoProb+1`（上限 20），中选者走回落函数。活动 `pumpkin_fallback` 的注释与部分分支存在疑点，因此不给出回落精确概率。
```

## 开局：约 20 秒内发生了什么

1. **场景切换与固定体型**：进入永夜的监狱，时间固定在午夜、日夜循环关闭、摔落伤害关闭；所有玩家体型统一为正常大小，不做普通局的随机体型。
2. **保护与编号**：开局仍有失明、黑暗、缓慢、高额抗性与虚弱保护。所有参演者会被秘密编上 1–20 的号码并分到对应队伍，供后续技能、目标与击杀结算识别。
3. **分配身份与封印魔法**：身份、个人目标和身份标题先后展示；普通玩家开局没有魔法，只收到「你的魔法似乎被封印了，尝试在探索中寻找解封道具吧…」的提示。
4. **传送、发放物品**：玩家被送入万圣监狱的起始位置并拿到基础物品；随后解除定身，开始流血与常规循环。
5. **八卦炉、任务与撤离流程启动**：首日集会讲话结束后解除保护、生成八卦炉、打开物资点，并开始牵制计分与结局监测；开局约 8 秒后也会按常规框架开始日常任务。

- 首日仍有特殊全员集会与讲话，但典狱长的木牌、雕像换成了万圣专属造型，南瓜幽灵会被单独传送到讲台附近；迟到不在宴会厅集合范围内的人会扣血。讲话结束后才会真正解除开局保护并开放逃生玩法。
- 因为开局魔法被整体封印，普通对局一开始的随机魔法分配在活动局不会执行。只有拿到并正确使用专属道具「锚忆结晶」，普通玩家才能随机获得一种魔法并解锁解放术。

```dev
- 入口：`game_start.mcfunction:29-30` 把 `start_displayT` 设 20 并调度 `mod/cele_1th/game/mode1_start`；后者 `time set midnight`、`doDaylightCycle false`、`fallDamage false`，启动 `loop/mode1_loop_*`、`game_start_display` 和 `score/reset_total`。
- `game_start_display` 分支：19→`start/matches19`（重给保护、`num_assign`）；17→移速/跳跃基值归零；15→旁白；14→`role_assign`；10→身份信息；9→`matches9` 再保护；7→`prison_tele_start`；5→物品栏；4→`matches4`：全存活 `MagicSort -1` 并提示，非活动才执行 `magic_assign`；-2→`matches1`（`pumpkin_operation`、恢复移速0.1/跳跃0.42、日数0、8s后daily_task_start、武器）；-4→`frame/cauldron/init`；-5→`start/tip_msg`。
- 体型：`scale_random_1.mcfunction:2-3` 在 simulate_mode=1 时强制 `scale=1.0, player_scale=1000`；普通局才随机。
- 集会：`tasks:function/frist_day_task/frist_task_start`（活动专属木牌/雕像与鬼传送到 `frame/pumpkin/tele/pumpkin_warden`）、`gather.mcfunction:15` 改调 `frame/firstday_task/gather_detect`，迟到者在 `x430..451,y5..10,z477..523` 之外被 `props_tiroaw` 扣血；`frist_task_finish` 解屏障、随机传鬼、开放物资、20s后启动 bossbar/计分与武器循环、15s后牵制检测、约20s后结局检定。
```

## 逃生目标：八卦炉、燃料与撤离

### 1. 找到八卦炉并投入魔能燃料

- 每局从全岛 **19 个固定候选位置**中随机选 **3 个**摆放八卦炉；不是固定房间必刷，也没有第四个普通炉。
- 正常充能方式是主手拿着活动专属的「魔能燃料」道具，对八卦炉右键两次：第一次只是确认警告，**第二次才真的把主手整组投入**。投进去的燃料会全部消耗，不能撤回。
- 每次投入的充能值 = 该燃料单件魔能 × 整组数量。进度条按时间逐步结算，不是瞬间跳满；全部结算完后总进度等于各次投入之和。
- 进度充满后不能再投入；如果手里拿的是一般的道具或没有燃料标识的东西，炉子只会提示不可放入。

| 燃料名称 | 品级 | 单件魔能 | 单组最多数量 |
|---|---|---:|---:|
| 棉絮 | 白 | 1 | 20 |
| 小树枝 | 白 | 2 | 10 |
| 书 | 白 | 2 | 5 |
| 碎布 | 白 | 3 | 8 |
| 干草捆 | 绿 | 5 | 6 |
| 灌木枝 | 绿 | 5 | 3 |
| 刷子 | 绿 | 10 | 2 |
| 铜矿地质标本 | 蓝 | 10 | 5 |
| 固体酒精 | 蓝 | 10 | 4 |
| 铸铁件 | 蓝 | 12 | 4 |
| 炭块 | 蓝 | 15 | 3 |
| 丝菲洗发露 | 蓝 | 18 | 2 |
| 大铁锅 | 蓝 | 24 | 1 |
| 大憨批望远镜 | 紫 | 20 | 1 |
| 焦炭 | 紫 | 25 | 1 |
| 投资金条 | 金 | 25 | 2 |
| 木质的典狱长雕像 | 金 | 30 | 1 |
| 翡翠宝石 | 金 | 35 | 1 |
| 欧洲之星 | 红 | 45 | 1 |
| 机密文件 | 红 | 50 | 1 |
| 蓝冰 | 红 | −50 | 1 |

- **蓝冰是负燃料**：投入不会清空已有进度，而是让总进度倒扣 50 点；进度最多扣到 0，不会变成负数。
- 活动物资池用上表这批特殊燃料替换了普通对局的燃料类道具；物品的来源房间、抽取概率与每次搜索 6–8 件的规则见[活动物资池](../systems/props/by-source.md#万圣惊魂夜物资点)与[物资点总览](../systems/supplies.md)。
- 同种道具在活动里作为燃料时可能有不同说明或品级；以活动局实际取得的说明为准。

```dev
- 候选与刷新：`frame/cauldron/assign.mcfunction` 在 `(501,7,511)` 等 19 个坐标 `summon armor_stand {Tags:["cauldron"]}`，再 `execute as @e[limit=3,sort=random,tag=cauldron,type=armor_stand] at @s run function .../cauldron/summon`，随后杀掉临时盔甲架；`summon` 建 `item_display`（模型 `magics:magic_4c`）与交互实体并打 `cauldron` 标签。
- 燃料数据：`manosaba:function/game/mod/cele_1th/props/<颜色>/<名>.mcfunction`，每件 `item_name="fuel"` 并带 `fuel_power`；上表来自 21 个文件逐一读取。`cauldron/interaction/click_detect.mcfunction` 检查主手 `item_name="fuel"`；第一次点仅提示并给 `has_been_warned`，第二次调 `add_exitprog`。`add_exitprog` 读主手数量×`fuel_power` 加 `manosaba:data mode1_dexitProg`、清整组并调 `exitprog/update`。蓝冰 `fuel_power=-50`，`exitprog/down` 对已有的 `exitProg` 扣减且下限 0。
- 进度结算：`exitprog/update.mcfunction` 每5t运行：存量 `dexitProg>0` 时 `dexitProg−1, exitProg+1`；`dexitProg<0` 时 `dexitProg+1, exitProg−1`（不低于0）；`up`/`down` 也各以5t为步长。bossbar 绑 `mode1_exit`，由 `cauldron/bossbar_init` 用 `storage game:mode1 {max_exitprog}` 初始化。`init` 先数存活预备魔女并封顶14，再 `execute store result ... $(exit_factor) ... manosaba:data alive`；`exit_factor` 的写入点未在回收数据中找到，不能确定固定满值。
```

### 2. 充能满 → 一分钟爆破 → 大门开启

1. 进度达到上限时，全体收到「充能进度已满，准备爆破」提示，并被告知大门将在一分钟后爆破、南瓜幽灵已进入强化状态。
2. 这 60 秒内倒计时持续显示；南瓜幽灵获得强化（见下节「强化」）。
3. 60 秒结束，大门被炸开，所有人可见「大门已开启」；越过已开启大门、撤离到指定外侧区域的存活人类会被判定为成功撤离。
4. 开门 30 秒后开始全图辅助：此后每 30 秒让所有存活且非幽灵的玩家发光 5 秒，方便彼此确认位置与撤离路线。

**撤离资格与得分**

- **预备魔女**：大门开启后随时可以从撤离区离开，也可使用最后的特殊逃离点。成功撤离者立即离场旁观，个人积分 +125，同时给预备魔女阵营总分 +125。
- **杀意魔女**：不能和普通人类一起正常撤离。只有当她是场上**唯一仍存活的非幽灵玩家**时，才允许通过撤离区离开；成功撤离后个人积分 +200、获得「最后离场者」标记，然后旁观。若还有别的存活人类，进入撤离区不会成功。
- **南瓜幽灵**：不能撤离，进入撤离区不触发撤离。
- **最后的特殊逃离点**：当场上存活的人类与杀意魔女合计只剩 **1 人**时，三个八卦炉中会随机指定一个变成免充能的特殊逃离点并公告。右键这个炉子可以直接撤离；右键其他炉子只提示「此处不是特殊逃离点」。它不要求先完成主炉充能。

```dev
- `gateway/gateway_powered.mcfunction`：给当时存活 `role=-1` 加 `mode1_pumpkin_pro=1`，标题提示，`blasting_progress=60`，开始 bossbar 与每秒递减。`gateway/update` 到 0 调 `blasting`：音效、在 `(441,7,406)` 引爆 `electric_grenade`、clone 恢复门口区域、显示 `finish` bossbar，启动 `escape_detect` 并在30s后首次调 `highlight`。`highlight` 每次给存活 `role≥0` `glowing 5s`，由 `blasting` 每30s重排。
- `escape_detect` 每5t检查存活玩家 `z=407,dz=-200`（即门后区域）→ `goal/escape_trigger`。`escape_trigger:1-29`：鬼直接返回；`role=4` 且还有其他存活人类时调 `killer_escape_failed` 提示“场上还有除你以外的其他人类存活，无法撤离”；预备魔女 +125 个人分与 `mode1:role1+125`；成功撤离的杀意 +200 个人分并打 `last_escape_killer`，不调 `role1`；均设 `dead=-1`、旁观入 escape 队，广播并离场。
- 最后逃离点：`frame/cauldron/escape_point/detect`（由 `mode1_loop_5sec` 每5s调用）统计 `role≠-1` 的 `ready=1,dead=0` 存活数恰为1时 `activate`：`is_escape_point_open=1`，随机给一个 `cauldron` 交互实体加 `escape_point` 标签并公告；`click_detect` 先检查该点，若玩家10格内有该点直接 `escape_trigger`，否则提示。
```

## 南瓜幽灵：追击者的玩法

南瓜幽灵不是普通的第四种阵营，而是一只带专属装备、魔法与限制的追击怪物；击杀会滚雪球，但过度跳跃或乱出刀也会被自己的硬直惩罚。完整技能数值见[南瓜幽灵](../systems/magic/10001-pumpkin-ghost.md)，这里只列与追猎、生存和计分直接相关的规则。

### 光、声音与「生气」

- **南瓜头与视野**：平时南瓜幽灵处在失明状态，头上的南瓜是熄灭的。当 **16 格内出现任何存活的非幽灵玩家**（包括预备魔女与杀意魔女）时会被激怒：头饰变成发光的南瓜灯，获得短暂夜视并恢复正常视物。目标离开 16 格后还会延续约 5 秒，随后恢复原状。
- **心跳声是双向的距离提示**：人类靠近南瓜幽灵时会听到越来越快的监守者式心跳，越近越响、间隔越短；南瓜幽灵也能听到附近人类的心跳。心跳表是双方判断距离的重要线索，不是只有鬼才有的雷达。

| 人类听到鬼的距离 | 大约节奏 | 音量 |
|---|---|---:|
| 超过 32 格 | 无声 | — |
| 16–32 格 | 约每 1.5 s 一次 | 0.2 |
| 12–16 格 | 约每 1 s 一次 | 0.4 |
| 8–12 格 | 约每 0.75 s 一次 | 0.6 |
| 4–8 格 | 约每 0.5 s 一次 | 0.8 |
| 4 格以内 | 约每 0.25 s 一次 | 1.0 |

- 南瓜幽灵自己一侧只对 24 格内的人类心跳有反应。开局提示中的「24 格」是鬼端范围；人类端实际听到的心跳阈值更高。

```dev
- `pumpkin_loop_5t` 每5t对鬼执行 `heartbeat_main`、`target_detect`。`target_detect:3-13` 检查16m内存活 `role≥1`，有则 `mode1_pumpkin_angryT=20`，由0→1时执行 `unblind`：`angry=1`、自身夜视1s、清失明黑暗、头换 `jack_o_lantern` 激活模型；无目标后逐次−1，归0执行 `blind` 清状态并换回 `carved_pumpkin`。`target_detect:10` 的直接补失明命令被注释，失明由其他通用逻辑给，不把该行当生效。
- `heartbeat_main`/`heartbeat_eff`：每0.25s检查，人类端 `role=1..` 且与鬼距离分档，`heartbeat_eff` 有 `>32` 跳过、`16..32` 每6次、`12..16` 每4次、`8..12` 每3次、`4..8` 每2次、`..4` 每1次，音调/音量按档；鬼端只对24m内人类触发、音量1.6。
```

### 装备、跳跃与攻击后摇

- 南瓜幽灵戴南瓜头和专属胸甲「万圣幽灵马甲」，拿一把专属剑；装备与体型明显强化了防护、抗击退和生存能力。
- **跳跃有代价**：主动按空格跳起后，若不在先前硬直中，会立即获得约 **1.3 秒硬直**。在主动跳跃的硬直期间出刀不会造成伤害，也不会触发后续攻击后摇。
- **每次攻击都有「擦刀」硬直**：攻击命中后的收招时间取决于姿态与是否强化。自然下落时的空中攻击后摇最短；普通站立／落地攻击较长；开门后的强化状态会明显缩短落地攻击后摇。具体见下表。

| 攻击情形 | 命中后的攻击硬直 |
|---|---|
| 空中（未落地）出刀 | 约 0.55 s |
| 普通落地出刀 | 约 2.35 s |
| 强化后的落地出刀 | 约 1.55 s（比未强化落地缩短约 35%） |

- 硬直期间无法行动，也不会被你刚刚命中的目标反打所“抵消”。自然下落过程中命中不会触发主动跳跃的那种额外惩罚，但仍有对应后摇。

```dev
- 装备：`frame/pumpkin/init/pumpkin_init`、`cloth/pumpkin_head`、`cloth/pumpkin_head_powered`、`cloth/pumpkin_chestplate`。头 `carved_pumpkin`→`jack_o_lantern`（绑定诅咒、unbreakable、max_damage100、custom_data armor）；胸甲道具名“万圣幽灵马甲”（leather_chestplate 染色、绑定诅咒），`armor +20`、`armor_toughness +20`、`movement_speed +0.04`、`attack_damage −1.0`；主手“自恃无恐之人的哀鸣”（`netherite_sword`、模型 `jailer_sickle`、锋利 I、8.0伤害、2.3s攻速、3m、aoe sweep0.9）；`scale=1.32`、`knockback_resistance=9999`、`player_scale=1320`。
- 跳跃：`mode1_loop_1t:2` 每t检查鬼的 `api:keyboard/space`，非硬直则 `pumpkin_jump_limit` → `api:control_effect/stun/stun_api {tick:26}`（约1.3s）；`role1n_attack_detect` 开头 `stunT≥1` 直接返回 fail。
- 后摇：`weapon/main/use_limit/attack_test.mcfunction:4` 在模拟模式且鬼攻击时转 `role1n_attack_detect`。命中读 `last_hurt_by_player_memory_time`，`beHurtT=90..` 的受害者得到速度 III 2s、`witchProg+10`（封顶100）；自身 `stun_api`：强化且落地 31t（约1.55s）、空中 11t（约0.55s）、普通落地 47t（约2.35s）。`jump_atk_tip` 的提示与上述判定一致。
- `pumpkin_loop_5t:6` 的 `listen/detect` 与 `mode1_loop_1sec:8` 的每秒 `sector_detect` 是注释废案；实际牵制由 `frist_task_finish` 调度 `sector_detect_loop`，实际聆听是魔法技能，不是潜行被动监听。
```

### 强化状态

- 充能进度满、进入 60 秒爆破倒计时时，南瓜幽灵进入强化：落地攻击的擦刀硬直缩短约 35%。
- **强化后才压流血**：活动模式的角色流血时，只有强化后的南瓜幽灵在场，流血自伤才按每次 0.25 点结算；未强化时这部分流血伤害不会扣除，而且活动模式不会因流血进行休克重新分级。普通局仍是每次 0.5 点并正常复查休克。
- 强化只是给存活着的鬼；若鬼在充能期间已不在场，不会凭空复活。

```dev
- `gateway_powered:12` 给存活 `role=-1` `mode1_pumpkin_pro=1`；`role1n_attack_detect` 以该分数选择31t代替47t；`damage:damages/bleed_damage/bleeding.mcfunction:24-27`：非模拟 0.5；模拟且存在 `role=-1,mode1_pumpkin_pro=1,ready=1,dead=0` 时 0.25；仅非模拟调 `hemorrhagic_degree`。
- 胜利分数与强化无关，分数按下节单独结算。
```

### 击杀奖励与滚雪球

- 南瓜幽灵每击杀一名玩家：个人积分 **+100**，立即回复 **50 点魔力值**，三个技能（聆听、闪现、置锚）的冷却各减少 30 秒，并播放专属反馈音与切换追猎音乐。
- 它的胜负只看自己的个人分，因此得分来源本质上就是击杀与击杀的效率，而不是阻止充能本身。

```dev
- `goal/role1n_kill.mcfunction:16-32`：个人 `score+100`、`dMP+50`、各技能冷却按条件−30s、短暂夜视/速度、BGM切换；`role1n_kill` 由死亡结算在鬼为击杀者时调用。
- 三技能详情见 `systems/magic/10001-pumpkin-ghost.md`；得分 reset 见 `game/score/reset_total` 与 `score_init`。
```

## 牵制计分：「身手矫健」与「转危为安」

除了撤离，靠近并周旋于南瓜幽灵附近的人类还能用胆子换分。首日讲话结束一段时间后启用，按每秒判定：

- **什么算牵制**：与南瓜幽灵距离不超过 **6 格**的任意存活人类；或处于鬼正前方约 **±30° 的窄扇形、距离 6–16 格**内的人类。不是只要看到鬼就算，必须实际贴近或在它眼前正面游走。
- **身手矫健（+15）**：每名人类累计牵制满 30 秒结算一次，个人积分 +15；若其身份为预备魔女，阵营总分也 +15。随后个人牵制计时与显示进度重置，累计牵制总秒继续增长。全队会收到「玩家 X 已牵制南瓜幽灵 N 秒」的播报，N 为这名玩家累计牵制的总秒数。全队累计牵制总时长达到 120 秒时还有额外挑战音效。
- **转危为安（+10）**：一名已累计至少 1 秒牵制计时的玩家远离南瓜幽灵到 **32 格或更远**时，若其累计牵制时长达到 **15 秒**，立即结算个人积分 +10（预备魔女同时加阵营总分 +10），并清空累计；若不足 15 秒，只是结束计时，不得分。
- 每次「身手矫健」或「转危为安」只在该玩家仍存活时累计；死亡或重置后不保留跨局累计。牵制是高风险副业，核心撤离分远高于单项牵制。

```dev
- `frame/pumpkin/holdback`：`frist_task_finish:33` 在讲话结束后安排 `sector_detect_loop` 每1s以鬼位置执行 `sector_detect`。`:4` ≤6m 的任一非幽灵存活玩家→`holdbacking`；`:6` 位于 `positioned ^ ^ ^20 rotated as 鬼 positioned ^ ^ ^17.32 as @s[distance=..10]` 的正面窄扇形→`holdbacking`。
- `holdbacking:1-5` 对玩家 `mode1_holdbackT+1`、`mode1_holdbackTtotal+1`；个人计时到30走 `report`：个人计时清零、全员音效+行动栏及播报（累计总秒）、个人 `score+15`，若 `role=1` `mode1:role1+15`；累计总秒120仅额外挑战完成音效。
- `sector_detect:8` 对已累计≥1秒且距鬼≥32m 玩家→`escape_success`：累计<15只清 `holdbackT` 与 `holdbackTtotal`；≥15则提示音、行动栏“转危为安 +10”、`score+10`，预备魔女 `mode1:role1+10`，清零。
```

## 积分与胜负结算

### 分数从哪里来

| 事件 | 个人积分 | 阵营／记录分 |
|---|---:|---|
| 预备魔女成功撤离 | +125 | 预备魔女阵营 +125 |
| 牵制满 30 秒结算「身手矫健」 | +15 | 若是预备魔女，预备魔女阵营 +15 |
| 累计牵制≥15 秒后远走 32 格「转危为安」 | +10 | 若是预备魔女，预备魔女阵营 +10 |
| 每有一名预备魔女死亡 | — | 杀意魔女一方总分 +100 |
| 杀意魔女个人击杀玩家 | +100 | — |
| 杀意魔女成为最后非幽灵人类并成功撤离 | +200 | 获得最后离场者标记，不计预备魔女阵营分 |
| 南瓜幽灵击杀玩家 | +100 | 无阵营分，只计鬼的个人分；另回 50 魔力、三技能冷却 −30 s |

### 谁会获胜

结算在首日讲话结束后启用，游戏会持续观察，不一定是固定某分钟强行停止。先看存活者，再看比分：

1. **预备魔女立即胜**：场上已经没有任何「存活或成功撤离的杀意魔女」、没有存活的南瓜幽灵，且仍有存活预备魔女时，预备魔女一方立即获胜，不再比较分数。
2. **无人生还**：连一名存活参演者都没有时，本局无人获胜。
3. **还有非幽灵存活者就先不比分**：只要还有存活的人类（预备魔女或杀意魔女），本轮结算不比较前三方分数，继续游戏。即使杀意魔女已经提前用特殊条件撤离，只要其他人类还活着，也不会立刻判她获胜。
4. **非幽灵存活者归零后才看分数**：
   - 预备魔女阵营总分高于杀意魔女一方总分，且高于南瓜幽灵个人分（并且超过已撤离杀意魔女的个人分）→ **预备魔女阵营胜**。
   - 存在成功撤离的最后离场杀意魔女，且其个人分高于南瓜幽灵个人分 → **杀意魔女胜**。
   - 南瓜幽灵仍存活，且其个人分高于预备魔女阵营总分 → **南瓜幽灵胜**。
   - 以上都不满足 → **无人获胜（平局）**。

> 实战中最容易误解的一点：**分数不是单纯比三方总分**。预备魔女方用阵营总分，南瓜幽灵用其个人分，杀意魔女则必须有人成功以最后撤离者身份离场且个人分压过鬼；若还有人类活着，游戏会继续，不立即结算。

```dev
- 通用 `game_end_detect` 每5s检查，day≥1且非调试时按 `simulate_mode` 转到 `mod/cele_1th/game/ending/game_end_detect`；首次由 `frist_task_finish:36` 结束后20s安排。`mode1_killed_player`、`role4_kill`、`role1n_kill` 等负责写入分数；`dead_operation:4` 每死一名 role=1 给 `mode1:rolek+100`；`reset_total` 清 `mode1:role1/rolek` 和鬼个人 score。
- 顺序（`game/ending/game_end_detect.mcfunction:4-29`）：①没有存活/已撤离的 role4、没有存活 role=-1、且有存活 role1 → `happy_end`；②没有任何 `ready=1,dead=0` → `draw_end`；③统计 `#game:alive` 非幽灵存活数 ≠0 → return；④仅当为0：a) `mode1:role1 > mode1:rolek` 且无 `last_escape_killer` 且 `mode1:role1 >` 鬼个人score → `happy_end`；b) `mode1:role1 > mode1:rolek`、`>` 已撤离杀手个人分、`>` 鬼个人分 → 3s `happy_end`；c) 有 `last_escape_killer` 且鬼存活、该杀手个人score>`鬼个人score` → 3s `killer_win`；d) 鬼存活且 `mode1:role1 <` 鬼个人score → 3s `pumpkin_win`；e) 其他3s `draw_end`。
- 四个结局均停声换乐、清空结局 schedule、给全场黑暗9s，2s后 `game/game_end/game_reset`。`pumpkin_win:12` 的获胜者名字选择器要求 `role=-1,dead=0,tag=last_escape_killer`，而该标签只发给撤离的 role=4，正常对局很可能是空名字的显示缺陷，不应把它当玩法规则。
- 另：`mode1_killed_player` 等标题文本与提示可在 `ending/endings/` 读取；平局“本次模拟中没有阵营/个人的表现足以胜出”。
```

## 活动专属物资与魔法

### 特殊燃料与负燃料

上文的 21 种魔能燃料是活动物资点最核心的新道具：普通局用来当燃料的家具、材料等，在活动池里换成了带魔能值的版本。蓝冰是唯一的负燃料，可用来拖慢对方或制造混乱；其余燃料品级越高，单件充能总体越高。

### 锚忆结晶：活动里重新获得魔法的钥匙

- 一次性主动道具「锚忆结晶」（使用需要约 3 秒，最多叠 2 个）。活动中的普通玩家开局没有魔法；拿到结晶并使用后，若你**不是南瓜幽灵且当前还没有任何魔法**，会短暂受到失明、黑暗、缓慢与缓降（各约 4 s），随后随机获得一种魔法并解锁解放术。
- 已有魔法的人不能再次使用；南瓜幽灵使用无效。它是普通玩家在活动中获得魔法的唯一已证实途径，所以看到队友拿到魔法不要默认是开局随机分配的。

```dev
- 燃料列表及数值见 `manosaba:function/game/mod/cele_1th/props/`；锚忆结晶定义 `props/gold/identity_crystal.mcfunction`，效果 `active/identity_crystal/eff_main.mcfunction:3-17`：非鬼、`MagicSort<1`、存活检查；给4s失明/黑暗/缓慢/缓降，置 `MagicSort=0,magic3=1`，调 `magic:operation/magic/magic_assign` 后 regive A/B/C 并解锁解放术；触发进度 `manosaba:advancement/mode1/identity_crystal.json:14`。
```

### 别和普通食物混淆

- **万圣糖果**是道具包里的万圣节风味糖果（基底糖、恢复少量饱食），但当前版本没有发放它的途径，也没有列入活动物资池，因此既不是活动补给也不是保底奖励。
- 新食物包里的薄荷糖、棉花糖等普通糖果不是活动专属道具，不要仅凭名字把它们算进万圣池。活动燃料、锚忆结晶与鬼的专属装备才是本轮核实属于该玩法的物品。

```dev
- 万圣糖果：`props_wyy:function/give/common/green/halloween_candy.mcfunction`，`minecraft:sugar`、`food nutrition=1,saturation=0.5`、无 `custom_data`；全包检索没有调用者或池配置。普通食物在 `food/function/give/`。
- 活动物资池结构（377 行、164 名称、594 槽、每次搜索 6–8 件、物资桶高度 54/55）已由 `supplies.md`、`by-source.md` 记录；`summon_chest/init` 在模拟模式给 `general_random +4`，`count_update` 把 general 帧计数设为 4，是活动抽取件数更高的原因。
```

## 重置与收尾

- 活动结束后清空本局计划任务、八卦炉展示与交互实体、魔法锚点、临时分数、强化／牵制／愤怒计时及最后离场标记，被炸开或改动的场景会还原；玩家回大厅并可继续下一局。
- 管理员设置的模式值不会随一局重置自动归零，所以若之后想恢复普通『囚庭演定』，需要把模式值设回 0，或重新进入默认世界。
- 活动局中的死亡同样会留下遗体、中断会话并允许观战；但身份是南瓜幽灵时不会走普通处刑／押解流程。对局结束前请把目标与计分看作独立的万圣规则，不要套用普通局的胜负条件。

```dev
- `game_reset` 清通用结局调度与魔法等，5s后回大厅；`score/reset_total` 在 `mode1_start:3` 与 `scoreboard_init:403` 调用，重设 `mode1_*`，清零 `mode1_exitProg/dexitProg/gatewayT/is_full/is_escape_point_open`、清相关 schedule、bossbar init {max_exitprog:1}、恢复 fallDamage true。`entity_reset` kill `tag=cauldron` 并 clone 1001 42 1076.. 到 437 3 399 复原场景；开门时 `blasting:8` 另 clone 门前区域。
- `player_reset` 清 `mode1_heartT/mode1_pumpkin_angryT/mode1_pumpkin_angry/mode1_holdbackT/mode1_holdbackTtotal/mode1_pumpkin_pro` 与 `last_escape_killer`；`magic_reset:59-60` 清鬼锚点的 armor_stand/item_display；`M/game/score/reset/schedule_reset` 清各循环。
- 本期未在回收包发现向 `simulate_mode` 写值的命令；`data_reset` 仅 `add 0`，故跨局保留。若以后修正补上归零或大厅入口，本页“管理员开启”与重置说明需同步更新。
```
