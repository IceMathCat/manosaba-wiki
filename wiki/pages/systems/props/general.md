# 物资池道具

本页收录物资点里的道具，共 28 件。它们是通用道具与各道具包道具的简版：只保留简介，没有类型行与数值行。28 件里有 21 件出现在各房间的物资点，14 件出现在任务奖励，5 件在两者里都没有同名来源。集体任务「有备无患」成功时，全体玩家各随机得到一瓶未知的药水。地雷只在屋外的物品池里，屋外没有物资点，实际搜不到。同名道具的完整版见[通用道具](common.md)。任务奖励里“仅××”的身份按任务提示的随机数上限写；任务提示有一半概率改用通用提示，这时共犯能多取一格、魔女能取到第 13 至 17 格，见[任务系统](../../gameplay/tasks.md)。

<!-- filter: 稀有度 -->
| 名称 | 稀有度 | 效果摘要 |
|---|---|---|
| [扫帚头](#扫帚头) | 白 | 扫帚的合成材料 |
| [推一推（挡位 0）](#推一推) | 白 | 攻击伤害 0.01，击退 -99% |
| [推一推（挡位 1）](#推一推) | 白 | 攻击伤害 0.01，击退正常 |
| [推一推（挡位 2）](#推一推) | 白 | 攻击伤害 0.01，击退 +100% |
| [扫帚](#扫帚) | 绿 | 30% 概率获得 8 s 速度 III |
| [绷带](#绷带) | 绿 | 使用后获得 0.5 s 生命恢复 I |
| [扫帚棍](#扫帚棍) | 绿 | 击退 I 的木棍，耐久 30 |
| [针线包](#针线包) | 绿 | 合成时按线计算，可用于合成 |
| [灯笼](#灯笼) | 绿 | 使用后点亮，手持消耗耐久 |
| [书与笔](#书与笔) | 绿 | 成书可在樱花树附近永久保存 |
| [蜡烛](#蜡烛) | 绿 | 使用后消耗，没有效果 |
| [橘雪梨](#橘雪梨) | 蓝 | 恢复 2 点饱食度与 5 点饱和度 |
| [未知的药水](#未知的药水) | 蓝 | 八种效果不明的药水 |
| [地雷](#地雷) | 紫 | 丢弃部署，1.5 格内玩家触发爆炸 |
| [镜子](#镜子) | 紫 | 三次隐身，第四次使用致死 |
| [绳索](#绳索) | 紫 | 从背后勒住玩家并造成窒息伤害 |
| [水晶吊坠](#水晶吊坠) | 紫 | 魔力值 +100 并与随机玩家换位 |
| [巫毒娃娃](#巫毒娃娃) | 紫 | 绑定玩家，持有者死亡时连带其死亡 |
| [坏掉的雨伞](#坏掉的雨伞) | 紫 | 可由涂蜡铜门加木棍合成 |
| [稻草人](#稻草人) | 紫 | 合成假人的材料 |
| [塔罗牌](#塔罗牌) | 橙 | 触发一种随机塔罗效果，冷却 4 s |
| [肖像玩偶](#肖像玩偶) | 橙 | 前四次降低魔女化进度，第五次上升 |
| [水晶球](#水晶球) | 橙 | 6 格内其他玩家发光 15 s |
| [死亡警报指南针](#死亡警报指南针) | 橙 | 持有者死亡时提示 20 格内的玩家 |
| [匕首](#匕首) | 橙 | 攻击伤害 +3、交互距离 -1，耐久 12 |
| [妖刀](#妖刀) | 橙 | 4 格内有人时对双方造成 30 点饥饿伤害 |
| [.357 Magnum (125gr) FMJ](#357-Magnum-125gr-FMJ) | 橙 | 左轮枪弹药 |
| [假人](#假人) | 橙 | 使用后生成与你外观相同的假人 |
| [气泡水](#气泡水) | 红 | 隐身与缓降 180 s |
| [死亡笔记](#死亡笔记) | 红 | 远程杀死一名指定玩家 |

## 白

### 扫帚头

游戏内标注为「tool」。也许是魔法扫帚的残骸，或许可以当作刷子使用。

- 与[通用道具](common.md)里的扫帚头是同一个物品，只是说明更简。
- 最大堆叠 1，没有主动效果。
- 获取途径：物资点（杂物间·低档、焚烧室（低档，100 级时全池））。

```dev
- 物品本体 `minecraft:wheat`，没有使用函数。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/white/white1.mcfunction`
```

### 推一推

游戏内标注为「magical weapon」。轻轻推一下你的朋友，友善交流专用，右键切换挡位。

- 攻击伤害 0.01、攻击距离 3.0；切换后的完整版说明里显示攻击速度 4.0。
- 右键按住 1 s 切换到下一挡位，三个挡位循环；切换之后每次只需 0.2 s。
- 挡位 0：击退 -99%。
- 挡位 1：击退正常。
- 挡位 2：击退 +100%。
- 切换后物品的说明会换成带数值行的完整版，游戏内标注为「主动钝拙近战？」。
- 获取途径：物资点（娱乐室·低档）。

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
- 获取途径：物资点（杂物间·中档、焚烧室（中档，100 级时全池））；合成（扫帚棍加扫帚头），见[合成表](recipes.md)。

```dev
- 物品本体 `minecraft:bone`，模型 `manosaba:broom`；进度 `props:broom` 按模型匹配，因此沿用 `props:regive/common/broom` 的重发与散架逻辑。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/green/green2.mcfunction`
```

### 绷带

游戏内标注为「medicine」。使用后获得短时生命恢复。

- 使用耗时 1.5 s，使用后消耗一个。
- 实际效果是 0.5 s 的生命恢复 I，不显示粒子与图标。
- 最大堆叠 16。
- 获取途径：物资点（医务室·低档、医务室·中档、医务室·高档、杂物间·低档）；任务奖励（探索 7「阴森之地」）。

```dev
- 物品本体 `minecraft:white_shulker_box`，`consumable.on_consume_effects` 给予 `regeneration` 10 tick（amplifier 0）。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/green/green7.mcfunction`
```

### 扫帚棍

游戏内标注为「tool」。也许是魔法扫帚的残骸，较长的木棍，能有效用来防身。

- 附魔击退 I，耐久 30 点，每次攻击损耗 1 点。
- 游戏内说明为「简易长矛 (1/5)」。
- 获取途径：物资点（杂物间·低档、焚烧室（低档，100 级时全池））；任务奖励（探索 4「烈火熊熊」、调查 3「安全保障」、调查 5「焚烬鉴明」，仅预备魔女）。

```dev
- 物品本体 `minecraft:stick`，`weapon.item_damage_per_attack` 为 1，`max_damage` 30。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/green/green6.mcfunction`
```

### 针线包

游戏内标注为「food」。一个被磨得有些发亮的小布包，像是用碎布头一点点拼凑缝制而成的。

- 最大堆叠 1，不能食用；合成时按线计算。
- 可以当作线用于需要线的合成，例如假人与雨伞，见[合成表](recipes.md)。
- 获取途径：物资点（杂物间·中档、淋浴间·中档）；任务奖励（探索 3「沐雨流光」、调查 4「濯尘凝露」）。

```dev
- 物品本体 `minecraft:string`，模型 `manosaba:sewing_kit`，没有使用函数。
- 配方：`datapacks/manosaba/data/props_tiroaw/recipe/standing.json`、`datapacks/manosaba/data/props_tiroaw/recipe/broken_umbrella_2.json`
- 给予函数：`datapacks/manosaba/data/general_props/function/give/green/green5.mcfunction`
```

### 灯笼

游戏内标注为「tool」。造型别致的灯笼，可以照亮黑暗。

- 使用耗时 0.2 s，物品冷却 1 s。
- 点亮后换成「点亮的灯笼」，手持时每秒损耗 1 点耐久，耐久上限 90。
- 游戏内说明为「光照效果需要动态光源」。
- 获取途径：物资点（杂物间·低档、淋浴间·中档、画室·中档）。

```dev
- 物品本体 `minecraft:redstone`，模型 `minecraft:soul_lantern`；进度 `props:lantern_on`、`props:lantern_off` 按模型匹配，沿用 `props` 的切换与耐久逻辑。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/green/green4.mcfunction`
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
- 获取途径：物资点（会客厅·低档、图书馆（低档，100 级时全池）、画室·中档）；任务奖励（探索 12「午间小憩-4」、探索 13「午间小憩-5」，仅预备魔女、共犯、杀意魔女）。

```dev
- 物品本体 `minecraft:candle`，`max_damage` 20；进度 `props:candle` 按物品 id 匹配，奖励的 `props:asks/common/candle` 不存在。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/green/green3.mcfunction`
```

## 蓝

### 橘雪梨

游戏内标注为「food」。一个奇怪的雪梨。

- 使用耗时 4 s，使用后消耗一个。
- 恢复 2 点饱食度与 5 点饱和度。
- 免疫火焰伤害。
- 最大堆叠 16。
- 获取途径：物资点（会客厅·中档、餐厅·中档）。

```dev
- 物品本体 `minecraft:kelp`，`food` 组件为 `nutrition:2`、`saturation:5`，`damage_resistant` 为 `#is_fire`。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/blue/blue1.mcfunction`
```

### 未知的药水

八种名称与外观完全相同的药水。

- 使用耗时 1.6 s。
- 八种实际效果与[通用道具](common.md)里的未知的药水相同。
- 获取途径：物资点（医务室·低档、医务室·中档、医务室·高档）；集体任务「有备无患」成功时，全体玩家各随机得到一瓶。

```dev
- 给予函数：`datapacks/manosaba/data/general_props/function/give/blue/potion/potion1.mcfunction` 至 `potion8.mcfunction`，`custom_data.potion` 依次为 5、1、7、4、3、6、8、2。
- 随机发放：`datapacks/manosaba/data/general_props/function/random/potion/random.mcfunction` 用 `random value 1..8` 取一瓶，由 `datapacks/manosaba/data/tasks/function/group/1_collect_drug/group1_success.mcfunction` 对全体玩家调用。
```
## 紫

### 地雷

游戏内标注为「weapon」。丢弃以部署地雷，可以把人炸飞。

- 丢到地上后变成一个标记，1.5 格内有存活玩家时爆炸。
- 爆炸对 1.5 格内的玩家造成 6 点伤害，并附加 10 s 失明、15 s 缓慢 V、20 s 虚弱 V，范围包括丢出者自己。
- 规则与[通用道具](common.md)里的地雷相同。
- 获取途径：当前地图里没有查到发放途径（物品池里预置在屋外的高档，但屋外没有放置物资点）。

```dev
- 物品本体 `minecraft:flint`，模型 `manosaba:landmine`；`props:props_tick` 按模型匹配落地掉落物并触发 `props:effection/common/landmine`。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/purple/purple5.mcfunction`
```

### 镜子

游戏内标注为「tool」。使用后可以隐身。

- 使用耗时 1 s，物品冷却 1 s。
- 每人可以使用 3 次，分别获得 10、15、20 s 隐身；第 4 次使用直接死亡。
- 规则与[通用道具](common.md)里的镜子相同。
- 获取途径：物资点（娱乐室·高档）；任务奖励（探索 3「沐雨流光」、调查 4「濯尘凝露」，仅预备魔女、杀意魔女；探索 6「阅读时光」；探索 10「欢隅逸趣」，仅杀意魔女）。

```dev
- 物品本体 `minecraft:quartz`，模型 `manosaba:mirror`；进度 `props:mirror` 按模型匹配，沿用 `props:asks/common/mirror`。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/purple/purple3.mcfunction`
```

### 绳索

游戏内标注为「tool」。可以从背后勒住别人，直至窒息而亡。

- 目标必须在正前方 1 格内并且背对使用者，使用者饱食度不低于 3。
- 命中后每 2 至 5 s 结算一次 6 点窒息伤害，耐久 8 点。
- 规则与[通用道具](common.md)里的绳索相同。
- 获取途径：物资点（中庭·高档、杂物间·高档）；任务奖励（探索 1「庭中漫步」）。

```dev
- 物品本体 `minecraft:cactus_flower`；进度 `props:rope` 按物品 id 匹配，沿用 `props:asks/common/rope`。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/purple/purple6.mcfunction`
```

### 水晶吊坠

游戏内标注为「magic props」。打碎后可以释放其蕴含的魔力。

- 使用耗时 1 s，使用后即消耗。
- 魔力值 +100，魔女化进度 +10，并与随机一名存活玩家互换位置。
- 规则与[通用道具](common.md)里的水晶吊坠相同。
- 获取途径：物资点（博物馆·高档、淋浴间·高档、画室·高档）；任务奖励（探索 6「阅读时光」）。

```dev
- 物品本体 `minecraft:bell`，模型 `manosaba:pendant`；进度 `props:pendant` 按名称匹配，沿用 `props:asks/common/pendant`。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/purple/purple4.mcfunction`
```

### 巫毒娃娃

游戏内标注为「magical props」。造型奇怪的娃娃，散发着邪恶的气息。

- 使用后聊天栏列出在线玩家，点击［诅咒］完成绑定。
- 持有者死亡时，绑定目标受到 30 点饥饿伤害。
- 同一玩家两次使用间隔不足 5 s 时本次无效。
- 规则与[通用道具](common.md)里的巫毒娃娃相同。
- 获取途径：任务奖励（探索 5「艺术鉴赏-1」，仅杀意魔女）。

```dev
- 物品本体 `minecraft:bell`，模型 `manosaba:doll`；进度 `props:doll` 按名称匹配，沿用 `props:asks/common/doll` 与 `props:regive/common/doll`。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/purple/purple2.mcfunction`
```

### 坏掉的雨伞

游戏内标注为「magic props」。一把损坏的雨伞，已经不能使用，伞面上依稀可见精美的花纹。

- 耐久已耗尽，不能使用。
- 游戏内说明为「也许可以用木棍替代伞骨?」。
- 物资点里的这一把不能直接修成雨伞：修复配方只接受加木棍合成出来的那一把。
- 获取途径：物资点（中庭·中档、中庭·高档、杂物间·高档、焚烧室（中档，100 级时全池））；任务奖励（探索 1「庭中漫步」，仅预备魔女、杀意魔女；探索 4「烈火熊熊」、调查 3「安全保障」、调查 5「焚烬鉴明」）；合成（物资点里的坏掉的雨伞加木棍或扫帚棍），见[合成表](recipes.md)。

```dev
- 物品本体 `minecraft:waxed_copper_door`，`max_damage` 2、`damage` 2。
- 配方：`datapacks/manosaba/data/props_tiroaw/recipe/broken_umbrella_1.json`
- 给予函数：`datapacks/manosaba/data/general_props/function/give/purple/purple1.mcfunction`
```

### 稻草人

游戏内标注为「magic_props」。用扫把拼出的稻草人，颇具人形。

- 没有主动效果，只能当作合成材料。
- 游戏内说明为「也许可以为它缝上一身衣服」。假人的配方是铜链加线，见[合成表](recipes.md)。
- 获取途径：合成（扫帚 2），见[合成表](recipes.md)。

```dev
- 物品本体 `minecraft:copper_chain`，模型 `manosaba:scarecrow`。
- 配方：`datapacks/manosaba/data/props_tiroaw/recipe/scarecrow.json`
- 给予函数：`datapacks/manosaba/data/general_props/function/give/purple/purple7.mcfunction`
```

## 橙

### 塔罗牌

游戏内标注为「magical props」。触发一个随机的塔罗牌效果。

- 物品冷却 4 s，耐久 8 点，每次使用损耗 1 点。
- 牌面与效果见[通用道具](common.md)里的塔罗牌。
- 获取途径：物资点（图书馆（高档，100 级时全池）、娱乐室·高档）；任务奖励（探索 6「阅读时光」，仅预备魔女、共犯、杀意魔女）。

```dev
- 物品本体 `minecraft:bell`，模型 `manosaba:tarot_0`；进度 `props:tarot` 按名称匹配，沿用 `props:asks/common/tarot`。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/orange/orange8.mcfunction`
```

### 肖像玩偶

游戏内标注为「magic props」。似乎可以与其沟通并减少些许压力。

- 使用耗时 1 s。
- 前 4 次使用各使魔女化进度下降 5。
- 第 5 次使用使魔女化进度上升 30，并提示一名最近死亡的玩家；此后道具消失。
- 获取途径：物资点（画室·高档）。

```dev
- 物品本体 `minecraft:bell`，模型 `manosaba:sculpture`；进度 `props:sculpture` 按名称匹配，沿用 `props:asks/common/sculpture` 与 `props:regive/common/sculpture`。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/orange/orange6.mcfunction`
```

### 水晶球

游戏内标注为「magical props」。蕴含魔力的水晶球，附近的一切都将无处遁形。

- 使用耗时 0.6 s，物品冷却 3 s。
- 使 6 格内的其他存活玩家获得 15 s 发光。
- 获取途径：物资点（博物馆·高档、图书馆（高档，100 级时全池）、娱乐室·高档、画室·高档）；任务奖励（探索 6「阅读时光」，仅预备魔女、杀意魔女）。

```dev
- 物品本体 `minecraft:bell`，模型 `manosaba:crystalball`；进度 `props:crystalball` 按模型匹配，沿用 `props:asks/common/crystalball`。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/orange/orange3.mcfunction`
```

### 死亡警报指南针

游戏内标注为「magical props」。持有者死亡时会提示附近的人。

- 持有者死亡时，20 格内的存活玩家收到提示「你听见了……她最后一声心跳」。
- 触发一次后失效。
- 获取途径：物资点（娱乐室·高档）；任务奖励（探索 8「艺术鉴赏-2」，仅预备魔女、杀意魔女）。

```dev
- 物品本体 `minecraft:bell`，模型 `minecraft:compass`；`props:dead_test/compass/check_compass` 按模型与磨损匹配。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/orange/orange2.mcfunction`
```

### 匕首

游戏内标注为「weapon」。一把普通的匕首，做工较为精细。

- 主手攻击伤害 +3、实体交互距离 -1、攻击速度 +1；副手持有时移动速度 +0.02。
- 耐久 12 点。
- 右键按住 1 s 会把这把匕首消耗掉，除此之外没有任何效果。
- 可与蒲公英溶液合成献祭匕首，见[合成表](recipes.md)。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 物品本体 `minecraft:wooden_pickaxe`，模型 `manosaba:dagger`，`custom_data` 为 `immolate:2`；`props_tiroaw` 的献祭匕首进度要求 `immolate:1`，因此不会触发。
- 配方：`datapacks/manosaba/data/props_tiroaw/recipe/immolate_dagger.json`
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
- 获取途径：物资点（杂物间·高档、焚烧室（高档，100 级时全池））；任务奖励（探索 1「庭中漫步」、探索 9「午间小憩-2」，仅预备魔女、杀意魔女；探索 4「烈火熊熊」、调查 3「安全保障」、调查 5「焚烬鉴明」，仅共犯、魔女、杀意魔女）。

```dev
- 物品本体 `minecraft:copper_nugget`，模型 `manosaba:357magnum`；进度 `props_myc:357magnum` 匹配后调用 `props_myc:asks/common/357magnum`，按主手或副手的左轮枪装填。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/orange/orange1.mcfunction`
```

### 假人

游戏内标注为「magic_props」。使用后在原地生成一个与你外观相同的假人。

- 使用耗时 1 s，使用后消耗。
- 假人体型 1.5 倍，生命值 4 点，不会发出声音。
- 游戏内说明为「缝上了外套的假人，远看与真人无异」。
- 合成出来的那一件游戏内标注为「主动道具」。
- 获取途径：合成（1 个稻草人加 3 个针线包），见[合成表](recipes.md)。

```dev
- 物品本体 `minecraft:exposed_copper_chain`，模型 `manosaba:standing`，`custom_data` 为 `standing:2`；进度 `props_tiroaw:standing` 触发 `props_tiroaw:effection/standing/mannequin`，按使用者 UUID 与朝向召唤 mannequin（scale 1.5、max_health 4、Silent）。
- 配方：`datapacks/manosaba/data/props_tiroaw/recipe/standing.json`
- 给予函数：`datapacks/manosaba/data/general_props/function/give/orange/orange7.mcfunction`
```

## 红

### 气泡水

游戏内标注为「food」。获得 180 秒隐身和缓降。

- 使用耗时 2.2 s，使用后即消耗。
- 隐身与缓降都持续 180 s。
- 获取途径：任务奖励（探索 3「沐雨流光」、调查 4「濯尘凝露」；探索 8「艺术鉴赏-2」、探索 12「午间小憩-4」、探索 13「午间小憩-5」，仅预备魔女、杀意魔女）。

```dev
- 物品本体 `minecraft:bell`，模型 `manosaba:sparklingwater`；进度 `props:sparklingwater` 按模型匹配，沿用 `props:asks/common/sparklingwater`。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/red/red2.mcfunction`
```

### 死亡笔记

游戏内标注为「magical props」。传说中只要将名字写在上面，就会发生一些不好的事情。

- 使用后聊天栏列出在线玩家，点击［杀死］即处死目标。
- 目标受到 999 点伤害；容器里持有装饰雨伞的玩家免疫。
- 同一玩家两次使用间隔不足 5 s 时本次无效。
- 游戏内标注为「一次性」，但使用判定在开始使用时触发，物品不会被消耗。
- 获取途径：物资点（图书馆（仅 100 级时全池））。

```dev
- 物品本体 `minecraft:bell`，模型 `manosaba:deathbook`；进度 `props:deathbook` 按名称匹配，沿用 `props:asks/common/deathbook` 与 `props:regive/common/deathbook`。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/red/red1.mcfunction`
```

```dev
- 随机发放：`datapacks/manosaba/data/general_props/function/random/potion/random.mcfunction`（1 至 8，未知的药水）与 `datapacks/manosaba/data/general_props/function/random/green/random.mcfunction`（1 至 7，绿色道具），后者在源码里没有被调用。
- 物资点取物：`datapacks/manosaba/data/supplies/function/supply_frame/supply_reset.mcfunction` 把世界内预置箱子克隆到物资点，`datapacks/manosaba/data/supplies/function/supply_frame/supply_give.mcfunction` 按槽位取出。
```
