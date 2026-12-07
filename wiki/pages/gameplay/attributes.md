# 玩家属性

局内玩家的各项数值：生命值、魔力值、意志力与压力值、魔女化进度、越狱进度、好感度、饱食度与伤害加成。

## 生命值

- 基础最大生命值为 20，即 10 颗心。最大生命值会被伤情、道具、饰品与魔法改变。
- 饰品组合「远野汉娜 + 橘雪莉」使最大生命值变为 1.5 倍，「二阶堂希罗 + 月代雪 + 樱羽艾玛」使最大生命值降低 50%，详见[饰品](../systems/accessories.md)。
- 魔法 21「洞察」每层使最大生命值降低 5，最多降低 25。
- 魔女每 5 刻获得 3 s 再生 255；杀意魔女每 5 刻获得 3 s 再生 I，另有每 30 s 一次的无限再生 I；大厅内未参与对局的玩家获得 5 s 再生 255。
- 回血与异常状态的治愈见[伤害与异常状态](../systems/damage.md)。

```dev
| 积分项 | 含义 |
|---|---|
| `HP` | `health` 积分项，读取玩家当前生命值 |
| `HPmax` | 每 5 刻由 `attribute max_health get` 写入，即当前最大生命值（含修饰符） |
| `HPsave` | `HP` 等于 `HPmax` 时记录为 `HPmax`，用于回血与异常状态判定 |

- 最大生命值的修饰符：`props_tiroaw` 的 `health_set`（加法），由伤情与道具驱动；饰品 `plugin:hanna_sherii` 加 50%（乘法），`plugin:hiro_yuki_ema` 减 50%（乘法）；魔法 21 的 `eye_curse_health`，每层减 5，至多减 25。
- 回血与异常状态治愈由 `datapacks/manosaba/data/damage/function/` 处理。
```

## 魔力值

- 魔力值没有上限。
- 自然恢复每秒 2 点，恢复到 100 为止。
- 恢复在第一天第一个任务完成后才启动，对应开局的提示「魔力值恢复、玩家受伤将在第一次任务结束后逐步解禁，请注意...」。
- 被禁止恢复的玩家不获得自然恢复。
- 审判期间魔力值暂存：开庭时清零并停止恢复，闭庭时返还并重新恢复。
- 状态栏显示通常技冷却、解放技冷却、魔力值与意志力档位，两种冷却每秒减少 1 s。
- 教程称魔力值小于 100 时每秒恢复 4 点，实际每秒恢复 2 点，以游戏内为准。

```dev
- `MP` 为魔力值积分项，没有上限。`framework/players/mp/regeneration` 每 10 刻给 `MP` 不超过 99 的准备存活玩家加 1，即每秒 2 点，恢复到 100 为止。
- 带 `Magic_prohibition` 标签的玩家不恢复。
- 审判期间：开庭时把 `MP` 存入 `MPsave` 并清零，停止恢复；闭庭时返还并重新启动恢复。
- 状态栏读取 `cd1`、`cd2`、`MP` 与意志力档位，`cd1` 与 `cd2` 每秒减 1。
```

## 意志力与压力值

### 意志力与魔女化进度

- 状态栏的意志力按魔女化进度分五档显示：0 至 20、21 至 40、41 至 60、61 至 80、81 至 100。进度越高，意志力越低。
- 各种事件先给出一笔压力值变化，变化量超过 5 时开始结算：每 3 刻结算 1 点，每点让魔女化进度上升 1，同时给予 6 s 反胃。
- 上升方向按倍率结算，倍率取值 1 至 3，默认 1；下降方向不受倍率影响，每 3 刻回落 1 点，魔女化进度跟随下降 1。
- 魔女化进度超过 100 时按 100 计，低于 0 时按 0 计。
- 魔女的压力值变化被忽略，魔女化进度固定为 100。
- 开局保护：还没发生过案件时，魔女化进度到 20 就不再上升；发生过一次案件后上限提高到 60。天赋「魔女因子」不受此限制。
- 教程称「意志力降至50%以下」时开始受到低意志影响，实际对应魔女化进度达到 50。

