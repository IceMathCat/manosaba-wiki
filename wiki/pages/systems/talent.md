# 天赋

> **beta 2.5.0 起，天赋模块已暂时移除。** 当前版本开局不会抽取或发放任何天赋，天赋编号始终为 0，所有依赖天赋编号的效果都不会触发。本页以下内容记录的是 2.4.4（重制后）的资料，仅供回顾；若其他页面提到天赋，以「2.5.0 已移除」为准。

在 2.4.4 及以前，天赋曾是每位玩家在开局时随机获得的一项身份特性，一人一个，同一局不会重复。彼时共有 23 个编号，其中 1 至 21 参与抽取；22 与 23 抽不到，只作为编号 13、20 的载体存在。

天赋分两类：道具类的天赋开局发一件指定道具，能力类直接给出被动或主动的能力。天赋图标是一件固定占背包一格的物品，图标名称就是天赋名；没有天赋时显示「无天赋」。

## 2.5.0 的当前状态

- beta 2.5.0-pre 1 第 18 条：暂时移除了天赋模块。开局演出不再抽取天赋，首次集会后也不再发放天赋道具或能力。
- 因此旧天赋带来的所有改动（如编号 6 的魔女化减免与免转化、编号 15 的解放技解锁与突破上限、编号 16 的越狱进度播报等）在当前版本都不会生效。
- 天赋绘卷的使用时机也在 2.5.0-pre 1 调整：不再能够于典狱长讲话任务时释放。
- 数据包中的天赋函数与相关记录仍在，重置流程也仍会把编号清零；但抽取与发放的调用已被注释。2.4.4 的老存档若残留非零编号，按数据包逻辑仍可能命中旧分支，这属于残留状态而非当前正常玩法。

