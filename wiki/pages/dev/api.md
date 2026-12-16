# 接口

本页列出各命名空间 `api` 目录下供其他模块调用的函数，以及没有 `api` 目录但按同一约定对外使用的入口。参数写成宏参数，单位取自函数内注释。源码中没有调用示例的接口不补示例。

宏参数以 `{name:value}` 形式紧跟在函数名后，用 `with storage <存储>` 传入时按存储键名展开。

## api 命名空间

### 镜头震动（camera_shaking）

| 函数 | 参数 | 作用 | 调用示例 |
|---|---|---|---|
| `api:camera_shaking/camera_shaking_core` | `x_yaw`：水平随机偏移，单位 1e-3 度；`y_yaw`：垂直随机偏移，单位 1e-3 度 | 以执行实体的视角随机小幅旋转视线，模拟镜头震动 | `function api:camera_shaking/camera_shaking_core {x_yaw:100,y_yaw:100}` |

- `camera_shaking_core` 把两个随机值写入 `manosaba:data` 的 `camera_shaking`，再由 `camera_shaking_macro` 对执行实体执行 `rotate`。
- 调用点：`props_skadi:effection/unique/nnk_rifle/nnk_rifie_fire_macro`（按散布参数取值），`talent:effection/23_ability_narcolepsy/scatter`（`x_yaw:4000,y_yaw:4000`，即正负 4 度）。

### 爆炸击飞（explosion_motion）

| 函数 | 参数 | 作用 | 调用示例 |
|---|---|---|---|
| `api:explosion_motion/absolute_motion_core` | `x`、`y`、`z`：击飞方向的坐标分量，单位 1 格 | 沿世界坐标方向击飞执行实体 | `function api:explosion_motion/absolute_motion_core {x:0,y:0.3,z:0}` |
| `api:explosion_motion/local_motion_core` | 同上 | 沿执行实体的视线方向（`^`）击飞 | `function api:explosion_motion/local_motion_core {x:0,y:0,z:1}` |

- 两者只有召唤坐标不同：absolute 用 `~`，local 用 `^`；其余流程共用 `parameter_calculation`。
- `parameter_calculation` 按 `k=sqrt(x^2+y^2+z^2)` 求单位向量，末影水晶数量 `crystal_number` 取 `k*100/8` 的整数部分，落点为请求方向反侧约 3.45 格处，爆炸把实体推向 `x`、`y`、`z` 指的方向。
- 击飞前函数会把玩家临时切到创造模式并上移 10000 格，结束后切回原游戏模式并清除爆炸音。
- 调用点：`props_skadi` 的西洋长剑退步与突刺、动态辅助装置、`nnk_rifle` 后坐力。

### 禁止快捷栏（forbid_hotbar）

| 函数 | 参数 | 作用 | 调用示例 |
|---|---|---|---|
| `api:forbid_hotbar/enter` | 无 | 给执行玩家加 `forbid_hotbar` 标签，并立即改写快捷栏 | `function api:forbid_hotbar/enter` |
| `api:forbid_hotbar/exit` | 无 | 移除标签并清除所有改写的屏障物品 | `function api:forbid_hotbar/exit` |

- 持续维护由进度 `api:forbid_hotbar` 完成：触发条件为 `inventory_changed` 且玩家带 `forbid_hotbar` 标签，奖励函数为 `api:forbid_hotbar/slot_detect/start`，因此每次背包变化都会重写一次。
- `slot_detect/start` 对 `container.0` 至 `container.8`：谓词 `api:forbid_hotbar/0` 至 `api:forbid_hotbar/8` 为真时保留原物品，为假时换成名为「物品栏已禁用」的屏障（`item_name` 为 `allow_in_hotbar`，`max_stack_size` 为 1）。谓词 `api:forbid_hotbar/cursor` 为真时清空 `player.cursor`，最后清掉 15 格内掉落的屏障物品并撤销进度。
- `exit` 用 `clear @s barrier[item_name=[{"text":"allow_in_hotbar","color":"red"}]]` 回收屏障。
- 调用点：`props_tiroaw:effection/prison_warden/player_modify`（进入监控）与 `player_remodify`（退出监控）。

### 毒气（gas）

| 函数 | 参数 | 作用 | 调用示例 |
|---|---|---|---|
| `api:gas/gas_core` | `gas_marker_tag`：标记实体的自定义标签 | 把执行位置对齐到方块中心后生成毒气标记实体，转交 `gas_marker_spawn` | 源码中没有调用示例 |
| `api:gas/gas_marker_spawn` | `gas_marker_tag`、`gas_age`（起始年龄，1 刻为单位）、`gas_decay_time`（衰减时长，1 刻为单位） | 在当前位置生成标记实体（标签 `apiGas`、`apiGasNew`）并写入 `apiGasAge`、`apiGasDecayTime`、`apiGasDecayTimer`、`apiGasExpandTime`、`apiGasExpandTimer` | 由 `gas_core` 调用，但只传入 `gas_marker_tag` |

