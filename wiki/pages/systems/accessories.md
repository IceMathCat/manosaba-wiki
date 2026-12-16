# 饰品

饰品是每个角色专属的「遗物」，一名角色一件，共 16 件。玩家有 4 个饰品栏，每个槽位只能放对应槽位的遗物。佩戴后在满足条件时持续生效，部分两件、三件的组合还会触发额外的联动效果。

## 获得与佩戴

| 项目 | 内容 |
|---|---|
| 物品形式 | 一件名为「某角色的遗物」的物品，说明第一行写着「遗物」 |
| 饰品栏 | 4 个，槽位内放占位物「饰品槽 绿」「饰品槽 橙」「饰品槽 粉」「饰品槽 黄」 |
| 佩戴 | 把遗物放进对应槽位即算佩戴，效果在下一轮检查时生效 |
| 卸下 | 把遗物移出槽位即可；槽位里放了别的东西时，那件东西会被丢在脚下，槽位还原成占位物 |
| 遗体 | 遗物随背包进入遗体容器，别人搜索遗体时能在「遗体饰品 1」至「遗体饰品 4」格取出 |

- 只有对应槽位的遗物能放进该槽位，放错会被丢出来。
- 持续生效的效果每秒检查一次，只在演定进行、且当前不在调查阶段时生效。
- 遗物从物资点的高档里搜出，每件遗物只出现在固定的房间。另一条途径是从别人的遗体里取出。