```dev
- 2.5.0-pre 1 的变更见 `更新日志2.5+.txt` 第 9、18 条。
- 抽取入口：`manosaba:game/game_start_display` 中 `# execute if score manosaba:data start_displayT matches 5 run function talent:start` 已注释。
- 发放入口：`tasks:frist_day_task/gather` 中 `# schedule function talent:talent_give/give 1t` 已注释。
- 减免分支：`always_title/wcpplus_title` 中 `# execute if score @s TalentSort matches 6 if score @s dwitchProg matches 1.. run return run function talent:effection/6_ability_insensitive/dwitchprog_set` 已注释；`trans_killer` 里 `TalentSort matches 6` 的提示仍保留，但已无人能持有编号 6。
- `framework/reset/player_reset` 仍调用 `talent:reset`；该函数把 `TalentSort` 设为 0，并清理 `talent_alert`、`vacummcd`、`talent_pharmacy`、`talent_draw` 等标签与相关计时。
- 其余 `TalentSort` 判断（武器道具、染色、画家技能、夜间提示、`item_drop34` 等）还在数据包中，但没有正常途径获得非零编号。
```

## 抽取（2.4.4 及以前）

以下为模块停用前的流程：

| 步骤 | 说明 |
|---|---|
| 分配 | 开局演出时，每位玩家各抽一个天赋 |
| 随机 | 在 1 至 21 之间取一个随机数作为编号 |
| 去重 | 抽到别人已经持有的编号会立即重抽，直到每人都有天赋 |
| 播报 | 先播报天赋名称（可悬浮查看介绍），随后播报背景文本 |
| 发放 | 首次集会之后 1 tick，按编号发放对应的道具或能力 |
| 重置 | 新一局开始时清空编号与相关计时 |

- 不是三选一：没有候选列表、选择界面或确认步骤，编号直接由随机数决定。
- 旧设计里按概率授予天赋，概率不够就没有天赋。这套判定在 2.4.4 时已经整段停用，当时每人都会拿到天赋。
- 22 与 23 不在抽取范围内，只有编号 13、20 会把自己的编号改写成它们。
- 道具类天赋只负责发道具；同一件道具在没有对应天赋的玩家手上效果不同或失效，例如「摄魂角弓」在非编号 3 的玩家手里会给负面效果。

```dev
- 以下均为 2.4.4 时的实现，2.5.0 中相关调用已注释：
- 分配：开局演出 `start_displayT` 为 5 时执行 `talent:start`，进而调用 `select/talent_assign`，对 `ready=1、dead=0、TalentSort=0` 的玩家逐个抽取。
- 随机与去重：`select/talent_random` 用 `random value 1..21` 写入变量，再由 `select/random_macro` 写成 `TalentSort`；已有其他玩家持有该编号时 `return fail`，`talent_assign` 每 1 tick 重抽一次。
- 播报：`start_displayT` 为 4 时播报名称，为 1 时播报背景文本。
- 发放：首次集会（`tasks:frist_day_task/gather`）后 1 tick 执行 `talent:talent_give/give`，按编号调用 `effection/<编号>_.../give`。
- 重置：`talent:reset` 把 `TalentSort` 清为 0，并清理 `talent_alert`、`vacummcd`、`talent_pharmacy`、`talent_draw` 等标签。
- 概率：`talentProb` 计分板在 `manosaba:scoreboard/scoreboard_init` 中创建，唯一使用它的 `framework/players/talent/talent_test` 整段被注释（原为 `random value 1..100`、76 以上授予天赋），是否为遗留设计待确认。
- 编号 22、23 的 give 调用行在 `talent_give/give` 中被注释，只由编号 13、20 间接调用。
- 抽取与重置：`datapacks/manosaba/data/talent/function/start.mcfunction`、`datapacks/manosaba/data/talent/function/select/`、`datapacks/manosaba/data/talent/function/reset.mcfunction`
- 发放索引：`datapacks/manosaba/data/talent/function/talent_give/give.mcfunction`
- 图标：`datapacks/manosaba/data/talent/function/icon/`（`item_drop34` 按编号换成 `icon/type/<编号>`，固定占背包第 34 格，编号 0 显示「无天赋」）。图标物品是带 `slotLimit:1b` 的屏障。
- 计分板：`datapacks/manosaba/data/talent/function/scoreboard/scoreboard_init.mcfunction`
- 播报文本：`datapacks/manosaba/data/talent/function/api/descript/`
```

## 汇总（2.4.4 资料）

以下编号与效果均为模块停用前的资料，2.5.0 当前不会发放或生效。

| 编号 | 名称 | 类型 | 效果摘要 |
|---|---|---|---|
| 1 | 守护之意 | 道具类 | 开局获得「残破的圆盾」，格挡成功时眩晕攻击者并震落其武器 |
| 2 | 杀意感知 | 能力类 | 被他人注视约 2 s 后收到警告，并获得速度 V 1 s |
| 3 | 注魂夷羿 | 道具类 | 开局获得「摄魂角弓」，以血量上限换取各阶段的威力，最后一箭可能致死 |
| 4 | 血族亲信 | 道具类 | 开局获得「吸血鬼之牙」，另有诡血结晶护盾（这部分没有搬进当前版本） |
| 5 | 知味雅士 | 能力类 | 吃正常食物有概率获得永久增益，吃异常食物有概率获得负面效果 |
| 6 | 理工英才 | 能力类 | 魔女化上升幅度大幅减小，且不会转为杀意魔女 |
| 7 | 魔能熔炉 | 能力类 | 潜行时吸取周围玩家的魔力，按吸取量获得增益，冷却 60 s |
| 8 | 离群本能 | 能力类 | 12 格内无人满 5 s 后获得移速加成 |
| 9 | 药构感铸 | 能力类 | 副手持有药物类道具时提示它的效果 |
| 10 | 色彩大师 | 道具类 | 开局获得「调色盘与画笔」，可强化颜料类道具 |
| 11 | 墨隙遗痕 | 道具类 | 开局获得「绘卷」，可开启画中位面的通道 |
| 12 | 藏珍纳奇 | 能力类 | 按持有遗物的数量获得不同属性加成 |
| 13 | 踵武前贤 | 道具类 | 开局获得全局唯一的「配剑」，实际执行编号 22 的效果 |
| 14 | 不渝不屈 | 能力类 | 生命值 ≤5 时用 4 点血量上限换 2 s 抗性 V 与 4 点治疗（该效果当前没有接进游戏） |
| 15 | 魔女因子 | 能力类 | 解锁解放技，且魔女化不受阶段上限限制 |
| 16 | 运筹帷幄 | 能力类 | 越狱进度变化时播报详细数值 |
| 17 | 澈圭难觅 | 能力类 | 站定 7 s 隐身，之后每 7 s 放出粒子，移动显形 |
| 18 | 循梭微步 | 能力类 | 持续移动提升移速与攻击力，停止移动时恢复饱食度 |
| 19 | 通灵残响 | 道具类 | 开局获得「染血的铃铛」，在遗体附近使用获知凶手的距离 |
| 20 | 狂嗜无度 | 能力类 | 开局获得「癫狂之触」，服药后攻击力 +15%，实际执行编号 23 的效果 |
| 21 | 心思缜密 | 能力类 | 5 格内存在遗体或线索时给出提示 |
| 22 | 踵武前贤 | 道具类 | 开局获得「配剑」，不参与抽取，由编号 13 调用 |
| 23 | 狂嗜无度 | 能力类 | 使用「癫狂之触」后的状态，不参与抽取，由编号 20 调用 |

```dev
- 制作者：1 rainorder、2 rainorder、3 m_tiao、4 m_tiao、5 chenlin、6 Tiroaw、7 m_tiao、8 chenlin、9 Tiroaw、10 rainorder、11 Lamiris、12 chenlin、13 mtiao、14 Deso1atSkadi、15 chenlin、16 Tiroaw、17 chenlin、18 m_tiao、19 rainorder、20 m_tiao、21 rainorder、22 mtiao、23 m_tiao。
- 效果目录命名：`effection/<编号>_<类型>_<英文名>/`，其中 `addition` 为道具类、`ability` 为能力类；7 的目录名为 `7_ability_vacumm`（既有文档写作「魔力熔炉」），16 为 `16_advanced_mathematics`（未带类型标记，既有文档写作 `16_ability_advanced_mathematics`）。
- 13 与 20 的 type 列在数据中分别按编号 22（道具类）与编号 23（能力类）发放。
- 既有文档：`datapacks/manosaba/data/talent/天赋列表.md`、`datapacks/manosaba/data/talent/这里是天赋模块.md`
```

## 1. 守护之意

道具类天赋。开局携带「残破的圆盾」。

游戏内说明：过去的训练使你可以发挥这面圆盾真正的价值；如果能抓住时机，或许可以转守为攻。你初始携带道具「残破的圆盾」，并获得额外效果，格挡成功时眩晕攻击者并震落其武器（对部分特殊武器不生效）。

- 圆盾冷却 5 s，使用后 1 s 内可以格挡。
- 没格挡成功的那 1 s 会是僵直，期间无法行动。
- 一次受到 20 点以上伤害时，圆盾损坏。
- 格挡成功时，攻击者被定住（缓慢 255 级 1 s）、虚弱 100 级 1 s、失明 II 1 s、挖掘疲劳 VI 1 s。
- 攻击者主手拿着武器时，武器会被震落成掉落物，40 s 后才能捡起。
- 格挡者自己获得速度 II 3 s。道具说明写的是 4 s，实际为 3 s，以游戏内为准。

```dev
- 给予：`1_addition_parry/give.mcfunction` 执行 `scoreboard players set @s TalentSort 1`、播报天赋信息，并由 `props_rain:give/common/purple/parry` 发放「残破的圆盾」。
- 格挡成功后对攻击者执行 `parry_bonus`；攻击者主手物品带 `weapon` 标签时，武器被震落为掉落物，`PickupDelay` 为 40 s。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/1_addition_parry/`
```