```dev
| 积分项 | 含义 |
|---|---|
| `witchProg` | 魔女化进度，取值 0 至 100 |
| `dwitchProg` | 魔女化进度的变化量；大于 0 时状态栏提示意志力下降，小于 0 时提示意志力上升 |
| `dwitchProgMulti` | 变化量结算到 `witchProg` 的倍率，取值 1 至 3，默认 1 |

- `dwitchProgMulti` 的默认值由 `manosaba:data` 的同名积分项决定，不在 1 至 3 之间时取 1。
- `game_progress_3t` 每 3 刻对 `dwitchProg` 绝对值大于 5 的玩家调用 `wcp_operate`，每次结算 1 点。
- 上升：`dwitchProg` 减 1，`witchProg` 加 `dwitchProgMulti`，并给予 6 s 反胃；下降：`dwitchProg` 加 1，`witchProg` 减 1。
- 边界：`witchProg` 超过 100 时设为 100 并清空剩余变化量；低于 0 时设为 0。每 5 刻把小于 0 的 `witchProg` 重置为 0。
- 开局保护：`case` 为 0 时 `witchProg` 大于等于 20 的增长被抵消并显示锁定；`case` 大于等于 1 后阈值提高到 60。天赋 15（`TalentSort` 为 15）不受此限制。
- 意志力结算与状态栏写在 `datapacks/manosaba/data/manosaba/function/framework/players/always_title/`。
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

### 低意志力的影响

魔女化进度达到 50 后，每 30 s 检测一次，按档位有概率获得一个负面效果。审判期间不检测，魔女本身不参与检测。

| 魔女化进度 | 程度 | 预备魔女 | 共犯 | 杀意魔女 |
|---|---|---|---|---|
| 50 至 60 | 轻度 | 10% | 5% | 10% |
| 61 至 70 | 中度 | 14% | 7% | 14% |
| 71 至 80 | 中度 | 20% | 10% | 20% |
| 81 至 90 | 重度 | 24% | 12% | 24% |
| 91 至 100 | 重度 | 30% | 15% | 30% |

预备魔女在同一次检测中还可能进入独处检定，概率为 1.5%、2.5%、4.5%、5.3%、8.3%（按魔女化进度从低到高）。独处检定与杀意魔女转化见[阵营与身份](factions.md)。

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
- 各魔法解放技的解锁阈值由魔法自身判定，例如魔法 9 为 51 以上，魔法 14 与 15 为 61 以上。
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
- 意志力下降会给予饥饿效果，见上文。

```dev
- 大厅与死亡玩家的饱和写在 `manosaba:always_run_5t.mcfunction`；糊状物写在 `interaction/food/`。
```

## 伤害加成

- 基础攻击伤害为 1.0。
- 预备魔女的攻击伤害降低 25%，即正常伤害的 75%，转化为杀意魔女时恢复。
- 调查阶段全体玩家的攻击伤害降低 999.9，直接攻击无效，阶段结束时恢复。
- 仪礼剑激活形态：攻击伤害加 20，攻击速度减 3.0，横扫伤害比 0.65。
- 道具、饰品与魔法另有各自的攻击伤害修饰符，见对应页面。

```dev
- 预备魔女的修饰符为 `manosaba:role1` -0.25（乘法）；调查阶段为 `survey:forbid_pvp` -999.9（加法）；仪礼剑激活形态为 `manosaba:cere` 攻击伤害加 20、攻击速度减 3.0、横扫伤害比 0.65。
```

## 状态与常见效果

- 无敌：开场展示期间获得 339 s 抗性 IX；审判庭期间全程抗性 255；死亡被拦截后获得 5 s 抗性 V。
- 隐身：由天赋、道具与魔法给予，例如监狱长道具给予无限隐身。
- 加速与减速：移动速度基础值为 0.1，被定身时为 0；意志力下降会给予缓慢。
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
| `magic2` | 解放技是否已解锁 |
| `cd1`、`cd2` | 通常技、解放技冷却，单位秒 |
| `MP`、`MPsave` | 魔力值、审判期间暂存的魔力值 |
| `witchProg`、`dwitchProg`、`dwitchProgMulti` | 魔女化进度、变化量、倍率 |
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
| `actionbar_block` | 状态栏占用计时 |
| `player_scale` | 体型随机值 1150 至 1500 |

- 积分项定义写在 `datapacks/manosaba/data/manosaba/function/scoreboard/scoreboard_init.mcfunction` 与 `datapacks/manosaba/data/damage/function/scoreboard/scoreboard_init.mcfunction`。
- 相关源码：
  - 玩家属性与进程：`datapacks/manosaba/data/manosaba/function/framework/players/`
  - 生命值与伤害：`datapacks/manosaba/data/damage/function/`
  - 魔力值：`datapacks/manosaba/data/manosaba/function/framework/players/mp/regeneration.mcfunction`
  - 意志力结算：`datapacks/manosaba/data/manosaba/function/framework/players/always_title/`
  - 压力值检测与负面效果：`datapacks/manosaba/data/manosaba/function/framework/players/witchprog/`
  - 越狱进度：`datapacks/manosaba/data/tasks/function/task_frame/exitprog/`、`datapacks/manosaba/data/manosaba/function/game/exitprog/`
  - 好感度：`datapacks/manosaba/data/manosaba/function/framework/players/affinity/`
  - 饱食度：`datapacks/manosaba/data/manosaba/function/always_run_5t.mcfunction`、`datapacks/manosaba/data/manosaba/function/interaction/food/`
  - 开发说明：`datapacks/manosaba/docs/开发必读.md`
```

