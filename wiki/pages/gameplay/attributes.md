# 玩家属性

局内玩家的各项数值：生命值、魔力值、血型、魔女化、压力值、越狱进度、好感度、饱食度与伤害加成。

## 生命值

- 基础最大生命值为 20，即 10 颗心。最大生命值会被伤情、道具、饰品与魔法改变。
- 饰品组合「远野汉娜 + 橘雪莉」使最大生命值增加 50%、攻击伤害增加 50%，详见[饰品](../systems/accessories.md)。旧版「二阶堂希罗 + 月代雪 + 樱羽艾玛」的最大生命值 -50% 已移除，现仅每刻回复 1 点魔力。
- 魔女每秒获得 3 s 再生 255；杀意魔女每秒获得 3 s 再生 II，每 30 s 还会再获得一次 3 s 再生 II；大厅内未参与对局的玩家获得 5 s 再生 255。
- 回血与异常状态的治愈见[伤害与异常状态](../systems/damage.md)。

```dev
| 积分项 | 含义 |
|---|---|
| `HP` | `health` 积分项，读取玩家当前生命值 |
| `HPmax` | 每 5 刻由 `attribute max_health get` 写入，即当前最大生命值（含修饰符） |
| `HPsave` | `HP` 等于 `HPmax` 时记录为 `HPmax`，用于回血与异常状态判定 |

- 最大生命值的修饰符：`props_tiroaw` 的 `health_set`（加法），由伤情与道具驱动；饰品 `plugin:hanna_sherii` 加 50%（乘法）。2.5.0 中 `plugin:hiro_yuki_ema` 不再修改最大生命值，只每刻加 1 点 `MP`。
- 回血与异常状态治愈由 `datapacks/manosaba/data/damage/function/` 处理。
```

## 魔力值

- 魔力值本身没有上限，但自然恢复最多只到魔力上限，初始为 100。
- 自然恢复每秒 0.5 点（每 2 s 恢复 1 点），只对可以恢复的玩家生效。
- 恢复在第一天第一个任务完成后才启动，对应开局的提示「魔力值恢复、玩家受伤将在第一次任务结束后逐步解禁，请注意...」。
- 带有禁止恢复标签、或被部分魔法效果暂停恢复的玩家不获得自然恢复。
- 审判期间魔力值暂存：开庭时清零并停止恢复，闭庭时返还并重新恢复。
- 2.5.0 删除了旧状态栏：魔法冷却与自身魔力值改为手持魔法道具时查看；意志力不再直接展示，并改称魔女化进度。
- 教程称玩家魔力值小于 100 时每秒恢复 4 点；现版本实际每秒恢复 0.5 点，以游戏内为准。
- 「魔法步枪」每次耗尽射击会削减 25 点魔力上限（最低到 0），并把当前魔力清零、使魔女化进度增加 12。上限提高的途径与武器详情见对应页面。

```dev
- `MP` 为魔力值积分项，本身没有上限；`MPmax` 为魔力上限，`player_reset` 将其设为 100。
- `framework/players/mp/regeneration` 每 40 刻运行一次：对 `ready=1`、`dead=0` 且 `MP < MPmax`、`canMPRegen=1` 的玩家调用 `regeneration_eff`，加 1 点 `MP`，即每秒 0.5 点。
- `regeneration_eff` 仍排除带 `Magic_prohibition` 标签的玩家；`canMPRegen` 默认 1，魔法 2 进入时置 0、离开时置 1，魔法 4 的循环会把恢复置 0；`MagicSort=6` 时每次恢复还会额外加 1 点 `dMP`。
- 审判期间：开庭时把 `MP` 存入 `MPsave` 并清零，停止恢复；闭庭时返还并重新启动恢复。
- 旧的 `cd1`、`cd2`、`MP`、魔女化档位 actionbar 与 `always_title/assign` 调用均已注释（`更新日志2.5+.txt` 第 8 条）。
```

## 血型