## 2. 杀意感知

能力类天赋。

游戏内说明：担惊受怕的过去让你对于危险有敏锐的感知；在感到他人目光时，可以瞬间爆发而逃离。在受到他人长时间的注视时触发警告并获得短暂强力加速。

- 被同局其他玩家持续注视时每秒累计一次，累计到 2 次（约 2 s）触发。
- 触发时聊天栏提示「有人正注视着你……」，播放音效，并获得速度 V 1 s。
- 触发后进入 15 s 冷却，冷却期间再被注视不会触发。

```dev
- `alert` 每 1 s 自调用一次，`predicate talent:alert_talent_looking_at` 判定视线是否落在带 `talent_alert` 标签的玩家身上。
- 每次被注视 `alert_test` 加 1，满 2 且 `alert_cd` 为 0 时触发；触发后 `alert_test` 归零、`alert_cd` 设为 15，每秒减 1。
- 触发音效为 `block.conduit.deactivate`。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/2_ability_alert/`、`datapacks/manosaba/data/talent/predicate/alert_talent_looking_at.json`
```

## 3. 注魂夷羿

道具类天赋。开局携带「摄魂角弓」与 1 支「魂箭原象」。

游戏内说明：过去的自己仍在看着你；初始携带道具「摄魂角弓」，每次挽弓搭箭都会以血量上限增强威力；最后一箭将抽干弓手生命。角弓说明：拥有天赋「注魂夷羿」时，使用后弓进入下一个阶段（共 5 个阶段）；否则该道具损毁。

- 弓共 5 个阶段，每射出一箭消耗 1 点耐久并进入下一阶段，同时换成下一阶段的外观。
- 第 1、2、3 次射击：血量上限分别 -1、-2、-3。
- 第 4 次射击：血量上限 -4，清除反胃、虚弱、缓慢，并获得速度 III、夜视、抗性 IV 10 s。
- 第 5 次射击：清除抗性、夜视、速度，改为发光 V、挖掘疲劳 V、饥饿 V、虚弱 V、反胃 V、凋零 IV、失明 V、缓慢 III（时长均为无限），5 s 后死亡。
- 死亡判定：抗性等级 ≥5 时血量上限设为 1，否则直接死亡。
- 没有该天赋的玩家使用角弓：获得虚弱 I、缓慢 I、反胃 I（时长无限），收到提示，主手武器被清空。
- 无限魔咒只对箭生效。

```dev
- 给予：直接发放 `bow`（`custom_data={chivalrous:1b}`，耐久 5、已损 0，力量 I、无限 I，隐藏附魔提示）与 1 支 `arrow`，然后 `scoreboard players set @s TalentSort 3`。
- 阶段推进：`advancement talent:3_addition_chivalrous/bow_check`（`item_durability_changed`，`delta=-1`）触发 `effect`，把弓的已损值累加到 `ArrowCount`。
- 阶段收尾：`arrow5` 清算后 5 s 执行 `kill`，判定条件是抗性等级 ≥5。`props_mtiao:break_give/chivalrous1`–`4` 提供外观道具。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/3_addition_chivalrous/`、`datapacks/manosaba/data/talent/advancement/3_addition_chivalrous/bow_check.json`
```

## 4. 血族亲信

道具类天赋。开局携带「吸血鬼之牙」。

游戏内说明：家族世代流传的一颗牙，只有真正血脉的继承者才能发挥其用途；开局携带道具「吸血鬼之牙」，可从诡血结晶获取额外的护盾，但转变时间是他人的两倍。

道具说明：一次性。受到 19 点伤害后，该道具将转换为诡血结晶；接下来请继续作为吸血鬼在魔女岛生存下去。

