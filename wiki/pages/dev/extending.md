# 扩展指南

本页按内容类型列出新增步骤。路径都相对世界根目录，函数名省略 `.mcfunction` 后缀。登记点都是数据包内现成的文件，改完不需要动主框架；例外会单独注明。

新增内容前先确认命名空间与编号规则，写法参照[开发约定](conventions.md)。

## 新增魔法

现行魔法在 `magics` 命名空间。一个魔法由编号 `N` 与英文名 `name` 标识，编号同时是 `MagicSort` 的取值，决定玩家抽到哪个魔法。

| 目录 | 内容 |
|---|---|
| `datapacks/manosaba/data/magics/function/effection/<N>_<name>/` | 效果函数 `magic<N>a`（通常技）、`magic<N>b`（解放技）与子函数 |
| `datapacks/manosaba/data/magics/function/use/<N>_<name>/` | 施法判定 `magic_<N>a_ask`、`magic_<N>b_ask`、`magic<N>b_unlock` |
| `datapacks/manosaba/data/magics/function/magic_give/<N>/` | 发放 `magic<N>a_give`、`magic<N>b_give`、`magic<N>_unlock_give` |
| `datapacks/manosaba/data/magics/function/magic_regive/<N>_<name>/` | 使用后重发 `magic<N>a_regive`、`magic<N>b_regive`、`magic<N>_unlock_regive` |
| `datapacks/manosaba/data/magics/advancement/<N>_<name>/` | 入口进度 `magic<N>a.json`、`magic<N>b.json`、`magic<N>_unlock.json` |

1. 写效果函数 `effection/<N>_<name>/magic<N>a`。开头是组件头，先扣魔耗 `scoreboard players remove @s MP <数值>`，再设冷却 `scoreboard players set @s cd1 <秒数>`（`cd1` 以 s 为单位，写 5 表示 5 s；解放技写 `cd2`）。结尾清掉自己生成的标记、弹射物与展示实体。
2. 写施法判定 `use/<N>_<name>/magic_<N>a_ask`：先 `advancement revoke @s only magics:<N>_<name>/magic<N>a`，再 `execute unless score @s MagicSort matches <N> run return fail`，然后调度对应的 `magic_regive` 并给玩家加 `regive<N>a` 标签，最后 `execute if entity @s[scores={MP=<消耗>..,cd1=0}] run function magics:effection/<N>_<name>/magic<N>a`。
3. 写入口进度 `advancement/<N>_<name>/magic<N>a.json`：`trigger` 为 `consume_item`，条件 `items` 与 `components.item_model` 为 `magics:magic_<N>a`，`rewards.function` 指向第 2 步的 ask。B 技与解锁进度的区别只在 `item_model`（`magics:magic_<N>b`、`magics:magicb_unlock`）与 `custom_data`。
4. 写发放函数 `magic_give/<N>/`：通常技放 `hotbar.6`，解放技与未解锁占位放 `hotbar.7`。物品是 `minecraft:coal`，组件含 `item_model`、`custom_name`、写明魔力消耗与冷却的 `lore`、`consumable`（`consume_seconds:0`、`animation:bow`、`sound:intentionally_empty`、`has_consume_particles:false`）与 `custom_data`。未解锁占位的 `custom_data` 写 `MagicSort` 与 `noDrop`，并加 `use_cooldown`。
5. 写重发函数 `magic_regive/<N>_<name>/`：`item replace entity @a[tag=regive<N>a] hotbar.6 with ...` 重新写入同一件物品，然后 `tag @a remove regive<N>a`。
6. 写解锁函数 `use/<N>_<name>/magic<N>b_unlock`：条件满足后把 `magic2` 置 1、设 `cd2`、播解锁音效，并调度 B 技重发。
7. 登记编号：把 `datapacks/manosaba/data/manosaba/function/game/operation/magic/sort_random.mcfunction` 的 `random value 1..24` 改为新的最大编号。重复性检验在 `sort_random_macro`。
8. 重置：新魔法的 `schedule clear`、临时标签与残留实体写进 `datapacks/manosaba/data/magics/function/magic_reset.mcfunction`；积分项写进 `datapacks/manosaba/data/magics/function/scoreboard/score_init.mcfunction`。两者已被 `manosaba:scoreboard/scoreboard_init` 直接调用。
9. 早期 `magic` 命名空间另有一套登记：`magic:magic_properties` 的 `magic_base.<编号>`（冷却与魔耗）、`magic:api/ask` 的施法流程。现行 `magics` 的效果函数直接扣 `MP` 与设 `cd1`，不读 `magic_base`，两套的并存关系待确认。