- `gas_core` 只把 `gas_marker_tag` 传给 `gas_marker_spawn`，`gas_age` 与 `gas_decay_time` 没有传入，单独调用时这两个宏无法解析。
- `api:gas/gas_tick` 已加入函数标签 `#api:tick_running`，每刻运行，推进标记实体的 `apiGasExpandTimer`。
- `api:gas/gas_expand` 是空文件（0 行），`gas_tick` 最后一行在源码中被截断，毒气完整机制待确认。

### 判定箱（hitbox）

| 函数 | 参数 | 作用 | 调用示例 |
|---|---|---|---|
| `api:hitbox/start` | `distance`：容许偏差，单位 1 格；`x1`、`y1`、`z1`：一组坐标，单位 1 格；`x2`、`y2`、`z2`：另一组坐标，单位 1 格 | 逐轴比较两组坐标，三轴差值都在正负 `distance` 内返回 1，任一轴超出即返回 0 | `execute store result score @s general_probability run function api:hitbox/start {x1:1,x2:1,y1:1,y2:1,z1:1,z2:1,distance:1}` |

- 参数全部为宏参数，可用 `with storage` 传入一组坐标，见调用点 `props_skadi:effection/unique/nnk_rifle/nnk_rifle_bullet_damage`（`with storage nnk_bullet_headshot_check`）。
- 函数把每轴差值临时写进执行者的 `general_compute`，每次覆盖，因此调用者需要以被比较的一方为执行实体。

### 出界处理（oob）

| 函数 | 参数 | 作用 | 调用示例 |
|---|---|---|---|
| `api:oob/enter` | 无，需以玩家为执行实体 | 给玩家加 `oob` 标签，记录体型、UUID、朝向与药水效果，生成同外观的 `mannequin`（`body_mark`）替身，并启动 `api:oob/detect` | `execute if function api:oob/enter run ...`，见下 |
| `api:oob/exit` | 无 | 按 UUID 找回替身，把玩家送回原位，并按替身的剩余生命值以 `starve` 结算伤害 | `function api:oob/exit` |

- `enter` 的调用范例是 `props_tiroaw:effection/prison_warden/player_modify`：`execute if function api:oob/enter run return run tellraw @s {text:"当前状态无法进入监控",color:yellow}`。`enter` 内部没有显式 `return`，这个判定的成立条件待确认。
- `exit` 的调用范例是 `props_tiroaw:effection/prison_warden/close_monitor`：`function api:oob/exit`。
- `api:oob/detect` 每 4 刻由 `enter` 调度一次，之后每 7 刻自循环，期间继续处理替身的受击与音效。

### 投影（projection）

| 函数 | 参数 | 作用 | 调用示例 |
|---|---|---|---|
| `api:projection/projection_core` | 见下 | 以执行实体视线为方向生成若干弹射物，写入初速度、初始位移与随机散布，并返回 1 | 见下 |

| 参数 | 含义 | 单位 |
|---|---|---|
| `entity_type` | 实体类型 | 无 |
| `entity_nbt` | 实体 NBT | 无 |
| `entity_initial_velocity` | 初速度，注释要求不超过 10 m/tick | 1e-3 m/tick |
| `entity_initial_displacement` | 初始位移，即召唤点位置 | 1 m |
| `entity_number` | 实体数量 | 个 |
| `regular_dispersion` | 弹道散布 | 1e-3 m/tick |

调用示例（函数注释中的示例，原注释用反斜杠续行）：

```
function api:projection/projection_core {entity_type:pig,entity_nbt:{CustomName:[m_tiao],CustomNameVisible:1b},entity_initial_velocity:0.003,entity_initial_displacement:5,entity_number:10,regular_dispersion:300}
```

- 函数内先用盔甲架标记把视线方向换算成三轴分数，再对每个弹射物逐个修改 `Motion`，最后删除标记。
- 调用点：`props_skadi` 的燃烧瓶、火柴、乙醇，`minigames` 第六个游戏的十种枪械与第二个游戏的陨石、风弹。

### 2.5 新增的通用接口

以下目录是 2.5 新增的 `api` 命名空间接口，本页只列入口与用途；带说明文档的见对应目录，其余参数写在函数注释里，使用前先读源码。