- 每名玩家在身份分配时随机获得一种血型：A、B、O、AB 各占四分之一，另有 0.1% 的概率为隐藏的「???」型。
- 血型本身没有角色增益；它影响血迹堆叠，也会被部分道具与魔法读取。
- 生成的血迹会继承生成者的血型。当新血迹落在已有同血型血迹附近（0.6 格内）且同型血迹已有 5 滩以上时，新血迹会合并叠到附近一滩上，不再单独新增一滩。
- 死亡玩家的遗体会保留其血型。

```dev
- 分配写在 `framework/players/identity/blood_type/assign`，由 `identity_assign` 调用：`random value 1..4` 写入 `blood_type`，再以 0.1% 概率覆盖为 5。编号对应 1=A、2=B、3=O、4=AB、5=???；目标 `blood_type` 定义在 `scoreboard/scoreboard_init.mcfunction`。
- 血迹：`clues:blood/drop/blood_data_transmit` 把生成者的 `blood_type` 存入血迹实体并置 `bloodStack` 为 1；每次血迹落地时 `clues:blood/drop/blood_onground` 调用 `blood_stack`，统计 0.6 格内同血型的既有血迹，达到 5 时才执行 `blood_stack_trans`（`bloodStack` 加 1 并移除新落下的那一滩）。
- 遗体：`manosaba:framework/dead/dead_effect` 把死者的 `blood_type` 复制给 `Corpse` 假人；采血针（`props_tiroaw:effection/lancet`）与魔法 10 按血型分流。
```

## 魔女化与压力值

### 魔女化的分档与结算

- 魔女化进度是 0 至 100 的隐藏数值，2.5.0 起不再由状态栏常驻显示。低意志影响仍按 50 至 60、61 至 70、71 至 80、81 至 90、91 至 100 五档判定。
- 各种事件先给出一笔压力值变化，变化量超过 5 时开始结算：每 3 刻结算 1 点，每点让魔女化进度上升 1，同时给予 6 s 反胃。
- 上升方向按倍率结算，倍率取值 1 至 3，默认 1；下降方向不受倍率影响，每 3 刻回落 1 点，魔女化进度跟随下降 1。
- 魔女化进度超过 100 时按 100 计，低于 0 时按 0 计。
- 魔女的压力值变化被忽略，魔女化进度固定为 100。
- 开局保护：首次开庭前，魔女化进度到 20 就不再上升；首次开庭后取消这一上限，只保留 100 的封顶。
- 教程称「魔女化升至50%以上」时开始受到低意志影响，实际对应魔女化达到 50。

```dev
| 积分项 | 含义 |
|---|---|
| `witchProg` | 魔女化进度，取值 0 至 100 |
| `dwitchProg` | 魔女化的待结算变化量；大于 0 为上升，小于 0 为下降 |
| `dwitchProgMulti` | 变化量结算到 `witchProg` 的倍率，取值 1 至 3，默认 1 |

- `dwitchProgMulti` 的默认值由 `manosaba:data` 的同名积分项决定，不在 1 至 3 之间时取 1。
- `game_progress_3t` 每 3 刻对 `dwitchProg` 绝对值大于 5 的玩家调用 `wcp_operate`，每次结算 1 点。
- 上升：`dwitchProg` 减 1，`witchProg` 加 `dwitchProgMulti`，并给予 6 s 反胃；下降：`dwitchProg` 加 1，`witchProg` 减 1。
- 边界：`witchProg` 超过 100 时设为 100 并清空剩余变化量；低于 0 时设为 0。每 5 刻把小于 0 的 `witchProg` 重置为 0。
- 开局保护：全局 `manosaba:data case` 小于 1 时，`witchProg` 大于等于 20 的待结算增长每次被扣掉 1，因此停在 20；`case` 大于等于 1 后这一限制失效，只剩 100 的封顶。旧版的天赋 15 豁免随天赋模块一并失效。
- 魔女化结算与旧状态栏函数写在 `datapacks/manosaba/data/manosaba/function/framework/players/always_title/`；其中两处 actionbar 输出已注释，只保留数值结算。魔女化结算受 `case` 影响，`case` 在 `framework/tribunal/tribunal_start.mcfunction` 中递增。
```

### 哪些事件会改变压力值

