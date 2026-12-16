# 物资池道具

本页原先收录物资点发放的 30 行简版条目。按 beta2.5.0 的给予函数逐项核对后，其中 19 项与完整道具的底物、模型、耐久、消耗效果和触发条件相同，只差说明文字或展示（如名称颜色），已并入对应的正式道具页并在那里留下合并说明；本页删除这些重复条目。现在只保留 9 个名称、11 行：它们是物资池版本与同名道具确有机制差异的变体，或是没有重名的道具。下方「同名差异」列清楚同名但不同物的原因；同名道具的完整页可从道具大全或[通用道具](common.md)、各道具包页进入。任务奖励里“仅××”的身份按任务提示的随机数上限写；任务提示有一半概率改用通用提示，这时共犯能多取一格、魔女能取到第 13 至 17 格，见[任务系统](../../gameplay/tasks.md)。

## 同名差异

以下同名道具**没有合并**，因为它们在 beta2.5.0 中不是同一件道具：

- **扫帚**（通用道具）：物资点给予函数没有给初发版本写入武器组件标记，首次使用或重给后才与完整版一致；其余消耗效果相同。初发时的武器识别／耐久行为确有差别，保留两页。
- **绷带**（Tiroaw）：物资点版最大堆叠 16、使用耗时 1.5 s、0.5 s 生命恢复 I；Tiroaw 版最大堆叠 4、恢复量更高，两者都会触发止血。数值与堆叠不同，保留两页。
- **蜡烛**（Skadi）：物资点版只是普通蜡烛，没有携带点燃用的专用数据标记，用完没有效果；Skadi 版带有该标记，配合副手空火柴盒可点燃并触发效果。是无效普通蜡烛与功能道具的区别，保留两页。
- **未知的药水**（通用道具）：物资点版是铁锭底物的八种固定效果药水；通用版是钟底物、使用后随机进入六种完好效果或六档破损效果。底物、判定与效果表都不同，保留两页。
- **匕首**（Tiroaw、Skadi）：三把同名匕首的底物、耐久、属性与右键献血效果不同；它们共用同一个物品模型，所以物资点版也会触发献血仪式。详见各道具页，三者均保留。
- **妖刀**（通用道具、Tiroaw）：两把橙色钟底物妖刀共享 30 点饥饿伤害触发，但物资点版带 +6 攻击伤害／−2.4 攻击速度，通用版没有属性修饰；Tiroaw 红色妖刀是另一件主动流血道具。均保留；游戏内显示名同为「妖刀」的砖底物道具，本 Wiki 用「妖刀（染血）」区分。

推一推的三种挡位是同一道具的状态切换，.357 Magnum 为无重名道具，故不属于同名合并。

