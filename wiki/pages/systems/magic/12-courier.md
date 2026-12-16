# 信使（魔法 12）

信使以『投递链』记录联络对象，能向链中成员投递物品，并在玩家死亡时获取死亡讯息。拥有通常术「地址确认」、联携术「快速投递」、解放术「饱和投射」。

| 项目 | 内容 |
|---|---|
| 编号 | 12 |
| 角色 | 信使 |
| 通常术 | 地址确认 |
| 联携术 | 快速投递 |
| 解放术 | 饱和投射 |
| 解锁条件 | 魔女化进度达到 70 后右键解锁 |

## 通常术：地址确认

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 5 MP |
| 冷却 | 10 s（见下方移出分支说明） |
| 吟唱 | 3 s |
| 目标 | 准星指向的 10 格内最近一名存活玩家 |
| 效果 | 将目标加入『投递链』；目标已在链中时改为将其移出 |

机制：

- 手持技能时，准星指向的 10 格内最近存活玩家会被标记；没有标记目标时施放会提示「未锁定目标」。
- 目标不在『投递链』中：进入 3 s 吟唱。吟唱结束时重新选取准星目标，只有仍选中吟唱开始时锁定的同一名存活玩家，才将其加入『投递链』。加入时该玩家的联络次数记为 1，视为一次联络。
- 若吟唱结束时锁定的目标已不再被选中，提示「目标玩家已移动，标记失败」，消耗 5 MP 并进入 10 s 冷却。
- 目标已在『投递链』中：不进入吟唱，立即将其移出，提示「目标玩家已移出投递链」。该分支的冷却实现与技能说明不一致，见下方开发者备注。
- 加入时若链内人数已达到容量上限，提示「投递链已到达容量上限」，不会加入。
- 没有选中目标时只净消耗 1 MP（5 MP 中返还 4 MP），冷却为 0.3 s。

```dev
- 技能说明与属性表：`datapacks/manosaba/data/magic/function/give/12/magic_a.mcfunction`、`datapacks/manosaba/data/magic/function/magic_properties.mcfunction` 中 12 的 `cd1:10, cd1d:0, dmp1:5`。
- 主流程：`datapacks/manosaba/data/magic/function/effection/12/a/magic_a_main.mcfunction`、`detect.mcfunction`、`magic_a_chantover.mcfunction`、`append.mcfunction`、`remove.mcfunction`、`return_mp.mcfunction`、`fail.mcfunction`。
- 目标标记：`datapacks/manosaba/data/magic/function/api/pointer/12/magica_pointer.mcfunction`（`looking_player` 判定、1..10 格、选取最近一名 `m12_select`），手持时的显示流程在 `datapacks/manosaba/data/magic/function/api/cd/display/cd1_display.mcfunction`。
- `magic_a_main` 先写入 `cd1=0, cd1d=3`（0.3 s）。`detect` 对不在链中的目标调用 `magic_chant_api {tick:60,slot:a}` 并给目标加 `m12_detect`；已在链中则直接以该目标身份执行 `remove`。
- `magic_a_chantover` 再次运行 `magica_pointer`，要求同一玩家同时带 `m12_target` 与 `m12_detect`，随后以该玩家为执行者运行 `append`。`append` 写入 `contact_count:1`，令 `count` 加 1，并把 `select_num` 设为加入前的旧 `count`。
- 容量：`datapacks/manosaba/data/magic/function/effection/12/loop/magic_loop_start.mcfunction` 在初始化时取 `max_count = floor(0.5 × ready=1 的玩家数)`。
- 冷却异常：立即移出分支中，`magic_a_main` 已把信使的 `cd1=0, cd1d=3`，而 `remove` 以被移出的目标为 `@s`，把 `cd1=10, cd1d=0` 写到了目标身上。源码中该分支信使本人只有 0.3 s 冷却，目标反而被写入 10 s 的 `cd1`（与该目标自己的通常术冷却共用同一计分项）。是否为缺陷待确认。
- 无目标时 `return_mp` 执行 `dMP += 4`；`magic_cost` 已令 `dMP = -5`，结算后净扣 1 MP，冷却保持 0.3 s。
```