## 新增道具

道具按作者拆分命名空间（`props`、`props_skadi`、`props_tiroaw`、`props_rain`、`props_mtiao` 等），结构一致。下表用 `props` 代表任一作者命名空间。

| 目录或文件 | 内容 |
|---|---|
| `props/function/give/common/<稀有度>/<道具>` | 发放，稀有度目录为 `white`、`gray`、`green`、`blue`、`purple`、`orange`、`red` |
| `props/function/give/unique/<道具>/<道具>` | 唯一物品的发放，按槽位或状态拆成多个文件 |
| `props/function/effection/<道具>/<道具>_used` | 使用效果 |
| `props/function/regive/<稀有度>/<道具>/mainhand`、`offhand` | 使用后重新发放，示例 `props_skadi:regive/common/rapier/mainhand` |
| `props/function/asks/<道具>/<道具>_check_condition` | 使用条件检测 |
| `props/advancement/<道具>.json` | 使用入口 |
| `props/function/break_test` | 损坏检测 |
| `props/function/scoreboard/scoreboard_init` | 积分项 |
| `props/function/props_reset` 或 `props/function/reset` | 重置 |
| `props/function/props_tick` | 每刻处理 |

1. 写发放函数：完整写出 `give` 或 `item replace` 与全部组件（`custom_name`、`lore`、`item_model`、`custom_data`、`item_name`、`max_stack_size`）。识别键统一放在 `custom_data`，例如燃烧瓶用 `{simple_molotov:1b}`，蜡烛用 `{additional_damage:5}`。
2. 写入口进度 `advancement/<道具>.json`：常用 `consume_item`，条件写 `items` 加 `components.item_model` 或 `components.custom_data`，`rewards.function` 指向效果函数。需要在背包变化、受击、手持等时机触发时改 `trigger` 与 `conditions`。
3. 效果函数写到 `effection/<道具>/`，开头做条件判定，未满足时 `return fail`；需要跨刻处理时用 `schedule` 自调用，例如火柴的 `match_used` 调度后续刻。
4. 消耗后要把物品补回（连发、双持）时写 `regive/<道具>/`，由效果函数调度 1 刻后执行。
5. 积分项写进 `props:scoreboard/scoreboard_init`，并把该函数加进 `datapacks/manosaba/data/manosaba/tags/function/props_scoreboard_init.json` 的 `values`。
6. 重置写进 `props:props_reset` 或 `props:reset`，并把该函数加进 `datapacks/manosaba/data/manosaba/tags/function/props_reset.json`。
7. 损坏检测写进 `props:break_test`，并加进 `datapacks/manosaba/data/manosaba/tags/function/break_test.json`。现有写法是 `execute if items entity @s weapon.mainhand copper_sword[item_model="manosaba:foil",damage=9] run return run function props:break_give/foil_break`。
8. 每刻逻辑写进 `props:props_tick`，并加进 `datapacks/manosaba/data/manosaba/tags/function/tick_running.json`。
9. 进入物资池：不需要写函数，直接把成品放进世界里的桶。地点物资桶在 z 坐标 1000 至 1011、y=41，`supplies:supply_frame/supply_give` 用 `item_num` 取第 `item_num` 号槽位。稀有度档位由 `tasks:task_frame/reward_give/random` 掷出的 `item_num` 决定，0 至 8、9 至 17、18 至 26 各为一档。带 `item_name` 为 `unique` 的槽位另有 (1029, 44, posZ) 的桶参与替换，机制待确认。
10. 自定义配方放在 `props/recipe/<名字>.json`。原版配方已被 `datapacks/manosaba/data/minecraft/recipe/` 下的空配方整体覆盖，现有 19 个配方见[合成表](../systems/props/recipes.md)。

## 新增天赋

天赋编号即 `TalentSort` 的取值，目录格式为 `effection/<编号>_<addition|ability>_<英文名>/`，`addition` 为携带道具类，`ability` 为能力类。