| 事件 | 对象 | 压力值变化 |
|---|---|---|
| 5 格内有玩家死亡 | 预备魔女 | 上升 30 |
| 5 格内有玩家死亡 | 共犯、杀意魔女 | 下降 15 |
| 发现遗体 | 发现者中的预备魔女 | 上升 10 |
| 吃下不可名状的糊状物 | 食用者 | 上升 2 |
| 与一名玩家同行满 30 s | 计时达到 30 的玩家 | 下降 1 |
| 独处检定成功 | 预备魔女 | 下降 30 |

```dev
- 变化量写入 `dwitchProg`，由 `wcp_operate` 在每 3 刻的结算中消费。
- 死亡带来的变化写在 `manosaba:framework/dead/dead_effect`；发现遗体的变化写在 `manosaba:framework/corpse/corpse_discovered`；糊状物写在 `interaction/food/`；同行计时写在 `framework/players/affinity/`。
```

### 魔女化较高的影响

魔女化进度达到 50 后，每 30 s 检测一次，按档位有概率获得一个负面效果。审判期间不检测，魔女本身不参与检测。

| 魔女化进度 | 程度 | 预备魔女 | 共犯 | 杀意魔女 |
|---|---|---|---|---|
| 50 至 60 | 轻度 | 10% | 5% | 10% |
| 61 至 70 | 中度 | 14% | 7% | 14% |
| 71 至 80 | 中度 | 20% | 10% | 20% |
| 81 至 90 | 重度 | 24% | 12% | 24% |
| 91 至 100 | 重度 | 30% | 15% | 30% |

预备魔女在同一次检测中还可能进入独处检定，概率为 1.5%、2.5%、5.5%、7.3%、9.3%（按魔女化进度从低到高）。独处检定与杀意魔女转化见[阵营与身份](factions.md)。

```dev
- 压力值检测 `witchprog_check` 每 30 s 运行一次，审判期间暂停。只对 `witchProg` 大于等于 50 且不是魔女的玩家判定。
- 各档概率分别写入 `stressProb`，独处检定概率写入 `ultraProb`，命中的随机值写入 `stressDebuff`。
- 压力值检测与负面效果写在 `datapacks/manosaba/data/manosaba/function/framework/players/witchprog/`。
```

### 低意志效果：预备魔女

每个档位内随机出现一种效果，效果等级按罗马数字标注。

轻度：

| 效果 |
|---|
| 缓慢 I 3 s，反胃 II 7 s |
| 缓慢 I 3 s，凋零 I 4 s |
| 反胃 II 10 s |
| 反胃 II 6 s，中毒 I 2 s |
| 饥饿 II 3 s，缓慢 I 3 s |

中度：

| 效果 |
|---|
| 缓慢 II 3 s，反胃 II 12 s |
| 缓慢 I 5 s，凋零 I 3 s |
| 反胃 II 16 s，饥饿 I 10 s |
| 反胃 II 6 s，中毒 I 2 s，缓慢 I 3 s |
| 饥饿 II 3 s，缓慢 I 3 s |
| 2 点伤害，溺水（轻度） |
| 2 点伤害，窒息（轻度） |
| 2 点伤害，触电（轻度） |

重度：

| 效果 |
|---|
| 缓慢 II 10 s，反胃 II 20 s，黑暗 II 9 s |
| 缓慢 I 15 s，凋零 255 级 1 s，失明 II 7 s |
| 反胃 II 16 s，饥饿 I 10 s，缓慢 VI 3 s，失明 I 2 s |
| 反胃 II 6 s，中毒 I 4 s，缓慢 I 3 s，黑暗 I 7 s |
| 饥饿 II 10 s，缓慢 I 10 s，黑暗 I 12 s |
| 4 点伤害，溺水（中度） |
| 4 点伤害，窒息（中度） |