## 联携术：快速投递

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 20 MP（站立切换实际净扣 1 MP，见下） |
| 冷却 | 0.3 s |
| 特殊输入 | /trigger send_delay set <秒> 设置投送延迟，默认 0 s |
| 效果 | 站立使用切换投递目标；潜行使用把副手物品寄给当前目标，并记一次联络 |

机制：

- 施放前需要当前可用魔力不低于 20 MP；源码按 20 MP 检查，随后站立切换实际只净扣 1 MP，潜行寄出则净扣 20 MP。
- 站立使用：不寄出物品，只把当前投递目标切换到『投递链』中的下一名成员；聊天栏显示「投送目标」、玩家名与「投送延迟」秒数。链为空时提示「尚无可投递对象」，不切换目标。
- 潜行使用：目标为当前选中的投递链成员。副手必须有物品，否则提示「副手物品不可投送」并仍扣除 20 MP。成功后复制副手物品作为包裹，立即清空副手，并把目标的联络次数加 1；包裹的送抵时刻由当前时间和投送延迟共同决定。
- 投送延迟：send_delay 默认为 0，负值在施放时重置为 0。延迟为 0 时包裹在施放当刻送抵；延迟为 N 秒时约在 N 秒后送抵。
- 送抵时仅当收件人存活且处于就绪状态，才会在其脚下生成包裹物品实体（拾取延迟 1 tick）；否则该包裹在到期时被移除，不会保留。
- 技能说明另写有「若目标玩家已死亡，且死亡信息未送抵信使，则立即生成一份联络单（证物），记录当前时间及死亡玩家昵称，不视为一次联络」。本次核对的 effection/12/b 源码中未找到生成该联络单或读取死亡时间的分支，具体实现待确认。