1. 建目录 `datapacks/manosaba/data/talent/function/effection/<编号>_<类型>_<名>/`，写 `give`：`scoreboard players set @s TalentSort <编号>`，随后调用 `talent:api/descript/send/talent_msg1` 或自写 `tellraw`，最后发放初始道具。
2. 在 `datapacks/manosaba/data/talent/function/talent_give/give.mcfunction` 末尾加 `execute as @a if score @s TalentSort matches <编号> run function talent:effection/<目录>/give`，并在上方按 `#<编号>_<类型>_<名>` 写注释。
3. 抽取上限：把 `datapacks/manosaba/data/talent/function/select/talent_random.mcfunction` 的 `random value 1..21` 改为新的最大编号，重复性检验在 `talent:select/random_macro`。
4. 描述：在 `datapacks/manosaba/data/talent/function/api/descript/talent_desc_storage.mcfunction` 中加 `data modify storage talent:data desc.<编号> set value {...}`，键为 `name`、`name_color`、`hover`、`desc`。
5. 图鉴：新建 `datapacks/manosaba/data/guide/advancement/talent/<编号>.json`，`parent` 为 `guide:talent/start`，`criteria` 用 `impossible`，`icon` 写初始道具的 `item_model`，`title` 与 `description` 和上一步的 `desc` 保持一致。
6. 重置：临时标签、修饰符与实体清理写进 `datapacks/manosaba/data/talent/function/reset.mcfunction`，积分项写进 `datapacks/manosaba/data/talent/function/scoreboard/scoreboard_init.mcfunction`。两者已分别登记在 `props_reset.json` 与主框架。
7. 损坏检测写进 `datapacks/manosaba/data/talent/function/break_test.mcfunction`，已登记在 `break_test.json`。
8. 编号与目录名不要求一致：`talent_give/give.mcfunction` 中 13 号与 20 号的原天赋已被注释，改由 `22_addition_foil` 与 `23_ability_narcolepsy` 接替，注释行保留原编号说明。新增时沿用这个做法。

## 新增饰品

饰品在 `plugins` 命名空间，以角色为单位。每件饰品是一件 `minecraft:popped_chorus_fruit`，`item_model` 为 `plugin:<角色>`。现有饰品的检测槽位是 `container.27`、`container.28`、`container.29`、`container.30`，共四格。

| 目录或文件 | 内容 |
|---|---|
| `datapacks/manosaba/data/plugins/function/give_plugins/<颜色>/give_plugin_<角色>` | 发放，颜色目录为 `green`、`pink`、`yellow`、`orange` |
| `datapacks/manosaba/data/plugins/function/effect/<角色>/` | `<角色>_check`、`<角色>_effect` 与起停函数 |
| `datapacks/manosaba/data/plugins/function/effect/linkage/<组合>/` | 组合联动效果 |
| `datapacks/manosaba/data/plugins/function/message/<角色>/<角色>_get` | 展示给玩家的交代文字 |
| `datapacks/manosaba/data/plugins/function/plugin_tick` | 每刻入口 |
| `datapacks/manosaba/data/plugins/function/plugin_sec` | 饰品栏复位的公共逻辑 |
| `datapacks/manosaba/data/plugins/function/dead_test/plugin_dead_test` | 免死与致死拦截 |
| `datapacks/manosaba/data/plugins/function/scoreboard_init` | 积分项 |
| `datapacks/manosaba/data/plugins/function/plugins_reset` | 重置 |

1. 写发放函数：`give` 一件 `minecraft:popped_chorus_fruit`，`item_model` 为 `plugin:<角色>`，`custom_name` 为「<角色>的遗物」，`lore` 第一行是「遗物」，`custom_data` 写 `{plugin:<颜色>}`，`item_name` 为 `unique`，`max_stack_size` 为 1。
2. 写检测函数 `effect/<角色>/<角色>_check`：用 `if items entity @s container.<槽位> minecraft:popped_chorus_fruit[item_model="plugin:<角色>"]` 判定是否佩戴。
3. 写效果函数 `effect/<角色>/<角色>_effect`，由 `plugin_tick` 每刻调用，或在起停函数里用 `schedule` 自循环。改写 `plugin_tick` 时保留文件开头与末尾的自循环条件。
4. 组合联动写到 `effect/linkage/<组合>/`，写法参照 `effect/linkage/hanna_sherii/`：`_check` 判定双方是否同时佩戴，`_effect` 施加组合效果，`_remove` 在拆卸或重置时回退。
5. 免死类效果写进 `plugins:dead_test/plugin_dead_test`：返回 1 表示允许死亡，`return fail` 表示拦下本次死亡。现有示例是同时佩戴 `plugin:nanoka` 与 `plugin:kurobe` 时调用 `plugins:effect/linkage/kurobes/kurobes_work`。
6. 交代文字写进 `message/<角色>/<角色>_get`，用 `tellraw` 输出，并让发放函数的 `lore` 与它内容一致。现有 `message/yuki/yuki_get` 与 `give_plugin_yuki` 是同一段话。
7. 积分项写进 `plugins:scoreboard_init`，计时器、标签与实体清理写进 `plugins:plugins_reset`。两者都已被 `manosaba:scoreboard/scoreboard_init` 直接调用。
8. 图鉴：`guide` 只有 `prop`、`talent`、`magic`、`food` 四个分支，没有饰品分支，饰品说明只写在 `lore` 与 message 函数里。要补图鉴条目需照 `guide:talent/<编号>.json` 的写法新建分支，现有实现尚无该分支（待确认）。