```dev
源码内按随机值分档，效果强度写作「时长 秒 等级」，等级 0 即 I 级。

| 轻度随机值 | 效果 | 中度随机值 | 效果 |
|---|---|---|---|
| 1 至 5 | 缓慢 3 s 0，反胃 7 s 1 | 1 至 5 | 缓慢 3 s 1，反胃 12 s 1 |
| 6 至 8 | 缓慢 3 s 0，凋零 4 s 0 | 6 至 8 | 缓慢 5 s 0，凋零 3 s 0 |
| 9 至 12 | 反胃 10 s 1 | 9 至 12 | 反胃 16 s 1，饥饿 10 s 0 |
| 13 至 15 | 反胃 6 s 1，中毒 2 s 0 | 13 至 15 | 反胃 6 s 1，中毒 2 s 0，缓慢 3 s 0 |
| 16 至 17 | 饥饿 3 s 1，缓慢 3 s 0 | 16 至 17 | 饥饿 3 s 1，缓慢 3 s 0 |
|  |  | 18 | 2 点伤害，溺水轻度 |
|  |  | 19 | 2 点伤害，窒息轻度 |
|  |  | 20 | 2 点伤害，触电轻度 |

| 重度随机值 | 效果 |
|---|---|
| 1 至 5 | 缓慢 10 s 1，反胃 20 s 1，黑暗 9 s 1 |
| 6 至 8 | 缓慢 15 s 0，凋零 1 s 255，失明 7 s 1 |
| 9 至 12 | 反胃 16 s 1，饥饿 10 s 0，缓慢 3 s 5，失明 2 s 0 |
| 13 至 15 | 反胃 6 s 1，中毒 4 s 0，缓慢 3 s 0，黑暗 7 s 0 |
| 16 至 17 | 饥饿 10 s 1，缓慢 10 s 0，黑暗 12 s 0 |
| 18 | 4 点伤害，溺水中度 |
| 19 | 4 点伤害，窒息中度 |
```

### 低意志效果：共犯

- 轻度与预备魔女相同，只有凋零改为凋零 I 2 s。
- 中度：

| 效果 |
|---|
| 缓慢 I 3 s，反胃 II 6 s |
| 缓慢 I 3 s，受到 0.5 点怪物伤害 |
| 反胃 II 8 s，饥饿 I 15 s |
| 反胃 II 6 s，中毒 I 2 s，缓慢 I 3 s |
| 饥饿 II 7 s，缓慢 I 3 s |

- 重度与预备魔女相同。

```dev
| 中度随机值 | 效果 |
|---|---|
| 1 至 5 | 缓慢 3 s 0，反胃 6 s 1 |
| 6 至 8 | 缓慢 3 s 0，0.5 点怪物伤害 |
| 9 至 12 | 反胃 8 s 1，饥饿 15 s 0 |
| 13 至 15 | 反胃 6 s 1，中毒 2 s 0，缓慢 3 s 0 |
| 16 至 17 | 饥饿 7 s 1，缓慢 3 s 0 |
```

### 低意志效果：杀意魔女

- 轻度与共犯相同。
- 中度与预备魔女相同，其中三项直接伤害由 2 点改为 5 点。
- 重度在预备魔女的基础上多出一种：11 点伤害，触电（中度）。原有随机值 18 与 19 的伤害也改为 11 点。

```dev
- 杀意魔女的重度多出随机值 20：11 点伤害，触电中度；随机值 18 与 19 的伤害同为 11 点。
- 三套分级都写在 `datapacks/manosaba/data/manosaba/function/framework/players/witchprog/` 下，按 `role` 取值分派。
```

## 魔女化进度

- 魔女化进度取值 0 至 100，预备魔女开局为 0，魔女固定为 100。
- 达到 50 后开始受到低意志影响。
- 预备魔女达到 80 后才能累积武器获取进度。
- 各魔法的解放术解锁阈值由该魔法自己的解锁阈值判定，不再统一按旧魔女化阶段换算；例如医者（9）为 75，渊洄者（14）与挥鸿客（15）为 70，详见[魔法总览](../systems/magic/index.md)。
- 转化为杀意魔女的条件见[阵营与身份](factions.md)。

```dev
- 魔女化进度即 `witchProg`。`witchProg` 的结算、阈值与武器获取进度的判定分散在 `framework/players/witchprog/` 与 `framework/players/role/`。
```

## 越狱进度