```dev
- 技能说明与属性：`datapacks/manosaba/data/magic/function/give/12/magic_b.mcfunction`；`magic_properties` 中 12 的 `cd2:0, cd2d:3, dmp2:20`，即 0.3 s 冷却、20 MP。
- 入口：`datapacks/manosaba/data/magic/function/effection/12/b/magic_b_main.mcfunction`、`deliver_start.mcfunction`、`tellraw.mcfunction`、`tellraw_uuid_get.mcfunction`。
- `magic_cost` 已把 `dMP` 置为 -20；`magic_b_main` 先 `dMP += 19`（净 -1）。站立切换后返回，净扣 1 MP。潜行分支进入 `deliver_start`，先 `dMP -= 19`（回到 -20）再检查副手，因此空副手也会净扣 20 MP。
- `magic_b_main` 每次启用 `send_delay` 触发项、将负值归零；有目标且站立时把 `select_num` 加 1，达到 `count` 后回绕为 0，再用 `tellraw_uuid_get` 输出 `delivery_chain[select_num]`。链为空直接返回。
- 投送：`deliver_start` 把目标 UUID、`send_delay`、当前秒级时间（`time query gametime × 0.05` 取整）写入 `pack_chain` 的新条目，`contact_count` 加 1，复制副手物品，清空副手，提示「包裹已寄出」并调用 `second`。
- 定时与交付：`datapacks/manosaba/data/magic/function/effection/12/passive/second.mcfunction` 每秒检查 `pack_chain` 中 `second` 等于当前秒的条目；`check_time.mcfunction` 递归处理该秒的全部条目并调用 `deliver.mcfunction` → `item_init.mcfunction`。`deliver` 只对 `dead=0,ready=1` 且 UUID 匹配的玩家执行，随后移除该条目。`item_init` 在收件人脚下生成一个 `barrier` 物品实体并写入包裹物品，随后清除 `init` 标签；拾取延迟 1 tick。
- 说明中「目标死亡时生成联络单」在 `magic_b_main`、`deliver_start` 及 `effection/12/passive/**` 中均无对应实现，待确认。
```

## 解放术：饱和投射

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 90 MP |
| 冷却 | 240 s |
| 目标 | 准星前方 24 格内的至多 5 名存活玩家 |
| 效果 | 按死亡玩家累计的联络次数生成至多 10 枚追踪导弹 |

机制：

- 手持技能时会在面前至多 24 格内标记至多 5 名存活玩家；技能说明称范围为面前 120 度。
- 导弹存量来自所有在『投递链』中死亡的玩家的联络次数之和。链外玩家的死亡不为导弹计数。
- 施放时取导弹存量与 10 的较小值作为本次发射数。施放时没有锁定目标：提示「未锁定任何目标」，返还 89 MP（净扣 1 MP），冷却改为 3 s。
- 已锁定目标但导弹存量为 0：提示「高压导弹数量不足」，不发射导弹，但仍消耗 90 MP 并进入 240 s 冷却。
- 发射数为 1 至 10 时：第一枚立即发射，其后每 6 tick（0.3 s）发射一枚。每枚导弹在施放时锁定的存活玩家里随机选择一名作为目标；目标中途死亡时，下一 tick 会改选仍在场的锁定目标，若已无存活目标则自爆。
- 发射期间信使被施加缓慢，直至最后一枚导弹发射后解除。10 枚时发射阶段约持续 2.7 s。
- 导弹抵近其他存活玩家后爆炸；爆炸使用爆炸半径 1、立即引爆的点燃苦力怕结算。技能说明称造成 4 至 14 点爆炸伤害。
- 自爆时限：技能说明写 20 s；源码每 tick 给导弹累计计时，达到 800 tick（40 s）才触发，且前 10 tick 内不会爆炸。以源码为准，说明数值待确认。
- 源码只在施放时读取导弹存量到临时计分项 m12_c_missle_count 并逐枚递减，没有从存储的 missle_count 扣减。因此存量达到上限后，每次 240 s 冷却结束都可再次发射至多 10 枚；是否为设计意图待确认。

```dev
- 技能说明与属性：`datapacks/manosaba/data/magic/function/give/12/magic_c.mcfunction`；`magic_properties` 中 12 的 `cd3:240, cd3d:0, dmp3:90`。
- 入口与发射：`datapacks/manosaba/data/magic/function/effection/12/c/magic_c_main.mcfunction`、`launch_macro.mcfunction`、`launch_anim/summon_missle.mcfunction`、`tick.mcfunction`、`anim.mcfunction`、`test.mcfunction`、`explore.mcfunction`、`fail.mcfunction`。
- 目标来源：`datapacks/manosaba/data/magic/function/api/pointer/12/magicc_pointer.mcfunction` 在 1..24 格内做朝向判定，取最近至多 5 名加 `m12_target`；`magic_c_main` 把当前 `m12_target` 全部转为 `m12_locked`，并给自己加 `m12_launcher`。
- 无目标：`fail` 执行 `dMP += 89`（净扣 1 MP）并写 `cd3=3`。无导弹：读取 `storage m12_data missle_count` 后若 ≤0 仅提示并返回，不返还 MP，也不改 `cd3=240`。
- 发射：`launch_macro` 从 `@r[scores={dead=0,ready=1},tag=m12_locked]` 取 UUID，经 `summon_missle` 在信使处召唤带 `missle` 标签、`minecraft:tnt` 模型的无敌隐形悦灵，初始 `Motion:[0,0.8,0]`，水平初速各为 0 至 0.1 格/tick，`flying_speed:0.125`，以 `Brain.memories."minecraft:liked_player"` 指向目标。每枚令 `m12_c_missle_count` 减 1，剩余 ≥1 时 `schedule ... launch_macro 6t`，否则清除信使缓慢。
- 追踪与爆炸：`anim` 每 tick 给导弹的 `m12_c_timer` 加 1；当以导弹为中心 0.86 格盒子内存在其他 `dead=0,ready=1` 玩家时调用 `explore`；`>=800` 也调用 `explore`。`explore` 在 `m12_c_timer<=10` 时直接返回，否则删除导弹并 `summon creeper ... {Fuse:0,ExplosionRadius:1,Ignited:true,Invulnerable:true,attributes:[{id:scale,base:0.1}]}`；生成位置按最近玩家距离 0.8、1.5、2 格分档及更远时取 `^ ^ ^1.1`。`tick` 每 tick 对所有导弹执行 `anim`，并随机取一枚执行 `test`：原目标仍存活则保留，否则在 `m12_locked` 中重选存活目标，无存活目标则自爆。所有导弹消失后才移除 `m12_launcher` 与 `m12_locked`，并清理遗留屏障物品。
- 实际爆炸伤害由原版苦力怕爆炸在半径 1 内按距离结算，源码没有直接写 4 至 14；该范围来自技能说明，待确认。
```

## 固有被动：联络网

- 『投递链』在魔法初始化时建立，容量为就绪玩家总数的 50% 向下取整。死亡玩家不会从链中移除，会继续占用链内名额；但准星目标和导弹只会选择存活的链成员。
- 每名链成员的联络次数：被「地址确认」加入时记为 1，每次被「快速投递」成功寄出包裹时加 1。
- 任何玩家死亡时，只要信使存活且就绪，都有 10% 概率立即获得一份「来自悦灵的讯息」。该道具为可调查的证物，外观使用纸的模型，说明文字为「线索」「该道具掉落物状态可被调查」「悦灵在闲逛时发现（死者昵称）遇害了」。
- 未触发即时获取时，若死者本人在『投递链』中，则改为在延时后向信使投递同样名为「来自悦灵的讯息」的证物，说明文字为「悦灵在定期联络时发现（死者昵称）遇害了」。
- 延时随后续秒数检查送抵，仅在信使存活且就绪时交付。源码以死者与存活信使的距离分档累加延迟；只有一个信使时，各距离对应的延迟约为：

| 死者与信使的距离 | 约延迟 |
|---|---|
| 小于 8 格 | 1 s |
| 8 至不足 16 格 | 3 s |
| 16 至不足 32 格 | 7 s |
| 32 至不足 64 格 | 15 s |
| 64 至不足 128 格 | 31 s |
| 128 格及以上 | 63 s |

- 技能说明还写有「信使的死亡信息将在同等延时后被投递至最后联络的玩家」。当前核对的死亡处理与 effection/12 源码中没有发现向最后联络玩家投递的分支，该条实现待确认。

```dev
- 初始化：`datapacks/manosaba/data/magic/function/effection/12/loop/magic_loop_start.mcfunction` 建立队伍 `m12`（`collisionRule never`），统计 `@a[ready=1]` 到 `role:online alive`，`max_count = 0.5 × 该值`（存为 short，向下取整），清空 `count`、`pack_chain`、`delivery_chain`、`missle_count`，并设置、启用信使的 `send_delay`。
- 死亡入口：`datapacks/manosaba/data/magic/function/effection/12/passive/death_message/start.mcfunction`，由 `datapacks/manosaba/data/manosaba/function/framework/dead/dead_effect.mcfunction` 在玩家死亡流程中调用。
- 导弹计数：`start` 先检查存在 `dead=0,ready=1,MagicSort=12` 的玩家，再把死者自己的 `delivery_chain[{UUID:死者UUID}].contact_count` 累加到 `storage m12_data missle_count`；该累加只增不减，仅由 `datapacks/manosaba/data/magic/function/magic_reset.mcfunction` 在重置时清零。
- 即时讯息：`start` 用 `predicate {condition:random_chance,chance:0.1}` 判断，命中则 `give @p[scores={MagicSort=12}] amethyst_shard[...]`，随后直接返回，不再排队。
- 延时讯息：条件为 `storage m12_data delivery_chain` 中存在死者 UUID；`delay_deliver.mcfunction` 把当前游戏时间秒数存入 `general_compute`，再对满足 `@p[scores={MagicSort=12},distance=N..]` 的每个阈值 N 依次加 32、16、8、4、2（N=128、64、32、16、8），最后加 1 写入 `new_pack.second`。各阈值是累加的，因此得到上表。物品以 `item replace block 1029 43 999 container.0` 暂存后复制到 `pack_chain`。
- 投递：与快速投递共用 `effection/12/passive/second.mcfunction`、`check_time.mcfunction`、`deliver.mcfunction`、`item_init.mcfunction`，`deliver` 仅在存在对应 UUID 的 `dead=0,ready=1` 玩家时执行。
- 未实现项：信使死亡时 `start` 仍可能按同一路径把 `new_pack.UUID` 设为信使自身（`@p[scores={MagicSort=12}]`），未见读取「最后联络玩家」或向其投递的函数，故按待确认记录。
```