## 新增任务

任务分群体与个人两类，个人任务又分调查（`taskType=2`）与探索（`taskType=3`）。

| 目录 | 内容 |
|---|---|
| `datapacks/manosaba/data/tasks/function/group/<序号>_<名>/` | 群体任务，入口 `group<序号>_start` |
| `datapacks/manosaba/data/tasks/function/private/survey/<序号>_<地点>/` | 调查任务，入口 `survey<序号>_start` |
| `datapacks/manosaba/data/tasks/function/private/explore/<序号>_<地点>/` | 探索任务，入口 `explore<序号>_start` |
| `datapacks/manosaba/data/tasks/function/task_frame/` | 任务框架：奖励、失败惩罚、重置 |

1. 建任务目录，写 `group<序号>_start`：录入任务名与说明、初始化点位或 bossbar、启动检测自循环。参数从 `task:data` 的 `num` 取。
2. 登记群体任务：在 `datapacks/manosaba/data/tasks/function/group/grouptask_assign/grouptask_assign.mcfunction` 中把 `random value 1..3` 改为新上限，并加 `execute if score manosaba:data taskNum matches <序号> run function tasks:group/<目录>/group<序号>_start`。
3. 登记个人任务：在 `datapacks/manosaba/data/tasks/function/private/privatetask_assign/privatetask_macro.mcfunction` 中把调查的 `random value 1..5` 或探索的 `random value 1..15` 改为新上限，并加 `execute as @a[tag=private_task_assign,scores={taskType=2,taskNum=<序号>}] run function tasks:private/survey/<目录>/survey<序号>_start with storage task:data`。探索任务把 `taskType` 改为 3、`survey` 改为 `explore`。
4. 奖励：任务完成时调用 `tasks:task_frame/reward_give/random`，参数 `posZ` 为物资桶编号，`general_random` 决定 `item_num`。该函数按 `role` 分 1、2 至 3、4 以上三档，转给 `reward_give/1`、`/2`、`/3`。
5. 失败惩罚用 `tasks:task_frame/fail_punish/punish_assign`，按 `general_random` 分档：40 以下加压力、41 至 50 扣道具、51 至 60 扣 1 点生命上限、61 至 80 以 `damage 2 starve` 扣血、81 至 90 给虚弱、91 以上给缓慢。
6. 重置：`tasks:task_frame/task_reset` 已由主框架调用；任务自身的点位、bossbar 与临时标签在任务的结束函数里清。
7. 积分项写进 `datapacks/manosaba/data/tasks/function/scoreboard/scoreboard_init.mcfunction`，已由主框架直接调用。框架说明见 `datapacks/manosaba/data/tasks/function/frame.md` 与 `datapacks/manosaba/data/tasks/function/scoreboard/task_score.md`。

## 新增小游戏

小游戏按序号 `N` 放在 `datapacks/manosaba/data/minigames/function/mini<N>/`。

| 文件 | 作用 |
|---|---|
| `mini<N>/game_start` | 入场：传送、清背包、发道具、初始化 |
| `mini<N>/game_progress` | 每局进程，自调用 |
| `mini<N>/game_end` | 结算与返回大厅 |
| `mini<N>/init/score_init` | 本游戏的积分项 |
| `mini<N>/init/reset` | 本游戏的重置 |