- 越狱进度显示在「越狱进度」进度条上，上限 100，每秒刷新一次。
- 开庭时进度条隐藏，闭庭 10 s 后重新显示。
- 任务完成时结算：本次进度等于任务数值乘以系数再除以 10。
- 系数等于 20 加上大厅设置里的加成，再减去存活人数除以 2 的整数部分。加成取值 0 至 15，每次调整 3。
- 非预备魔女完成任务时会先记 3 点，下一天开始时从总进度中扣除。
- 进度达到 100 时预备魔女胜利。

```dev
- 越狱进度存储在 `manosaba:data exitProg`，每秒刷新一次。
- 任务完成时按 `tasks:task_frame/exitprog/add` 结算。
- 加成 `exit_addition` 取值 0 至 15，每次调整 3。
- 非预备魔女完成任务时把 3 点记入 `kill_reward exitProg`，下一天开始时扣除。
```

## 好感度

- 好感度是玩家对其他玩家的隐藏值，开局为 0，每名对方玩家各有一份，按号数 1 至 20 区分。
- 同行计时：每秒检查 6 格内有没有其他存活玩家，有就给自己对那名玩家的计时加 1。好感度为负的对象不计。
- 每 5 s 结算一次：计时达到 30 时好感度加 1，计时减 30，同时压力值下降 1。
- 数据包里另有一套抱团判定没有接入，游戏里不会出现。

```dev
- 好感度存储在 `affinityN`（N 为对方号数 1 至 20），开局为 0；同行计时为 `companionNT`。
- 每 5 s 检查一次：`companionNT` 达到 30 时，`affinityN` 加 1，`companionNT` 减 30，`dwitchProg` 减 1。
- 抱团判定 `affinity_main` 在数据包内没有被调用，是否生效待确认。
```

## 饱食度

- 待在大厅里的玩家持续获得饱和效果，不会饿。
- 已经死亡的本局玩家每 5 刻获得 30 s 饱和 255。
- 局内食物：在餐厅交互点空手右键获得「不可名状的糊状物」，营养 6，饱和 8。食用后获得 6 s 反胃，压力值上升 2。
- 魔女化上升会给予饥饿效果，见上文。

```dev
- 大厅与死亡玩家的饱和写在 `manosaba:always_run_5t.mcfunction`；糊状物写在 `interaction/food/`。
```

## 伤害加成

- 基础攻击伤害为 1.0。
- 原版力量与虚弱药水效果被修正：每级力量只增加 1 点面板攻击伤害，每级虚弱只降低 1 点面板攻击伤害。
- 预备魔女不再有攻击伤害惩罚：2.5.0 移除了原来的 25% 减伤，预备魔女与其他人一样按正常倍率造成伤害。
- 调查阶段全体玩家的攻击伤害降低 999.9，直接攻击无效，阶段结束时恢复。
- 仪礼剑激活形态：攻击伤害加 20，攻击速度减 3.0，横扫伤害比 0.65。
- 道具、饰品与魔法另有各自的攻击伤害修饰符，见对应页面。

```dev
- 原版力量与虚弱的修正由 `api:nerf_vanilla_strength_weakness/player_tick` 每刻执行（由 `props_skadi:props_tick` 调用）：先移除 `api_attack_correction`，再按效果等级重新添加。原版力量每级 +3、虚弱每级 -4，修正量为力量每级 -2、虚弱每级 +3，合计每级力量 +1、每级虚弱 -1。
- 旧版预备魔女的 `manosaba:role1`（-0.25，乘法）添加语句已在 `game/start_display/matches9.mcfunction` 中注释；`trans_killer` 中移除该修饰符的语句也已注释，不再生效。
- 调查阶段为 `survey:forbid_pvp` -999.9（加法）；仪礼剑激活形态为 `manosaba:cere` 攻击伤害加 20、攻击速度减 3.0、横扫伤害比 0.65。
```

## 状态与常见效果

- 无敌：开场展示期间获得 339 s 抗性 IX；审判庭期间全程抗性 255；死亡被拦截后获得 5 s 抗性 V。
- 隐身：由道具与魔法给予，例如监狱长道具给予无限隐身。
- 加速与减速：移动速度基础值为 0.1，被定身时为 0；魔女化上升会给予缓慢。
- 无敌、隐身与加速没有统一的状态记录，由状态效果与属性实现。

