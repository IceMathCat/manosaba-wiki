# 道具包：Mtiao

本页按 beta2.5.0 数据包更新。本包现有 15 件道具，稀有度从白到红；原橙稀有度「磁吸感应炸弹」已删除。癫狂之触与吸血鬼之牙的旧版发放者是角色特性「狂嗜无度」「血族亲信」，这两项特性已在 beta2.5.0 暂时移除，当前拿不到；「杰作」可以合成，配方见[合成表](recipes.md)。其余道具来自物资点与任务奖励。本包还有螺纹钢的合成配方，但产物与 Skadi 的橙名螺纹钢逐项相同，已合并并统一记在 [Skadi 的螺纹钢](pack-skadi.md#螺纹钢)，不再单列旧紫色条目。
包内还有一份抗火药水的合成配方，同样见[合成表](recipes.md)。任务奖励里“仅××”的身份按任务提示的随机数上限写；任务提示有一半概率改用通用提示，这时共犯能多取一格、魔女能取到第 13 至 17 格，见[任务系统](../../gameplay/tasks.md)。

<!-- filter: 稀有度 -->
| 名称 | 稀有度 | 效果摘要 |
|---|---|---|
| [「白笛」](#「白笛」) | 白 | 按持有最多的物品类别给予 10 s 增益 |
| [一捧黏土](#一捧黏土) | 白 | 螺纹钢的合成材料 |
| [铁篱笆](#铁篱笆) | 白 | 螺纹钢的合成材料 |
| [孙子兵法](#孙子兵法) | 绿 | 永久伤害吸收 II，攻击或受伤时消失 |
| [「贝多芬」](#「贝多芬」) | 紫 | 获得 5 s 力量 I，冷却 20 s |
| [「毕加索」](#「毕加索」) | 紫 | 获得 5 s 速度 II，冷却 20 s |
| [恐惧袖箭](#恐惧袖箭) | 紫 | 命中后禁锢 2 s，并打断吟唱 |
| [瓶封寒酥](#瓶封寒酥) | 紫 | 2.5 格内 4 点冰冻伤害并定身 1 s |
| [瓶封阳燧](#瓶封阳燧) | 紫 | 4 格内玩家每秒 1 点火焰伤害，持续 6 s |
| [癫狂之触](#癫狂之触) | 紫 | 把天赋「狂嗜无度」切换为「癫狂」状态 |
| [「杰作」](#「杰作」) | 紫 | 10 s 力量 I、速度 I、伤害吸收 I，冷却 45 s |
| [逃脱按键](#逃脱按键) | 紫 | 受伤后传送惩罚室，可抵挡一次致命伤害 |
| [吸血鬼之牙](#吸血鬼之牙) | 红 | 使用后自伤 19 点，正常使用不会转换成「诡血结晶」 |
| [诡血结晶](#诡血结晶) | 红 | 最大生命值变为 1，计时结束后恢复 |
| [诡血结晶（天赋「血族亲信」专属）](#诡血结晶) | 红 | 伤害吸收 VII，计时为普通形态的两倍 |

## 白

### 「白笛」

游戏内标注为「独特主动道具」。吹响后按你持有最多的物品类别给予 10 秒增益。

- 物品冷却 20 s。
- 统计快捷栏 1 至 4 格与第 100 格里的烈焰棒数量，以及身上的皮革防具件数。
- 烈焰棒更多时获得 10 s 力量 I，皮革防具更多时获得 10 s 抗性提升 I，两类数量相等时获得 10 s 速度 I。
- 5 格内没有其他玩家时只播放音效与粒子，不给予增益。
- 每次使用不会损耗耐久，也不会损坏，线索物品「黯淡的白笛」不会出现。
- 获取途径：任务奖励（探索 1「庭中漫步」，仅预备魔女、杀意魔女）。

```dev
- 使用：进度 `props_mtiao:lyza`（`using_item`）触发 `give/unique/lyza/ready`，播放凋灵生成音效与粒子，并把进度 `props_mtiao:hold` 授予使用者。
- 统计：`give/unique/lyza/check` 统计 `Inventory` 中 Slot 0 至 3 与 99 的烈焰棒（`count_a`）与四件皮革防具（`count_b`），按大小关系给予力量、抗性提升或速度各 10 s（amplifier 0）。
- 耐久：`ready` 用 `set_damage` 把 `damage` 加 -0.34，而损坏判定要求 `damage=3`，因此不会损坏；`break_give/lzya` 定义的线索物品「黯淡的白笛」不会被生成。
- 给予函数：`datapacks/manosaba/data/props_mtiao/function/give/unique/lyza/lyza.mcfunction`
```

### 一捧黏土

螺纹钢的合成材料之一。

- 游戏内说明为「可合成：螺纹钢(1/4)」。
- 与瓶封阳燧、瓶封寒酥、铁篱笆一起无序合成螺纹钢，见[合成表](recipes.md)。
- 最大堆叠 1，没有主动效果。
- 获取途径：见[来源与概率](by-source.md)（物资点与任务奖励已按 beta2.5.0 重排）。

```dev
- 物品本体 `minecraft:clay_ball`，`custom_data` 为 `bar:1`。
- 配方：`datapacks/manosaba/data/props_mtiao/recipe/steel.json`
- 给予函数：`datapacks/manosaba/data/props_mtiao/function/give/common/white/clay.mcfunction`
```

### 铁篱笆

螺纹钢的合成材料之一。

- 游戏内说明为「可合成：螺纹钢(1/4)」。
- 与瓶封阳燧、瓶封寒酥、一捧黏土一起无序合成螺纹钢，见[合成表](recipes.md)。
- 最大堆叠 1，没有主动效果。
- 获取途径：见[来源与概率](by-source.md)（物资点与任务奖励已按 beta2.5.0 重排）。

```dev
- 物品本体 `minecraft:iron_bars`，`custom_data` 为 `bar:1`。
- 配方：`datapacks/manosaba/data/props_mtiao/recipe/steel.json`
- 给予函数：`datapacks/manosaba/data/props_mtiao/function/give/common/white/railing.mcfunction`
```

## 绿

### 孙子兵法

使用后获得永久的伤害吸收 II。

- 伤害吸收 II 一直持续到你攻击命中或受到伤害，届时效果消失。
- 使用后即消耗。
- 游戏内说明为「可合成：东方宗师(1/3)」，但数据包里没有以它为材料的配方。
- 获取途径：见[来源与概率](by-source.md)（物资点与任务奖励已按 beta2.5.0 重排）。

```dev
- 使用：进度 `props_mtiao:art` 触发 `effection/art/art`，给予无限时长的伤害吸收（amplifier 1）并添加 `art` 标签。
- 清除：进度 `props_mtiao:art_check_attack`、`props_mtiao:art_check_hurt` 触发 `art_check_attack`、`art_check_hurt`，清除伤害吸收并移除 `art` 标签。
- 给予函数：`datapacks/manosaba/data/props_mtiao/function/give/common/green/art.mcfunction`
```

## 蓝 → 紫（beta2.5.0 稀有度调整）

> 新版把「贝多芬」「毕加索」、恐惧袖箭、瓶封寒酥、瓶封阳燧五项从蓝稀有度升为紫，给予文件也迁入紫色组。下面五项仍列在原来的顺序中，稀有度以总览表为准；「贝多芬」「毕加索」「瓶封阳燧」的效果与冷却未变，恐惧袖箭与瓶封寒酥的效果有调整，见各自条目。

### 「贝多芬」

使用后获得 5 秒力量 I。

- 物品冷却 20 s，使用后物品会回到手中。
- 游戏内说明为「可合成：艺术大师(1/2)」。数据包里的配方产物是「杰作」，材料是蓝色染料与红色染料。
- 获取途径：见[来源与概率](by-source.md)（物资点与任务奖励已按 beta2.5.0 重排）。

```dev
- 使用：进度 `props_mtiao:beethoven` 触发 `effection/beauty/beethoven`，给予 5 s 力量（amplifier 0），设置 `paint_time` 为 100 并每 tick 播放粒子。
- 重新给予：`regive/common/beethoven_mainhand.mcfunction`、`beethoven_offhand.mcfunction`
- 配方：`datapacks/manosaba/data/props_mtiao/recipe/master.json`
- 给予函数：`datapacks/manosaba/data/props_mtiao/function/give/common/purple/beethoven.mcfunction`
```

### 「毕加索」

使用后获得 5 秒速度 II。

- 物品冷却 20 s，使用后物品会回到手中。
- 游戏内说明为「可合成：艺术大师(1/2)」。数据包里的配方产物是「杰作」，材料是蓝色染料与红色染料。
- 获取途径：见[来源与概率](by-source.md)（物资点与任务奖励已按 beta2.5.0 重排）。

```dev
- 使用：进度 `props_mtiao:picasso` 触发 `effection/beauty/picasso`，给予 5 s 速度（amplifier 1），设置 `music_time` 为 100 并每 tick 播放音符粒子。
- 重新给予：`regive/common/picasso_mainhand.mcfunction`、`picasso_offhand.mcfunction`
- 配方：`datapacks/manosaba/data/props_mtiao/recipe/master.json`
- 给予函数：`datapacks/manosaba/data/props_mtiao/function/give/common/purple/picasso.mcfunction`
```

### 恐惧袖箭

发射一根恐惧箭矢，使被击中的玩家被禁锢 2 秒。

- 箭矢伤害 1，命中玩家后使其无法移动与跳跃 2 s，视角被固定朝向前方。
- 命中时同时施加 5 s 虚弱。
- 命中时还会打断吟唱。
- 未命中的箭矢约 4 s 后消失。
- 使用后主手物品换成线索物品「袖箭残骸」。
- 获取途径：见[来源与概率](by-source.md)（物资点与任务奖励已按 beta2.5.0 重排）。

```dev
- 发射：进度 `props_mtiao:fear_shooter` 触发 `effection/dart/fear/summon_dart`，召唤 `fear_carrier` 标签的箭（`damage:1`、`custom_data.fear`），并在前方 50 格召唤 `fear_stand` 盔甲架。
- 命中：进度 `props_mtiao:fear_target`（`entity_hurt_player`，来源为 `fear_carrier` 箭）触发 `target`，给予 5 s 虚弱（amplifier 20），设置 `blockChanting` 4 打断吟唱，并把 `fear_time` 设为 40（2 s）。
- 禁锢：`fear_tick` 每 tick 把 `fear_time` 减 1，期间把移速与跳跃力设为 0，并把视角转向 `fear_stand`；归零后 `fear_remove` 恢复移速 0.1、跳跃力 0.42 并清除虚弱。
- 清理：`fear_check` 在 1 s 后执行并排入 3 s 后的 `arrow_kill`；`clue_replace` 在 1 tick 后把射手主手换成线索物品「袖箭残骸」。
- 粒子：`arrow_fly` 每 tick 在箭矢位置播放灵魂粒子与孢子花空气粒子。
- 给予函数：`datapacks/manosaba/data/props_mtiao/function/give/common/purple/fear_dart.mcfunction`
```

### 瓶封寒酥

丢出一个寒冰瓶，对被击中的玩家造成 4 点冰冻伤害并让其无法移动。

- 落地后对 2.5 格内的玩家生效，包括投掷者自己。
- 造成 4 点冰冻伤害，移速与跳跃力被压到接近 0，持续 1 s；同时打断吟唱。
- 同时施加 1 s 缓慢（IV）；旧版的 8 s 挖掘疲劳已删除。
- 游戏内说明为「[冻伤]：攻击速度降低」，数据包里没有对应实现。
- 4 格内的非玩家实体会被冰冻 15 s。
- 破碎处生成线索物品「附霜碎片」。
- 游戏内说明为「可合成：螺纹钢(1/4)」。
- 获取途径：见[来源与概率](by-source.md)（物资点与任务奖励已按 beta2.5.0 重排）。

```dev
- 投掷：进度 `props_mtiao:bottled_ice` 触发 `effection/thrown_object/ice/summon_snow`，召唤载有药水外观雪球的 `frozen_carrier` 盔甲架，`circle` 每 tick 检测落地。
- 落地：`on_landing_armor_stand` 对 2.5 格内玩家把移速基础值设为 0.01、跳跃力设为 0，设置 `blockChanting` 4 打断吟唱，给予 1 s 缓慢（amplifier 4）、`frozen_time` 20，并造成 4 点 `freeze` 伤害；旧版的 8 s 挖掘疲劳（amplifier 4）已删除。
- 计时：`frozen_tick` 每 tick 把 `frozen_time` 减 1，即 20 刻 1 s；归零后 `remove_freezze` 恢复移速 0.1、跳跃力 0.42 并清除缓慢。
- 其他实体：4 格内 `TicksFrozen` 设为 300（范围未变）。线索：`clue_summon` 生成「附霜碎片」。
- 给予函数：`datapacks/manosaba/data/props_mtiao/function/give/common/purple/bottled_ice.mcfunction`
```

### 瓶封阳燧

丢出一个火焰瓶，每秒对被击中的玩家造成 1 点火焰伤害，持续 6 秒。

- 落地后对 4 格内的玩家生效，包括投掷者自己。
- 每秒 1 点火焰伤害，共 6 次。
- 4 格内的掉落物与其他实体会被点燃，掉落物会被烧毁。
- 游戏内说明为「[灼伤]：每次受伤都会额外附加伤害」，数据包里没有对应实现。
- 破碎处生成线索物品「余灼碎片」。
- 游戏内说明为「可合成：螺纹钢(1/4)」。
- 获取途径：见[来源与概率](by-source.md)（物资点与任务奖励已按 beta2.5.0 重排）。

```dev
- 投掷：进度 `props_mtiao:bottled_fire` 触发 `effection/thrown_object/fire/summon_fire`，`circle` 每 tick 检测 `burning_carrier` 盔甲架落地。
- 落地：`on_landing_armor_stand` 对 4 格内玩家把 `burning_time` 设为 6，并把 4 格内非玩家、非雪球、非盔甲架实体的 `Fire` 设为 100。
- 燃烧：`burning_tick` 每秒造成 1 点 `in_fire` 伤害并把 `burning_time` 减 1。
- 线索：`clue_summon` 生成「余灼碎片」。
- 给予函数：`datapacks/manosaba/data/props_mtiao/function/give/common/purple/bottled_fire.mcfunction`
```

## 紫

### 癫狂之触

游戏内标注为「主动天赋道具」。把天赋「狂嗜无度」的状态切换为「癫狂」。

- 使用耗时 2 s，物品冷却 90 s，使用后物品会回到手中。
- 状态持续约 50 s。
- 状态期间镜头持续摇晃，使用者获得 15% 攻击伤害加成，移动速度提升到原来的 1.8 倍。
- 使用时获得 3 s 黑暗与 3 s 缓慢。
- 状态期间每 9 s 出现一次幻听：洞穴环境声、1 s 隐身、2 s 失明、1 s 缓慢。
- 其他处于该状态的非天赋玩家每 9 s 受到 2 点伤害、5 s 失明、5 s 缓慢与恶魂音效。
- 获取途径：当前地图没有查到发放途径。
- 旧版角色特性「狂嗜无度」已在 beta2.5.0 暂时移除，当前没有途径获得。

```dev
- 使用：进度 `props_mtiao:tablet` 触发 `effection/tablet/consume`，把 `scatter` 设为 1000，给予 3 s 黑暗与 3 s 缓慢，并对 `TalentSort=23` 的玩家添加 `scatter` 攻击伤害修正（0.15，`add_multiplied_total`）、把移速基础值设为 0.18。
- 状态循环：`datapacks/manosaba/data/talent/function/effection/23_ability_narcolepsy/scatter.mcfunction` 每 tick 把 `scatter` 减 1 并调用 `api:camera_shaking/camera_shaking_core`；归零时移除攻击伤害修正、恢复移速 0.1。
- 幻听：`scatter` 期间 `hallucination` 归零时调用 `hallucination.mcfunction`，对天赋持有者播放洞穴环境声并给予 1 s 隐身、2 s 失明、1 s 缓慢（amplifier 2），对其他 `scatter` 大于 0 的玩家造成 2 点伤害、5 s 失明、5 s 缓慢（amplifier 3）与恶魂音效；随后把 `hallucination` 设为 180。
- 重新给予：`regive/common/tablet_mainhand.mcfunction`、`tablet_offhand.mcfunction`
- 给予函数：`datapacks/manosaba/data/props_mtiao/function/give/unique/tablet/tablet.mcfunction`
- 天赋发放：`datapacks/manosaba/data/talent/function/effection/23_ability_narcolepsy/give.mcfunction`
```

### 「杰作」

使用后获得 10 秒力量 I、速度 I、伤害吸收 I。

- 物品冷却 45 s（旧版 60 s），使用后物品会回到手中。
- 新版移除了抗性提升，并把速度由 II 降为 I、伤害吸收由 III 降为 I；游戏内说明与实际一致。
- 获取途径：由「贝多芬」与「毕加索」无序合成，见[合成表](recipes.md)。

```dev
- 使用：进度 `props_mtiao:master` 触发 `effection/beauty/master`，新版只给予 10 s 力量（amplifier 0）、速度（amplifier 0）、伤害吸收（amplifier 0），不再给抗性提升；`master_time` 仍为 200 用于粒子。
- 冷却：物品 `use_cooldown.seconds` 由 60 改为 45；给予函数中的 `consumable` 为 0 秒并使用即回到手中。
- 重新给予：`regive/common/master_mainhand.mcfunction`、`master_offhand.mcfunction`
- 配方：`datapacks/manosaba/data/props_mtiao/recipe/master.json`
- 给予函数：`datapacks/manosaba/data/props_mtiao/function/give/common/purple/master.mcfunction`
```

### 逃脱按键

手持时受伤会传送进入惩罚室，并在下一个任务结束后释放。

- 主手或副手持有时受伤即触发。
- 触发后按钮消失、快捷栏被清空，提示「你并不清楚发生了什么，但鬼使神差地按下了按钮」与「*  将在下一次任务结束释放」。
- 被传送者无法移动与跳跃，魔力值归零，直到释放。
- 可以抵挡一次致命伤害：死亡时获得 3 s 抗性提升。
- 魔女审判进行中、调查计时为 0 时不会触发。
- 触发处生成线索物品「按钮空壳」。
- 获取途径：见[来源与概率](by-source.md)（物资点与任务奖励已按 beta2.5.0 重排）。

```dev
- 触发：进度 `props_mtiao:eject_button`（`entity_hurt_player`，主手或副手为 `custom_data.eject_button` 的 `resin_brick`）触发 `effection/eject_button/eject`。
- 截停：`judging` 为 1 且 `surveyT` 为 0 时直接返回。
- 效果：清除按钮，把 `punishTimer` 设为 1，给予无限时长缓慢（amplifier 100）与虚弱（amplifier 100），跳跃力设为 0，`MP` 设为 0，添加 `Magic_prohibition` 标签，清空快捷栏，并传送到 6 个惩罚室座位之一（优先未被占用的编号，否则在 1 至 2 中随机）。
- 死亡保护：物品的 `death_protection` 给予 60 tick 抗性提升（amplifier 5）。
- 给予函数：`datapacks/manosaba/data/props_mtiao/function/give/common/purple/eject_button.mcfunction`
```

### 螺纹钢（已合并至 Skadi，旧版紫色定义已移除）

> **当前版本的螺纹钢已合并到 [Skadi 的橙色螺纹钢](pack-skadi.md#螺纹钢)。**

beta2.5.0 中，本包螺纹钢配方的产物已与 Skadi 的橙名「螺纹钢」逐项相同：同一底物、模型、沉重 X 附魔与耐久 12，属性也一致。旧页写的紫色高伤版本（攻击伤害 8.0、攻击速度 0.9、耐久 6）在当前快照里已不存在，不再作为独立道具收录。

本包的螺纹钢配方仍在：由瓶封阳燧、瓶封寒酥、一捧黏土、铁篱笆无序合成，详见[合成表](recipes.md) 与 Skadi 页上的当前属性。

```dev
- 当前配方：`datapacks/manosaba/data/props_mtiao/recipe/steel.json`，产物与 `props_skadi:give/common/gold/steel.mcfunction` 逐组件相同：`minecraft:copper_sword`、`item_model=manosaba:steel`、`item_name=weapon`、金名「螺纹钢」、`enchantment_skadi:heavy` 10、`max_damage=12`、`weapon.item_damage_per_attack=1`、攻击伤害 +3／交互距离 +0.3／攻击速度 −2.8、`max_stack_size=1`。
- 已不存在的旧版：`datapacks/manosaba/data/props_mtiao/function/give/common/purple/steel.mcfunction`；旧紫色属性（攻击伤害 8.0、攻击速度 0.9、耐久 6、`custom_data={blunt:1b}`）来自旧配方。当前损坏入口为 `props_skadi:function/break_test.mcfunction`，产出线索「蚀毁的螺纹钢」。
```

## 橙

### 磁吸感应炸弹（beta2.5.0 已删除）

> 新版 Mtiao 已删除磁吸感应炸弹的给予函数与全部效果文件，本包橙色组现无道具；以下仅为旧版记录。

旧版游戏内没有类型标注。放置 5 秒后启动，靠近触发电击爆炸。

- 物品是刷怪蛋，放置后只生成一个隐形的标记。
- 数据包里的启动计时、靠近检测、爆炸表现与伤害结算都被注释停用，放置后不会启动，也不会爆炸。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 物品：`endermite_spawn_egg`，`entity_data` 放置时召唤带 `magnet_bomb_marker`、`host` 标签的隐身静音盔甲架。
- 停用部分：`effection/magent_bomb/attain.mcfunction`、`used.mcfunction` 的计时、标记、可见实体与音效全部被注释；`used.mcfunction` 只撤销进度并输出一行调试文本。
- 保留部分：`bomb_tick`、`ready`、`explode`、`kill` 仍在，但没有任何函数调用它们；`explode` 只有粒子、音效与清除标记，没有伤害结算。
- 给予函数：`datapacks/manosaba/data/props_mtiao/function/give/common/orange/magent_bomb.mcfunction`
```

## 红

### 吸血鬼之牙

游戏内标注为「主动天赋道具」。使用后对自身造成 19 点伤害。

- 使用耗时在数据包里被设成极长，实际几乎无法用完。
- 物品冷却 120 s。
- 主手攻击伤害 +1、交互距离 -1。
- 物品初始已磨损 99 点，上限 100，使用后磨损再加 1 点。
- 游戏内说明为「受到19点伤害，该道具将转换为诡血结晶」。转换判定要求磨损为 0，使用前后都达不到，正常使用不会转换成「诡血结晶」。
- 道具包内另有一份同名定义，游戏内标注为「独特主动钝拙近战」，词条为 2.0 攻击、3.0 攻速、3.0 攻击距离，说明为「该道具获取渠道已被优化，无法正常获取使用」，数据包里没有发放它的途径。
- 获取途径：当前地图没有查到发放途径。
- 旧版角色特性「血族亲信」已在 beta2.5.0 暂时移除，当前没有途径获得。

```dev
- 实际发放：`datapacks/manosaba/data/talent/function/effection/4_addition_vampire/give.mcfunction`，`custom_data` 为 `{sharp:1b,vampire:1}`，攻击伤害 +1、交互距离 -1、攻击速度 +0，`consume_seconds` 为 1000000000，`use_cooldown` 120 s。
- 使用：进度 `props_mtiao:vampire_using`（`using_item`，要求 `custom_data` 含 `sharp:1b`）触发 `effection/vampire/hurt`，对自身造成 19 点 `indirect_magic` 伤害并把耐久加 1。
- 转换：`hurt` 与 `function/break_test.mcfunction` 都要求 `damage=0` 才调用 `break_give/vampire`，而物品初始 `damage` 为 99（上限 100）。
- 未被调用的定义：`datapacks/manosaba/data/props_mtiao/function/give/unique/vampire/vampire.mcfunction`，`custom_data` 只有 `vampire:1`，因此也匹配不到 `vampire_using` 进度。
```

### 诡血结晶

游戏内标注为「独特主动道具」。使用后最大生命值变为 1，并获得伤害吸收。

普通形态：

- 最大生命值变为 1，获得伤害吸收 III。
- 游戏内说明为 3 分钟后恢复，数据包计时为 3600 s。

天赋「血族亲信」专属形态：

- 游戏内标注为「主动天赋道具」。
- 伤害吸收为 VII。
- 游戏内说明为 6 分钟后恢复，数据包计时为 7200 s。

两种形态共用的规则：

- 使用耗时 1.5 s。
- 计时期间每秒获得生命恢复 II 与抗性提升 I。游戏内说明为生命恢复 III 与抗性提升 II。
- 计时结束后最大生命值恢复到 20，伤害吸收被清除。
- 处于血族状态时受到火焰伤害会额外受 2 点伤害。
- 使用后主手换成线索物品「血族须知」。
- 获取途径：只能由吸血鬼之牙转换获得，而正常使用吸血鬼之牙时转换条件对不上，实际拿不到这件道具。

```dev
- 发放：`break_give/vampire.mcfunction` 调用 `give/unique/vampire/blood_crystallization`，按 `TalentSort` 是否为 4 给出两套 lore。
- 使用：进度 `props_mtiao:blood_crystallization` 触发 `effection/vampire/crystallization`，添加 `vampire` 标签，把最大生命值基础值设为 1，给予无限时长伤害吸收（amplifier 2，天赋 4 时 amplifier 6），并把 `vampire` 积分项设为 3600（天赋 4 时 7200）。
- 计时：`vampire_tick` 每秒把 `vampire` 减 1，给予无限时长抗性提升（amplifier 0）与生命恢复（amplifier 1）；减到 1 时 `health` 把最大生命值恢复为 20、清除伤害吸收并停止循环。
- 怕火：进度 `props_mtiao:vampire_fire`（`entity_hurt_player`，伤害类型 `minecraft:is_fire` 且非投射物，玩家带 `vampire` 标签）触发 `fire`，追加 2 点 `damage:extra_damage`。
- 线索：`crystallization` 把主手换成线索物品「血族须知」。
- 给予函数：`datapacks/manosaba/data/props_mtiao/function/give/unique/vampire/blood_crystallization.mcfunction`
```