| 目录 | 主要入口 | 作用 |
|---|---|---|
| `control_effect/` | `stun/stun_api`、`silence/silence_api`、`blindness/blindness_api`、`bypass_control/bypass_control_api`、`clear/clear_api`、`stun_block/stun_blockchant_api`、`stun_shock/stun_shock_api` | 控制效果：眩晕、沉默、失明、禁止操作、清空、沉默吟唱、眩晕震动；另有 `fbd_atk`、`fbd_clear`、`fbd_move`、`fbd_skill` 等子模块与 `reset.mcfunction` |
| `constant/` | `constant/assign` | 给公共常量赋值，开局与重置时调用 |
| `creaive_fly/` | `fly_start`、`judge`、`jump`、`land`、`normal`、`set_gravity`、`sneck` | 创造模式飞行相关的状态函数（目录名原样拼写为 `creaive_fly`） |
| `math/` | `math/sqrt/math_sqrt_api` 等 | 平方根数学库，含迭代、缩放与取表；说明见 `api/function/math/README.md` |
| `nerf_vanilla_strength_weakness/` | `tick`、`player_tick`、`player_attack_correction_macro`、`score_init` | 修正原版力量/虚弱对玩家攻击力的加成 |
| `particle_ball/` | `core` | 球形粒子效果 |
| `particle_gather_effect/` | `core`、`summon` | 向内汇聚的粒子效果；示例 `{speed:0.1,particle:cloud,range:4,selector:"\"[]\""}`，说明见目录内 `介绍.md` |
| `particle_ring/` | `core`、`core_init`、`transmit`、`execute/core`、`motion_execute/core` | 环形粒子及运动版本；说明见目录内 `介绍.md` |
| `particle_shock_wave/` | `core`、`core_init`、`summon_init`、`set_ring_num/core`、`execute/core` | 向外扩散的粒子冲击波；首次使用需运行一次 `core_init`；说明见目录内 `介绍.md` |
| `player_action/` | `use_item_monitor` | 监听玩家使用物品的动作 |
| `ptc_myc/` | `random_cycle_dot/ptc_api` | Myc 提供的随机环绕点粒子接口 |
| `save_offhand/` | `data_save`、`tick` | 保存副手物品；`tick` 每刻由 `manosaba:game/game_progress` 直接调用 |

`oob/` 也从 5 个文件扩展到 20 个（新增 `enter/`、`exit/`、`interupt/`、`sound/` 等子目录），入口仍是 `api:oob/enter`、`api:oob/exit`、`api:oob/detect`。

## 全局事件记录（manosaba:game/logs）

| 函数 | 参数 | 作用 | 调用示例 |
|---|---|---|---|
| `manosaba:game/logs/log_record` | 无 | 把 `game:logs` 的 `msg` 追加进 `logs` 并在末尾补换行，`manosaba:data` 的 `logNum` 加 1，最后删除 `msg` | 见下 |
| `manosaba:game/logs/log_record_macro` | `msg`：文本组件 | 把 `msg` 追加到 `game:logs` 的 `logs` | 由 `log_record` 内部调用 |
| `manosaba:game/logs/msg_send` | `msg`：文本组件 | 把 `msg` 播报给旁观者、已死亡玩家与 `noclib` 队的玩家，并播放提示音 | `function manosaba:game/logs/msg_send with storage game:logs` |

调用方式：先把文本组件写入 `game:logs` 的 `msg`，再调用 `log_record`。

```
data modify storage game:logs msg set value [{text:"记录内容",color:yellow}]
function manosaba:game/logs/log_record with storage game:logs
```

- 记录内容必须是静态文本：不要在组件里使用 `score`、`selector` 等动态组件，先 `storage` 成静态数据再传入。
- 时间段的写法照抄范例 `manosaba:framework/players/witchprog/ultra_check/trans_killer/trans_log`：先存 `day`、`taskC`、`taskT`，再用宏填入文本组件。
- 游戏结束时 `log_check` 播报「本局复盘」，用 `log_report` 逐条输出 `logs`。

## 伤害（damage:damages）

伤害模块没有供外部直接调用的函数入口，接口是积分项与两个固定标签：伤害由进度触发并写入积分项，其他模块读取积分项。完整数值见[伤害](../systems/damage.md)。

