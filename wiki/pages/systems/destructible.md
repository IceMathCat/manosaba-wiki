# 可破坏物

新版可破坏物模块重做了吊灯：不再用交互实体，而是把**隐形、无重力、最大生命值 1024 的牛**当作受击判定体；玩家打了带吊灯标签的牛后，对应的根判定体触发吊灯逐刻下落，落地时对范围内实体造成钝击伤害。除原来的大厅、惩罚室、娱乐室三类大吊灯外，新存档还在各层布置了大量小型吊灯；另外新增了通用的「可抓取搬运」逻辑。

> 证据边界：下面的实体数量、标签、坐标来自对当前基准存档的世界实体区域解析；动作来自可破坏物数据包函数。快照未附带区块方块，不能核对每盏吊灯的实际外观；源码还存在缺失函数与标签状态不一致的迹象，已在文末标出，需实机复核。

## 吊灯的种类与数量

新版世界存档中，带可破坏吊灯标签的牛共 **51 头**：正式地图 **46 头**（其中 44 头是根判定体，另有 2 头是无根标签的附属判定），模板区另有 5 头测试用牛不计入地图。

| 大分类 | 正式地图根数 | 实际根位置（x y z，小数坐标） | 初始灯体原点（源码偏移） | 落地高度 | 落地伤害 |
|---|---:|---|---|---:|---:|
| light1（二楼大厅级大吊灯） | 2 | 442.5 25 426.5；442.5 25 438.5 | 根坐标减 3、4、3 | 17 | 20 点 |
| light2（惩罚室级双灯） | 2 | 404.5 -4 415.5；422.5 -4 415.5 | 根坐标减 2、2、2 | -12 | 20 点 |
| light3（娱乐室级大吊灯） | 1 | 513.5 26 488.5 | 根坐标减 3、2、2 | 17 | 20 点 |
| light4（新版小型吊灯） | 39 | 分布于各层走廊与房间，见下 | 根坐标减 1、2、1 | 一层 5、二层 17 | 6 点 |
| 合计 | 44 | — | — | — | — |

light4 的 39 个根分两批：**13 个在 y=24 的上层**（部分根带第二层灯标签），**26 个在 y=12 的下层**（带第一层灯标签）。下层根坐标为：391.5 12 419.5、406.5 12 419.5、419.5 12 431.5、422.5 12 419.5、463.5 12 417.5、472.5 12 417.5、491.5 12 417.5、419.5 12 443.5、491.5 12 433.5、509.5 12 433.5、456.5 12 499.5、466.5 12 499.5、476.5 12 499.5、486.5 12 499.5、496.5 12 499.5、506.5 12 499.5、521.5 12 433.5、533.5 12 433.5、552.5 12 433.5、552.5 12 450.5、552.5 12 466.5、552.5 12 482.5、517.5 12 499.5、536.5 12 499.5、530.5 12 499.5、552.5 12 499.5。上层根坐标为：463.5 24 417.5、474.5 24 417.5、490.5 24 417.5、490.5 24 433.5、509.5 24 433.5、521.5 24 433.5、533.5 24 433.5、552.5 24 433.5、552.5 24 450.5、552.5 24 466.5、552.5 24 482.5、552.5 24 497.5、552.5 24 512.5。

另有两头挂在惩罚室根附近的非根牛，位于 404.5 -4 416.5 与 422.5 -4 416.5，只作附加受击面积；还有两头位于 404.5 -4 415.5 与 422.5 -4 415.5 本身是根。实际初始灯体原点会因取整而比根坐标略小，不能用旧页直接抄录。

