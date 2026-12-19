# 道具包：Anan

本包有四件道具，两件蓝色、一件橙色、一件红色。观测水晶与魔女的记忆碎片来自物资点与任务奖励，电击枪与「审 判」没有查到发放途径。包内没有合成表。任务奖励里“仅××”的身份按任务提示的随机数上限写；任务提示有一半概率改用通用提示，这时共犯能多取一格、魔女能取到第 13 至 17 格，见[任务系统](../../gameplay/tasks.md)。

<!-- filter: 稀有度 -->
| 名称 | 稀有度 | 效果摘要 |
|---|---|---|
| [观测水晶](#观测水晶) | 蓝 | 部署后记录 10 格内玩家压力值，60 s 后生成证物 |
| [魔女的记忆碎片](#魔女的记忆碎片) | 蓝 | 给 5 格内最近玩家施加伪造压力值 |
| [电击枪](#电击枪) | 橙 | 两发弹药，命中的非玩家目标麻痹 1 s；旧名「审判之铳」 |
| [「审 判」](#审-判) | 红 | 对 5 格内最近目标造成伤害并在延迟后处决 |

## 蓝

### 观测水晶

使用后部署观测水晶，持续记录周围经过的玩家，60 秒后生成含有记录结果的证物。

- 使用耗时 1 s，部署完成时提示「水晶部署完成」。
- 观测点每秒检测 10 格内的存活玩家，记录其压力值，只保留记录到的最大值。
- 观测点存在 60 s 后结束，在原地生成同名的线索物品「观测水晶」，掉落物状态可被调查。
- 证物写明危险等级：20 及以下为「安全」，21 至 40 为「低危」，41 至 60 为「中危」，61 至 80 为「危险」，81 及以上为「高危」，并列出记录名单。
- 证物名单改为带圈序号 ① 至 ⑳，每行排至多 4 人；证物名颜色由蓝色改为深紫色。
- 目标身上有伪造压力值时，记录的是伪造值。
- 获取途径：物资点（展览室·稀有、图书馆·稀有（100 级时全池））；任务奖励（探索 5「艺术鉴赏-1」、探索 8「艺术鉴赏-2」、探索 15「午间小憩-6」，仅预备魔女；探索 6「阅读时光」；探索 9「午间小憩-2」，仅预备魔女、杀意魔女）。

```dev
- 使用：进度 `props_anan:echo` 触发 `props_anan:asks/common/echo_use`，用 `random value 1..1000` 生成 `anchor_id`，调用 `effection/echo_anchor/summon/summon` 召唤隐身、无重力、Marker 的盔甲架。
- 检测：`anchor_tick` 每秒自循环，对 `anchor` 标签盔甲架调用 `anchor_test`，再对 10 格内 `ready=1`、`dead=0` 的玩家调用 `anchor_update`；玩家有 `fake_pressure` 时取伪造值，否则取 `witchProg`，只保留较大值。
- 结束：`exist_time` 达到 60 后由 `anchor_finish` 按 `witchProg` 划分等级，调用 `anchor_evidence` 生成 `minecraft:amethyst_shard` 线索物品（`custom_data.surveyable`、拾取延迟 60 tick）。
- 显示改动：`give/common/blue/echo.mcfunction:4` 把物品名 `custom_name.color` 从 `blue` 改为 `dark_purple`、`italic:false`；`anchor_finish.mcfunction:8-17` 生成新 lore，`name_store.mcfunction` 从目标 `EnderItems[-1].components."minecraft:item_name".hover_event.name` 取显示名，按 `num` 配 ① 至 ⑳ 金色序号，`name_append.mcfunction` 每 4 人另起一行（`#echo_div=4`）。等级划分与取最大值的记录逻辑未变；名字依赖末格末影物品显示名，实际名单显示仍需实机抽样确认。
- 给予函数：`datapacks/manosaba/data/props_anan/function/give/common/blue/echo.mcfunction`
```

### 魔女的记忆碎片

向 5 格以内最近的玩家施加伪造压力值。

- 使用耗时 1 s。
- 5 格内没有其他玩家时提示「附近没用可施加对象」，碎片会回到手中。
- 施加成功后提示「伪造压力已施加至」并显示目标名字。
- 游戏内说明为持续 60 秒，实际为 999 刻，约 50 s。
- 伪造压力值存在期间，观测水晶记录到该玩家时采用伪造值。
- 获取途径：物资点（展览室·稀有、浴室·稀有）；任务奖励（探索 4「烈火熊熊」、探索 6「阅读时光」、调查 3「安全保障」、调查 5「焚烬鉴明」，仅共犯、魔女、杀意魔女；探索 7「阴森之地」，仅共犯；探索 10「欢隅逸趣」，仅杀意魔女）。

```dev
- 使用：进度 `props_anan:memory` 触发 `props_anan:asks/common/mem_use`，对 5 格内最近的玩家把 `fake_pressure` 设为 999；没有目标时重新调用 `props_anan:give/common/blue/mem`。
- 递减：`props_anan:function/props_tick.mcfunction` 每 tick 把 `fake_pressure` 减 1。
- 给予函数：`datapacks/manosaba/data/props_anan/function/give/common/blue/mem.mcfunction`
```

## 橙

### 电击枪

旧名「审判之铳」的道具现已改名为「电击枪」，旧条目的内容已并入本节；物品内部标记及部分提示仍沿用旧名。

- 物品名为金色「电击枪」，游戏内标注为「weapon/magical props」。说明改为「电磁驱动，只有两次机会喔~」与「拿上该物品自动变成阴暗的区 / 击中目标可使其短暂丧失行动能力」等文字。

- 弹药 2 发，每次射击消耗 1 发。
- 射击冷却 0.5 s。冷却中射击提示仍用旧名「审判之铳正在冷却中……」。
- 弹药耗尽后提示仍用旧名「审判之铳已损坏，无法使用……」，无法继续射击。
- 射出的箭不造成伤害、不可拾取。命中 0.5 格内的非玩家目标时使其麻痹 1 s，并提示「一股电流贯穿了你的身体……」。
- 命中时播放雷声。
- 弩的耐久为 2 点，耗尽后应换成线索物品「损坏的审判之铳」。数据包里这条替换没有接入损坏检测。
- 回充方式在数据包里没有对应实现。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 改名证据：`give/common/orange/stun_gun.mcfunction:1-24` 的 `custom_name={text:"电击枪",color:"gold",bold:true}`；lore 改为电磁驱动、两次机会及场景说明，`:18-23` 仍是 `max_damage=2`、`custom_data={stun_gun:1}`、冷却组 `stun_gun` 0.5 s。给予路径、`props_anan:gun_use` 及 `stun_gun/*` 的其他文件未改，所以代码内提示仍引用旧名「审判之铳」。
- 初始化：`effection/stun_gun/stun_init` 把 `gun.ammo` 设为 2、`gun.cooldown` 设为 0。
- 射击：进度 `props_anan:gun_use`（`shot_crossbow`）触发 `asks/common/gun_use`，检查弹药与冷却，消耗 1 发弹药，把 `gun.cooldown` 设为 10 tick，并把最近的箭标记为 `gun_projectile`、伤害归零、不可拾取。
- 命中：`stun_tick` 每 2 tick 检查 `gun_projectile` 箭 0.5 格内的非玩家、非箭实体，命中后调用 `stun_hit`、`stun_paralyze`，给予缓慢 1 s（amplifier 254）、虚弱 1 s（amplifier 254）、漂浮 1 s（amplifier 0）并清除箭矢。
- 命中：`stun_tick` 每 2 tick 检查 `gun_projectile` 箭 0.5 格内的非玩家、非箭实体，命中后调用 `stun_hit`、`stun_paralyze`，给予缓慢 1 s（amplifier 254）、虚弱 1 s（amplifier 254）、漂浮 1 s（amplifier 0）、播放 `entity.lightning_bolt.thunder`，并清除箭矢。
- 损坏替换：`function/break_test.mcfunction` 在 `damage=2` 时调用 `break_give/stun_gun_break`；`props_anan:break_test` 不在 `datapacks/manosaba/data/manosaba/tags/function/break_test.json` 里。
- 同目录的 `stun_weather` 是按 `weather.*` 积分项计算的全局湿度机制，与本道具没有调用关系。
- 给予函数：`datapacks/manosaba/data/props_anan/function/give/common/orange/stun_gun.mcfunction`
```

## 红

### 「审 判」

游戏内标注为「weapon/magical props」。手持使用，对 5 格内最近的目标降下判决，延迟后处决。

- 只有地图指定的一名玩家能使用，其他玩家使用提示「此武器与你无缘」。
- 站立使用为「落槌」：对 0.2 至 5 格内最近的目标造成 10 点伤害并施加 5 s 缓慢，1 s 后处决。
- 下蹲使用为「升审」：造成 5 点伤害并施加 5 s 漂浮，1.5 s 后处决。
- 处决只对非无敌状态的玩家生效。
- 5 格内没有有效目标时提示「无目标」。
- 使用冷却 3 s。
- 主手攻击伤害 +708、攻击速度 -1，附魔锋利 10、横扫之刃 5，不可损坏。
- 主手攻击伤害 +708、攻击速度 -1，附魔锋利 10、横扫之刃 5、耐久 10，不可损坏。
- 游戏内说明只写「典则」「落槌」「升审」三段设定，没有写伤害数值与触发条件。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 授权：`props_anan:load` 给名为 `Annann_OVO` 的玩家添加 `dny_anan_oures` 标签；`target/main` 检查该标签。
- 站立：`target/jd_main` 选中 0.2 至 5 格内最近的非物品、`Invulnerable:0b` 的实体，造成 10 点 `props_anan:damage` 伤害与 5 s 缓慢（amplifier 3），1 s 后由 `jd_delay` 调用 `kill_target`。
- 下蹲：`target/th_main` 造成 5 点伤害与 5 s 漂浮（amplifier 3），1.5 s 后由 `th_delay` 调用 `kill_target`。
- 处决：`kill_target` 只对 `Invulnerable:0b` 的玩家执行 kill。
- 物品：`use_cooldown` 3 s（`cooldown_group: judge_skill`），`consume_seconds` 0.05。
- 给予函数：`datapacks/manosaba/data/props_anan/function/give/common/red/judge.mcfunction`
```