| 伤害类型 | 判定入口 | 累计积分项 | 最新单次积分项 | 程度积分项 |
|---|---|---|---|---|
| 坠落伤 | `damage:damages/fall_damage/fall_test` | `fall_damage` | `fall_stat` | `fall_degree` |
| 玩家伤害 | `damage:damages/player_damage/player_test` | `player_damage` | `playerdmg_stat` | `playerdmg_degree` |
| 动能伤害 | `damage:damages/projectile_damage/projectile_test` | `projectile_damage` | `projectile_stat` | `projectile_degree` |
| 爆炸伤害 | `damage:damages/explode_damage/explode_test` | `explode_damage` | `explode_stat` | `explode_degree` |
| 烧烫伤 | `damage:damages/burn_damage/burn_test` | `burn_damage` | `burn_stat` | `burn_degree` |
| 冻伤 | `damage:damages/freeze_damage/freeze_test` | `freeze_damage` | `freeze_stat` | `freeze_degree` |
| 溺水 | `damage:damages/drown_damage/drown_test` | `drown_damage` | `drown_stat` | `drown_degree` |
| 窒息 | `damage:damages/inwall_damage/inwall_test` | `inwall_damage` | `inwall_stat` | `inwall_degree` |
| 触电 | `damage:damages/shock_damage/shock_test` | `shock_damage` | `shock_stat` | `shock_degree` |
| 其它伤害 | `damage:damages/total_test/total_delay` | `other_damage` | `other_stat` | `other_degree` |
| 流血 | `damage:damages/bleed_damage/bleed_test` | `bleed_damage` | `bleed_stat` | `bleed_degree` |
| 钝伤 | `damage:damages/blunt_damage/blunt_test` | 无 | `blunt_stat` | `blunt_degree` |

记录规则：

- 各类型的保存函数（如 `falldmg_save`、`projectiledmg_save`、`otherdmg_save`）在受伤时把 `HPsave` 与 `HP` 的差写入 `<类型>_stat`，再累加进 `<类型>_damage`。玩家伤害与动能伤害的累计值超过 20 时按 20 计。
- 每次结算前调用 `damage:stat_reset` 把其余类型的最新值清零，因此 `xxx_stat` 只保留最近一次受伤。
- 拒绝条件：玩家不在游戏中（`Playing` 不为 1）时判定函数直接 `return fail`。

利器流血：

- 触发：进度 `clues:sharp`，条件为玩家受击、伤害类型带 `minecraft:is_player_attack`、攻击者主手物品带 `custom_data={sharp:1b}`。奖励函数 `clues:advance/sharp` 给受击者加 `temp_sharp` 标签并调用溅血 `clues:api/blood/splash/blood_splash_assign`。
- 结算：受击者的 `damage:damages/player_damage/playerdmg_save` 检测到 `temp_sharp` 标签后调用 `damage:damages/bleed_damage/bleed_test`，按本次伤害值累加 `bleed_degree`，并写入 `bleed_stat` 为 160。

钝器效果：

- 触发：进度 `damage:blunt`，条件同上但要求攻击者主手物品带 `custom_data={blunt:1b}`。奖励函数 `damage:advance/blunt` 给受击者加 `temp_blunt` 标签并累加 `bluntC`。
- 结算：`playerdmg_save` 检测到 `temp_blunt` 后调用 `blunt_test`，按本次伤害值 3 至 7、8 至 10、11 以上分为 1 至 3 级，把概率写入 `damage:blunt` 的 `stat` 后交给 `blunt_assign` 掷点。

## 线索（clues:api）

| 函数 | 参数 | 作用 | 调用示例 |
|---|---|---|---|
| `clues:api/broken_item/broken_summon` | `name`：名称；`color`：名称颜色；`desc`：描述文本组件数组；`item_model`：物品模型 | 在当前位置生成一个可调查的线索掉落物，带 `surveyable:1b`、`PickupDelay` 32767 | 见下 |
| `clues:api/broken_item/broken_replace` | 同上 | 把同样的线索道具替换到执行玩家的主手 | 同上，换成 `broken_replace` |
| `clues:api/broken_item/broken_replace_offhand` | 同上 | 替换到副手 | `function clues:api/broken_item/broken_replace_offhand {...}` |
| `clues:api/broken_item/multiple_lines/broken_summon` | 同 `broken_summon`，另加 `lines`：行数 | 多行描述的版本，额外写入 `item_name` 为 `special_clue` 与 `max_damage=lines` | 见下 |
| `clues:api/blood/splash/blood_splash_assign` | 无，需位置上下文 | 在位置附近随机生成 5 至 7 处溅血 | `execute as @s at @s run function clues:api/blood/splash/blood_splash_assign` |
| `clues:api/bloody_body/bloodstain` | 无 | 给沾到血的玩家加 `bloody_body` 标签，并在 3 刻后提升血迹等级 | `execute ... as @a[scores={ready=1,dead=0},distance=..0.35] run function clues:api/bloody_body/bloodstain` |
| `clues:api/autopsy_report` | `name`：死者名；`lore`：文本组件数组；`UUID`：接收者 | 生成「<name>的尸检报告」线索掉落物，带 `item_model` 为 `paper` | 由 `manosaba:framework/corpse/corpse_check_macro` 调用 |
| `clues:api/common/common_summon` | `item_model`、`custom_name`、`lore`、`UUID` | 生成任意通用线索掉落物 | 见下 |
| `clues:api/common/common_get` | 无，需以掉落物实体为执行实体 | 读取掉落物的名称、模型与 lore，补上发现时间后重新生成线索，并锁定原掉落物 | 由 `manosaba:framework/survey/magnify_ray/ray_cast_test` 调用 |
| `clues:api/common/lore_append` | `day`、`taskC`（来自 storage `clue:common`） | 给 `clue:common` 的 `lore` 追加发现时间与固定提示行 | `function clues:api/common/lore_append with storage clue:common` |
| `clues:show_clue/show_clue` | `slot`：线索槽编号 | 把光标上的线索放入该槽位，清空光标并广播出示信息 | `function clues:show_clue/show_clue {slot:9}` |