- 匕首形状，耐久 100（已损 99），主手攻击力 +1、实体交互距离 -1、攻击速度 +0，使用冷却 120 s。
- 累计受到 19 点伤害后，物品转换成诡血结晶。
- 转换之后的护盾、火焰弱点等效果没有搬进当前版本，游戏里看不到完整流程，具体数值待确认。

```dev
- 给予：`TalentSort 4`，随后发放 `feather`（`item_model=manosaba:vampire_tooth`，`custom_data={sharp:1b,vampire:1}`，耐久 100、已损 99，主手攻击力 +1、实体交互距离 -1、攻击速度 +0，使用冷却 120 s，消耗时长 1000000000 s）。
- 天赋目录只提供获得接口，转换、护盾与火焰弱点沿用旧道具包；同目录的 `未移植原因.md` 记载吸血鬼之牙与诡血结晶共有十余条互相调用的函数，未移植到当前结构。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/4_addition_vampire/`
```

## 5. 知味雅士

能力类天赋。

游戏内说明：品尝到这个地方少有的正常食物；根据吃下的食物类型，有概率获得正面或负面效果；食用「非正常」食物时会因为强烈的恶心感而受到惩罚。

- 吃蜂蜜瓶、熟鳕鱼、苹果、烤马铃薯、南瓜派、干海带、面包、附魔金苹果时，按概率获得一项永久增益：
- 10% 概率：移动速度 0.110，叠满三层为 0.120、0.130。
- 10% 概率：攻击速度 4.33，叠满三层为 4.67、5.00。
- 10% 概率：实体交互距离 3.33，叠满三层为 3.66、4。
- 剩下 70% 没有效果。每项增益最多叠 3 层。
- 吃「非正常」食物时按概率触发负面效果：
- 1 至 5：生命上限下降，第 2 次抽到时 -1，第 3 次再 -2，最多下降 2 点。
- 6 至 10：把攻击速度（恢复为 4）、移动速度（恢复为 0.1）、交互距离（恢复为 3）三者之一恢复为基础值。
- 11 至 55：反胃 10 s（IV 级）。
- 55 至 100：中毒 I 2 s。
- 55 同时落在反胃与中毒两个区间内，两条一起命中。

```dev
- 触发：`advancement talent:5_ability_gourmet/good_eat`（`consume_item`，食物清单为蜂蜜瓶、熟鳕鱼、苹果、烤马铃薯、南瓜派、干海带、面包、附魔金苹果）触发 `good_random`。
- `good_random`：`random 1..100`，1–10 移速 0.110 / 0.120 / 0.130，11–20 攻击速度 4.33 / 4.67 / 5.00，21–30 实体交互距离 3.33 / 3.66 / 4，31–100 无效果。
- `bad_random`：1–5 生命上限下降（计数从 0 开始，第 2 次抽到 -1，第 3 次再 -2），6–10 恢复三项属性之一，11–55 反胃 10 s（IV 级），55–100 中毒 I 2 s；55 两个区间同时命中。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/5_ability_gourmet/`、`datapacks/manosaba/data/talent/advancement/5_ability_gourmet/`
```

## 6. 理工英才

能力类天赋。

游戏内说明：身为高智商的你能轻松解决很多常人难以想象的问题；对于因为别人对自己的恐惧而产生的威压，有很强的抗性。压力值上升幅度大幅减小，若你为预备魔女，则你无法变为杀意魔女。

- 魔女化的上升幅度被压缩：平时每一点待结算的压力都会折成 1 点魔女化，这个天赋下每 5 点压力才折成 1 点魔女化。
- 不足 5 点的零头按 1:1 结算，不会留到下一次。
- 作为预备魔女时不会因为魔女化超限变成杀意魔女，只会收到一句提示。

```dev
- 结算由 `wcp_operate` 执行，`game_progress_3t` 每 3 tick 调用一次；正常结算把 `dwitchProg` -1、魔女化（`witchProg`）加 `dwitchProgMulti`（1–3）点。
- 编号 6 时改为执行 `dwitchprog_set`：魔女化 +1，然后 `dwitchProg` 在 1–4 时清零、≥5 时减 5。是否为设计意图待确认。
- `trans_killer`（魔女化超限转为杀意魔女）中对该天赋直接 `return`，只发一句提示。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/6_ability_insensitive/`、`datapacks/manosaba/data/manosaba/function/framework/players/always_title/wcpplus_title.mcfunction`、`datapacks/manosaba/data/manosaba/function/framework/players/witchprog/ultra_check/trans_killer/trans_killer.mcfunction`
```

## 7. 魔能熔炉

能力类天赋。

游戏内说明：你对于魔力的应用更加得心应手；甚至可以吸收他人的魔力，为你所用。潜行可销毁周围魔力，附近玩家将持续减少魔力值，冷却 60 s。

- 潜行时每 1 tick 吸走 5 格内玩家的魔力：先 2 点再 1 点，合计 3 MP。
- 自己累计的吸取量同时增加 3 点。
- 5 格内有玩家魔力值 ≤20，或连续潜行 100 tick（5 s）时进入冷却：60 s，并结算一次增益。
- 增益按累计吸取量给：0 至 100 速度 I 30 s；100 至 300 饱和 II 2 s，速度 I 与力量 I 各 30 s；300 至 500 饱和 II 3 s，速度 I、力量 I 与生命恢复 I 各 30 s；500 以上饱和 II 5 s，再加抗性 II 30 s。
- 结算后累计量清零，冷却结束时播放经验球音效。

```dev
- `test` 每 1 tick 自调用，`effect` 要求玩家正在潜行且 `vacumm_cd` 为 0。
- 潜行期间每 tick 对 5 格内玩家先扣 2 点再扣 1 点魔力，同时给 5 格内的编号 7 玩家累加 3 点 `consume_MP`。
- 进入冷却时 `vacumm_cd` 设为 1200（60 s）；冷却期间每秒检查，结束时移除 `vacummcd` 标签。潜行累计 `vacumm_active` 达到 100 刻也会进入冷却。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/7_ability_vacumm/`
```