| 遗物 | 出现的物资点 |
|---|---|
| {{#FFD085:二阶堂希罗的遗物}} | 会客厅·高档 |
| {{#FFD085:佐伯米莉亚的遗物}} | 娱乐室·高档 |
| {{#FFD0F6:典狱长的残骸}} | 中庭·高档 |
| {{#FFD085:冰上梅露露的遗物}} | 医务室·高档 |
| {{#FFFF85:城崎诺亚的遗物}} | 画室·高档 |
| {{#FFD0F6:夏目安安的遗物}} | 娱乐室·高档 |
| {{#50f77a:宝生玛格的遗物}} | 图书馆·高档（第 91–99 级） |
| {{#50f77a:月代雪的遗物}} | 会客厅·高档 |
| {{#FFD0F6:樱羽艾玛的遗物}} | 餐厅·高档 |
| {{#50f77a:橘雪莉的遗物}} | 图书馆·高档（第 91–99 级） |
| {{#FFFF85:泽渡可可的遗物}} | 中庭·高档 |
| {{#FFD085:看守的遗落物}} | 焚烧室·高档（第 91–99 级） |
| {{#50f77a:紫藤亚里沙的遗物}} | 中庭·高档 |
| {{#FFD0F6:莲见蕾雅的遗物}} | 淋浴间·高档 |
| {{#FFFF85:远野汉娜的遗物}} | 中庭·高档 |
| {{#FFFF85:黑部奈叶香的遗物}} | 淋浴间·高档 |

```dev
- 物品形式：`minecraft:popped_chorus_fruit`，`item_model=plugin:<角色>`，`custom_data={plugin:<颜色>}`；名称形如「樱羽艾玛的遗物」，lore 第一行为「遗物」。
- 发放：`plugins:give_plugins/<颜色>/give_plugin_<角色>`，每文件 `give` 1 件；全数据包内没有任何函数调用这些发放函数。遗物本身预置在物资点的物品池里（模板行 1029 45 z）：二阶堂希罗 1007 第 26 格，佐伯米莉亚 1006 第 19 格，典狱长 1003 第 27 格，冰上梅露露 1010 第 25 格，城崎诺亚 1009 第 19 格，夏目安安 1006 第 20 格，宝生玛格 1005 第 24 格，月代雪 1007 第 27 格，樱羽艾玛 1000 第 27 格，橘雪莉 1005 第 23 格，泽渡可可 1003 第 26 格，看守 1008 第 21 格，紫藤亚里沙 1003 第 25 格，莲见蕾雅 1004 第 20 格，远野汉娜 1003 第 24 格，黑部奈叶香 1004 第 25 格。
- 槽位与遗体映射：饰品栏对应 `container.27`–`container.30`；`inv_plugin_macro` 把 27–30 映射到遗体容器 4–7；搜索遗体界面把遗体饰品显示在背包 22–25 格，标注「遗体饰品 1–4」。
- 卸下校验：`item_test` 每轮校验槽位，`item_drop27`–`item_drop30` 把非对应颜色的物品丢在脚下并还原占位物。
- 循环入口：`datapacks/manosaba/data/plugins/function/plugin_sec.mcfunction`（持续类效果，每 1 s，要求 `judging=1`、`surveyT=0`、`Gaming=1`）、`datapacks/manosaba/data/plugins/function/plugin_tick.mcfunction`（每 1 tick，可可的 bossbar 更新）。`judging` 的具体含义待确认。
- 发放目录：`datapacks/manosaba/data/plugins/function/give_plugins/`
- 单件效果：`datapacks/manosaba/data/plugins/function/effect/<角色>/`
- 触发接口：`datapacks/manosaba/data/plugins/function/asks/`、`datapacks/manosaba/data/plugins/advancement/`
- 死亡前检测：`datapacks/manosaba/data/plugins/function/dead_test/plugin_dead_test.mcfunction`
- 槽位与遗体映射：`datapacks/manosaba/data/manosaba/function/framework/players/inventory/slot_limit/item_test.mcfunction`、`datapacks/manosaba/data/manosaba/function/framework/players/inventory/inv_plugin/inv_plugin_macro.mcfunction`、`datapacks/manosaba/data/manosaba/function/framework/corpse/relic/cast_relic_macro.mcfunction`
- 计分板：`datapacks/manosaba/data/plugins/function/scoreboard_init.mcfunction`
- 既有文档：`datapacks/manosaba/data/plugins/description.md`
```

## 单件效果

| 角色 | 饰品名称 | 效果 | 周期或冷却 |
| --- | --- | --- | --- |
| 月代雪 | {{#50f77a:月代雪的遗物}} | 有玩家死亡时魔女化 +15；同时佩戴希罗时为 +30 | 每次有人死亡 |
| 宝生玛格 | {{#50f77a:宝生玛格的遗物}} | 命中实体后获得生命恢复 II 1 s | 每次命中 |
| 紫藤亚里沙 | {{#50f77a:紫藤亚里沙的遗物}} | 命中实体时 1/4 概率射出火焰箭，目标着火并受 0.5 点伤害 | 每次命中，25% |
| 橘雪莉 | {{#50f77a:橘雪莉的遗物}} | 主手攻击力 +2 | 佩戴期间 |
| 二阶堂希罗 | {{#FFD085:二阶堂希罗的遗物}} | 任务到期未完成时魔女化 +10，按时完成 -10；同戴雪时为 +20、-20 | 任务结算 |
| 冰上梅露露 | {{#FFD085:冰上梅露露的遗物}} | 获得生命恢复 II 1 s | 10 s |
| 佐伯米莉亚 | {{#FFD085:佐伯米莉亚的遗物}} | 自己魔女化 +2，4 格内其他玩家魔女化 -1 | 20 s |
| 看守 | {{#FFD085:看守的遗落物}} | 右键消耗自身换成「发带」；被攻击时 1/5 概率获得伤害吸收 I 6 s | 每次被攻击，20% |
| 樱羽艾玛 | {{#FFD0F6:樱羽艾玛的遗物}} | 5 格内有其他玩家时累计，满 16 s 后魔女化 -1；同戴亚里沙时改为 5 格内所有人 -1 | 16 s |
| 典狱长 | {{#FFD0F6:典狱长的残骸}} | 终审被判处的玩家持有此饰品时拦下处刑，饰品被消耗 | 触发一次 |
| 莲见蕾雅 | {{#FFD0F6:莲见蕾雅的遗物}} | 8 格内其他玩家转向自己；同戴诺亚时 6 s 触发并额外 +1 魔女化 | 15 s |
| 夏目安安 | {{#FFD0F6:夏目安安的遗物}} | 生命值 ≤10 且 5 格内有其他玩家时，使其移速、跳跃强度、攻击力各 -100% 约 10 s | 触发后 180 s |
| 远野汉娜 | {{#FFFF85:远野汉娜的遗物}} | 重力 -0.04，并每秒刷新速度 I 1 s | 佩戴期间 |
| 城崎诺亚 | {{#FFFF85:城崎诺亚的遗物}} | 在脚下召唤一只随机生物 | 22 s |
| 泽渡可可 | {{#FFFF85:泽渡可可的遗物}} | 用屏幕顶部的进度条显示 16 格内其他玩家人数 | 每 tick |
| 黑部奈叶香 | {{#FFFF85:黑部奈叶香的遗物}} | 6 格内无人时累计，满 16 s 后魔女化 -1 | 16 s |

```dev
- 魔女化在源码中记为 `witchProg`，待结算的增量记为 `dwitchProg`。`dwitchProg` 为正时由 `wcp_operate` 逐点结算，每次把 `witchProg` 加上 `dwitchProgMulti`（1–3）点；为负时逐点下降。`wcp_operate` 由 `game_progress_3t` 每 3 tick 调用一次。

| 角色 | 实现状态 |
|---|---|
| 月代雪 | 已实现 |
| 宝生玛格 | 已实现 |
| 紫藤亚里沙 | 已实现 |
| 橘雪莉 | 已实现 |
| 二阶堂希罗 | 已实现 |
| 冰上梅露露 | 已实现 |
| 佐伯米莉亚 | 已实现（文档写自己 +1，源码为 +2） |
| 看守 | 已实现 |
| 樱羽艾玛 | 已实现 |
| 典狱长 | 已实现 |
| 莲见蕾雅 | 已实现 |
| 夏目安安 | 已实现 |
| 远野汉娜 | 已实现 |
| 城崎诺亚 | 已实现 |
| 泽渡可可 | 已实现 |
| 黑部奈叶香 | 已实现 |
```

## 联动效果

同时佩戴多件遗物时，除了各自的单件效果，还会额外触发下表的联动。跨槽位组合同样要各占一个槽位。

| 组合 | 效果 |
|---|---|
| {{#50f77a:月代雪}} + {{#FFD085:二阶堂希罗}} | 魔女化增减翻倍：{{#50f77a:月代雪}}的 +15 变为 +30，{{#FFD085:二阶堂希罗}}的 ±10 变为 ±20 |
| {{#50f77a:月代雪}} + {{#FFD0F6:樱羽艾玛}} | 每 5 s 魔女化 +1 |
| {{#FFD085:二阶堂希罗}} + {{#FFD0F6:樱羽艾玛}} | 每 15 s 随机回复 1 点生命（生命恢复 II 1 s）或受到 1 点魔法伤害 |
| {{#FFD085:二阶堂希罗}} + {{#50f77a:月代雪}} + {{#FFD0F6:樱羽艾玛}} | 魔力值设为 999、魔女化 +999、最大生命值 -50%，每秒重复施加 |
| {{#50f77a:月代雪}} + {{#FFD085:冰上梅露露}} + {{#FFD0F6:典狱长}} | 每秒获得生命恢复 II 2 s |
| {{#FFFF85:远野汉娜}} + {{#50f77a:橘雪莉}} | 可选择一名玩家绑定为「挚爱」，自己最大生命值与攻击力 ×1.5；对方死亡时自己死亡，绑定不可更改 |
| {{#FFD0F6:樱羽艾玛}} + {{#50f77a:橘雪莉}} + {{#FFFF85:远野汉娜}} | 物资点掉落额外结算一次 |
| {{#FFD0F6:夏目安安}} + {{#FFFF85:城崎诺亚}} | 体型 ×0.8；{{#FFFF85:城崎诺亚}}的召唤改为召唤同编号的敌队生物 |
| {{#FFFF85:黑部奈叶香}} + {{#FFD085:看守}} | 濒死时免疫该次死亡，与最远的玩家交换位置，{{#FFD085:看守的遗落物}}被强制换成「发带」 |
| {{#FFD085:二阶堂希罗}} + {{#FFFF85:城崎诺亚}} | {{#FFFF85:城崎诺亚}}每次召唤时改为给自己 60 s 的随机增益（14 种之一） |
| {{#FFD085:二阶堂希罗}} + {{#FFD0F6:莲见蕾雅}} | 魔女审判投票时自己的票数 +1 |
| {{#FFD0F6:樱羽艾玛}} + {{#50f77a:紫藤亚里沙}} | {{#FFD0F6:樱羽艾玛}}的降低魔女化效果改为 5 格内所有人 -1 |
| {{#FFFF85:城崎诺亚}} + {{#FFD0F6:莲见蕾雅}} | {{#FFD0F6:莲见蕾雅}}冷却 15 s 缩短为 6 s，触发时自己魔女化 +1 |
| {{#50f77a:宝生玛格}} + {{#FFD085:冰上梅露露}} | 每 10 s 随机魔女化 +6 或 -6 |
| {{#FFD0F6:夏目安安}} + {{#FFD085:佐伯米莉亚}} | 位于一处指定房间（坐标 x 501–525、y 16–26、z 467–495）内时，每 8 s 获得生命恢复 II 1 s 与饱和 I 1 s |
| {{#FFD0F6:樱羽艾玛}} + {{#FFD085:冰上梅露露}} | 每秒获得幸运 2 s；每 30 s 魔女化 +1 |
| {{#FFD0F6:樱羽艾玛}} + {{#50f77a:橘雪莉}} + {{#FFFF85:远野汉娜}} + {{#FFD085:冰上梅露露}} | 既有文档写着可以触发隐藏成就，但数据包里没有实现，游戏里不会出现 |

```dev
- 联动判定统一写在 `plugin_sec`，逐个组合检查两个槽位后调用 `effect/linkage/` 下对应函数。
- 联动函数目录：`datapacks/manosaba/data/plugins/function/effect/linkage/`（`yuki_ema`、`hiro_ema`、`hiro_yuki_ema`、`yuki_meruru_warden`、`hanna_sherii`、`noa_anan`、`hiro_noa`、`maago_meruru`、`miria_anan`、`ema_meruru`、`kurobes`）。
- 希罗 + 蕾雅的投票加票写在 `datapacks/manosaba/data/manosaba/function/framework/tribunal/vote/vote_statistic.mcfunction`。
- 艾玛 + 亚里沙的强化写在 `datapacks/manosaba/data/plugins/function/effect/ema/ema_remove_witch.mcfunction`。
- 雪莉 + 汉娜的绑定写在 `hanna_sherii`；夏目安安 + 佐伯米莉亚的区域判定所查坐标是否为「娱乐室」待确认。
- 樱羽艾玛 + 冰上梅露露的文档写「每 8 秒」触发加魔女化，源码为每 30 次判定（30 s）。
- 樱羽艾玛 + 橘雪莉 + 远野汉娜 + 冰上梅露露的隐藏成就只在文档中出现，源码中未见实现。

| 组合 | 实现状态 |
|---|---|
| 月代雪 + 二阶堂希罗 | 已实现（判定写在两个单件函数内） |
| 樱羽艾玛 + 橘雪莉 + 远野汉娜 | 已实现（文档写作「做任务时额外触发一次奖励」） |
| 夏目安安 + 佐伯米莉亚 | 已实现（该区域是否为「娱乐室」待确认） |
| 樱羽艾玛 + 冰上梅露露 | 已实现（文档写「每 8 秒」） |
| 其余组合 | 已实现 |
```

## 逐件说明

### {{#50f77a:月代雪的遗物}}

任意玩家死亡时，佩戴者的魔女化 +15；同时佩戴{{#FFD085:二阶堂希罗的遗物}}时一次 +30。

```dev
- 死亡时由 `dead_effect` 调用 `yuki_add_witch`；同戴希罗时直接 +30 并返回。
- 文件位置：`datapacks/manosaba/data/plugins/function/effect/yuki/yuki_add_witch.mcfunction`、`datapacks/manosaba/data/plugins/function/give_plugins/green/give_plugin_yuki.mcfunction`
```

### {{#50f77a:宝生玛格的遗物}}

命中实体后获得生命恢复 II 1 s。

```dev
- 进度 `plugins:maago/maago_attack`（`player_hurt_entity`）触发 `asks/maago/maago_attack_check`，槽位 27 为玛格饰品时给生命恢复 II 1 s。
- 文件位置：`datapacks/manosaba/data/plugins/function/effect/maago/`、`datapacks/manosaba/data/plugins/function/asks/maago/`、`datapacks/manosaba/data/plugins/advancement/maago/maago_attack.json`
```

### {{#50f77a:紫藤亚里沙的遗物}}

命中实体时有 1/4 概率射出一支火焰箭，目标着火，箭的伤害为 0.5。

```dev
- 进度 `plugins:arisa/player_attack`（`player_hurt_entity`）触发 `arisa_check_condition`，`random 0..3` 为 0 时执行 `arisa_fire`。
- `arisa_fire` 射出带 `Fire:32767` 的箭，箭的伤害为 0.5，骑乘者为施放者。
- 文件位置：`datapacks/manosaba/data/plugins/function/effect/arisa/`、`datapacks/manosaba/data/plugins/function/asks/arisa/`
```

### {{#50f77a:橘雪莉的遗物}}

佩戴期间主手攻击力 +2。

```dev
- `plugin_sec` 每 1 s 检查一次，持有则加攻击力 +2（`add_value`）修饰符，不持有则移除该修饰符。
- 文件位置：`datapacks/manosaba/data/plugins/function/effect/sherii/`
```

### {{#FFD085:二阶堂希罗的遗物}}

任务到期未完成时魔女化 +10，按时完成任务时 -10；同时佩戴{{#50f77a:月代雪的遗物}}时分别为 +20、-20。

```dev
- `task_end`（任务到期未完成）调用 `hiro_add_witch`，其余各 `*_finish` 函数调用 `hiro_remove_witch`。
- 文件位置：`datapacks/manosaba/data/plugins/function/effect/hiro/`、`datapacks/manosaba/data/tasks/function/task_frame/task_end.mcfunction`
```

### {{#FFD085:冰上梅露露的遗物}}

每 10 s 获得生命恢复 II 1 s。

```dev
- `meruru_check` 每秒计时，满 10 给生命恢复 II 1 s，计时清零。
- 文件位置：`datapacks/manosaba/data/plugins/function/effect/meruru/`
```

### {{#FFD085:佐伯米莉亚的遗物}}

每 20 s 自己魔女化 +2，并让 4 格内其他玩家的魔女化 -1。游戏内说明写的是自己 +1，实际为 +2，以游戏内为准。

```dev
- `miria_check` 每秒计时，满 20 执行 `miria_effect`：自己待结算 +2，4 格内其他玩家魔女化 -1。
- 既有文档写「自己增加一点压力值」，源码为 +2，待确认。
- 文件位置：`datapacks/manosaba/data/plugins/function/effect/miria/`
```

### {{#FFD085:看守的遗落物}}

右键使用会消耗自身并换成「发带」；被攻击时有 1/5 概率获得伤害吸收 I 6 s。

```dev
- 饰品带 `consumable`，进度 `plugins:kurobe/kurobe_consume`（`consume_item`）触发 `kurobe_give_hairband`，发放「发带」。
- 进度 `plugins:kurobe/kurobe_attacked`（`entity_hurt_player`）触发 `kurobe_attacked`，`random 0..4` 为 0 时给伤害吸收 I 6 s。
- 文件位置：`datapacks/manosaba/data/plugins/function/effect/kurobe/`、`datapacks/manosaba/data/plugins/function/asks/kurobe/`
```

### {{#FFD0F6:樱羽艾玛的遗物}}

5 格内有其他玩家时累计，满 16 s 后魔女化 -1；同时佩戴{{#50f77a:紫藤亚里沙的遗物}}时，改为 5 格内所有人的魔女化 -1。

```dev
- `ema_check_arround` 每秒检查，5 格内有其他玩家则计时 +1，满 16 执行 `ema_remove_witch`：待结算 -1。
- 同戴亚里沙时改为对 5 格内所有人待结算 -1，并直接返回。
- 文件位置：`datapacks/manosaba/data/plugins/function/effect/ema/`
```

### {{#FFD0F6:典狱长的残骸}}

终审被判处的玩家持有此饰品时，处刑被拦下，饰品被消耗并进入典狱长剧情。非终审投票的处刑同样会被拦下。

```dev
- `vote_result` 在终审判定处刑时检查被处刑者的槽位 29，若为典狱长饰品则执行 `warden_effect`：清空该饰品、启动典狱长台词流程并返回，处刑被拦下。
- `plugin_tick` 中原本还有按下潜行触发、松开取消的常驻效果，整段已被注释，属于废案。
- 文件位置：`datapacks/manosaba/data/plugins/function/effect/warden/`、`datapacks/manosaba/data/manosaba/function/framework/tribunal/vote/vote_result.mcfunction`
```

### {{#FFD0F6:莲见蕾雅的遗物}}

8 格内有其他玩家时计时，满 15 s 把 8 格内的其他玩家转向自己；同时佩戴{{#FFFF85:城崎诺亚的遗物}}时改为 6 s 触发，并额外给自己 +1 魔女化。

```dev
- `reia_check` 每秒计时，8 格内有其他玩家时满 15 s 执行 `reia_looking`：8 格内其他玩家被转向施放者，计时清零。
- 同戴诺亚时改为满 6 s 触发，并额外给施放者待结算 +1。
- 文件位置：`datapacks/manosaba/data/plugins/function/effect/reia/`
```

### {{#FFD0F6:夏目安安的遗物}}

生命值 ≤10 且 5 格内有其他玩家时，使 5 格内其他玩家的移动速度、跳跃强度、攻击力各 -100 %，约 10 s；触发后要过 180 s 才能再次触发。

```dev
- `plugin_sec` 每秒对生命值 ≤10 且计时为 0 的佩戴者执行 `anan_check`：5 格内有其他玩家时把自己 `pluginAnanTimer` 设为 180，并给 5 格内其他玩家 `pluginAnanEffect` 10。
- `pluginAnanEffect` ≥1 的玩家每秒执行 `anan_start`：移动速度、跳跃强度、攻击力各 `add_multiplied_total -1`；归零后执行 `anan_end` 移除修饰符。
- 文件位置：`datapacks/manosaba/data/plugins/function/effect/anan/`
```

### {{#FFFF85:远野汉娜的遗物}}

佩戴期间重力 -0.04，并每秒刷新速度 I 1 s。

```dev
- `plugin_sec` 每秒检查，持有则执行 `hanna_give_effect`（重力 `add_value -0.04`、速度 I 1 s），不持有则执行 `hanna_remove_effect` 移除重力修饰符。
- 文件位置：`datapacks/manosaba/data/plugins/function/effect/hanna/`
```

### {{#FFFF85:城崎诺亚的遗物}}

每 22 s 在脚下召唤一只随机生物，有小概率不召唤。

- 常见：牛、羊、鸡、猪、猫、狼、蜂、悦灵、鳕鱼、兔子、鱿鱼、海龟、鹦鹉、六角恐龙、蝙蝠、狐狸、青蛙、发光鱿鱼、鲑鱼、热带鱼、犰狳。
- 少见：潜影贝、羊驼、山羊、河豚、蠹虫、蜘蛛。
- 稀有：僵尸、骷髅、名为「楚沐缘」的白猫。
- 同时佩戴{{#FFD085:二阶堂希罗的遗物}}时，改为给自己 60 s 的随机增益（14 种之一）。
- 同时佩戴{{#FFD0F6:夏目安安的遗物}}时，改为召唤同编号的敌队生物。

```dev
- `noa_check` 每秒计时，满 22 执行 `noa_effect`，`random 0..30` 决定召唤物：1–21 为牛、羊、鸡、猪、猫、狼、蜂、悦灵、鳕鱼、兔子、鱿鱼、海龟、鹦鹉、六角恐龙、蝙蝠、狐狸、青蛙、发光鱿鱼、鲑鱼、热带鱼、犰狳；22–27 为潜影贝、羊驼、山羊、河豚、蠹虫、蜘蛛；28–30 为僵尸、骷髅、名为「楚沐缘」的白猫；抽到 0 时不召唤。
- 同戴希罗时改为 60 s 的随机增益（14 种之一）；同戴安安时改为召唤 6 种敌对生物之一。
- 文件位置：`datapacks/manosaba/data/plugins/function/effect/noa/`
```

### {{#FFFF85:泽渡可可的遗物}}

用屏幕顶部的一条进度条显示 16 格内其他玩家的人数，刻度 0 至 20。

```dev
- `plugin_tick` 每 1 tick 执行 `koko_effect`：统计 16 格内其他玩家人数，写入名为「附近的 人数」的 bossbar（上限 20，`notched_20`）；未佩戴则隐藏该 bossbar。
- 文件位置：`datapacks/manosaba/data/plugins/function/effect/koko/`
```

### {{#FFFF85:黑部奈叶香的遗物}}

6 格内无人时累计，满 16 s 后魔女化 -1。

```dev
- `nanoka_check_arround` 每秒检查，6 格内无人则计时 +1，满 16 执行 `nanoka_remove_witch`：待结算 -1。
- 文件位置：`datapacks/manosaba/data/plugins/function/effect/nanoka/`
```