调用示例（取自 `clues:api/broken_item/broken_test` 的注释）：

```
function clues:api/broken_item/broken_replace {name:"牛牛爱吃的草",color:"green",desc:[{"text":"牛牛最爱吃的草料",color:"white",italic:false,bold:false}],item_model:"minecraft:short_grass"}
```

- `broken_summon` 与 `broken_replace` 的开头注释都写明：多行描述不要调用本接口，改为复制函数内容、去掉传参、加 `item_name="special_clue"` 与 `max_damage=x`（x 为行数），或改用 `multiple_lines/broken_summon`。
- 残缺类线索道具是 `minecraft:amethyst_shard` 加 `item_model`，lore 的前三行固定为「线索」、「该道具掉落物状态可被调查」与空行，`desc` 接在第四行的 `⊱` 之后。尸检报告与通用线索用 `minecraft:short_grass` 加 `item_model` 与 `custom_data={clue:1b}`，`PickupDelay` 为 0，并加入 `Clue` 队。
- `common_get` 需要位置上下文与 `@p[tag=eye_detect]`，用于放大镜照射到的线索掉落物。

## 场景武器（manosaba:weapon）

| 函数 | 参数 | 作用 | 调用示例 |
|---|---|---|---|
| `manosaba:weapon/api/weapon_get` | 无，需以展示实体为执行者、以 `@p[tag=eye_detect]` 为取得者 | 依次判定身份、附近玩家、已持有武器、快捷栏空间与武器点数，通过后发放武器掉落物、写日志、清除展示实体 | 由放大镜交互调用；机制细节见[武器](../systems/weapons.md) |
| `manosaba:weapon/api/weapon_summon` | `UUID`：取得者 UUID；`num`：取得者号数；`item`：物品组件 | 在位置生成武器掉落物，写入 `weapon:data` 的名称并记日志 | `function manosaba:weapon/api/weapon_summon with storage weapon:data get` |
| `manosaba:weapon/api/cost_operation` | `cost`：所需武器点数 | 点数足够时扣除，不足时给玩家加 `weaponCost_failed` 标签并 `return` | `function manosaba:weapon/api/cost_operation with storage weapon:data get` |
| `manosaba:weapon/api/weapon_log` | `name`、`custom_name`、`color`、`id`、`components`、`day`、`taskC`、`taskT` | 把「谁拾取了什么武器」写成全局记录 | 由 `weapon_summon` 调用 |
| `manosaba:weapon/api/drop/drop_effect` | `Item`：物品组件 | 在位置生成带 `dropped` 标签的武器展示实体并随机朝向，随后清除原实体 | `function manosaba:weapon/api/drop/drop_effect with storage <存储>` |

- 武器展示实体生成后由 `manosaba:weapon/main/assign/assign_main` 每局重新随机保留，见[武器](../systems/weapons.md)。
- `weapon_summon` 写入的名称键是 `weapon:data get.name`，取自 `game:player.<num> name`。

## 天赋（talent:api）

| 函数 | 参数 | 作用 | 调用示例 |
|---|---|---|---|
| `talent:api/descript/talent_desc_storage` | 无 | 重建 `talent:data` 的 `desc` 存储，按天赋编号写入 `name`、`name_color`、`hover`、`desc` | 由 `talent:scoreboard/scoreboard_init` 调用 |
| `talent:api/descript/send/talent_msg1` | 无，读取执行者的 `TalentSort` | 按编号取 `desc`，用 `talent_desc1` 输出天赋名与悬浮介绍 | `function talent:api/descript/send/talent_msg1` |
| `talent:api/descript/send/talent_msg2` | 同上 | 用 `talent_desc2` 输出天赋的简短说明 | `function talent:api/descript/send/talent_msg2` |
| `talent:api/descript/talent_desc1` | `name`、`name_color`、`hover`、`desc` | 输出带悬浮框的天赋名 | `function talent:api/descript/talent_desc1 with storage talent:data desc.<编号>` |
| `talent:api/descript/talent_desc2` | `name`、`name_color`、`hover`、`desc` | 输出天赋说明正文 | 同上 |