## 8. 离群本能

能力类天赋。

游戏内说明：你是一位独狼实干派，并不喜欢迎合人类的脸色；独处将使得你事半功倍。一定时间，一定范围内没有他人时，获得加速效果。

- 每秒检测一次。12 格范围（水平 12 格、垂直 2 格）内有其他玩家时，计时重置为 5 s，移速回到 0.1。
- 连续 5 s 身边无人时，移速设为 0.14，并提示「无人接近你，让你感到轻盈」。
- 基础移速为 0.1，加成直接把移速属性覆盖成新数值。

```dev
- `unobtrusive` 每秒自调用；范围检测用 `dx=12,dy=2,dz=12`。
- 计时置 -1 表示已进入加速状态，人一靠近就回到 5。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/8_ability_unobtrusive/`
```

## 9. 药构感铸

能力类天赋。

游戏内说明：当副手持有未知药水时可获取其详细信息。

- 副手拿着药物类道具（游戏里以铁锭的样子出现）时，会提示这件药物的效果。
- 提示内容按药物编号：1 瞬间死亡、2 快速恢复生命、3 呕吐反胃、4 隐身、5 失明、6 中毒、7 提升生命上限、8 饱腹感。
- 同一次持有只提示一次，换手或重新拿起会再提示。

```dev
- 触发：`advancement talent:9_ability_pharmacy/check`（`inventory_changed`，副手为铁锭且玩家带 `talent_pharmacy` 标签）触发 `check`。
- 药物以铁锭 `custom_data={potion:N}` 表示，N 为 1–8。`pharmacy_checked` 标签保证同一次持有只提示一次。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/9_ability_pharmacy/`、`datapacks/manosaba/data/talent/advancement/9_ability_pharmacy/check.json`
```

## 10. 色彩大师

道具类天赋。开局携带「调色盘与画笔」。

游戏内说明：你的身体对颜料的亲和力很强；初始携带特殊道具「调色盘与画笔」，可以使用画笔释放颜料类道具的强化版。

- 普通玩家使用染料直接生效，例如黄色染料让最近的玩家发光 30 s。
- 有这个天赋的玩家使用染料只会得到 1 份对应颜色的颜料，不直接生效。
- 使用画笔时消耗 1 份颜料并放出强化版效果。例如黄色颜料让 1 至 20 格内最近的玩家发光 120 s，蓝色颜料让 3 格内玩家获得伤害吸收 I 60 s 与抗性 I 30 s。
- 没有颜料时提示「没有颜料可无从落笔啊……」；没有这个天赋的玩家用画笔只提示「你尝试挥动画笔，可是并没有发生任何事……」。

```dev
- 给予：`TalentSort 10`、`painter_talent` 设为 1、`props_songbing:give/common/green/highlighter/highlighter` 发放「调色盘与画笔」。
- 判定写在 `props_songbing:effection/highlight/` 中，按 `TalentSort=10` 分两支：非编号 10 的玩家用染料直接生效，编号 10 的玩家改为累计对应颜色的颜料计数。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/10_addition_painter/`、`datapacks/manosaba/data/props_songbing/`
```

## 11. 墨隙遗痕

道具类天赋。开局携带「绘卷」。

游戏内说明：你醒在一副尚未完成的画作前；初始携带道具「绘卷」，激活后投掷，可开启通往画中位面的通道；一分钟后入口破损，生成通道遗址。

- 激活「绘卷」后投掷，可以开启通往画中位面的通道。
- 通道持续 1 分钟，之后入口破损并留下通道遗址。这一条只写在游戏内说明里，数据包里没有对应的计时，待确认。

```dev
- 给予：`TalentSort 11`、加标签 `talent_draw`、`props:give/common/scroll/scroll` 发放「绘卷」。
- 绘卷的激活、投掷、通道开启与画中位面逻辑在道具包 `props` 内，天赋只负责发放。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/11_addition_draw/`、`datapacks/manosaba/data/props/function/`
```

## 12. 藏珍纳奇

能力类天赋。

游戏内说明：根据持有的遗物数量，获得不同效果。

- 每秒清点一次背包里的遗物件数（饰品与遗物都算）。
- 0 件：护甲韧性 0、移速 0.1、攻击速度 4。
- 1 件：移速 0.115、护甲韧性 0、攻击速度 4。
- 2 件：护甲韧性 5、攻击速度 4。
- 3 件：攻击速度 5.2。
- 4 件及以上：只提示「你真的做到了，但是给不了你更多了...」，不再追加属性。
- 每一档只覆盖自己列出的属性，没列出的属性保留上一次的数值。