```dev
| 积分项 | 含义 |
|---|---|
| `Playing` | 0 不在游戏中，1 正在游戏 |
| `ready` | 0 未准备，1 已准备 |
| `dead` | 0 存活，1 死亡 |
| `deadtest` | 死亡检测，为 1 时进入死亡流程 |
| `num` | 玩家号数 1 至 20 |
| `role` | 身份：1 预备魔女，2 共犯，3 魔女，4 杀意魔女 |
| `majoProb` | 魔女分配权重 1 至 20 |
| `MagicSort` | 魔法种类 |
| `magic3` | 解放术是否已解锁；通常术与联携术开局直接发放，魔女与共犯的 `magic3` 由 `majo_operation` 置 1，预备魔女需用 `magic_unlock` 解锁 |
| `cd1`、`cd2`、`cd3` | 通常术、联携术、解放术冷却，单位秒；另有 `cd1d`、`cd2d`、`cd3d` 记录十分之一秒 |
| `MP`、`MPsave` | 魔力值、审判期间暂存的魔力值 |
| `MPmax` | 魔力上限，初始 100，可被魔法步枪的耗尽射击削减 |
| `canMPRegen` | 是否允许自然恢复，默认 1 |
| `blood_type` | 血型：1=A、2=B、3=O、4=AB、5=??? |
| `witchProg`、`dwitchProg`、`dwitchProgMulti` | 魔女化进度、待结算变化量、倍率 |
| `HP`、`HPmax`、`HPsave` | 当前生命值、最大生命值、回血记录 |
| `undead` | 免死次数，大于 0 时死亡被拦截并减 1 |
| `cereUnlock`、`cereT` | 仪礼剑解锁状态、激活剩余秒数 |
| `weaponCost` | 武器获取进度，上限 7 |
| `score` | 玩家积分 |
| `case` | 玩家发现的案件数 |
| `stressDebuff`、`stressProb`、`ultraProb`、`killerProb` | 压力负面效果的随机值与各检定随机值 |
| `isUltraTesting`、`singleT` | 独处检定状态与计时 |
| `affinityN`、`companionNT` | 对 N 号玩家的好感度与同行计时 |
| `volume` | 音量档位 1 至 3 |
| `isAdmin`、`isRegis`、`tutorialT` | 管理员、已注册、教程中 |
| `gameSec`、`offlineC`、`isLeave` | 游戏时间戳、短期离线次数、是否在线 |
| `corpse_report`、`vote`、`changevote`、`skip_vote`、`votedC`、`voteMS` | 遗体上报与投票相关 |
| `player_scale` | 体型随机值 1150 至 1500 |

- 积分项定义写在 `datapacks/manosaba/data/manosaba/function/scoreboard/scoreboard_init.mcfunction` 与 `datapacks/manosaba/data/damage/function/scoreboard/scoreboard_init.mcfunction`。
- 相关源码：
  - 玩家属性与进程：`datapacks/manosaba/data/manosaba/function/framework/players/`
  - 生命值与伤害：`datapacks/manosaba/data/damage/function/`
  - 魔力值：`datapacks/manosaba/data/manosaba/function/framework/players/mp/regeneration.mcfunction`
- 魔女化结算：`datapacks/manosaba/data/manosaba/function/framework/players/always_title/`
  - 压力值检测与负面效果：`datapacks/manosaba/data/manosaba/function/framework/players/witchprog/`
  - 越狱进度：`datapacks/manosaba/data/tasks/function/task_frame/exitprog/`、`datapacks/manosaba/data/manosaba/function/game/exitprog/`
  - 好感度：`datapacks/manosaba/data/manosaba/function/framework/players/affinity/`
  - 饱食度：`datapacks/manosaba/data/manosaba/function/always_run_5t.mcfunction`、`datapacks/manosaba/data/manosaba/function/interaction/food/`
  - 开发说明：`datapacks/manosaba/docs/开发必读.md`
```