- `talent_msg1` 与 `talent_msg2` 都在 `manosaba:game/game_start_display` 里按展示计时调用，`start_displayT` 为 4 与 1 时各执行一次。
- 单个天赋也可以自行调用，例如 `talent:effection/1_addition_parry/give` 在开局道具发放时调用 `talent_msg1`。

## props_tiroaw 接口

| 函数 | 参数 | 作用 | 调用示例 |
|---|---|---|---|
| `props_tiroaw:api/switch_hands/run` | 无 | 交换执行玩家的主手与副手物品 | `function props_tiroaw:api/switch_hands/run` |
| `props_tiroaw:api/drop_item/mainhand` | 无 | 把主手物品丢成带 `clues` 标签的掉落物并清空主手 | `function props_tiroaw:api/drop_item/mainhand` |
| `props_tiroaw:api/drop_item/offhand` | 无 | 同上，作用于副手 | `function props_tiroaw:api/drop_item/offhand` |
| `props_tiroaw:api/item_operation/switch_item` | 无 | 把快捷栏、盔甲、副手与 27 至 32 号槽存进末影箱，再清空这些位置 | `function props_tiroaw:api/item_operation/switch_item` |
| `props_tiroaw:api/item_operation/return_item` | 无 | 从末影箱把上述槽位原样放回 | `function props_tiroaw:api/item_operation/return_item` |
| `props_tiroaw:api/item_operation/hotbar_clear` | 无 | 只清空快捷栏、盔甲、副手与 27 至 32 号槽 | 由 `switch_item` 调用 |
| `props_tiroaw:api/health_operation/data_get` | `data`：生命值上限变化量，正为增加、负为减少 | 修改生命值上限，降到 0 及以下时走 `karoshi` 处死 | `function props_tiroaw:api/health_operation/data_get {"data":-2}` |
| `props_tiroaw:api/health_operation/health_operation` | `health`：新的上限增量 | 用 `max_health` 修饰符 `health_set` 写入上限变化 | 由 `data_get` 调用 |
| `props_tiroaw:api/health_operation/karoshi` | 无 | 处死上限归零的玩家；带 `katana` 标签时先清空妖刀 | 由 `data_get` 调用 |
| `props_tiroaw:api/reborn/reborn` | 无 | 把玩家恢复成活着的开局状态：重置 `ready`、`dead`、`Playing`、`ghost_state`、`health_operation`，重新分配魔法与号数 | 源码中没有调用点（待确认） |
| `props_tiroaw:api/reborn/num_assgin` | `num`：号数 | 把指定号数分配给玩家 | `function props_tiroaw:api/reborn/num_assgin {"num":1}` |

- `data_get` 开头有「绕过」判定：`incorporeityStatus` 大于 0 时直接 `return fail`。
- `data_get` 的注释写明 `data` 为负表示扣除上限，为正表示增加，为 0 表示只刷新。调用点是任务失败惩罚与天赋效果，例如 `tasks:task_frame/fail_punish/punish_assign`。

## 魔法接口（magic:api）

现行魔法只有 `magic` 命名空间，公共接口在 `magic:api`；旧 `magics` 的 `use`、`magic_tick` 与旧冷却循环均已删除。施法由 `advancement/ask/magic_a.json`、`magic_b.json`、`magic_c.json` 触发；`magic:data magic_base.<编号>`（由 `magic:magic_properties` 写入）保存所有魔法的编号、名称、解锁值、三段冷却与魔力消耗。