```dev
- 每秒用 `clear @s popped_chorus_fruit 0` 统计背包中该类物品数量（饰品与遗物都是 `popped_chorus_fruit`），数量变化时执行对应档位。
- 档位比较用 `accessories_num` 与 `accessories_numOld`。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/12_ability_collector/`
```

## 13. 踵武前贤

道具类天赋。开局携带「配剑」。

游戏内说明：随身携带的佩剑，造型华丽，却也可以致命；你会选择乘势而起还是从长计议呢。初始自带佩剑（唯一）。

- 配剑攻击力 +4、攻击速度 -2.4、耐久 6，可以格挡。
- 全局唯一：每局只会发放一把。
- 抽到编号 13 的玩家，实际拿到的是编号 22 的配剑，编号与图标也随之变成编号 22，图标名称同样是「踵武前贤」。
- 这一编号原本设计的「同生共死」玩法没有接上：绑定一名玩家、双方任务达标一起拿奖励、一方死亡另一方一起死，这条流程的入口被注释掉了，绑定不会发生，游戏里看不到同归于尽。
- 道具的实际名称是「配剑」，图标说明与描述文本写作「佩剑」。

```dev
- 给予：`talent_give/give` 第 28 行对 `13_ability_soul_bond/give` 的调用已注释，第 29 行改调用 `22_addition_foil/give`：`TalentSort 22`、`props:give/unique/simple_spear/foil` 发放「配剑」（`copper_sword`，`item_model=manosaba:foil`，攻击力 +4、攻击速度 -2.4、耐久 6，可格挡）。
- `13_ability_soul_bond` 下的 `show_list`、`do_bind`、`bind_logic`、`on_task`、`reward_helper`、`on_death`、`death_check` 等函数仍在，但起点 `give` 没有被调用，`tick` 只在 `show_list` 内调度，因此绑定从不发生。
- 进度 `talent:13_ability_target/death_trigger`（`entity_hurt_player`）仍会调用 `on_death_check`，但它需要 `bond_target` 计分板才会执行同归于尽。
- 编号 13 与编号 22 的图标名称都是「踵武前贤」，用的是同一个图标文件内容。图标说明里的「唯一」由道具本身保证：每局只会发放一把。
- 既有文档把 13 记作「同生共死」（制作者 Annann_OVO，注明已修改、未测试），把 22 记作「自带唯一佩剑」（制作者 mtiao）。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/13_ability_soul_bond/`、`datapacks/manosaba/data/talent/function/effection/22_addition_foil/give.mcfunction`、`datapacks/manosaba/data/props/function/give/unique/simple_spear/foil.mcfunction`
```

## 14. 不渝不屈

能力类天赋。该天赋当前没有接进游戏，不会有人抽到它，效果也不会触发。

游戏内说明：意志坚定：真正驱使你的并非肉体，而是因为你打心底里的不屈。每天一次，受伤后若生命值 ≤5 则最大生命值 -4，获得 2 秒无敌并恢复 4 点生命值。

- 设想的效果：受伤后生命值 ≤5 时，血量上限 -4，获得抗性 V 2 s 与 4 点治疗，同一次受伤不重复触发。
- 实际情况：发放入口指向一个不存在的路径，天赋不会被发放，效果也不会触发。
- 说明里的「每天一次」在数据包里没有每日重置，只有一个一次性的触发标记。

```dev
- 设想：`advancement talent:14_ability_sturdy/hurt`（`entity_hurt_player`）触发 `check`：`Health` ≤5 且未带 `talent14_triggered` 时给抗性 V 2 s、瞬间治疗 I、两段音效、血量上限 -4，并加标签防止重复触发。
- 未接上的原因：`talent_give/give` 第 31 行调用 `talent:effection/14_ability_ward/give`，该路径不存在（实际目录为 `14_ability_sturdy`）；`hurt.json` 的 `parent` 同样写成 `talent:14_ability_ward/ready`。是否属于改名遗留待确认。
- `ready` 进度只在 `give.mcfunction` 中授予一次，未见每日重置实现。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/14_ability_sturdy/`、`datapacks/manosaba/data/talent/advancement/14_ability_sturdy/`、`datapacks/manosaba/data/talent/function/talent_give/give.mcfunction`
```

## 15. 魔女因子

能力类天赋。

游戏内说明：现在，你就是魔女了；初始解锁解放技。

悬浮提示：初始魔女化变为 60；你在任何时候都没有魔女化上限；如果你是魔女或共犯，你将额外获得 1 点武器获取进度。

- 开局即解锁解放技。
- 首日任务结束时魔女化被设为 50。
- 魔女化到达阶段上限（案 1 为 20、案 2 为 60）时，其他玩家的增量会被逐个吞掉；这个天赋不受该上限限制，可以继续上升。
- 悬浮提示写「初始魔女化变为 60」，实际在首日任务结束时设为 50，两者不一致，以游戏内为准。
- 「额外获得 1 点武器获取进度」在当前版本里没有实现，游戏里不会出现。

```dev
- 给予：`TalentSort 15`、`reverse` 把 `magic2` 设为 1，即解锁解放技。
- 首日任务结束（`tasks:frist_day_task/frist_task_finish`）时把编号 15 玩家的魔女化（`witchProg`）设为 50。
- 阶段上限判定在 `wcpplus_title` 中，`TalentSort=15` 不被该限制吞掉。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/15_ability_reverse/`、`datapacks/manosaba/data/tasks/function/frist_day_task/frist_task_finish.mcfunction`、`datapacks/manosaba/data/manosaba/function/framework/players/always_title/wcpplus_title.mcfunction`
```