1. 按上表建函数。进程函数用 `schedule` 自循环，结算函数清掉自己调度的 schedule。
2. 玩家状态：参与者 `Playing=2`，淘汰者 `miniFailed=1`；全局状态在 `minigame:data` 的 `miniGaming`、`minigameT`、`minigameNum`。
3. 登记候选：在 `datapacks/manosaba/data/minigames/function/lobby_inv/trigger_items/effection/would_you_rather/vote_select.mcfunction` 加一行 `summon marker`，`Tags` 写 `minigame_vote`、`vote<N>`、`minigame_vote_unsigned`，并在下方补 `scoreboard players set @e[type=marker,tag=vote<N>] miniVoteData <N>`。投票后 `vote_result` 把胜出标记的 `miniVoteData` 写入 `minigame:data minigameNum`。现有候选池只有第二个至第五个游戏，`mini1` 不在池中。
4. 登记重置：把 `minigames:mini<N>/init/reset` 加进 `datapacks/manosaba/data/minigames/tags/function/reset.json`。现有 `reset.json` 只列了 `mini1` 至 `mini4`，`mini5` 的 `init/reset` 未登记（待确认是否遗漏）。
5. 玩家级重置写进 `mini<N>/init/player_reset` 并加进 `datapacks/manosaba/data/minigames/tags/function/player_reset.json`，该标签目前只登记了 `mini1`。
6. 开始提示调用 `minigames:api/start_msg`，传入 `name`、`color`、`desc`、`target`。
7. 流程入口 `datapacks/manosaba/data/minigames/function/minigame_start` 先调用 `minigames:score_init` 与 `minigames:minigame_reset`，再由 `minigame_start_macro` 按 `minigame:data` 的 `num` 执行 `schedule function minigames:mini$(num)/game_start 3s`。序号对上后入口不需要改。

## 新增地点

地点同时对应区域判定、进入标题与地图寻路标识三套内容。

1. 区域判定：在 `datapacks/manosaba/data/manosaba/function/location/location_titles/area_test/area_test_main.mcfunction` 中加一行判定，上方写 `#<地点名>` 注释：

```
execute as @s[x=..,y=..,z=..,dx=..,dy=..,dz=..] unless entity @s[scores={location=-<编号>}] unless entity @s[scores={location=<相邻编号>}] run scoreboard players set @s location <编号>
```

第一个 `location` 条件写编号的负值，用于滞后判定；第二个条件排除相邻地点的连续触发。

2. 编号与坐标登记：在 `datapacks/manosaba/data/manosaba/function/location/location_titles/place.md` 中按现有格式追加一行 `编号 - 名称 起点x y z,终点x y z <标题名> dx dy dz`。
3. 进入标题：新建 `datapacks/manosaba/data/manosaba/function/location/location_titles/anim/<1f|2f|b1f>/<英文名>.mcfunction`，写法照 `anim/1f/atrium`。
4. 登记标题：在 `datapacks/manosaba/data/manosaba/function/location/location_titles/anim/title_assign.mcfunction` 中加 `execute as @a[scores={location=<编号>}] run function manosaba:location/location_titles/anim/<楼层>/<英文名>`。
5. 寻路标识：在地图里手工放置实体。路径点用 `armor_stand`，`scale` 为 0.1，`CustomName` 写 `WayPoint(通常)/<目的地名>`，标签为楼层标签加 `WayPoint` 与 `Location`；楼层衔接路线点写 `WayLine(通常)/<目的地名>`，标签加 `Line1` 或 `Line2` 与 `FSwitch`。规范见 `datapacks/manosaba/data/manosaba/function/location/navigation/navi.md`。
6. 区域判定入口不需要登记：`area_test_ask` 由 `manosaba:game/game_start` 启动并每 20 刻自循环，调用 `area_test_main`。
7. 积分项写进 `datapacks/manosaba/data/manosaba/function/location/score/scoreboard_init.mcfunction`，导航状态重置写进 `datapacks/manosaba/data/manosaba/function/location/reset/navi_reset.mcfunction`。两者已由主框架直接调用。`datapacks/manosaba/data/manosaba/function/location/navigation/fswitch/display_assign.mcfunction` 现为空文件，用途待确认。

## 文件位置

- 魔法：`datapacks/manosaba/data/magics/`、`datapacks/manosaba/data/manosaba/function/game/operation/magic/`
- 道具：`datapacks/manosaba/data/props/`、`datapacks/manosaba/data/props_skadi/`、`datapacks/manosaba/data/props_tiroaw/`、`datapacks/manosaba/data/props_rain/`、`datapacks/manosaba/data/props_mtiao/`
- 天赋：`datapacks/manosaba/data/talent/`、`datapacks/manosaba/data/guide/advancement/talent/`
- 饰品：`datapacks/manosaba/data/plugins/`
- 任务：`datapacks/manosaba/data/tasks/`
- 小游戏：`datapacks/manosaba/data/minigames/`
- 地点：`datapacks/manosaba/data/manosaba/function/location/`
- 公共登记标签：`datapacks/manosaba/data/manosaba/tags/function/`