| 函数 | 参数 | 作用 | 调用示例 |
|---|---|---|---|
| `magic:api/ask/magic_a/magic_a` | 无，读取执行者的 `MagicSort` | 通常术入口：撤销入口进度；`forbidSkill` 不为 0 时返回；`cd1d` 不为 -1 时转 `cd_running`；把 `MagicSort` 写入 `magic:data ask.magicsort` 后转 `info_cast` | `function magic:api/ask/magic_a/magic_a` |
| `magic:api/ask/magic_a/info_cast` | `magicsort`：魔法编号 | 从 `magic_base.<编号>` 取出该魔法的冷却、小数位与魔耗，转 `magic_cost` | `function magic:api/ask/magic_a/info_cast with storage magic:data ask` |
| `magic:api/ask/magic_a/magic_cost` | `cd1`：冷却整数秒；`cd1d`：小数位（0.1 秒）；`dmp1`：魔力消耗；`magicsort`：魔法编号 | 预扣 `dMP` 并换算成 `MP`，不足时转 `mp_insufficient`；足够时调用 `use_magic_trigger`，写入 `cd1`/`cd1d`，再转发 `magic:effection/<编号>/a/magic_a_main` | 由 `info_cast` 调用 |
| `magic:api/ask/magic_a/cd_running` | 无 | actionbar 提示「法术正在冷却中!」并播放非法音效 | 由 `magic_a` 在冷却未归零时调用 |
| `magic:api/ask/magic_b/magic_b`、`info_cast`、`magic_cost`、`cd_running`、`mp_insufficient` | 同通常术，冷却字段为 `cd2`/`cd2d`、魔耗为 `dmp2` | 联携术的同一套入口；最终调用 `magic:effection/<编号>/b/magic_b_main` | 同 magic_a |
| `magic:api/ask/magic_c/magic_c`、`info_cast`、`magic_cost`、`cd_running`、`mp_insufficient` | 同通常术，冷却字段为 `cd3`/`cd3d`、魔耗为 `dmp3` | 解放术的同一套入口；最终调用 `magic:effection/<编号>/c/magic_c_main` | 同 magic_a |
| `magic:api/ask/magic_unlock/magic_unlock` | 无，读取执行者的 `MagicSort` | 解锁入口：撤销 `magic:ask/magic_unlock` 进度，写入 `magicsort` 后转 `info_cast` | `function magic:api/ask/magic_unlock/magic_unlock` |
| `magic:api/ask/magic_unlock/info_cast`、`unlock_check`、`unlock_success`、`witchprog_insufficient` | `magicsort`、`unlock_value` | 读取 `magic_base.<编号>` 的解锁值并与 `witchProg` 比较；足够走 `unlock_success`，不足时按百分比提示 | 由入口函数调度 |
| `magic:api/mp/change/mp_change_loop` | 无 | 每刻把 `dMP` 结算进 `MP` 并自循环；`manosaba:game/game_start` 直接启动 | 由 `game_start` 调用 |
| `magic:api/mp/change/mp_plus`、`mp_minus`、`dmp_check` | 无 | 按 `dMP` 正负逐点换算 `dMP` 与 `MP` | 由 `mp_change_loop` 内部调用 |
| `magic:api/mp/return/mp_return_api` | `sort`：技能槽位（1 通常、2 联携、3 解放） | 按 `sort` 与 `MagicSort` 返还该次施法预扣的魔力 | 示例 `function magic:api/mp/return/mp_return_api {sort:2}` |
| `magic:api/cd/decrement/cd_minus_loop` | 无 | 按小数位逐次递减 `cd1`、`cd2`、`cd3`、`mcd1`、`mcd2` 并自循环；`game_start` 直接启动 | 由 `game_start` 调用 |
| `magic:api/cd/decrement/<冷却>/<冷却>_execute` | 无 | 单个冷却的 `cdd` 计时与递减；归零时播放冷却完成提示音 | 由 `cd_minus_loop` 调用 |
| `magic:api/cd/display/cd1_display`、`cd2_display`、`cd3_display` | 无 | 在 actionbar 显示对应技能的冷却与魔力值 | `function magic:api/cd/display/cd1_display` |
| `magic:api/chant/magic_chant_api` | `tick`：吟唱持续刻数加 1；`slot`：`a`/`b`/`c` | 开始吟唱：播提示音、调用 `api:control_effect/stun/stun_api {tick}`、写 `chantingT` 与 `isBlindness` 0、打 `chanting_<slot>` 标签，调度 `magic_chant_loop` 1 刻并播放动画 | 由需要吟唱的 `magic_<x>_main` 调用，如 `{tick:60,slot:a}` |
| `magic:api/chant/magic_chant_loop`、`chant_failed`、`chant_failed_macro`、`chant_failed_macro2` | 见源码 | 推进吟唱、检测打断与失败处理 | 内部使用 |
| `magic:api/chant/anim/chanting_anim`、`chanting_anim_loop`、`anim_eff` | 见源码 | 吟唱动画 | 由吟唱 API 调用 |
| `magic:api/chant/trigger/magic_trigger`、`magic_trigger_macro` | 见源码 | 吟唱成功后的技能转交：按槽位进入 `magic_<x>_chantover` | 由吟唱循环调用 |
| `magic:api/use_magic/use_magic_trigger` | 无，读取执行者的 `MagicSort` | 每次成功结算魔力后调用；写死若干特殊魔法的附加钩子（6 号魔力共享、11 号记录、10001 号迅捷等），普通魔法无需登记 | 由 `magic_cost` 内部调用 |
| `magic:api/pointer/magica_pointer_assign`、`magicb_pointer_assign`、`magicc_pointer_assign`、`<编号>/magicX_pointer` | 见源码 | 按 `MagicSort` 分派三个槽位的技能指示器；各编号自己的显示写在 `pointer/<编号>/` | 由指针显示流程调用 |
| `magic:api/warn_area/radius_warn_api` | `rpt`、`delay`、`radius`（`rpt × delay + 1 = radius`） | 生成红/黄两色预警区域粒子，用于范围技能读条 | 见函数注释 |
| `magic:api/dead_reason/dead_reason_propereties`、`murder_reason_propereties` | 见源码 | 向玩家死亡数据写入自定义死因/凶杀播报模板；通常死亡与凶杀两套文本 | 供死亡模块调用 |