<!-- filter: 稀有度 -->
| 名称 | 稀有度 | 效果摘要 |
|---|---|---|
| [推一推（挡位 0）](#推一推) | 白 | 攻击伤害 0.01，击退 -99% |
| [推一推（挡位 1）](#推一推) | 白 | 攻击伤害 0.01，击退正常 |
| [推一推（挡位 2）](#推一推) | 白 | 攻击伤害 0.01，击退 +100% |
| [扫帚](#扫帚) | 绿 | 30% 概率获得 8 s 速度 III |
| [绷带](#绷带) | 绿 | 0.5 s 生命恢复 I，并减轻一层流血；最大堆叠 16 |
| [书与笔](#书与笔) | 绿 | 成书可在樱花树附近永久保存 |
| [蜡烛](#蜡烛) | 绿 | 使用后消耗，没有效果 |
| [未知的药水](#未知的药水) | 蓝 | 八瓶固定效果药水，与通用版同名不同物 |
| [匕首](#匕首) | 橙 | 攻击伤害 +3、交互距离 -1，耐久 12 |
| [妖刀](#妖刀) | 橙 | 4 格内有人时对双方造成 30 点饥饿伤害 |
| [.357 Magnum (125gr) FMJ](#357-Magnum-125gr-FMJ) | 橙 | 左轮枪弹药 |

## 白

### 推一推

游戏内标注为「magical weapon」。轻轻推一下你的朋友，友善交流专用，右键切换挡位。

- 攻击伤害 0.01、攻击距离 3.0；切换后的完整版说明里显示攻击速度 4.0。
- 右键按住 1 s 切换到下一挡位，三个挡位循环；切换之后每次只需 0.2 s。
- 挡位 0：击退 -99%。
- 挡位 1：击退正常。
- 挡位 2：击退 +100%。
- 切换后物品的说明会换成带数值行的完整版，游戏内标注为「主动钝拙近战？」。
- 获取途径：物资点（娱乐室·普通）。

```dev
- 挡位切换：`datapacks/manosaba/data/props_tiroaw/advancement/twitch_0.json`、`twitch_1.json`、`twitch_2.json` 分别匹配 `twitch` 为 2、0、1 的物品，奖励 `props_tiroaw:regive/common/twitch/twitch_0`、`twitch_1`、`twitch_2`。
- 三种挡位：`datapacks/manosaba/data/props_tiroaw/function/give/common/white/twitch/twitch_0.mcfunction`（击退 -0.99）、`twitch_1.mcfunction`（无击退修正）、`twitch_2.mcfunction`（击退 +1）；物资点版本与完整版的 `consume_seconds` 分别为 1 与 0.2。
- 说明里的攻击速度 4.0 只是显示值，物品没有攻击速度修饰。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/white/white2.mcfunction`，`custom_data` 为 `twitch:0`，攻击伤害 -0.99、击退 -0.99。
```

## 绿

### 扫帚

游戏内标注为「tool」。30% 概率获得 8 秒速度 III。

- 使用耗时 1 s。
- 耐久 8 点，每次使用损耗 1 点。耗尽后散架，返还扫帚头与扫帚棍。
- 获取途径：物资点（杂物间·普通、焚烧室·普通（100 级时全池））；合成（扫帚棍加扫帚头），见[合成表](recipes.md)。

```dev
- 物品本体 `minecraft:bone`，模型 `manosaba:broom`；进度 `props:broom` 按模型匹配，因此沿用 `props:regive/common/broom` 的重发与散架逻辑。
- 与通用道具页的同名扫帚的机制差异：这份物资点给予函数没有 `weapon={}` 组件，初发版本没有武器标记；首次使用或重给后由 `props:regive/common/broom` 补上，之后与通用版一致。因此没有合并为同一页。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/green/green2.mcfunction`
```

### 绷带

游戏内标注为「medicine」。使用后获得短时生命恢复。

- 使用耗时 1.5 s，使用后消耗一个。
- 实际效果是 0.5 s 的生命恢复 I，不显示粒子与图标。
- 还会触发止血：流血 I 直接清除，流血 II 降为 I（与 Tiroaw 绷带共用同一止血效果）。
- 最大堆叠 16。
- 与 [Tiroaw 的同名绷带](pack-tiroaw.md#绷带)相比，堆叠更高但治疗量低、使用更慢；两者不是同一数值版本。
- 获取途径：物资点（医务室·普通、医务室·稀有、杂物间·普通）；任务奖励（探索 7「阴森之地」）。

```dev
- 物品本体 `minecraft:white_shulker_box`，`consumable.on_consume_effects` 给予 `regeneration` 10 tick（amplifier 0），`custom_data` 为 `medicine:1`，`max_stack_size` 16。
- 止血：进度 `props_tiroaw:advancement/bandage.json` 按 `consume_item` 与 `custom_data.medicine:1` 触发 `props_tiroaw:effection/medical_props/bandage`，降低 `bleed_degree` 1。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/green/green7.mcfunction`
```

### 书与笔

游戏内标注为「tool」。随身携带记录的笔记本，可以作为十分有价值的证物。

- 物品没有自定义名称，按原版显示为「书与笔」。
- 游戏内说明为「将成书丢到图书馆樱花树附近，该书将被永久保存」，保存规则与[通用道具](common.md)里的笔记本相同。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 物品本体 `minecraft:writable_book`，没有使用函数；成书由 `props:props_tick` 的樱花树范围检测保存。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/green/green1.mcfunction`
```

### 蜡烛

游戏内标注为「tool」。使用时小心烫伤别人。

- 使用耗时 0.8 s，使用后物品消耗。
- 使用后没有任何效果。
- 获取途径：物资点（大厅桌面·普通、图书馆·普通（100 级时全池）、画室·普通）；任务奖励（探索 12「午间小憩-4」、探索 13「午间小憩-5」，仅预备魔女、共犯、杀意魔女）。

```dev
- 物品本体 `minecraft:candle`，`max_damage` 20，没有 `custom_data`，也没有 `on_consume_effects`；进度 `props:candle` 按物品 id 匹配，奖励的 `props:asks/common/candle` 不存在，所以使用后只是消耗、没有效果。
- 与 Skadi 道具页的同名蜡烛不同：那边带 `custom_data={candle:1b}`，是能配合副手空火柴盒点燃并触发效果的功能道具。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/green/green3.mcfunction`
```

## 蓝

### 未知的药水

八瓶名称与外观相同的固定效果药水。

- 使用耗时 1.6 s，使用后消耗；底物为铁锭，直接触发各自的固定效果。
- **与[通用道具](common.md)里的同名药水不是同一件道具**：通用版是钟底物、按物品名称随机进入六种完好效果或六档破损效果；这里的八瓶是另一套独立定义，底物、触发方式与效果表都不同，故同名但分别保留。
- 八瓶各自的效果（依次对应第 1 至第 8 瓶）：失明 8 s；无效果；生命提升 II（无限时长）；隐身 15 s；反胃 20 s；中毒 III 5 s；饱和；无效果。
- 获取途径：物资点（医务室·普通、医务室·稀有）；集体任务「有备无患」成功时，全体玩家各随机得到一瓶。

```dev
- 给予函数：`datapacks/manosaba/data/general_props/function/give/blue/potion/potion1.mcfunction` 至 `potion8.mcfunction`，`custom_data.potion` 依次为 5、1、7、4、3、6、8、2。
- 随机发放：`datapacks/manosaba/data/general_props/function/random/potion/random.mcfunction` 用 `random value 1..8` 取一瓶，由 `datapacks/manosaba/data/tasks/function/group/1_collect_drug/group1_success.mcfunction` 对全体玩家调用。
```

## 橙

### 匕首

游戏内标注为「weapon」。一把普通的匕首，做工较为精细。

- 主手攻击伤害 +3、实体交互距离 -1、攻击速度 +1；副手持有时移动速度 +0.02。
- 耐久 12 点。
- 右键按住 1 s 会把这把匕首消耗掉并触发献血仪式：获得一把 Tiroaw 橙色匕首，自身进入静脉出血（流血等级设为 3、计时设为 160）；创造模式下不会补发匕首。
- 献血判定只检查物品模型，所以物资点版、Tiroaw 版与 Skadi 版三把同名匕首都会触发，但后续获得的 Tiroaw 匕首及其属性仍按 Tiroaw 定义。
- 可与蒲公英溶液合成献祭匕首，见[合成表](recipes.md)。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 物品本体 `minecraft:wooden_pickaxe`，模型 `manosaba:dagger`，`custom_data` 为 `immolate:2`，`max_damage` 12，没有 `weapon` 组件；主手攻击伤害 +3、攻击速度 +1、实体交互距离 -1，副手移速 +0.02。
- 配方：`datapacks/manosaba/data/props_tiroaw/recipe/immolate_dagger.json`（`immolate:2` 不匹配献祭匕首的 `immolate:1` 进度）。
- 右键 1 s 后仍会触发 `props_tiroaw:advancement/blood_sacrifice.json` → `props_tiroaw:asks/common/blood_sacrifice/detect`：只按 `item_model` 匹配，因此给一把 Tiroaw 匕首并设置 `bleed_degree=3`、`bleed_stat=160`。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/orange/orange4.mcfunction`
```

### 妖刀

游戏内标注为「magical weapon」。手持时若 4 格范围有玩家则对其造成 30 点饥饿伤害，然后对你自己也造成 30 点饥饿伤害。

- 主手或副手持有时生效。
- 主手攻击伤害 +6、攻击速度 -2.4。
- 触发后妖刀消失，只生效一次。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 物品本体 `minecraft:bell`，模型 `manosaba:katana`；`props:props_tick` 按模型匹配并调用 `props:regive/common/katana/katana`。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/orange/orange5.mcfunction`
```

### .357 Magnum (125gr) FMJ

游戏内标注为「ammo」。左轮枪弹药。

- 最大堆叠 6。
- 使用耗时 0.5 s，物品冷却 0.2 s。
- 由左轮枪的装填逻辑调用，主手或副手持有左轮枪时使用。
- 没有持枪时使用会提示「仅可在主/副手持有枪械时进行装填」，弹药退回。
- 获取途径：物资点（杂物间·稀有、焚烧室·稀有（100 级时全池））；任务奖励（探索 1「庭中漫步」、探索 9「午间小憩-2」，仅预备魔女、杀意魔女；探索 4「烈火熊熊」、调查 3「安全保障」、调查 5「焚烬鉴明」，仅共犯、魔女、杀意魔女）。

```dev
- 物品本体 `minecraft:copper_nugget`，模型仍沿用 `manosaba:357magnum`；进度 `props_myc:38magnum` 匹配后调用 `props_myc:asks/common/38magnum`，按主手或副手的左轮枪装填。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/orange/orange1.mcfunction`
```

```dev
- 随机发放：`datapacks/manosaba/data/general_props/function/random/potion/random.mcfunction`（1 至 8，未知的药水）与 `datapacks/manosaba/data/general_props/function/random/green/random.mcfunction`（1 至 7，绿色道具），后者在源码里没有被调用。
- 物资点取物：`datapacks/manosaba/data/supplies/function/supply_frame/supply_reset.mcfunction` 把世界内预置箱子克隆到物资点，`datapacks/manosaba/data/supplies/function/supply_frame/supply_give.mcfunction` 按槽位取出。
```