## 16. 运筹帷幄

能力类天赋。

游戏内说明：你总是不会陷入慌乱之中；可以获取任务进度变化的详细数值。

- 越狱进度变化时，单独播报「越狱进度更新: +增量 当前总进度: 总值」。
- 增量除以 10 取整后为 0 时，改用红色数字单独播报一次。

```dev
- `tasks:task_frame/exitprog/add` 在越狱进度增加时单独向 `TalentSort=16` 的玩家播报；增量（`/10`）为 0 时改用红色数字。
- 目录名为 `16_advanced_mathematics`（未带类型标记），既有文档写作 `16_ability_advanced_mathematics`。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/16_advanced_mathematics/`、`datapacks/manosaba/data/tasks/function/task_frame/exitprog/add.mcfunction`
```

## 17. 澈圭难觅

能力类天赋。

游戏内说明：原地站定 7 秒后隐身，但是会放出粒子效果，移动显形。

- 站定不动 7 s 后进入隐身，并提示「站定使你的存在感降低了」。
- 隐身期间每 7 s 抽一次粒子：1 至 30 蓝色尘埃、31 至 60 橙色、61 至 90 青色。
- 抽到 91 至 100 时「存在感突然爆发了」，隐身解除并重新计时。
- 一移动就解除隐身并重新计时。
- 隐身不会到时间自动结束，只会在移动或抽到 91 至 100 时解除。

```dev
- `unseen` 每 1 s 检测：`predicate talent:unseen_move`（移动速度 >0.001）为真时执行 `reset`，解除隐身、移除 `has_particle`、计时回 7。
- 给予时把 `unseen_timer` 设为 7。静止时每秒计时 -1，归零后执行 `buff`：隐身（无限时长）、加 `has_particle` 标签。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/17_ability_unseen/`、`datapacks/manosaba/data/talent/predicate/unseen_move.json`
```

## 18. 循梭微步

能力类天赋。

游戏内说明：不停移动以提高速度，但是会获得饥饿效果，停止时会恢复饱食度。

- 移速 ≥0.12 且站在地面时算作奔跑，累计奔跑时间，并不断刷新饥饿 I 50 s。
- 属性按累计奔跑时间分档，这里是 tick 数：

| 累计奔跑 | 移速 | 攻击力 |
|---|---|---|
| 100 以内 | 0.11 | 0.5 |
| 100 至 200 | 0.12 | 1 |
| 200 至 300 | 0.14 | 1.5 |
| 300 至 400 | 0.16 | 2.5 |
| 400 至 500 | 0.18 | 2.5 |
| 500 以上 | 0.2 | 2.5 |

- 停止移动时累计归零，开始计算静立时间；静立满 50 tick 获得饱和 II 1 s，超过 50 归零。
- 累计 ≥400 时每 tick 播放滑行音效。

```dev
- `check` 每 1 tick：`predicate talent:running_check`（移动速度 ≥0.12 且在地面）为真时 `running` +1，并刷新饥饿 I 50 s。
- 停止移动时 `running` 归零，`resting` +1；`resting` 达到 50 给饱和 II 1 s，超过 50 归零。
- 属性按 `running` 分档以属性基础值覆盖写入，攻击力在 300 之后固定为 2.5；`running` ≥400 时播放 `entity.breeze.slide`。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/18_ability_speed/`、`datapacks/manosaba/data/talent/predicate/running_check.json`
```

## 19. 通灵残响

道具类天赋。开局携带「染血的铃铛」。

游戏内说明：随身携带的铃铛，是家族的职业象征；你不害怕死者，相反，你热衷于找到凶手还原真相。初始获得特殊道具「染血的铃铛」，在尸体附近使用以获知凶手的大致距离。

- 在遗体附近使用「染血的铃铛」，可以获知凶手的大致距离。
- 距离分几档、多久能用一次，写在道具包内，具体数值待确认。
- 没有这个天赋的玩家使用铃铛，只会提示铃铛损坏，没有效果。

```dev
- 给予：`TalentSort 19`、`props_rain:give/common/purple/killer_tracker` 发放「染血的铃铛」。
- 使用判定在 `props_rain:effection/killer_tracker/killer_tracker`：`TalentSort` 不是 19 时只提示铃铛损坏。距离分级与冷却写在道具包 `props_rain` 内，数值待确认。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/19_addition_tracker/`、`datapacks/manosaba/data/props_rain/function/effection/killer_tracker/`
```

## 20. 狂嗜无度

能力类天赋。开局携带「癫狂之触」。

游戏内说明：只有在药物的帮助下，你才能真正发挥出力量；但是，任何药都会有后遗症，你能承受住吗。初始携带药瓶，服药之后获得 +15% 攻击力，但效果结束时会受到头晕影响。