- 施法顺序：`advancement` 触发 → `magic_a/b/c` → `info_cast` → `magic_cost` → `use_magic_trigger` → `effection/<编号>/<槽位>/magic_<槽位>_main`。吟唱技能在 main 里进入 `chant`，成功后再转 `magic_<槽位>_chantover`。
- `magic_base.<编号>` 的 `cd1` 至 `cd3` 是冷却整数秒，`cd1d` 至 `cd3d` 是小数位（0.1 秒），`dmp1` 至 `dmp3` 是魔耗，`unlock_value` 是解放术所需 `witchProg`。全部编号（含活动的 10000、10001）均在 `magic_properties.mcfunction` 中定义。
- `MagicSort` 的抽取在 `manosaba:game/operation/magic/sort_random.mcfunction`（`random value 1..15`）；活动的 10000、10001 由专门流程发放。
- 常见调用点：`talent` 的天赋、`magic_book` 的书页和 `props` 的技能道具都会改写 `dMP` 或调用 `mp_return_api`；新增魔法应优先复用 `mp`、`cd`、`chant` 接口，不要自建冷却积分项。

## 施术道具（magic_book:api）

`magic_book` 是 Tiroaw 制作的施法道具模块，包含魔法书与书页两类道具。接口位于 `magic_book/function/api/`；完整参数、物品属性与触发流程见 `datapacks/manosaba/data/magic_book/介绍.md` 与源码。

| 目录 | 函数 | 作用 |
|---|---|---|
| `api/load/` | `main`、`data_get`、`clear`、`warn` | 读取魔法书/书页数据，校验并提示，清理残留 |
| `api/use/` | `detect` | 检测玩家使用施术道具的事件 |
| `api/use/change_select/` | `main`、`add_select_tag`、`remove_select_tag`、`message` | 魔法书切换选中书页：维护 `select` 标签并显示提示 |
| `api/use/using_magic/` | `main`、`magic_cost`、`mp_insufficient`、`damage`、`remove_magic` | 施放选中法术：校验并消耗书页耐久/魔力，不足时提示，最后移除或更新书页 |
| `api/give/` | `return_mainhand`、`return_offhand`、`illeagal_operation_main`、`illeagal_operation_off` | 将书页归还主手/副手，处理非法操作 |
| `api/display/` | `display` | 书页/魔法书的显示 |

- 书页可改的 `custom_data` 只有 `magic_sort`、`max_damage`、`dmp` 与 `item_name`；魔法书可改 `max_capacity`、`cast_enhancement`、`mp_consume` 与 `item_name`。
- 新增法术只需要补 `magic_book:paper/<编号>/give` 与 `paper/<编号>/effection/main`、`loop`、`anchor`、`ray` 等效果函数，详见[扩展](extending.md)与 `magic_book/介绍.md`。
## 小游戏（minigames:api）

| 函数 | 参数 | 作用 | 调用示例 |
|---|---|---|---|
| `minigames:api/start_msg` | `name`：游戏名；`color`：游戏名颜色；`desc`：任务简述；`target`：任务目标 | 向 `Playing=2` 的玩家播报本场小游戏信息，返回 1 | 见下 |

```
function minigames:api/start_msg {name:"",color:"",desc:"",target:""}
```

- 输出先是标题「本场小游戏信息」，随后依次是游戏名、简述、目标三段，标签颜色固定。

## 文件位置

- `datapacks/manosaba/data/api/function/`：镜头震动、爆炸击飞、禁止快捷栏、毒气、判定箱、出界、投影，以及 2.5 新增的控制效果、数学、粒子、飞行、副手保存等
- `datapacks/manosaba/data/manosaba/function/game/logs/`：全局事件记录
- `datapacks/manosaba/data/damage/function/`、`datapacks/manosaba/data/damage/advancement/`：伤害与异常状态
- `datapacks/manosaba/data/clues/function/api/`：线索接口
- `datapacks/manosaba/data/manosaba/function/weapon/`：场景武器
- `datapacks/manosaba/data/talent/function/api/`：天赋描述
- `datapacks/manosaba/data/props_tiroaw/function/api/`：主副手、生命值、物品与复活接口
- `datapacks/manosaba/data/magic/function/api/`：魔法接口（`magic:api`）；`datapacks/manosaba/data/magic_book/function/api/`：施术道具接口（`magic_book:api`）
- `datapacks/manosaba/data/minigames/function/api/`：小游戏开始提示
