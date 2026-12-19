# 饰品

饰品是每位玩家的专属「遗物」，一名角色一件，共 16 件。玩家有 4 个饰品栏，每个颜色的槽位同一时间只能放该颜色的一件遗物。佩戴后满足条件即生效；beta2.5.0 重做了绝大多数遗物与联动，旧版的定时回血、任务压力加减、自动召唤等不少效果已经停用。

> 本页按 beta2.5.0 的实际游戏规则整理。游戏内指南卡片与部分实际效果的数值或用词并不一致，差异列在各条的开发备注中；正文以实际生效的规则为准。

## 获得与佩戴

| 项目 | 内容 |
|---|---|
| 物品形式 | 一件名为「某角色的遗物」的物品，说明第一行写着「遗物」 |
| 饰品栏 | 4 个，槽位内放占位物「饰品槽 绿」「饰品槽 橙」「饰品槽 粉」「饰品槽 黄」 |
| 佩戴 | 把遗物放进对应颜色的槽位即算佩戴；持续效果每秒或每刻刷新，受击、攻击、流血等触发效果在条件发生时立即判定 |
| 卸下 | 把遗物移出槽位即可；槽位里放了别的东西时，那件东西会被丢在脚下，槽位还原成占位物 |
| 遗体 | 遗物随背包进入遗体容器，别人搜索遗体时能在「遗体饰品 1」至「遗体饰品 4」格取出 |

- 只有对应颜色的遗物能放进该槽位，放错会被丢出来；同色有多件时也只能同时佩戴其中一件。
- 持续生效的效果只在演定进行、当前不在调查阶段时检查；遗物在物资点的稀有池中抽取，每件遗物只出现在固定的房间、每个点位只有一槽，被搜走后换成占位符或其他物品；另一条途径是从别人的遗体里取出。