- 「癫狂之触」冷却 90 s，服用需要 2 s。
- 服用后：视野黑暗 3 s、缓慢 3 s、播放恶魂尖啸，并获得攻击力 +15% 与移速基准 0.18。
- 药效持续 1000 tick（50 s），期间镜头一直震动。
- 药效结束时移除攻击力加成，移速回到 0.1。
- 药效期间每 180 tick（9 s）触发一次幻听：对自己隐身 1 s、失明 2 s、缓慢 III 1 s；对同样处于药效中的其他玩家播放恶魂环境音、造成 2 点伤害、失明 5 s、缓慢 IV 5 s。
- 抽到编号 20 的玩家，实际执行的是编号 23 的效果，编号与图标也随之变成编号 23，图标名称同样是「狂嗜无度」。
- 旧设计里的「周围 10 格队友随机增益」「共鸣负担累计」「15% 概率即死」等效果还留在数据包里，但已经没有入口，游戏里不会出现。

```dev
- 给予：`talent_give/give` 第 43 行对 `20_ability_chorus/give` 的调用已注释，实际调用 `23_ability_narcolepsy/give`：`TalentSort 23`、启动 `scatter` 循环、`props_mtiao:give/unique/tablet/tablet` 按堆叠数 1 发放「癫狂之触」（`glow_ink_sac`，`item_model=ghast_tear`，冷却 90 s，消耗 2 s）。
- 服用：`props_mtiao:effection/tablet/consume` 把 `scatter` 设为 1000，并给黑暗 3 s、缓慢 3 s；编号 23 的玩家另获攻击力 `add_multiplied_total 0.15` 与移速基准 0.18。
- `scatter` 每 1 tick 减 1，期间每 tick 调用 `api:camera_shaking/camera_shaking_core`；到 1 时移除攻击力修正、移速恢复 0.1。
- `hallucination` 每 180 tick 触发一次。
- 旧设计：`chorus_consume`、`ally_buff`、`self_penalty` 等函数仍在 `20_ability_chorus` 下，但 `talent_give` 第 43 行已注释，没有调用入口。
- 编号 20 与编号 23 的图标名称都是「狂嗜无度」，图标文件里旧的「余音绕梁」内容已被注释。既有文档把 20 记作「余音绕梁」（制作者 Annann_OVO），把 23 记作「狂嗜无度」（制作者 m_tiao）。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/20_ability_chorus/`、`datapacks/manosaba/data/talent/function/effection/23_ability_narcolepsy/`、`datapacks/manosaba/data/props_mtiao/function/give/unique/tablet/tablet.mcfunction`
```

## 21. 心思缜密

能力类天赋。

游戏内说明：附近的异常总能引起你的注意；附近存在尸体或线索时获得提示。

- 5 格内存在遗体或线索时，提示「你的直觉告诉你附近有些……不太寻常」。
- 提示间隔 7 s。
- 播报文本里的名字是「敏锐直觉」，与图标名称「心思缜密」不一致，以图标名称为准。

```dev
- `corpse_track` 每 1 s 检测：5 格内存在 `tag=Corpse` 的实体，或存在 `amethyst_shard` 掉落物（线索）时播报，并把 `tracker_cd` 设为 7，每秒减 1，只在为 0 时检测。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/21_ability_careful/`
```

## 22. 踵武前贤

道具类天赋。开局携带「配剑」，说明与编号 13 相同：随身携带的佩剑，造型华丽，却也可以致命；初始自带佩剑（唯一）。

- 不参与抽取，正常游戏里不会单独抽到编号 22。
- 只由编号 13 的玩家触发；触发后玩家编号被改写成 22，图标也按 22 显示。
- 配剑的属性、唯一的限制都和编号 13 相同。

```dev
- `TalentSort 22`、`props:give/unique/simple_spear/foil` 发放「配剑」。
- `talent_give/give` 第 48 行对 22 的调用已注释；实际由一个编号为 13 的玩家调用本函数，调用后编号被改写为 22。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/22_addition_foil/give.mcfunction`、`datapacks/manosaba/data/talent/function/icon/type/22.mcfunction`
```

## 23. 狂嗜无度

能力类天赋。图标名称是「狂嗜无度」，图标说明是空的，没有填写文本。

- 不参与抽取。
- 由编号 20 的玩家触发；触发后玩家编号被改写为 23，图标也按 23 显示。
- 服用「癫狂之触」后按编号 23 结算攻击力与移速加成，效果与编号 20 相同。

```dev
- `TalentSort 23`、启动 `scatter` 循环、发放「癫狂之触」。
- `talent_give/give` 第 50 行对 23 的调用已注释；实际由一个编号为 20 的玩家调用本函数，调用后编号被改写为 23。
- 效果细节与编号 20 共用 `23_ability_narcolepsy/`。
- 文件位置：`datapacks/manosaba/data/talent/function/effection/23_ability_narcolepsy/`、`datapacks/manosaba/data/talent/function/icon/type/23.mcfunction`
- 效果目录：`datapacks/manosaba/data/talent/function/effection/<编号>_<类型>_<英文名>/`
- 进度与谓词：`datapacks/manosaba/data/talent/advancement/`、`datapacks/manosaba/data/talent/predicate/`
```