```dev
- 解析对象：`world/entities/*.mca`。统计带 `destructible` 或 `light` 标签的 cow，共 51；非 test 46，其中含 `root` 44、不含 `root` 2。测试牛位置约 (1013.5,85,1109.5) 等 5 头，带 `light_test` 标签，不属于正式地图。
- 实测隐藏判定体的 NBT：`id:"minecraft:cow"`、`Silent:1b`、`NoAI:1b`、`NoGravity:1b`、`Invulnerable:0b`、invisibility 无限效果、`attributes max_health base 1024.0`、`Health:1024.0`。
- 世界实体的 tag 组合：`light4,root,light1f` ×26；`light4,root,light2f` ×13；`light2,root,light0f` ×2；`light2,light0f`（无 root）×2；`light1,root,light2f` ×2；`light3,root,light2f` ×1；测试5。
- `light/light_init` 先把所有可破坏牛 `DestructibleBreak=0`、`LightFalling=0`；再按 tag `light2f,root` 设 `LightEndY=17`、`light1f,root` 设5、`light0f,root` 设-12；然后对 `tag=light1,root` 调 light1_init、`light2,root` 调 light2_init、`light3,root` 调 light3_init、`light4,root` 调 light4_init。`light4a` 分支存在但世界无该标签。`light_test` 的 EndY=60。
- 各 init 对 `@s Pos` 逐分量 `store result score` 后减偏移：light1 减3/4/3，light2 减2/2/2，light3 减3/2/2，light4 减1/2/1，得到 `LightPosX/Y/Z`，再调各自 `lightN_clear` 清原始区域与 `lightN_fill` 从模板 clone。
```

## 触发

- 玩家直接攻击吊灯时，会命中藏在灯体位置的隐形牛判定；只要其生命值低于满值 1024，系统就把最近的那盏灯根触发挥落，并立刻把判定体治疗回满。
- 一次对局中每盏灯只能被真正打断一次；之后仍是满血判定体，但不会再次下落。
- 不再使用旧版交互实体和逐刻扫描的攻击标签；新入口是玩家对实体造成伤害后运行的进度触发器，由它统一读取所有吊灯判定体的当前生命值。旧版为每类灯单独扫描弹射物的函数仍留在目录里，但主检测没有调用它们。
- 断裂瞬间播放铁链断裂声（默认音高约 0.6），随后进入下落。

```dev
- `advancement/light_check.json`：`player_hurt_entity` 触发、无附加条件，奖励 `destructible:light/light_check`。
- `light/light_check`：`advancement revoke @s only destructible:light_check`；`execute as @e[type=cow,tag=light] run function destructible:light/checking`。函数以玩家身份进入但随后 `as` 全部吊灯牛，并不限定 HurtTime 或伤害来源。
- `checking`：`execute store result score @s LightHP run data get entity @s Health`；`execute unless score @s LightHP matches 1024 run function destructible:light/light_break`；然后 `effect give @s instant_health 1 10 true` 回满。若满血则只治疗不触发。
- `light_break`：`at @s as @n[type=cow,tag=root]`，仅当最近根的 `DestructibleBreak=0` 时记录 `DestructibleTime = time query gametime`、在根处播放 `block.chain.break master @a ~ ~ ~ 2 0.6`、置根 `LightFalling=1`、`DestructibleBreak=1`；随后无条件 `@s DestructibleBreak=1` 并调用 `light_fall`。因此首次命中根后再次命中，守卫阻止重新计时/再置下落标记。
- 旧 `public/check_projectile.mcfunction` 仍存在，但新目录已没有 `light1_check_projectile` 等旧选择器；`destructible_sec` 只调用 `windpipe_check`，不调用任何弹射物扫描。远程弹射是否让 `player_hurt_entity` 成立需实机验证。
```

## 下落动画与落地

- 触发后灯体从原位消失，以自由落体逐刻加速下坠；模板方块每刻被克隆到新的高度，所以视觉上是整盏灯向下移动。
- 下落时间由下落格数决定：大厅灯落 4 格约 14 刻（0.7 秒）、小型灯落 5 格约 15 刻（0.75 秒）、惩罚室灯落 6 格约 17 刻（0.85 秒）、娱乐室灯落 7 格约 18 刻（0.9 秒）。
- 到达落地高度后，灯变成对应的破碎/落地模型，并在落点播放爆炸粒子与重物砸地声，对范围内实体各造成一次伤害。

| 吊灯类别 | 落地破碎模型尺寸（x×y×z） | 伤害判定框（dx×dy×dz） | 伤害 | 落地特殊音效 |
|---|---|---|---:|---|
| 第 1 类 | 6×6×6 | 5×5×5 | 20 点重物砸击 | 重锤砸地（重型） |
| 第 2 类 | 5×4×6 | 4×3×5 | 20 点重物砸击 | 重锤砸地 |
| 第 3 类 | 7×4×6 | 6×3×5 | 20 点重物砸击 | 重锤砸地 |
| 第 4 类（小型灯） | 3×4×3 | 2×2×2 | 6 点重物砸击 | 重锤砸地（较轻、音高较高） |

- 伤害对判定框内所有可受伤实体执行，不区分玩家、友好生物或怪物；落地模型本身是方块克隆，真正的伤害由伤害命令结算。
- 伤害范围从落地模型的起始坐标起算，dx／dy／dz 是到边界相对偏移，不是方块个数。
- 落地后原灯位不会恢复；每局开始由初始化重新克隆所有模板灯并清零状态。

```dev
- 每刻循环：`light/light_fall` → `falling` 按根标签分别调用 `light1_fall`～`light4_fall`；随后 `light_recover`，若仍有 `LightFalling=1` 的牛则 `schedule ... light_fall 1t replace`。`light_break` 首次也直接调用 `light_fall`。
- 下落公式（各 lightN_fall 相同）：`t = time query gametime - DestructibleTime`；`t = t*t + 24`；`storage destructible:light_fall.height = t * 0.0204166667`（double）；再存入整数计分 `#lightN_fall DestructibleTemp`，`DestructibleTemp = LightPosY - 高度`；若小于 `LightEndY` 则取 `LightEndY`；结果存 `x/y/z`。当 `DestructibleTemp <= LightEndY` 时 `return run lightN_break`，否则 `lightN_fill` 到新位置。
- 按公式实算首次达到高度：4 格 t=14，5 格 t=15，6 格 t=17，7 格 t=18；约 0.7／0.75／0.85／0.9 秒。`DestructibleTime` 是 `time query gametime`，循环也以刻调度。
- 每次 fall 开头先 `lightN_clear`：按 `LightPos` 与 `LightEndY`、`LightPos+各偏移` 围成的区域调 `public/clear_area` 即 `fill ... air strict`，然后克隆下落中的模板。
- 破碎模板起始坐标与伤害框：

| 吊灯 | 破碎模板 clone 源（含端点） | 伤害命令实体选择框 | 伤害命令 | 特效中心 |
|---|---|---|---|---|
| light1 | `1009 42 1036` 至 `1014 47 1041` | `x=x,y=y,z=z,dx=5,dy=5,dz=5` | `damage @s 20 falling_block` | LightPos+(3,?,3) |
| light2 | `1010 42 1044` 至 `1014 45 1049` | dx=4,dy=3,dz=5 | `damage @s 20 falling_block` | LightPos+(2,?,2) |
| light3 | `1012 42 1052` 至 `1018 45 1057` | dx=6,dy=3,dz=5 | `damage @s 20 falling_block` | LightPos+(3,?,2) |
| light4 | `1009 42 1070` 至 `1011 45 1072` | dx=2,dy=2,dz=2 | `damage @s 6 falling_block` | LightPos+(1,?,1) |

- 表格中 ? 为落点 y；light1 特效中心 x=LightPosX+3,z=LightPosZ+3；light2 +2/+2；light3 +3/+2；light4 +1/+1。
- 落地通用特效：`particle minecraft:explosion_emitter $(x) $(y) $(z) 0 0 0 0 0 force @a`；音效 `playsound minecraft:item.mace.smash_ground_heavy master @a $(x) $(y) $(z)`。light4 与 light1 传了音量 0.6／音高2等参数（light4 为 `0.6 2`，light1 默认），其余默认参数。
- 来源函数目录：`datapacks/manosaba/data/destructible/function/light/light1` 至 `light4`；公共清区 `public/clear_area`。
```

## 清理、复位与源码待确认项

- 每局开始（以及调试切换状态）会重新初始化：所有可破坏牛的一局触发标记与下落标记归零，重新用模板补全各类吊灯。
- 以下风险需要实机复核：两层小型灯可能共用同一模型；娱乐室大灯上方装饰函数缺失；恢复逻辑只覆盖固定区域；非根判定体可能无效。

```dev
- 新版 `light_recover` 每刻闲时也把模板 `1021 42 1051` 至 `1027 42 1057` 克隆到固定坐标 `510 27 486`，用于维持娱乐室灯上方的一层装饰。
- 源码中有几处会影响实机表现的风险，需要实测：
  1. 世界存档中 39 盏小型灯的根标签是 `light4 + light1f/light2f`，初始化却只给 `light1f/light2f` 设置落地高度，然后按 `tag=light1/2/3/4` 分派形状。`light4_init` 不按楼层换模板，因此两层的 39 盏灯都会套用同一种小型灯模型；若本意是不同楼层不同形状，当前数据没有实现。
  2. `light3_fall` 与 `light3_break` 末尾调用 `destructible:light/light3/light3_top`，但该函数文件不在当前数据包内；`light4_top` 也不存在。所以娱乐室大灯每刻下落及落地后可能记录找不到函数的错误，上方装饰层只能由 `light_recover` 的固定位置克隆补；实际是否补齐待复核。
  3. `light_recover` 的固定位置与楼层模型是否对应多盏新灯未明；它只覆盖娱乐室上方小块，不会重建所有灯。
  4. 存档中两只非根 `light2` 牛生命值同样为1024；攻击它们会因 `checking` 的生命值判断进入 `light_break`，再由 `@n[type=cow,tag=root]` 找最近根触发。理论上可作为扩展判定面，但若附近根已触发，非根自身调用 `light_fall` 不会选到无 `LightFalling=1` 的根，表现等同无效。
- 旧的纯交互实体、每刻 `destructible_tick`、`light1_check_projectile` 等路径已废弃；`main/destructible_sec` 当前每秒只调用 `windpipe_check` 并自调度，`main/destructible_init` 只调用 `light_init`。

- 初始化入口：`manosaba:function/game/game_start.mcfunction` 与 `scoreboard_init` 调 `destructible:main/destructible_init`；`game_start` 还调 `destructible_sec`，它在 `Gaming=1` 时每秒自调度。`scoreboard_init` 建立 DestructibleBreak、DestructibleTime、LightPosX/Y/Z、LightEndY、LightFalling 等计分板。
- `light_init` 末尾直接执行 `function destructible:light/light_recover`；`light_fall` 每刻也调用。`light_recover.mcfunction` 仅 `clone 1021 42 1051 1027 42 1057 510 27 486`。
- `description.md` 仍是旧版说明（interaction 实体、height/width、light1～light4 根尺寸），与新函数和存档实体类型不符，不再作为本页依据。
- `destructible/function` 实际文件清单无 `light3_top.mcfunction`、`light4_top.mcfunction`、`destructible_tick.mcfunction`；对新函数的 `grep light3_top` 只能找到两处调用。
- 存档内牛 `Pos` 为小数，入计分板后按整数偏移；因此本页把根坐标与源码计算出的灯体原点区分，没有沿用旧页的整数位置作实体位置。
```

## 可抓取搬运（新版通用机制，当前仅测试样例）

- 可破坏物模块新增了通用的可搬运物：玩家**蹲下、手里拿着任意物品，右键目标**即可开始搬运；搬运期间要一直保持蹲下。
- 搬运时目标会漂浮在玩家前方约 1 格、略高于脚底的位置，并持续转向面对玩家；它的重力被临时设为 0。松开蹲下就立即放下并恢复正常重力。
- 同一玩家一次只能搬一个目标；已经搬运时再次右键不会再抓取。放下后必须重新蹲下右键才能再次搬运。
- 当前基准存档中只在测试区坐标约 (1032.1,42.9,1100.6) 找到 **1 个**带可抓取标签的交互实体，正式地图是否布置了可搬运的吊灯/煤气罐等，本快照无法确认。

```dev
- `advancement/grab.json`：`player_interacted_with_entity` 且实体 `Tags` 含 `Grabbable`，奖励 `destructible:grabbable/grab`。
- `grab`：撤销进度；`unless predicate manosaba:is_sneaking` 失败；`unless entity @s[nbt=!{SelectedItem:{}}]` 失败（要求手上有选中物品）；已有 `carrying` 失败；最后 `function grabbable/target_get with entity @s`（以玩家 UUID 为宏）。
- `target_get`：在玩家位置找最近的 `interaction`、其 `interaction.player == $(UUID)` 且 `tag=Grabbable`，命中给玩家加 `carrying`；对该 interaction `on vehicle` 取得其坐骑，`attribute @s gravity base set 0`；再调 `carry_detect`。只有刚与该交互实体交互过，它的 `interaction.player` 才会是本玩家。
- `carry_detect`：每个有 `carrying` 的玩家，若 `unless predicate is_sneaking` 则 `putdown`；否则 `carry_effect`；只要还有搬运者就自调度 1t。
- `carry_effect`：玩家 `Pos[1] * 1000 + 500` 存 `posY`，写 `storage manoasba:interaction.posY = score * 0.001`（即脚底+.5）和 UUID；`carry_effect_tp` 在玩家 `positioned ^ ^ ^1 positioned ~ $(posY) ~` 对以该 UUID 为 `interaction.player` 的 Grabbable 交互实体 `on vehicle` 的坐骑 `tp` 到目标位置，并 `rotate @s facing ~ ~ ~`（面向玩家方向）。
- `putdown`：移玩家 `carrying`；对匹配 UUID 的 Grabbable 交互实体 `on vehicle` 设 `gravity base 0.08`、`tp @s ~ ~ ~`；再对玩家周围半径15内该 UUID 的 Grabbable 交互 `data remove entity @s interaction`，使必须重新右键。
- 该机制的 `on vehicle` 意味着可搬运目标实际是骑在 Grabbable 交互实体上的坐骑；存档只有一个 Grabbable interaction，未见正式灯具有该标签。
```