| 遗物 | 出现的物资点 |
|---|---|
| {{#FFD085:二阶堂希罗的遗物}} | 大厅桌面·稀有 |
| {{#FFD085:佐伯米莉亚的遗物}} | 娱乐室·稀有 |
| {{#FFD0F6:典狱长的残骸}} | 展览室·稀有 |
| {{#FFD085:冰上梅露露的遗物}} | 医务室·稀有 |
| {{#FFFF85:城崎诺亚的遗物}} | 画室·稀有 |
| {{#FFD0F6:夏目安安的遗物}} | 图书馆·稀有 |
| {{#50f77a:宝生玛格的遗物}} | 图书馆·稀有 |
| {{#50f77a:月代雪的遗物}} | 大厅桌面·稀有 |
| {{#FFD0F6:樱羽艾玛的遗物}} | 餐桌·稀有 |
| {{#50f77a:橘雪莉的遗物}} | 餐桌·稀有 |
| {{#FFFF85:泽渡可可的遗物}} | 娱乐室·稀有 |
| {{#FFD085:看守的遗落物}} | 焚烧室·稀有 |
| {{#50f77a:紫藤亚里沙的遗物}} | 杂物间·稀有 |
| {{#FFD0F6:莲见蕾雅的遗物}} | 浴室·稀有 |
| {{#FFFF85:远野汉娜的遗物}} | 中庭·稀有 |
| {{#FFFF85:黑部奈叶香的遗物}} | 焚烧室·稀有 |

```dev
- 物品形式：`minecraft:popped_chorus_fruit`，`item_model=plugin:<角色>`；名称、颜色与 lore 由 `plugins:give_plugins/<颜色>/give_plugin_<角色>` 定义。全数据包没有调用这些发放函数，遗物预置在物资点模板里。
- 槽位按颜色：绿色 `container.27`，橙色 `container.28`，粉色 `container.29`，黄色 `container.30`；遗体搜索映射到遗体容器 4–7。卸下校验在 `manosaba:framework/players/inventory/slot_limit/item_test` 及 `item_drop27`–`item_drop30`。
- 主循环：`plugins:plugin_sec` 每秒、`plugins:plugin_tick` 每刻，要求 `judging=1`、`surveyT=0`、`Gaming=1`；攻击、受击、受伤等瞬时效果由 `plugins/advancement/` 与 `plugins/asks/` 触发。`plugins:plugins_reset` 卸下属性修饰符。
- 发放与定义：`datapacks/manosaba/data/plugins/function/give_plugins/`；效果：`plugins/function/effect/` 与 `effect/linkage/`；游戏内指南：`plugins/advancement/guide/`（部分文案仍是旧设计，不能单独作准）。旧 `description.md` 已改名为 `description(old).md`，不随新版本更新。
```

## 单件效果速览

| 遗物 | 现在的主要效果 | 触发或周期 |
|---|---|---|
| {{#50f77a:月代雪的遗物}} | 有玩家死亡时压力值上升（同戴希罗时增量翻倍）；按死亡人数占比调整最大生命值，从 ×0.5 逐步升到 ×1.5 | 死亡时；每个检查周期 |
| {{#50f77a:宝生玛格的遗物}} | 命中实体回复 1 点生命并降低 1 点压力值；无法从塔罗牌抽出倒吊人 | 每次命中实体 |
| {{#50f77a:紫藤亚里沙的遗物}} | 命中实体获得 6 s 抗火；45% 概率射出火焰箭，火焰箭伤害 0.5 并使目标着火 | 每次命中实体 |
| {{#50f77a:橘雪莉的遗物}} | 攻击伤害先 +2.5 再 ×0.6，随基础攻击力增长而非固定加 2 | 佩戴期间 |
| {{#FFD085:二阶堂希罗的遗物}} | 流血时攻击速度 ×2，止血或卸下后恢复；不会再因附近的死亡得到 +30 压力值，压力值最高只能到 50 | 流血期间；死亡结算 |
| {{#FFD085:冰上梅露露的遗物}} | 每 2 s 按当前魔女化进度调节：≥41 降 1 点、≤39 升 1 点、40 不变；受伤时按失血程度概率回复 1 点生命 | 每 2 s；每次受伤 |
| {{#FFD085:佐伯米莉亚的遗物}} | 自己增加 2 点待结算压力值，4 格内所有存活玩家（包括自己）减少 1 点魔女化进度 | 16 s |
| {{#FFD085:看守的遗落物}} | 右键兑换成发带；移动速度提高约 5%；每次受击获得伤害吸收 I 1 s | 佩戴期间；每次受击 |
| {{#FFD0F6:樱羽艾玛的遗物}} | 每 3 s 使距自己最近的一名其他玩家压力值 -1；全场活跃玩家不少于 4 人时，每 5 s 刷新 5 s 伤害吸收 I | 每 3 s / 每 5 s |
| {{#FFD0F6:典狱长的残骸}} | 庭审处刑时拦下处刑、消耗饰品并进入典狱长剧情；触发后自身最大生命值 -60% | 处刑时一次 |
| {{#FFD0F6:莲见蕾雅的遗物}} | 潜行时令视线正对的一名玩家强制看向自己，最远约 20 格、不能穿墙；冷却 3 s | 潜行时，每 3 s 最多一次 |
| {{#FFD0F6:夏目安安的遗物}} | 常驻体型 ×0.8；生命值 ≤10 且 5 格内有其他存活玩家时，使 6 格内其他存活玩家硬直约 6 s（无法移动、跳跃、攻击并获得抗性提升 I），冷却 30 s | 触发后 30 s |
| {{#FFFF85:远野汉娜的遗物}} | 潜行时无视重力、获得漂浮效果，潜行移动速度 ×3 | 潜行期间 |
| {{#FFFF85:城崎诺亚的遗物}} | 丢在身边的书与笔落地时召唤随机动物；署名成书可指定召唤物；召唤物可被献祭回血；最大生命值 ×0.8 | 书与笔落地；潜行献祭 |
| {{#FFFF85:泽渡可可的遗物}} | 屏幕顶部显示当前有多少其他玩家正把准星对准你；在附近玩家头顶显示仅自己可见的粒子 | 实时 |
| {{#FFFF85:黑部奈叶香的遗物}} | 6 格内没有其他存活玩家时，每 3 s 回复 1 点饱食度并降低 1 点压力值 | 每 3 s |

```dev
- 每件遗物的持续/周期逻辑入口：`plugins:plugin_sec`（每秒）、`plugins:plugin_tick`（每刻）；瞬时触发由 `asks/<角色>/` 与 `plugins:advancement/<角色>/` 进入 `effect/`。
- 旧实现多数被改名为带 `_` 前缀的孤儿函数或整段注释，如 `hiro/_hiro_add_witch`、`noa/_noa_check`、`linkage/_ema_meruru`；这些不在生效调用链上。
- 游戏内指南位于 `plugins/advancement/guide/`。它与 raw 的已知差异在逐件说明里注明；其中仍出现旧称「意志力」的地方不要按字面方向理解，当前同一分数的高值代表高魔女化／高压力。
```

## 逐件说明

### {{#50f77a:月代雪}}

有两部分效果：

- **死亡加压**：有玩家死亡时，佩戴者的压力值上升 15；同时佩戴{{#FFD085:二阶堂希罗的遗物}}时一次上升 30。
- **生命上限随减员上升**：按已死亡人数占开局参演人数的比例，最大生命值从 ×0.5 线性升到 ×1.5。无人死亡时只有一半生命上限，死亡一半时回到 ×1，全员死亡时最高 ×1.5。
- 同时佩戴{{#FFD085:二阶堂希罗的遗物}}时，自己的最大生命值还额外 +2。

```dev
- `dead_effect` 对死亡点 5 格内存活的预备魔女使 `dwitchProg +30`；若其 `container.28` 有 `plugin:hiro` 则跳过；`yuki_add_witch` 只在雪饰在 `container.27` 时加 15，同戴希罗则加 30。
- `yuki_effect_add` 每秒统计当前存活参演人数 `n` 与开局 `ready` 人数 `R`，写入 `max_health` 的 `plugin:yuki` 修饰符 `100×(R−n)/R−50`（百分点），即 `add_multiplied_total` 从 −0.5 到 +0.5；`yuki_effect_remove` 先移除再重算。`plugin:hiro_yuki` 另加 `max_health +2 add_value`。
- 文件：`plugins/function/effect/yuki/`、`dead_effect.mcfunction`、`effect/linkage/hiro_yuki/`。
```

### {{#50f77a:宝生玛格}}

- 命中实体后回复 1 点生命，并使自己的压力值降低 1 点（待结算降低 1）。
- 同时佩戴{{#FFD085:冰上梅露露的遗物}}时，本次压力降低变为 2 点。
- 佩戴者无法从塔罗牌抽出「倒吊人」：塔罗牌的随机范围会从 1–100 缩到 1–92，93–100 的倒吊人区间完全抽不到。

```dev
- 进度 `plugins:maago/maago_attack` → `asks/maago/maago_attack_check`（检查 `container.27`）→ `effect/maago/maago_recover`：`regeneration 1 s amplifier 2`、`dwitchProg −1`；若 `container.28` 有 `plugin:meruru` 再 `dwitchProg −1`。
- 塔罗牌：`props/function/effection/common/tarot/tarot.mcfunction` 检测 `container.27` 的 `plugin:maago` 后将随机上限覆写为 92；93–100 才走 `tarot5` 倒吊人。指南写「无法抽出倒吊人」与 raw 一致。
- 文件：`plugins/function/effect/maago/`、`asks/maago/`、`plugins/function/effect/linkage/maago_meruru/`。
```

### {{#50f77a:紫藤亚里沙}}

- 每次命中实体，先获得 6 s 抗火。
- 有 45% 概率向视线方向射出一支火焰箭：箭的伤害为 0.5，命中后使目标着火。
- 同时佩戴{{#FFD0F6:樱羽艾玛的遗物}}时，每次命中都会发射火焰箭，概率提升到 100%。

```dev
- 进度 `plugins:arisa/player_attack` → `asks/arisa/arisa_check_condition`（检查 `container.27`）→ `effect/arisa/arisa_fire`：先执行 `arisa_add` 给 6 s 抗火，再掷 `random 1..100`，1–45 执行 `shoot_fire`；`container.29` 有 `plugin:ema` 时直接把结果置 1。
- `shoot_fire` 从眼睛前方 0.5 格发射 `arrow`：`damage:0.5, Fire:32767, pickup:0`，并用临时盔甲架把动量定向到视线方向。
- 注意：联动指南的亚里沙卡片写同戴艾玛时抗火只有 2 s，但实际生效的 `arisa_add` 始终 `fire_resistance 6 0`，没有 2 s 分支。
- 文件：`plugins/function/effect/arisa/`、`asks/arisa/`。
```

### {{#50f77a:橘雪莉}}

- 攻击伤害改为「先 +2.5，再 ×0.6」，不再是旧版的固定 +2。基础攻击力越高，最终加得越多；例如低基础武器上甚至可能比原来更低。

```dev
- `sherii_give_effect` 每次检查时重复添加属性修饰符，但原版同名修饰符会覆盖：`plugin:sherii1 = +2.5 add_value`，`plugin:sherii2 = −0.4 add_multiplied_total`；`sherii_remove_effect` 卸下两条。
- 生效条件：`plugin_sec` 每秒检查 `container.27`；文件 `plugins/function/effect/sherii/`。
```

### {{#FFD085:二阶堂希罗}}

- 自身处于流血状态时，攻击速度 ×2；止血或卸下后恢复。
- 不再因附近的玩家死亡而获得那笔 +30 压力值；自己的魔女化进度最高只能到 50，超过 50 会被压回 50。
- 旧版「任务到期 +10、按时完成 −10」已不再生效。

```dev
- `plugin_tick` 每刻检查 `container.28` 的 `plugin:hiro` 与 `bleed_degree`：流血时 `hiro_add` 添加 `attack_speed +1 add_multiplied_total`；不流血或卸下时 `hiro_remove` 移除 `plugin:hiro`。
- `wcpplus_title.mcfunction` 第 23–25 行：持有 `plugin:hiro` 且 `witchProg≥51` 时设为 50。`dead_effect` 第 49 行：死亡的 +30 压力不作用于持有希罗饰品的预备魔女；指南写的「杀人不再增加压力值」按该豁免理解。
- 旧 `hiro_add_witch`／`hiro_remove_witch` 已变为 `_hiro_*` 孤儿，部分任务函数仍调用旧名，实际不会执行；指南中该项是残留文字。
- 文件：`plugins/function/effect/hiro/hiro_add.mcfunction`、`hiro_remove.mcfunction`、`plugin_tick.mcfunction`、`wcpplus_title.mcfunction`。
```

### {{#FFD085:冰上梅露露}}

- **进度调节**：每 2 s 判定一次当前魔女化进度。≥41 时使待结算进度 -1，≤39 时 +1，正好 40 不变。也就是说高压力时逐渐回落、低压力时逐渐回升，向 40 附近靠拢。
- **受伤自愈**：受到伤害时，按当前已损失的生命比例掷 0 至当前生命百分比；结果 ≤20 时回复 1 点生命（生命恢复 III 1 s）。生命百分比越低，触发概率越高；满血时不会触发。
- **同戴艾玛**：进度调节触发时，还会对离自己最近的其他玩家，按其当前进度再调节一次（对方高压力则 −1，低压力则 +1）；两名玩家各按自己的魔女化进度判定，不是佩戴者自己 ±2，也不改变受伤回血的概率。
- **同戴雪与典狱长**：受伤自愈的条件命中时改为生命恢复 IV 1 s（回血量更高；指南写提高至 3 点）。

```dev
- `plugin_sec` 每秒 `meruru_check`，`pluginMeruruTimer` 满 2 清 0 并执行 `meruru_dwitchprog`：施放者 `witchProg≥41 → dwitchProg−1`；`≤39 → dwitchProg+1`。同戴 `container.29` 的艾玛时，另以 `@p[tag=!ema_meruru_check]` 取最近的其他活跃玩家，读取对方自己的 `witchProg` 再做一次相同判定；额外调节作用于对方，施放者自己仍只调一次。
- 受击进度 `plugins:meruru/meruru_hurt` → `asks/meruru/meruru_hurt_check`：先由 `Health×100/max_health` 算出血量百分比 `up`，`meruru_random` 取 `random value 0..up`；结果 ≤20 时给自身 `regeneration 1 s amplifier 2`，同时佩戴雪+典狱长时再给 `amplifier 3`（两条叠加）。
- 指南的「意志力≥40降低」是旧称方向混用；实际 raw 对高 `witchProg` 做负向 `dwitchProg`，即降低压力值。旧每 10 秒回血和 `meruru_recover` 已停用。
- 旧函数 `linkage/_ema_meruru` 无调用者，但同戴艾玛的二重调节已内嵌在 `meruru_dwitchprog` 中，是生效的。
- 文件：`plugins/function/effect/meruru/`、`asks/meruru/`、`advancement/meruru/meruru_hurt.json`。
```

### {{#FFD085:佐伯米莉亚}}

- 每 16 s：自己的压力值增加 2 点（待结算 +2），同时使 4 格内所有存活玩家（包括自己）的实时魔女化进度减少 1 点。自己实际净变化为待结算 +2、当前 −1。
- 同时佩戴{{#FFD0F6:夏目安安的遗物}}时，周期缩短到 8 s。
- 旧版 20 s 周期、只影响其他玩家、区域回血等效果已不再生效。

```dev
- `miria_check` 每秒计时，若 `container.29` 有 `plugin:anan` 则在计数 8 时执行；否则在 16 时执行，均调用 `miria_effect`。
- `miria_effect`：`dwitchProg +2`；`@a[ready=1,dead=0,distance=..4]` 的 `witchProg −1`（无条件包含自己，不加 `unless` 排除）。旧页「自己 +2、其他人 −1」漏了执行范围内的自己，指南写「自己增加一点」也不如同期 raw 准确。
- 文件：`plugins/function/effect/miria/`。
```

### {{#FFD085:看守}}

- 右键使用后消耗自身，换成「发带」。
- 佩戴时移动速度提高 +0.005（以基础移速 0.1 计算约 +5%）。
- 每次受到攻击必得伤害吸收 I 1 s；旧版 1/5 概率、6 s 吸收已取消。

```dev
- `plugin_sec` 每秒按 `container.28` 的 `plugin:kurobe` 添加／移除 `movement_speed +0.005 add_value`；指南写 `+0.05`，实际是 +0.005，以基础移速 0.1 计算为约 +5%。
- 受击进度 `plugins:kurobe/kurobe_attacked` → `asks/kurobe/kurobe_attacked` → `kurobe_protect`；旧的随机判定已注释，直接执行 `absorption 1 s amplifier 0`。
- 使用消耗进度 `plugins:kurobe/kurobe_consume` → `asks/kurobe/kurobe_give_hairband` 发发带。文件：`plugins/function/effect/kurobe/`、`asks/kurobe/`。
```

### {{#FFD0F6:樱羽艾玛}}

- 每 3 s 使距离自己最近的一名其他玩家压力值降低 1 点（待结算 -1）。此效果没有 8 格距离限制，也没有排除观战或已死亡玩家；实际命中对象以最近的其他玩家为准。
- 全场存活参演玩家不少于 4 人时，每 5 s 获得并刷新 5 s 伤害吸收 I。人数按全场统计，不是附近人数。
- 旧的「5 格内有人满 16 s」「同戴亚里沙让周围人 −1」已停用。

```dev
- `plugin_sec` 每秒对 `container.29` 的艾玛调用 `ema_check_arround`：`pluginEmaTimer` 每累计 3 执行 `ema_remove_witch`，用 `@p[tag=!ema_check]` 取最近的其他玩家使 `dwitchProg −1`，无 ready/dead/distance 过滤；`pluginEmaTimer2` 每累计 5 执行 `ema_effect`，统计全部 `ready=1,dead=0` 人数 ≥4 时给 `absorption 5 s amplifier 0`。
- 指南写「8 格内人数」，实际 raw 是全服活跃人数；指南写「最近玩家」，raw 也未限定必须活跃。`ema_remove_witch` 中旧的亚里沙分支全部注释。
- 文件：`plugins/function/effect/ema/`。
```

### {{#FFD0F6:典狱长}}

- 处刑结算时若被处刑者佩戴此饰品，处刑被拦下、饰品被消耗，并进入典狱长剧情；非终审的处刑同样会被拦下。
- 触发后，该玩家的最大生命值降低 60%（变为原来的 ×0.4），直到整局重置。
- 饰品本身只保这一次，不会留下同一枚残骸重复拦刑。

```dev
- `votes/vote_result.mcfunction` 在终审及其他处刑路径于清除前检查 `container.29` 的 `plugin:warden`，命中则调用 `warden_effect` 并返回。
- `warden_effect`：清空 `#plugin:warden` 计时、`clear @s popped_chorus_fruit[item_model="plugin:warden"] 1`、给自身 `max_health` 的 `plugin:warden` 修饰符 `−0.6 add_multiplied_total`，并调度 `warden_work` 台词／庭审终止流程；`plugins_reset` 移除该修饰符。
- 旧 `warden_give_effect` / `warden_remove_effect` 的常驻重力效果不在生效链；文件：`plugins/function/effect/warden/` 与 `effect/warden/warden_work.mcfunction`。
```

### {{#FFD0F6:莲见蕾雅}}

- 潜行时，令自己视线正对的玩家强制看向自己。最远约 20 格，视线被实体方块挡住就无效。
- 触发后冷却 3 s；一次触发只让最近的一名被命中玩家回头。
- 旧版「8 格内其他玩家」「15 s 自动计时」「同戴诺亚 6 s 并加压」均已停用。

```dev
- `plugin_tick` 每刻先对所有存活玩家 `pluginReiaCD −1`；当 `container.29` 有 `plugin:reia`、`pluginReiaCD≤0` 且玩家正在潜行时执行 `reia_check` → `reia_looking`。
- `reia_looking` 从眼睛沿视线每 0.2 格步进至 19.6 格，遇到不在 `#api:pointer_bypasses` 的方块即停止，命中 0.2 立方体内最近的活跃玩家后使其转向施放者并把 `pluginReiaCD` 设为 60（3 s）。
- 文件：`plugins/function/effect/reia/`、`plugin_tick.mcfunction`、`manosaba/predicate/is_sneaking.json`。
```

### {{#FFD0F6:夏目安安}}

- **常驻缩体**：佩戴即令角色体型 ×0.8（原大小减 20%），卸下恢复。
- **残血硬直**：生命值 ≤10 且 5 格内存在其他存活玩家时触发，使 6 格内其他存活玩家进入约 6 s 的硬直：移动速度、跳跃强度、攻击伤害全部降至接近 0，并获得抗性提升 I（减伤，不是伤害吸收黄心）；触发者自身获得 30 s 冷却。
- **同戴米莉亚**：冷却缩短到约 15 s。旧版 5 格内全体、10 s、180 s 冷却和只压制属性不限制行动的描述不再适用。

```dev
- `plugin_sec`：每秒 `anan_add` 添加 `scale −0.2 add_multiplied_total`（移除时 `anan_remove` 清 `plugin:anan`）；`pluginAnanTimer` 每秒 −1。未同戴米莉亚时条件为 `HP=..10, pluginAnanTimer=..0`；同戴 `container.28` 的 `plugin:miria` 时阈值放宽到 `..15`。
- `anan_check` 要求 5 格内存在 `ready=1,dead=0,tag=!anan_check` 的玩家，才调用 `anan_effect`：施放者 `pluginAnanTimer=30`，6 格内其他活跃玩家 `pluginAnanEffect=6`。
- `pluginAnanEffect≥1` 每秒执行 `anan_start`：移动速度、跳跃强度、攻击力分别 `add_multiplied_total −1`，并刷新 `resistance 2 s amplifier 0`（抗性提升，不等同于伤害吸收）；计数归零执行 `anan_end` 移除三项修饰符。`resistance` 减缓伤害与吸收值分开，指南写「伤害吸收 I」容易被误解为吸收黄心。
- 文件：`plugins/function/effect/anan/`、`plugin_sec.mcfunction`。
```

### {{#FFFF85:远野汉娜}}

- 仅在潜行时生效：无视重力并持续获得漂浮效果，潜行移动速度 ×3。
- 松开潜行或卸下后所有效果消失；旧版佩戴即常驻重力 -0.04、每秒刷新速度 I 的描述不再适用。

```dev
- `plugin_tick` 每刻用 `is_sneaking` 谓词检测：潜行佩戴 `container.30` 的 `plugin:hanna` 时执行 `hanna_give_effect`：`gravity −1 add_multiplied_total`、`sneaking_speed +2 add_multiplied_total`、`slow_falling 1 s amplifier 0`。未佩戴或松开潜行时执行 `hanna_remove_effect` 移除重力与潜行速度修饰符。
- 旧 `plugin_sec` 汉娜的常驻分支已注释；文件：`plugins/function/effect/hanna/`。
```

### {{#FFFF85:城崎诺亚}}

- **书与笔召唤**：把「书与笔」或成书丢在自己身边（眼前约 2 格内）落地时，会消耗它并召唤一只随机生物。普通书与笔从 34 种生物中随机，包含多种常见动物；与安安联动时扩大到 60 种，并新增怪物。
- **署名指定**：在成书中署名想要生物的名字即可指定（示例：「雪傀儡」「snow golem」）；某些隐藏名字有特殊结果，其中之一是「↑↑↓↓←→←→ba」，会召唤一只不会自主行动的凋灵。
- **召唤物属性**：与自己同队，最大生命值只有 2，普通情况下攻击伤害为 0；与安安联动时新召唤物的攻击伤害为 1。离自己超过 9 格会被拉回身边。
- **潜行献祭回血**：生命值不满时潜行，会消耗离自己最近的一只召唤物并回复少量生命；普通情况下是 1 秒生命恢复 III，与安安联动时升级为 1 秒生命恢复 IV。
- **代价**：佩戴时常驻最大生命值 ×0.8；同戴安安时改为 ×0.5。旧的每 22 s 自动在脚下召唤已完全失效。

```dev
- `plugin_tick` 每刻对 `container.30` 的佩戴者以眼睛为锚执行 `noa_mark`；每刻对落地的 `tag=noa_mark` 物品执行 `noa_summon`。`noa_item` 区分 `writable_book` 与 `written_book`：前者 `noa_random` 取 `random 0..33`，同戴安安 `noa_anan` 的 `na_direct` 扩到 `0..59`；后者 `noa_direct` 按 `written_book_content.title.raw` 匹配名字，保留隐藏凋灵。
- `noa_entity` / `noa_entity09` 给召唤物 2 点血量、与佩戴者同 `num` 队、攻击力普通 0／安安 1，并应用希罗联动；`noa_effect` 每秒把距离超 9 格的召唤物召回并设置 `plugin:noa_health` 等限制。
- `noa_health` 常驻 `max_health −0.2 add_multiplied_total`，同戴安安时 `−0.5 add_multiplied_total`；`noa_remove` 负责清理修饰符；文件：`plugins/function/effect/noa/`。
- `noa_health`：生命值未满且正在潜行时，取同 `num` 的最近 `plugin_noa` 召唤物并杀掉；普通给 `regeneration 1 s amplifier 2`，`container.29` 有安安则改为 `amplifier 3`。指南把一次回血标称成「1.6 点」，raw 实际是这两个等级的短时生命恢复，本页不把 1.6 当精确回血量。
- 旧 `_noa_check`、`_noa_effect` 无调用方；`effect/noa/noa_direct` 的完整名单较长，详见 `plugins/function/effect/noa/noa_random.mcfunction` 与 `noa_direct.mcfunction`。
```

### {{#FFFF85:泽渡可可}}

- 屏幕顶部进度条显示「正看着自己」的玩家数量：其他玩家的准星指向你、中间没有实体方块遮挡，且距离约在 20 格内。它不再统计附近总人数。
- 会在其他存活玩家的头部位置显示仅自己可见的粒子（不限于 8 格内）；角色隐身时也看得到。

```dev
- `plugin_tick` 每刻把 `pluginKokoCount` 清零后对活跃玩家执行 `koko_count`；其复用视线射线逻辑（约 19.6 格、被非 bypass 方块阻挡）统计准星射线能命中施放者的其他玩家数量，再执行 `koko_effect` 更新 bossbar，并遍历所有其他存活玩家在其位置生成粒子，无距离过滤。指南写「8 格内」而 raw 未限制。
- 旧 `plugin_sec` 的 16 格人数 bossbar 已实质改写；精确粒子类型与 `count=0` 的实际可见性待客户端确认。文件：`plugins/function/effect/koko/`。
```

### {{#FFFF85:黑部奈叶香}}

- 6 格内没有其他存活玩家时，每 3 s 回复 1 点饱食度并获得饱和 1 s，同时自己的压力值降低 1 点（待结算 -1）。
- 与看守同时佩戴时还有免死、换位和发带联动，见下表。旧版的 16 s 周期已改为 3 s。
- 游戏内指南写「无法被看守攻击」，但这一条是否真的生效尚待确认，见开发备注。

```dev
- `plugin_sec` 每秒对 `container.30` 的奈叶香执行 `nanoka_check_arround`（未佩戴则 `nanoka_remove` 清属性）；计数器累计到 3 时在 6 格无其他活跃玩家的情况下进入 `nanoka_effect`：`dwitchProg −1`、`saturation 1 s amplifier 0`。饱食度回复在 `nanoka_check_arround` 内直接给予。
- 防守：`dead_test/plugin_dead_test` 在同时佩戴奈叶香与看守时调用 `linkage/kurobes/kurobes_work`；文件：`plugins/function/effect/nanoka/`。
- 未确认：指南另有「无法被看守攻击」；源码只写入了 `passes_jailer_status` 状态，全快照没有读取点，不能确认已生效。
```

## 联动效果

只有同一名玩家同时佩戴表内全部遗物时，才会给该玩家附加联动；跨颜色组合同样要各占一个槽位。下表的周期与数值均为独立于单件效果之外的附加效果。

| 组合 | 联动效果 |
|---|---|
| {{#50f77a:月代雪的遗物}} + {{#FFD085:二阶堂希罗的遗物}} | 雪的死亡加压 +15→+30；自己的最大生命值额外 +2 |
| {{#50f77a:月代雪的遗物}} + {{#FFD085:二阶堂希罗的遗物}} + {{#FFD0F6:樱羽艾玛的遗物}} | 每秒额外回复 1 点魔力值 |
| {{#FFD085:二阶堂希罗的遗物}} + {{#FFD0F6:樱羽艾玛的遗物}} | 持续获得抗性提升（每秒刷新 2 s），不再有旧版随机回血或受伤效果 |
| {{#50f77a:月代雪的遗物}} + {{#FFD085:冰上梅露露的遗物}} + {{#FFD0F6:典狱长的残骸}} | 梅露露的受伤自愈条件命中时，恢复量由生命恢复 III 提高至 IV（指南称回 3 点），不再有旧版每秒常驻回复 |
| {{#50f77a:橘雪莉的遗物}} + {{#FFFF85:远野汉娜的遗物}} | 可选择一名玩家绑定为「挚爱」，自己的最大生命值和攻击力 ×1.5；对方死亡时自己也立即死亡，绑定后不可更改 |
| {{#FFD0F6:樱羽艾玛的遗物}} + {{#50f77a:橘雪莉的遗物}} + {{#FFFF85:远野汉娜的遗物}} | 幸运值 +100%（×2）；幸运值可提高做任务获得稀有物品的概率。旧「物资点额外结算一次」已被替换 |
| {{#FFD0F6:樱羽艾玛的遗物}} + {{#50f77a:橘雪莉的遗物}} + {{#FFFF85:远野汉娜的遗物}} + {{#FFD085:冰上梅露露的遗物}} | 护甲值 +4、盔甲韧性 +4 |
| {{#50f77a:紫藤亚里沙的遗物}} + {{#FFD0F6:樱羽艾玛的遗物}} | 亚里沙每次命中都发射火焰箭，触发概率提高到 100% |
| {{#50f77a:宝生玛格的遗物}} + {{#FFD085:冰上梅露露的遗物}} | 玛格命中回复的压力值由 -1 提高到 -2 |
| {{#FFD085:冰上梅露露的遗物}} + {{#FFD0F6:樱羽艾玛的遗物}} | 梅露露每 2 s 调节自己后，再按对方当前进度对最近的其他玩家调节一次；两名玩家各按自身魔女化进度 ±1 |
| {{#FFD085:佐伯米莉亚的遗物}} + {{#FFD0F6:夏目安安的遗物}} | 米莉亚的周期由 16 s 缩短到 8 s；安安的触发冷却由 30 s 缩短到约 15 s；没有旧版的指定房间回血与饱和效果 |
| {{#FFD0F6:夏目安安的遗物}} + {{#FFFF85:城崎诺亚的遗物}} | 诺亚的最大生命值代价由 ×0.8 加重到 ×0.5；随机召唤池由 34 种扩到 60 种并新增怪物；新召唤物攻击伤害由 0 提高到 1；安安自身的体型 ×0.8 仍独立生效 |
| {{#FFD085:二阶堂希罗的遗物}} + {{#FFFF85:城崎诺亚的遗物}} | 诺亚召唤出的生物获得十种永久正面效果之一：伤害吸收、速度、抗火、生命提升、隐身、抗性提升、缓降、力量、飘浮或蓄风；不再是给玩家 60 s 随机增益 |
| {{#FFD085:二阶堂希罗的遗物}} + {{#FFD0F6:莲见蕾雅的遗物}} | 魔女审判投票时自己投出的票额外多计 1 票 |
| {{#FFD085:看守的遗落物}} + {{#FFD0F6:典狱长的残骸}} | 同时佩戴时提高 10% 的实体交互范围（触及距离） |
| {{#FFFF85:黑部奈叶香的遗物}} + {{#FFD085:看守的遗落物}} | 濒死时免疫该次死亡，与当前最远的一名玩家交换位置，并消耗看守饰品获得「发带」 |
| {{#50f77a:月代雪的遗物}} + {{#FFD085:冰上梅露露的遗物}} + {{#FFD0F6:樱羽艾玛的遗物}} | **攻击者三件套**：每次普通攻击命中玩家，若此次攻击未被格挡、伤害量至少 3，且目标最大生命值高于 10，则使目标最大生命值永久降低 1 点；可反复叠加，目标生命上限降到 10 后不再继续削减 |

```dev
- 生效组与调用入口：`plugin_sec` 的 `hiro_yuki`（`container.27+28`，`max_health +2 add_value`）、`hiro_ema`（28+29，每秒 `resistance 2 s amplifier 0`）、`hiro_yuki_ema`（28+29+27，每刻 `MP +1`）、`ema_sherii_hanna`（29+27+30，`luck +1 add_multiplied_total`）、`ema_sherii_hanna_meruru`（29+27+30+28，`armor +4 add_value`、`armor_toughness +4 add_value`）、`kurobe_warden`（28+29，`entity_interaction_range +0.1 add_multiplied_total`）、`hanna_sherii`（30+27，绑定见 `hanna_sherii_effect`/`marriage`/`kill`）、`kurobes`（30+28，`dead_test/plugin_dead_test` → `kurobes_work`，1 tick 后 `kurobes_effect` 把人传送互换并消耗看守饰品给发带）。
- 各自内含的联动：`maago_recover` 检查 `container.28 meruru` 后额外 `dwitchProg−1`；`meruru_dwitchprog` 检查 `container.29 ema` 后对最近的其他活跃玩家按对方 `witchProg` 再调一次；`miria_check` 检查 `container.29 anan` 后改在 8 s 触发；`anan` 的冷却阈值由 `plugin_sec` 直接放宽；`arisa_fire` 检查艾玛后把随机结果置 1。因此 `plugin_sec` 中被注释的 `maago_meruru`、`miria_anan`、`_ema_meruru` 旧段并不代表这些联动失效。
- `noa_anan`、`hiro_noa`：`noa_random`／`na_direct`、`noa_entity`／`noa_entity09`、`noa_health` 在生成召唤物时直接写入随机池、血量/攻击与队伍及十种无限增益；旧 `effect/noa/_noa_effect` 的入口注释已失效，现行逻辑拆分在 `effect/noa/` 与 `linkage/noa_anan/`。
- 艾玛+雪莉+汉娜的幸运只在本组中由 `ema_sherii_hanna_add` 添加；四件套再额外加护甲与韧性，二者可叠加。
- 投票加票：`manosaba/framework/tribunal/vote/vote_statistic.mcfunction` 第 35–54 行，对持有 `plugin:hiro` 和 `plugin:reia` 的玩家把所投目标的 `votedC +1`。
- 攻击者三件套：`plugins/advancement/witch_killer/witch_killer.json`（受击者为玩家、`dealt.min=3`、`blocked=false`，攻击者槽位 27 雪、28 梅露露、29 艾玛）→ `asks/witch_killer/*` → `effect/witch_killer/witch_killer_effect` 对目标 `max_health` 添加 `plugin:witch_killer`，每次再 `−1 add_value`，目标上限 ≤10 时返回。首次实际值依赖无旧修饰符时按 0 起算，待实机确认；指南未列出该组。
- 已停用的旧组：雪+艾玛（`plugin_sec:87-90`、`linkage/yuki_ema` 注释且其 `yuki_ema_check` 无其他调用）；诺亚+蕾雅（`reia_check` 已无诺亚分支）；艾玛+亚里沙旧全体减压力（`ema_remove_witch` 注释）；玛格+梅露露旧随机 ±6 与每 10 s 效果（`maago_meruru_check` 无调用，实际只有减压 +1→+2）；安安+米莉亚旧区域回血；艾玛+梅露露旧每秒幸运/30 s 压力 +1。
```

## 目前已不生效的旧效果

以下旧版描述或旧文档中的效果，在 beta2.5.0 已无生效调用链，不能作为当前玩法：

- 希罗的任务到期 / 按时完成 ±10 压力；雪+希罗使该增减翻倍；雪+艾玛每 5 s 加压力；四件套的隐藏成就文字。
- 诺亚每 22 s 自动在脚下召唤、希罗同戴把召唤改成给玩家 60 s 随机增益。
- 梅露露每 10 s 常驻回复；玛格+梅露露随机把压力 +6 或 −6；艾玛+梅露露每 30 s 加压力；安安+米莉亚在指定房间回血。
- 蕾雅每 15 s 自动让 8 格内玩家转向；蕾雅+诺亚的 6 s 冷却、+1 压力分支。
- 汉娜常驻重力 -0.04 和每秒速度 I；艾玛的 5 格 16 s 减压力；安安 5 格内 10 s 全面削弱与 180 s 冷却；看守的 1/5 概率 6 s 吸收；艾玛+亚里沙的周围全体减压力。

```dev
- 旧 `plugins/description(old).md`、`饰品效果重做方案.xlsx` 都不是运行时数据，不能用来说明当前生效效果。新目录里仍有 `_ema_meruru`、`_hiro_*`、`noa/_noa_*` 等旧函数，无有效调用者或仅作参考。
- 若后续补丁接通这些旧入口，本页对应条目需要重新核对；本轮以 beta2.5.0 新快照实际调用链为准。
```
