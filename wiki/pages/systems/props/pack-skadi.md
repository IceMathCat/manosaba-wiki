# 道具包：Skadi

本包收录 21 件道具，稀有度从绿到红，内容以火源、药物与化学材料为主。火柴盒拆开得到火柴与空火柴盒，空火柴盒放在副手是多数点火类道具的使用条件。包内有 2 张合成表（简易莫洛托夫、简易炸药），见[合成表](recipes.md)。

获取途径按世界存档的物资点、任务奖励和数据包内的产出核对：本页 6 件在物资点里出现，2 件在任务奖励里出现，西洋长剑摆在场景的武器点位上，7 件有数据包外部调用；普鲁士蓝、粗氰化钾、任意之书、可疑的普鲁士蓝、魔法步枪 5 件在物资点与任务奖励里都没有同名来源，创造性AI 在会客厅与焚烧室的高档格里顶替被搜走的遗物出现。任务奖励里“仅××”的身份按任务提示的随机数上限写；任务提示有一半概率改用通用提示，这时共犯能多取一格、魔女能取到第 13 至 17 格，见[任务系统](../../gameplay/tasks.md)。

<!-- filter: 稀有度 -->
| 名称 | 稀有度 | 效果摘要 |
|---|---|---|
| [蜡烛](#蜡烛) | 绿 | 副手拿空火柴盒时使用，得到点燃的蜡烛 |
| [无水乙醇](#无水乙醇) | 绿 | 丢出酒精区域，可被火柴点燃并造成火焰伤害 |
| [点燃的蜡烛](#点燃的蜡烛) | 绿 | 命中造成火焰伤害，附带灼伤 |
| [火柴](#火柴) | 蓝 | 副手拿空火柴盒时丢出，点燃 1.5 格内的可燃物 |
| [火柴盒](#火柴盒) | 蓝 | 拆开得到空火柴盒和 16 根火柴 |
| [简易莫洛托夫](#简易莫洛托夫) | 蓝 | 丢出火焰区域，持续 10 秒 |
| [空火柴盒](#空火柴盒) | 蓝 | 拆开得到红磷粉，放在副手是点火条件 |
| [强效止痛药](#强效止痛药) | 蓝 | 30 秒抗性提升 I，过量服用会上瘾 |
| [红磷粉](#红磷粉) | 蓝 | 合成简易炸药的材料 |
| [普鲁士蓝](#普鲁士蓝) | 蓝 | 合成可疑的普鲁士蓝的材料 |
| [创造性AI](#创造性ai) | 紫 | 按顺序补给，第 8 次使用后变成毁灭性AI |
| [粗氰化钾](#粗氰化钾) | 紫 | 为菜盆或副手物品附加氰化、涂氰 |
| [简易炸药](#简易炸药) | 紫 | 布置后被火柴点燃，3 格内 6 点火焰伤害 |
| [任意之书](#任意之书) | 紫 | 按当前意志力档位提升或降低意志力 |
| [蕴含魔法的镜子碎片（抵消致命伤害）](#蕴含魔法的镜子碎片) | 紫 | 手持抵消致命伤害，最大生命值变为 1 |
| [蕴含魔法的镜子碎片（每天抵挡一次）](#蕴含魔法的镜子碎片) | 紫 | 每天一次抵挡非窒息伤害，消耗耐久 |
| [可疑的普鲁士蓝](#可疑的普鲁士蓝) | 紫 | 放在篝火上烤成粗氰化钾 |
| [动能辅助装置](#动能辅助装置) | 橙 | 摔落阈值 +4 格，使用后向前冲刺 |
| [魔法步枪](#魔法步枪) | 橙 | 6 发备弹，伤害随魔女化进度提高 |
| [灵体碎片](#灵体碎片) | 红 | 化为 4 点生命值的灵体，常驻抗性提升 V 与隐形 |
| [毁灭性AI](#毁灭性ai) | 红 | 6.0 攻击的锐利近战，损坏后留下电子垃圾 |
| [西洋长剑](#西洋长剑) | 红 | 招架、后撤与猛冲，猛冲攻击力 +18 |

## 绿

### 蜡烛

副手拿着空火柴盒时使用，得到点燃的蜡烛。

- 使用耗时 0.8 秒。
- 副手不是空火柴盒时不会消耗，蜡烛会回到手中。
- 游戏内说明：「副手拥有空火柴盒时使用以获得点燃的蜡烛」。
- 获取途径：物资点（会客厅·低档、图书馆（低档，100 级时全池）、画室·中档）；任务奖励（探索 12「午间小憩-4」、探索 13「午间小憩-5」，仅预备魔女、共犯、杀意魔女）。

```dev
- 物品为 `minecraft:candle`，最大堆叠 1，耐久 20，`custom_data` 为 `candle:1b`，`consumable` 耗时 0.8 s。
- 使用后由 `advancement/candle.json`（`consume_item`）调用 `effection/common/candle/candle_used.mcfunction`。
- 副手为 `gunpowder` 且 `custom_data` 为 `empty_matchbox:1b` 时播放 `entity.zombie.infect`、生成烟粒子，并调用 `props_skadi:give/common/green/burning_candle`。
- 副手条件不成立时重新给予蜡烛。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/green/candle.mcfunction`
```

### 无水乙醇

丢出后在地上留下一片酒精区域，可以被火柴点燃。

- 区域持续 10 秒，初始半径 2 格并逐渐扩大。
- 区域被点燃后，范围内的玩家受到火焰伤害。游戏内说明为每秒 1.5 点；数据包对带该区域效果的玩家每刻结算 1.5 点，实际频率待确认。
- 附带「灼伤」：每次受伤都会额外附加伤害，见[伤害与异常状态](../damage.md)。
- 丢出后原地留下线索物品「破碎的试剂瓶」。
- 是简易莫洛托夫的合成材料之一。游戏内说明还写它能合成简易高爆烟雾弹，数据包里没有对应合成表。
- 获取途径：物资点（医务室·中档）。

```dev
- 物品为 `minecraft:black_glazed_terracotta`，最大堆叠 1，`custom_data` 为 `ethanol:1b`。
- 使用后由 `advancement/ethanol.json` 调用 `effection/common/ethanol/ethanol_used.mcfunction`，投出 `lingering_potion`（`potion_contents.custom_color` 为 8647167）。
- `props_tick` 按该颜色调用 `effection/common/ethanol/ethanol_cloud_replace.mcfunction`：生成半径 2、每刻增长 0.005、持续 200 刻、粒子为 `splash` 的区域效果云，`Tags` 含 `ignitable`，并留下「破碎的试剂瓶」。
- 云的 `potion_contents.custom_color` 为 8647166，`props_tick` 每刻对它调用 `ethanol_cloud_tick.mcfunction`；带 `ignited` 标记时改用 `flame` 粒子、播放燃烧音效，并写入 `unluck` 等级 102、持续 2 刻的效果条目。
- `props_tick` 每刻对带 `unluck` 等级 102 的存活玩家造成 1.5 点 `in_fire` 伤害。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/green/ethanol.mcfunction`
```

### 点燃的蜡烛

游戏内标注为「钝拙近战」。命中造成火焰伤害，并附带「灼伤」。

- 词条：1.0 攻击、3.0 攻速、1.0 攻击距离。
- 命中时按攻击力追加火焰伤害，空中攻击按 1.5 倍计算。
- 附带「灼伤」：每次受伤都会额外附加伤害，见[伤害与异常状态](../damage.md)。
- 耐久 6 点，每次攻击消耗 1 点。耐久用尽后损坏，不会变回蜡烛。
- 获取途径：由蜡烛在副手为空火柴盒时使用得到。

```dev
- 物品为 `minecraft:blaze_rod`，`item_model` 为 `minecraft:yellow_candle`，最大耐久 6，`weapon.item_damage_per_attack` 为 1，`custom_data` 为 `additional_damage:3`。
- 属性修正：主手攻击速度 +0、攻击伤害 -0.99、交互距离 -2。
- 命中时由 `props_tiroaw:advancement/burning_candle.json`（`player_hurt_entity`，主手 `additional_damage:3`）调用 `props_tiroaw:effection/additional_damage/burning_candle.mcfunction`：读取攻击力（离地时乘 1.5），再由 `fire_damage` 结算 `in_fire` 伤害。
- 换回蜡烛的判定在同一函数末尾，条件是主手 `additional_damage:5` 且 `damage=5`，与本道具的 `additional_damage:3` 不匹配，不会触发。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/green/burning_candle.mcfunction`
```

## 蓝

### 火柴

副手拿着空火柴盒时使用，丢出一根燃烧的火柴。

- 使用耗时 0.5 秒。
- 副手不是空火柴盒时不会消耗，火柴会回到手中。
- 燃烧的火柴对 1.5 格内的玩家造成 0.1 点火焰伤害，并点燃 1.5 格内的可燃物（酒精区域、简易炸药）。
- 附带「灼伤」：每次受伤都会额外附加伤害，见[伤害与异常状态](../damage.md)。
- 是简易莫洛托夫的合成材料之一。
- 获取途径：由火柴盒拆开得到。

```dev
- 物品为 `minecraft:red_glazed_terracotta`，最大堆叠 16，`custom_data` 为 `match:1b`，`consumable` 耗时 0.5 s。
- 使用后由 `advancement/match.json` 调用 `effection/common/match/match_used.mcfunction`：副手为空火柴盒时播放音效、生成烟粒子并投出带 `match_marker` 标签的盔甲架；条件不成立时重新给予一根火柴。
- `effection/common/match/match_marker_tick.mcfunction` 每刻处理标记：`matchMarkerAge` 达到 2 后对 1.5 格内玩家造成 0.1 点 `in_fire` 伤害，对 1.5 格内带 `ignitable` 的实体加 `ignited` 标记；1.5 格内有玩家或可燃物时清除标记，否则保留到 200 刻。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/blue/match.mcfunction`
```

### 火柴盒

使用后得到空火柴盒和 16 根火柴。

- 使用耗时 1 秒。
- 是简易炸药的合成材料之一，合成一份需要 3 个火柴盒。
- 游戏内说明：「获得空火柴盒和16根火柴」。
- 获取途径：物资点（会客厅·中档、会客厅·高档、杂物间·中档、焚烧室（中档，100 级时全池））。

```dev
- 物品为 `minecraft:yellow_glazed_terracotta`，最大堆叠 4，`custom_data` 为 `matchbox:1b`，`consumable` 耗时 1 s。
- 使用后由 `advancement/matchbox.json` 调用 `effection/common/matchbox/matchbox_used.mcfunction`：连续给予 16 次火柴，再给予空火柴盒，并播放 `entity.villager.work_librarian`。
- 合成：`datapacks/manosaba/data/props_skadi/recipe/simple_explosive.json` 需要 3 个黄釉陶瓦与 1 个绿釉陶瓦。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/blue/matchbox.mcfunction`
```

### 简易莫洛托夫

副手拿着空火柴盒时使用，较高速地丢出，在地上留下一片火焰区域。

- 使用耗时 1 秒。
- 副手不是空火柴盒时不会消耗，瓶子会回到手中。
- 区域持续 10 秒，初始半径 3 格并逐渐扩大。
- 范围内的玩家受到火焰伤害。游戏内说明为每秒 1.5 点；数据包对带该区域效果的玩家每刻结算 1.5 点，实际频率待确认。
- 附带「灼伤」：每次受伤都会额外附加伤害，见[伤害与异常状态](../damage.md)。
- 丢出后原地留下线索物品「破碎的试剂瓶」。
- 获取途径：由火柴、无水乙醇、针线包各 1 无序合成，见[合成表](recipes.md)。

```dev
- 物品为 `minecraft:gunpowder`，`item_model` 为 `manosaba:simple_molotov`，最大堆叠 1，`custom_data` 为 `simple_molotov:1b`，`consumable` 耗时 1 s。物品自身的 `potion_contents.custom_color` 是 8647167，与投出的实体无关。
- 使用后由 `advancement/simple_molotov.json` 调用 `effection/common/simple_molotov/simple_molotov_used.mcfunction`：副手为空火柴盒时投出 `lingering_potion`（`HasVisualFire`、`custom_color` 8647165、初速度 0.0025，乙醇为 0.0006）；条件不成立时重新给予本道具。
- `props_tick` 按颜色 8647165 调用 `effection/common/simple_molotov/simple_molotov_cloud_replace.mcfunction`：生成半径 3、每刻增长 0.008、持续 200 刻、粒子为 `flame` 的区域效果云，云自带 `unluck` 等级 102、持续 2 刻的效果条目，并留下「破碎的试剂瓶」。
- 伤害结算与乙醇共用 `props_tick` 里对 `unluck` 等级 102 的 `in_fire` 1.5 点判定。
- 合成：`datapacks/manosaba/data/props_skadi/recipe/simple_molotov.json`
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/blue/simple_molotov.mcfunction`
```

### 空火柴盒

使用后得到红磷粉，并留下线索物品「碎纸屑」。

- 使用耗时 1 秒。
- 放在副手时不消耗，它是火柴、蜡烛、简易莫洛托夫的点火条件。
- 游戏内说明：「获得红磷粉；放在副手好像可以点燃某些东西...」。
- 获取途径：由火柴盒拆开得到。

```dev
- 物品为 `minecraft:gunpowder`，`item_model` 为 `manosaba:empty_matchbox`，最大堆叠 1，`custom_data` 为 `empty_matchbox:1b`，`consumable` 耗时 1 s。
- 使用后由 `advancement/empty_matchbox.json` 调用 `effection/common/empty_matchbox/empty_matchbox_used.mcfunction`：给予红磷粉、播放 `block.beehive.shear`，并生成线索物品「碎纸屑」。
- 副手判定（`gunpowder` 且 `custom_data` 为 `empty_matchbox:1b`）写在 `match_used`、`candle_used`、`simple_molotov_used` 三个函数里。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/blue/empty_matchbox.mcfunction`
```

### 强效止痛药

游戏内标注为「主动药物」。服用后获得 30 秒抗性提升 I，意志力略微上升。

- 使用耗时 1 秒，物品冷却 10 秒。
- 每次使用使成瘾计数 +500，计数每刻减 1。
- 计数达到 1000 时上瘾：此后每次使用最大生命上限 -1。
- 计数在 1000 至 1399 之间时，每次使用使意志力大幅上升。
- 计数达到 1500 时，每次使用附带 2.5 秒失明和 3 点伤害；1900 时再追加 6 点；2400 时再追加 12 点；2700 时直接死亡。
- 上瘾期间持续反胃、缓慢，并伴随耳鸣。
- 计数归 1 时成瘾期结束，意志力大幅下降。
- 使用后留下线索物品「空药瓶」。
- 游戏内警告：「警告：使用该道具的最坏后果是死亡。除非你知道自己在干什么，请不要使用。」
- 获取途径：物资点（医务室·低档）。

```dev
- 物品为 `minecraft:gunpowder`，最大堆叠 4，使用冷却 10 s（冷却组 `manosaba:painkiller`），`custom_data` 为 `painkiller:1b`，`consumable` 耗时 1 s。
- 使用后由 `advancement/painkiller.json` 调用 `effection/common/painkiller/painkiller_used.mcfunction`：给予 30 s `resistance` 等级 0，`PainkillerAddictionTimer` 加 500，`dwitchProg` 减 2。
- 同一函数按计数分档：`1000..1399` 时 `dwitchProg` 再减 30；`1000..` 时调用 `props_tiroaw:api/health_operation/data_get {"data":-1}` 扣 1 点最大生命值，并把 `PainkillerAddictionBoolean` 设为 1；`1500..` 给予 50 刻失明并造成 3 点 `in_wall` 伤害，`1900..` 6 点，`2400..` 12 点，`2700..` 时 `kill`。
- `props_tick` 每刻把 `PainkillerAddictionTimer` 减 1，并对 `PainkillerAddictionBoolean` 为 1 的玩家调用 `effection/common/painkiller/painkiller_addiction_tick.mcfunction`：10 刻反胃、10 刻缓慢（等级 1）、耳鸣音效；计数为 1 时 `dwitchProg` 加 40 并清除成瘾标记。
- 使用后生成线索物品「空药瓶」。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/blue/painkiller.mcfunction`
```

### 红磷粉

合成简易炸药的材料之一。

- 游戏内说明：「又名赤磷，为紫红色无定形粉末，有光泽，无毒。」
- 合成简易炸药需要 1 份红磷粉，见[合成表](recipes.md)。
- 获取途径：由空火柴盒使用后得到。

```dev
- 物品为 `minecraft:green_glazed_terracotta`，`item_model` 为 `manosaba:red_phosphorus`，最大堆叠 1，`custom_data` 为 `red_phosphorus:1b`。
- 产出：`effection/common/empty_matchbox/empty_matchbox_used.mcfunction`。
- 合成：`datapacks/manosaba/data/props_skadi/recipe/simple_explosive.json` 的绿釉陶瓦。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/blue/red_phosphorus.mcfunction`
```

### 普鲁士蓝

游戏内说明写它能合成可疑的普鲁士蓝。

- 游戏内说明：「主要成分是铁氰化铁，非常可靠且鲜艳的蓝色颜料。」
- 合成方式待确认：数据包里没有以它为材料的合成表。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 物品为 `minecraft:blue_glazed_terracotta`，`item_model` 为 `minecraft:blue_dye`，最大堆叠 4，`custom_data` 为 `prussian_blue:1b`。
- 本包内没有以该道具为条件的处理函数，`recipe/` 下也没有对应合成表。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/blue/prussian_blue.mcfunction`
```

## 紫

### 创造性AI

冷却 180 秒，每次使用按顺序判定补给；阵营不同，后续使用的效果不同。

- 每次使用按顺序判定，满足一条即结束：生命值不超过 10 时获得 2 个绷带；饱食度不超过 12 时获得 2 个面包；魔女化进度 20 及以上时意志力大幅上升；都不满足时没有效果。
- 预备魔女：第 4 次使用只给出警告并使意志力下降；第 5 次使用时死亡。
- 杀意魔女、共犯、魔女：第 3 次到第 7 次使用每次获得 1 点武器获取进度；第 8 次使用后本道具损毁，变成「毁灭性AI」。
- 首次使用提示：「初次见面，主人！我是由……开发的人工智能模型，让我来当你的小帮手！」
- 游戏内警告：「警告：使用该道具的最坏后果是死亡。除非你知道自己在干什么，请不要使用。」
- 获取途径：物资点（会客厅·高档、焚烧室·高档）。这两格最初放的是唯一道具（二阶堂希罗的遗物、看守的遗落物），被搜走一次后，同一格会换成创造性AI。

```dev
- 物品为 `minecraft:gunpowder`，`item_model` 为 `minecraft:player_head`，最大堆叠 1，使用冷却 180 s（冷却组 `manosaba:creative_ai`），`custom_data` 为 `creative_ai:1b`。
- 使用后由 `advancement/creative_ai.json` 调用 `effection/common/creative_ai/creative_ai_used.mcfunction`：读取 `foodLevel` 与 `Health`，按 `CreativeAIUseC`（此前使用次数）与 `role` 分派，分派后计数加 1；1 刻后由 `regive/common/creative_ai/mainhand` 或 `offhand` 把物品放回。
- `creative_ai_regular.mcfunction`：`CreativeAICheckHealth` 不大于 10 时两次调用 `props_tiroaw:give/common/green/bandage`；`CreativeAICheckHunger` 不大于 12 时给予 2 个面包；`witchProg` 不小于 20 时 `dwitchProg` 减 8；都不满足时只提示。
- `role` 为 1（预备魔女）：计数 3 调用 `creative_ai_warn`（`dwitchProg` 加 15），计数 4 及以上调用 `creative_ai_kill`（`kill`）。
- 其他阵营：计数 2 至 6 调用 `creative_ai_evil`（`weaponCost` 加 1），计数 7 及以上调用 `creative_ai_destroy`，1 刻后由 `regive/common/destructive_ai/` 换成「毁灭性AI」。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/purple/creative_ai.mcfunction`
```

### 粗氰化钾

游戏内标注为「主动附魔材料」。使用后给另一件物品附加氰化或涂氰。

- 使用耗时 3 秒。
- 副手没有物品时，在食堂菜盆附近使用，使下一份「不可名状的糊状物」附魔氰化 I。
- 副手有物品时，为它附魔涂氰 I。
- 游戏内说明的魔咒效果：氰化最高 II，描述处不可见，使用后获得附魔层数 × 600 的「氰中毒」；涂氰最高 V，攻击时使目标获得附魔层数 × 120 的「氰中毒」，随后附魔等级下降一级。
- 游戏内说明的「氰中毒」：1000 层以下时每秒下降 20 层；累计 500 层后生命、移速与上限减半；累计 1000 层后每秒降低 1 点最大生命值。
- 游戏内说明写它能合成弩箭，数据包里没有对应合成表。
- 附魔与中毒的结算在数据包里没有实现，上述数值待确认。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 物品为 `minecraft:cyan_glazed_terracotta`，`item_model` 为 `minecraft:light_gray_dye`，最大堆叠 4，`custom_data` 为 `crude_potassium_cyanide:1b`，`consumable` 耗时 3 s。
- 本包内只有给予函数与 lore；整个数据包里检索不到以 `crude_potassium_cyanide` 为条件的处理函数，也没有氰化、涂氰或氰中毒的实现。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/purple/crude_potassium_cyanide.mcfunction`
```

### 简易炸药

使用后在原地布置，被丢出的火柴点燃后立即爆炸。

- 使用耗时 2 秒。
- 爆炸对 3 格内的玩家造成 6 点火焰伤害。
- 附带「灼伤」：每次受伤都会额外附加伤害，见[伤害与异常状态](../damage.md)。
- 获取途径：由 3 个火柴盒（黄色带釉陶瓦）与 1 份红磷粉（绿色带釉陶瓦）无序合成，见[合成表](recipes.md)；任务奖励（探索 10「欢隅逸趣」，仅杀意魔女）。

```dev
- 物品为 `minecraft:gunpowder`，`item_model` 为 `manosaba:simple_explosive`，最大堆叠 1，`custom_data` 为 `simple_explosive:1b`，`consumable` 耗时 2 s。
- 使用后由 `advancement/simple_explosive.json` 调用 `effection/common/simple_explosive/simple_explosive_used.mcfunction`：在脚下生成显示炸药桶的 `item_display`，`Tags` 含 `ignitable` 与 `simple_explosive`，光照固定 15。
- 被火柴打上 `ignited` 标记后，`effection/common/simple_explosive/simple_explosive_tick.mcfunction` 生成爆炸与火焰粒子，召唤 1 只 `ExplosionRadius` 2、`Fuse` 0、scale 0.0625 的爬行者模拟爆炸，对 3 格内存活玩家造成 6 点 `in_fire` 伤害，然后清除自身。
- 合成：`datapacks/manosaba/data/props_skadi/recipe/simple_explosive.json`
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/purple/simple_explosive.mcfunction`
```

### 任意之书

游戏内没有标注类型行。使用后按当前魔女化进度提升或降低意志力。

- 物品冷却 90 秒。
- 每次使用先掷 1 到 200：掷出 1 进入特殊结果，2 到 100 按进度分档结算，101 到 200 没有效果。
- 分档结算（进度越高，意志力越低）：0 至 19 时意志力大幅上升，提示「*  书中描绘了一个童话般美好的世界，你的意志力大幅上升了」；20 至 39 时上升；40 至 59 时不变；60 至 79 时下降；80 及以上时大幅下降，提示「*  你读到了极致的混沌邪恶，无差别杀人魔，人吃人，酷刑，世界末日... 然后，你读到了魔女审判，和你自己... 你的意志力大幅降低了」。
- 特殊结果（约二百分之一）：立刻失明 0.5 秒，1 秒后意志力大幅下降，随后约 5 秒内屏幕不断闪现物理公式与「我已全知」，最后得到一把名为「S=k lnΩ」的剑。书本不会回到手中。
- 其余情况下书本在 2 刻后回到手中。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 物品为 `minecraft:gunpowder`，`item_model` 为 `manosaba:infinite_book`，最大堆叠 1，`custom_data` 为 `infinite_book:1b`，使用冷却 90 s（冷却组 `manosaba:infinite_book`）。
- 使用后由 `advancement/infinite_book.json` 调用 `effection/common/infinite_book/infinite_book_used.mcfunction`：加 `InfiniteBookUsed` 标签并排入 2 刻后的 `infinite_book_used_2t.mcfunction`（按标签重新给予书本）；`InfiniteBookRandom` 取 1..200，1 调 `infinite_book_special`，2..100 调 `infinite_book_regular`。
- `infinite_book_regular.mcfunction` 按 `witchProg` 分档改 `dwitchProg`：0..19 减 5，20..39 减 2，40..59 不变，60..79 加 2，80 及以上加 5，各附一句提示。
- `infinite_book_special.mcfunction`：10 刻失明，移除 `InfiniteBookUsed` 标签（书本不再回来），20 刻后由 `infinite_book_special_20t.mcfunction` 把 `dwitchProg` 设为 100、`InfiniteBookSpecialEffect` 设为 100。
- `props_tick` 每刻调用 `infinite_book_special_tick.mcfunction`：计数 30 及以上时每刻从 `overwhelm/1..50` 随机显示一条公式标题；29 时显示「我已全知」；2 至 15 时显示重复的「一切」「全知」文字；1 时给予 `netherite_sword`（名称「S=k lnΩ」，`item_model` 为 `manosaba:entropy`，攻击伤害 +1.380649、攻击速度 +6.626070、交互距离 +2.997925，耐久 12）。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/purple/infinite_book.mcfunction`
```

### 蕴含魔法的镜子碎片

游戏内是两种同名碎片，效果不同。

- 抵消致命伤害的碎片：手持时抵消一次致命伤害并清空全部状态，随后最大生命值变为 1，提示「* 你绽开的伤口长出了玻璃纤维，然后，你整个人都变成了玻璃质的...」。
  - 触发后你的所有近战攻击都视为使用锐器，受到玩家伤害时额外受到 2 点荆棘伤害。
  - 触发后的状态没有结束条件，只在道具系统重置时清除。
- 每天抵挡一次的碎片：游戏内说明为「每天仅一次，可以抵挡任何非窒息伤害（会消耗耐久）」。抵挡伤害的实现与「每天一次」的计数方式在数据包里没有对应，待确认。
- 获取途径：物资点（淋浴间·高档）；任务奖励的木桶里预置了这件道具，但预置在第 24 至 27 格，正常流程抽不到，只有随机数被惩罚或魔法改写时才可能取到。

```dev
- 两种碎片共用名称「蕴含魔法的镜子碎片」（`item_name` 为紫色粗体），以 `custom_data` 区分：`mirror_shard:1b` 的载体是 `minecraft:nether_star`，`holy_mantle:1b` 的载体是 `minecraft:gunpowder`，最大堆叠都是 1。
- `mirror_shard` 带 `death_protection`（`clear_all_effects`）；死亡触发后由 `advancement/mirror_shard.json`（`used_totem`）调用 `effection/common/mirror_shard/mirror_shard_used.mcfunction`，把基础最大生命值设为 1 并给予 `props_skadi:mirror_shard_status`。
- `advancement/mirror_shard_additional_sharp.json`（`entity_hurt_player`，条件写在伤害来源上：来源是带 `mirror_shard_status` 的玩家）调用 `mirror_shard_additional_sharp.mcfunction`，执行 `clues:advance/sharp`。
- `advancement/mirror_shard_damage_check.json`（`entity_hurt_player`，自己带 `mirror_shard_status` 且来源是玩家）调用 `mirror_shard_damage_check.mcfunction`，造成 2 点 `thorns` 伤害。
- `props_tick` 对带 `mirror_shard_status` 的玩家持续生成玻璃粒子；`props_reset` 重置时撤销该进度。`mirrorShardStatus` 积分项只在重置时创建，没有被使用。
- `holy_mantle` 在整个数据包里只有给予函数，没有判定函数。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/purple/mirror_shard.mcfunction`、`datapacks/manosaba/data/props_skadi/function/give/common/gold/holy_mantle.mcfunction`
```

### 可疑的普鲁士蓝

游戏内说明写它放在篝火上可以烤成粗氰化钾。

- 游戏内说明：「铁氰化铁和灰尘的混合物；铁氰阴离子在高温下会热分解产生游离氰根。」
- 加工方式待确认：数据包里没有以它为条件的处理，也没有对应合成表。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 物品为 `minecraft:cyan_glazed_terracotta`，`item_model` 为 `minecraft:blue_dye`，最大堆叠 4，`custom_data` 为 `sus_prussian_blue:1b`。
- 本包内没有以该道具为条件的处理函数，`recipe/` 下也没有对应合成表。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/purple/sus_prussian_blue.mcfunction`
```

## 橙

### 动能辅助装置

手持时摔落阈值升高，使用后向前冲刺一段距离。

- 主手或副手拿着时摔落阈值 +4 格。
- 物品冷却 20 秒，使用后向前冲刺并略微抬升。
- 冲刺的具体速度与距离待确认。
- 游戏内说明：「手持时摔落阈值升高；使用后向前冲刺一段距离」。
- 获取途径：任务奖励的木桶里预置了这件道具，但预置在第 24 至 27 格，正常流程抽不到，只有随机数被惩罚或魔法改写时才可能取到。

```dev
- 物品为 `minecraft:gunpowder`，`item_model` 为 `manosaba:dynamic_auxiliary_device`，最大堆叠 1，使用冷却 20 s（冷却组 `manosaba:dynamic_auxiliary_device`），`custom_data` 为 `dynamic_auxiliary_device:1b`。
- 主手与副手各带 `safe_fall_distance` 修正 +4。
- 使用后由 `advancement/dynamic_auxiliary_device.json` 调用 `effection/common/dynamic_auxiliary_device/dynamic_auxiliary_device_used.mcfunction`：加 `dynamic_auxiliary_device` 标签，`dynamicAuxiliaryDeviceEffect` 加 10，调用 `api:explosion_motion/absolute_motion_core {x:0,y:0.3,z:0}` 与 `local_motion_core {x:0,y:0,z:1}`，播放喷气音效并生成白烟粒子；1 刻后由 `regive/common/dynamic_auxiliary_device/` 把物品放回。
- `dynamic_auxiliary_device_tick.mcfunction` 逐刻把 `dynamicAuxiliaryDeviceEffect` 减 1，大于 0 时生成 `cloud` 粒子，计数为 8 时播放 `block.note_block.bit`。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/gold/dynamic_auxiliary_device.mcfunction`
```

### 魔法步枪

游戏内标注为「天赋主动远程」。射击消耗备弹，子弹伤害随魔女化进度提高。

- 词条：4.0 攻击，射击冷却 1 秒。
- 备弹上限 6 发。开局时和每天开始时各补充 1 发，不超过 6 发。
- 备弹为 0 时无法射击，只播放空仓音效。
- 子弹伤害为 4 点加上当前魔女化进度的十分之一（取整）。
- 子弹飞行 15 格后开始衰减，之后每飞行 5 格伤害 -1；穿过方块时每次伤害 -1，伤害归零后消失。
- 魔女化进度越低，散射越大；站在地面不动时散射减半，蹲下不动时再减半。
- 手持时屏幕显示剩余备弹。蹲下且不移动时无法移动和跳跃。
- 命中头部时目标失明并缓慢 0.25 秒。
- 射击有后坐力，视角上抬 4 度。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 物品为 `minecraft:gold_ingot`，`item_model` 为 `manosaba:nnk_rifle`，最大堆叠 1，`custom_data` 为 `nnk_rifle:1b`，使用冷却 1 s（冷却组 `manosaba:nnk_rifle`）。
- 使用后由 `advancement/nnk_rifle.json` 调用 `effection/unique/nnk_rifle/nnk_rifle_used.mcfunction`：`nnkRifleMagazine` 不为 0 时调用 `nnk_fire`，为 0 时只播放空仓音效；1 刻后由 `regive/unique/nnk_rifle/` 把物品放回。
- `nnk_fire.mcfunction`：弹匣减 1，减到 -1 时改回 5（正常流程里走不到这一步）；播放 `entity.warden.sonic_boom` 等音效，施加后坐位移（`local_motion_core {x:0,y:0,z:-0.2}`）并把视角上抬 4 度。
- 补充：`datapacks/manosaba/data/tasks/function/task_frame/daily_task_start.mcfunction` 在开局与每天开始时对 `nnkRifleMagazine` 为 0..5 的玩家加 1。
- `nnkRifleMagazine` 只在 `props_reset` 里创建积分项，没有初值，按 0 判定，所以第一次补充前无法射击。
- 伤害：`nnkRifleDamage = witchProg / 10 + 4`（整数除法）。散射：`nnkRifleDispersion = (witchProg × 200 − 20000) × −1`，站在地面且没有移动输入时除以 2，蹲下且没有移动输入时再除以 2；数值交给 `api:camera_shaking/camera_shaking_core`。
- 子弹：`nnk_rifle_bullet_flying.mcfunction` 每步前进 0.5 格，`nnkRifleBulletAge` 从 -20 起每步加 1，达到 10 后伤害减 1 并把年龄归零，经过非空气方块时伤害再减 1，伤害不大于 0 时清除；`nnk_rifle_hitbox_check.mcfunction` 按 `player_scale` 分档检查命中，`nnk_rifle_bullet_damage.mcfunction` 结算伤害并做头部判定，`nnk_rifle_headshot.mcfunction` 给予 5 刻失明、5 刻缓慢（等级 3）并加 `temp_sharp` 标签。
- `nnk_rifle_hold_tick.mcfunction`：蹲下且没有移动输入时给移动速度与跳跃力度加 `nnk_rifle_gunhold` 修正（`add_multiplied_total` −1），否则移除；并按弹匣数显示 🔫 图标。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/unique/nnk_rifle/nnk_rifle.mcfunction`
```

## 红

### 灵体碎片

游戏内标注为「独特主动道具」。使用后你化为灵体，基础最大生命值与生命值都不超过 4。

- 使用耗时 10 秒。
- 处于抗性提升 V 的无敌时间内无法使用，提示「* 无敌时间内，你无法使用此道具！」。
- 效果期间常驻抗性提升 V 与隐形，最大生命值固定为 4，无法获得伤害吸收；生命值达到 5 及以上时改为受到 1 点伤害。
- 游戏内说明为「你只会受到窒息伤害和来自玩家的伤害，来自玩家的伤害都强制变为1点」；实际为常驻抗性提升 V，并在受到玩家伤害时额外追加 1 点脱离世界伤害，审判阶段不结算这一条。
- 免疫最大生命值惩罚，也无法获得最大生命值增益；审判投票的处刑不扣你的最大生命值。
- 游戏内说明还写抵消致命伤害类道具不会生效，数据包里没有对应判定。
- 死亡后效果结束。
- 获取途径：物资点（淋浴间·高档）。

```dev
- 物品为 `minecraft:gunpowder`，`item_model` 为 `minecraft:echo_shard`，最大堆叠 1，`custom_data` 为 `incorporeity:1b`，`consumable` 耗时 10 s。
- 使用后由 `advancement/incorporeity.json` 调用 `effection/unique/incorporeity/incorporeity_used.mcfunction`：带 `resistance` 等级 4 时重新给予碎片并提示；否则把 `health_operation` 与 `remove_health` 清零后调用 `props_tiroaw:api/health_operation/health_operation {health:0}`，把 `incorporeityStatus` 设为 1。
- `props_tick` 对 `incorporeityStatus` 为 1 的玩家每刻调用 `incorporeity_tick.mcfunction`：基础最大生命值设为 4、`max_absorption` 设为 0、无限 `resistance` 等级 4、无限隐形、清除伤害吸收，生命值不小于 5 时造成 1 点 `out_of_world` 伤害；`deadtest` 不小于 1 时清除 `incorporeityStatus`。
- `advancement/incorporeity_damage_check.json`（`entity_hurt_player`，`incorporeityStatus` 为 1 且来源是玩家）调用 `incorporeity_damage.mcfunction`：`manosaba:data` 的 `judge_start` 不为 1 时造成 1 点 `out_of_world` 伤害。
- `props_tiroaw:api/health_operation/data_get` 对 `incorporeityStatus` 不小于 1 的玩家直接返回失败；`datapacks/manosaba/data/manosaba/function/framework/tribunal/vote/vote_punish/vote_punish.mcfunction` 也跳过这些玩家。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/unique/incorporeity/incorporeity.mcfunction`
```

### 毁灭性AI

游戏内标注为「锐利近战」。

- 词条：6.0 攻击、1.6 攻速、3.0 攻击距离。
- 耐久 10 点。数据包在耐久消耗到 7 时把它换成线索物品「电子垃圾」，提示「一堆碎掉的电子零件，似乎可以拼成一把剑？」。耐久消耗方式待确认。
- 获取途径：由创造性AI第 8 次使用后损毁并变成。

```dev
- 物品由 `regive/common/destructive_ai/mainhand.mcfunction`、`offhand.mcfunction` 写入主手或副手：`netherite_sword`，`item_model` 为 `manosaba:destructive_ai`，`custom_data` 为 `sharp:1b`，最大耐久 10，属性修正为主手攻击伤害 +5、攻击速度 -2.4。
- `function/break_test.mcfunction` 在主手物品 `damage=7` 时调用 `break_give/destructive_ai_break.mcfunction`：播放 `block.respawn_anchor.deplete`，并用 `clues:api/broken_item/broken_replace` 换成线索物品「电子垃圾」。
- `props_skadi:break_test` 在 `datapacks/manosaba/data/manosaba/tags/function/break_test.json` 里。
- 本包内没有给这把剑设置 `weapon` 组件或每次攻击的耐久消耗，耐久如何减少待确认。
- 给予途径：`datapacks/manosaba/data/props_skadi/function/regive/common/destructive_ai/mainhand.mcfunction`、`offhand.mcfunction`（由创造性AI损毁后写入，本包内没有独立的给予函数）。
```

### 西洋长剑

游戏内标注为「主动锐利近战」。使用后招架，后撤之后可以猛冲。

- 词条：2.0 攻击、1.8 攻速、3.1 攻击距离，使用冷却 10 秒。
- 招架：使用后 1 秒内受伤即招架成功，显示「🛡」；招架失败则获得 4 秒虚弱 II，并禁用后撤 4 秒。
- 招架期间获得 1 秒抗性提升 V。
- 后撤：主手手持并在地面上蹲下时，消耗饱食度向后撤一步，冷却 1 秒。
- 猛冲窗口只在物品的 10 秒冷却结束后才出现。
- 猛冲：后撤后 0.5 至 0.6 秒内使用可以向前猛冲，攻击力 +18，持续约 0.5 秒。
- 刚好在 0.55 秒使用时为完美，额外获得 1 秒抗性提升 III；偏早显示「Early 🗡 Early」，偏晚显示「Late 🗡 Late」，窗口外使用显示「∅」。
- 猛冲命中时显示「¤」。
- 获取途径：场景里的武器点位，40% 概率保留 1 处，消耗 5 点武器点数，见[武器](../weapons.md)。

```dev
- 物品为 `minecraft:netherite_sword`，`item_model` 为 `manosaba:rapier`，`custom_data` 为 `sharp:1b`，不可损坏，`use_cooldown` 10 s（冷却组 `manosaba:rapier`）；属性修正为主手攻击伤害 +1、交互距离 +0.1、攻击速度 -2.2。
- 使用后由 `advancement/rapier.json`（`consume_item`，`item_model` 为 `manosaba:rapier`）调用 `effection/common/rapier/rapier_used.mcfunction`：`rapierBackStepTimer` 大于 0 时加 `rapier_lunge_check` 标签；每次使用把 `rapierLungeCD` 加 200（10 秒）；不在后撤窗口时给予 1 s `resistance` 等级 4 与 1 s `weakness` 等级 127，并把 `rapierBlockTimer` 加 21；1 刻后由 `regive/common/rapier/` 把物品放回。另有一行把 `rapierBackStepTimer` 写进虚拟玩家 `test` 的 `rapierLungeCD`，不生效。
- 招架：`advancement/rapier_block.json`（`entity_hurt_player`，`rapierBlockTimer` 为 2 至 21）调用 `rapier_block_success.mcfunction`，显示「🛡」；`rapier_block_tick.mcfunction` 在计时归 1 且未成功时给予 4 s `weakness` 等级 1，并把 `rapierBackStepCD` 设为 80（4 秒）。
- 后撤：`rapier_hold_tick.mcfunction` 在主手持有且下蹲时调用 `rapier_hold_shift.mcfunction`；`rapierBackStepCD` 与 `rapierLungeCD` 都不大于 0 且脚下不是空气时，施加 1 s `hunger` 等级 15，位移 `absolute_motion_core {x:0,y:0.2,z:0}` 与 `local_motion_core {x:0,y:0,z:-0.6}`，把 `rapierBackStepTimer` 设为 30、加 `rapier_lunge_valid` 标签，`rapierBackStepCD` 加 20。
- 猛冲：`rapier_hold_charge.mcfunction` 在带 `rapier_lunge_check` 标签且 `rapierBackStepTimer` 为 17 至 19 时（使用发生在下一刻，对应计时 18 至 20）位移 `local_motion_core {x:0,y:0,z:2}` 与 `absolute_motion_core {x:0,y:-0.8,z:0}`，加攻击伤害 +18、攻击速度 +1024 的 `manosaba:rapier` 修正，计时归 8 时移除；计时 18 时给予 1 s `resistance` 等级 2 并显示 Perfect，19 显示 Early，17 显示 Late。
- 猛冲命中：`advancement/rapier_lunge_hit.json`（`player_hurt_entity`，`rapierBackStepTimer` 为 8 至 19 且 `rapierLungeSuccessBoolean` 为 1）调用 `rapier_lunge_hit.mcfunction`，显示「¤」。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/red/rapier.mcfunction`
```
