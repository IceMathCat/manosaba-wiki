# 道具包：Songbing

本包有 16 件道具，稀有度从白到红。6 件能从物资点拿到，5 件出现在任务奖励里；画笔原由旧版角色特性「色彩大师」发放，该特性已在 beta2.5.0 暂时停用，当前拿不到。另有 8 件在物资点和任务奖励里都没有同名来源：红色颜料、吸盘、荧尘、一截绳子、轻便长枪、画家的调色盘、冈格尼尔(家用版)、「臻冰」。本快照中本包已没有生效的合成配方：东方宗师(关)的旧配方已停用，冈格尼尔的配方文件也不会加载。任务奖励里“仅××”的身份按任务提示的随机数上限写；任务提示有一半概率改用通用提示，这时共犯能多取一格、魔女能取到第 13 至 17 格，见[任务系统](../../gameplay/tasks.md)。

<!-- filter: 稀有度 -->
| 名称 | 稀有度 | 效果摘要 |
|---|---|---|
| [戒指](#戒指) | 白 | 立刻恢复 1 点生命值 |
| [红色颜料](#红色颜料) | 绿 | 画家使用存入调色盘，无其他效果 |
| [黄色颜料](#黄色颜料) | 绿 | 使最近的存活玩家发光 30 s |
| [九字真言](#九字真言) | 绿 | 30 s 速度 II，攻击或受伤时提前结束 |
| [蓝色颜料](#蓝色颜料) | 绿 | 自身获得 60 s 伤害吸收 I |
| [三略](#三略) | 绿 | 30 s 跳跃提升 III，攻击或受伤时提前结束 |
| [吸盘](#吸盘) | 绿 | 投出后把使用者传送到落点 |
| [荧尘](#荧尘) | 绿 | 5 格内其他玩家发光 3 s |
| [紫色颜料](#紫色颜料) | 绿 | 发射颜料子弹，命中造成失明与缓慢 |
| [一截绳子](#一截绳子) | 绿 | 冈格尼尔的合成材料 |
| [轻便长枪](#轻便长枪) | 蓝 | 攻击伤害 +4、交互距离 +1，耐久 10 |
| [东方宗师(关)](#东方宗师) | 紫 | 开启并获得 15 s 速度、跳跃、伤害吸收 |
| [东方宗师(开)](#东方宗师) | 紫 | 关闭并清除增益 |
| [画笔](#画笔) | 紫 | 按调色盘当前颜色施放对应法术 |
| [画家的调色盘](#画家的调色盘) | 紫 | 修改画笔当前绘制的颜色 |
| [冈格尼尔(家用版)](#冈格尼尔%28家用版%29) | 紫 | 消耗 1 耐久传送至投掷物落点 |
| [「臻冰」](#「臻冰」) | 红 | 定身 5 格内最近的目标 5 s |

## 白

### 戒指

游戏内标注为「主动药物」。使用后立刻恢复 1 点生命值。

- 使用后即消耗。
- 实际效果是 1.2 s 的生命恢复 III，不显示粒子与图标。
- 获取途径：物资点（娱乐室·普通）；任务奖励（探索 10「欢隅逸趣」、探索 15「午间小憩-6」，仅预备魔女）。

```dev
- 物品的 `consumable.on_consume_effects` 给予 `regeneration` 24 tick（amplifier 2），`show_particles` 与 `show_icon` 为 false。
- 给予函数：`datapacks/manosaba/data/props_songbing/function/give/common/white/ring.mcfunction`
```

## 绿

### 红色颜料

游戏内标注为「magic props」。使用后消耗，红色颜料存入调色盘。

- 只有天赋「色彩大师」持有者使用时会存入调色盘，其他人使用没有效果。
- 游戏内说明为「使用时消耗，可以将颜料涂抹在最近的人身上令其短暂发光」，数据包里没有对应的发光效果。
- 游戏内说明写的是天赋「笔绘丹青」，与实际的天赋名不一致。
- 物品冷却 1 s，最大堆叠 1。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 使用：进度 `props_songbing:red_dye_use` 触发 `effection/highlight/dye_red`，只在 `painter_talent` 为 1 时把 `red_dye_count` 加 1。
- 给予函数：`datapacks/manosaba/data/props_songbing/function/give/common/green/dye/red_dye.mcfunction`
```

### 黄色颜料

使距离自身最近的存活玩家发光。

- 没有天赋「色彩大师」时：最近的存活玩家获得 30 s 发光。
- 拥有天赋「色彩大师」时：使用改为存入调色盘，不产生发光。
- 物品冷却 1 s，最大堆叠 4。
- 获取途径：当前地图里没有查到发放途径。旧页所列的物资点与任务奖励未出现在 beta2.5.0 实抽表中。

```dev
- 使用：进度 `props_songbing:yellow_dye_use` 触发 `effection/highlight/dye_yellow`；`TalentSort` 不是 10 时对最近的 `dead=0` 实体给予 30 s 发光（amplifier 0），是 10 时把 `yellow_dye_count` 加 1。
- 给予函数：`datapacks/manosaba/data/props_songbing/function/give/common/green/dye/yellow_dye.mcfunction`
```

### 九字真言

使用后获得 30 秒速度 II。

- 使用耗时 1 s。
- 攻击命中或受到伤害时速度效果立即消失。
- 游戏内说明为「可合成：东方宗师(1/3)」，但数据包里没有以它为材料的配方。
- 获取途径：物资点（图书馆·普通（100 级时全池））；任务奖励（探索 6「阅读时光」）。

```dev
- 使用：进度 `props_songbing:nine` 触发 `effection/nine/nine`，给予 30 s 速度（amplifier 1）并添加 `nine` 标签。
- 清除：进度 `props_songbing:nine_attack`、`props_songbing:nine_hurt` 触发 `nine_check`，清除速度并移除标签。
- 给予函数：`datapacks/manosaba/data/props_songbing/function/give/common/green/nine.mcfunction`
```

### 蓝色颜料

暂时给予自身少量伤害吸收效果。

- 没有天赋「色彩大师」时：自身获得 60 s 伤害吸收 I。
- 拥有天赋「色彩大师」时：使用改为存入调色盘。
- 物品冷却 1 s，最大堆叠 4。
- 获取途径：当前地图里没有查到发放途径。旧页所列的物资点与任务奖励未出现在 beta2.5.0 实抽表中。

```dev
- 使用：进度 `props_songbing:blue_dye_use` 触发 `effection/highlight/dye_blue`；`TalentSort` 不是 10 时给予 60 s 伤害吸收（amplifier 0），是 10 时把 `blue_dye_count` 加 1。
- 给予函数：`datapacks/manosaba/data/props_songbing/function/give/common/green/dye/blue_dye.mcfunction`
```

### 三略

使用后获得 30 秒跳跃提升 III。

- 攻击命中或受到伤害时效果立即消失。
- 游戏内说明为「可合成：东方宗师(1/3)」，但数据包里没有以它为材料的配方。
- 获取途径：物资点（展览室·普通）。

```dev
- 使用：进度 `props_songbing:three` 触发 `effection/three/three`，给予 30 s 跳跃提升（amplifier 2）并添加 `three` 标签。
- 清除：进度 `props_songbing:three_attack`、`props_songbing:three_hurt` 触发 `three_check`。
- 给予函数：`datapacks/manosaba/data/props_songbing/function/give/common/green/three.mcfunction`
```

### 吸盘

游戏内标注为「tool」。投出后把使用者传送到落点。

- 使用耗时 1 s，沿准星方向投出。
- 落地时把使用者传送到落点。
- 使用后物品不会回来。
- 游戏内说明为「“冈格尼尔”(1/3)」，但冈格尼尔的配方文件没有 .json 扩展名，不会生效。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 投掷：进度 `props_songbing:sucker` 触发 `effection/sucker/summon_tp`，给使用者添加 `suckerthrow` 标签并召唤载有雪球的 `sucker_carrier` 盔甲架。
- 落地：`onground` 每 tick 检测 `OnGround`，落地后 `on_landing` 把带 `suckerthrow` 标签的玩家传送到落点并清除盔甲架。
- 表现：落地时播放鸡蛋音效与云粒子。
- 给予函数：`datapacks/manosaba/data/props_songbing/function/give/common/green/sucker.mcfunction`
```

### 荧尘

游戏内标注为「magic props」。使用后使 5 格内的其他玩家发光 3 秒。

- 使用耗时 0.5 s。
- 只影响其他玩家，自己身上的发光效果会被清除。
- 使用后物品消耗。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 使用：进度 `props_songbing:lightdust` 触发 `effection/lightdust`，对 0.1 至 5 格内的玩家给予 3 s 发光（amplifier 0），并清除使用者自身的发光。
- 表现：使用位置播放附魔粒子，并向 5 格内玩家与使用者播放火焰熄灭音效。
- 给予函数：`datapacks/manosaba/data/props_songbing/function/give/common/green/lightdust.mcfunction`
```

### 紫色颜料

发射一枚颜料子弹，对命中的玩家造成减速和致盲。

- 没有天赋「色彩大师」时：沿视线逐格推进，1 至 2 格内的玩家获得 5 s 失明与 5 s 缓慢。
- 拥有天赋「色彩大师」时：使用改为存入调色盘。
- 物品冷却 1 s，最大堆叠 4。
- 获取途径：当前地图里没有查到发放途径。旧页所列的物资点与任务奖励未出现在 beta2.5.0 实抽表中。

```dev
- 使用：进度 `props_songbing:purple_dye_use` 触发 `effection/highlight/dye_purple`；`TalentSort` 为 10 时把 `purple_dye_count` 加 1，否则调用 `purple`、`purple_shoot`。
- 子弹：`purple_shoot` 沿视线每前进 1 格（前方为空气时继续）对 1 至 2 格内的非射手玩家给予 5 s 失明（amplifier 1）与 5 s 缓慢（amplifier 0）。
- 给予函数：`datapacks/manosaba/data/props_songbing/function/give/common/green/dye/purple_dye.mcfunction`
```

### 一截绳子

游戏内标注为「tool」。冈格尼尔的合成材料之一。

- 最大堆叠 16，没有主动效果。
- 游戏内说明为「“冈格尼尔”(1/3)」，但冈格尼尔的配方文件没有 .json 扩展名，不会生效。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 物品本体 `minecraft:string`，没有使用函数。
- 未加载的配方：`datapacks/manosaba/data/props_songbing/recipe/gungnir`
- 给予函数：`datapacks/manosaba/data/props_songbing/function/give/common/green/twine.mcfunction`
```

## 蓝

### 轻便长枪

游戏内标注为「weapon」。以牺牲杀伤力为代价的轻量长枪。

- 主手攻击伤害 +4、实体交互距离 +1。
- 耐久 10 点，每次攻击损耗 1 点。
- **当前版本未生效**：原设计损坏后替换为线索物品「废弃长枪」，但损坏替换调用已停用，该替换不会发生。
- 游戏内说明为「“冈格尼尔”(1/3)」，但冈格尼尔的配方文件没有 .json 扩展名，不会生效。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 属性修饰：主手攻击伤害 +4、实体交互距离 +1；`max_damage` 10，`custom_data` 为 `sharp:1b`。
- 损坏替换已停用：`function/break_test.mcfunction:5` 在 `damage=9` 时调用 `break_give/pike_break` 的整行被 `#` 注释；全包检索 `pike_break` 只命中这一行注释和函数定义，不再触发损坏替换。
- 给予函数：`datapacks/manosaba/data/props_songbing/function/give/common/blue/pike.mcfunction`
```

## 紫

### 东方宗师

开启后获得 15 秒速度 II、跳跃提升 III 与伤害吸收 II，再次使用关闭并清除增益。

关形态「东方宗师(关)」：

- 使用耗时 1 s，切换为「东方宗师(开)」，并获得 15 s 速度 II、跳跃提升 III、伤害吸收 II。

开形态「东方宗师(开)」：

- 使用耗时 1 s，切回「东方宗师(关)」，并清除速度、跳跃提升与伤害吸收。
- **当前版本未生效**：原设计手持开形态时每秒损耗 1 点耐久，耐久上限 45、耗尽后损坏消失；但耗损轮询调用已停用，不会自动扣耐久，物品不会通过这条流程损坏消失。

两种形态共用的规则：

- 物品冷却 10 s。
- 获取途径：当前地图没有查到发放途径。旧版可由三略、孙子兵法、九字真言各 1 无序合成，但该配方已停用，见[合成表](recipes.md)。

```dev
- 切换：进度 `props_songbing:eastern_on`、`props_songbing:eastern_off`（`consume_item`，按 `item_model` 区分）触发 `asks/common/eastern_on`、`eastern_off`，再由 `regive/common/master/on`、`off` 换回物品。
- 增益：`effection/eastern/eastern_give` 给予 15 s 速度（amplifier 1）、跳跃提升（amplifier 2）、伤害吸收（amplifier 1）；`eastern_clear` 清除三种效果。
- 耐久已停用：`props_songbing:function/props_tick.mcfunction:1` 整行是 `# execute as @a run function props_songbing:regive/common/master/eastern_damage`，全包检索 `eastern_damage` 只命中这一行注释；原逻辑由 `BookTime` 与 `OrientalTime` 每 20 tick 推进 1 点，`BookDamage` 达 45 时清空物品并播放损坏音效，现均不会触发。
- 配方：`datapacks/manosaba/data/props_songbing/recipe/eastern_master.json.q`，扩展名已改为 `.q`，不被加载。
- 给予函数：`datapacks/manosaba/data/props_songbing/function/give/common/purple/eastern_master/eastern_master_off.mcfunction`、`eastern_master_on.mcfunction`
```

### 画笔

游戏内标注为「主动天赋道具」。根据调色盘当前颜色，消耗颜料施放对应法术。

- 物品冷却 10 s，使用后画笔会回到手中。
- 黄色、蓝色、紫色只有天赋「色彩大师」持有者能施放，其他人使用提示「你尝试挥动画笔，可是并没有发生任何事……」。
- 站立使用施放当前颜色的法术，下蹲使用打开调色盘菜单。
- 黄色：使 1 至 20 格内最近的玩家发光 120 s。
- 蓝色：使 3 格内玩家获得 60 s 伤害吸收 I 与 30 s 抗性提升 I。
- 紫色：沿视线逐格推进，2.5 格内玩家获得 5 s 失明、5 s 缓慢、5 s 伤害吸收 V 与 5 s 挖掘疲劳 V。
- 红色：数据包里没有技能实现，红色颜料计数为 0 时只提示「没有颜料可无从落笔啊……」。
- 数据包里三种颜色的施放条件写成「颜料数量不小于 0」。用过对应颜料后，使用画笔只会提示「没有颜料可无从落笔啊……」；从未用过对应颜料时条件不成立，法术会直接施放且不消耗颜料。
- 获取途径：当前地图没有查到发放途径。
- 旧版角色特性「色彩大师」已在 beta2.5.0 暂时移除，当前没有途径获得；下文的持有者分支是旧版资料。

```dev
- 使用：进度 `props_songbing:highlighter_use`（`consume_item`，非潜行）触发 `effection/highlight/highlighter`，按 `color_select` 为 0 黄、1 红、2 蓝、3 紫分流；`palette_use`（潜行）触发 `palette`。
- 技能：`painter_skill/yellow`、`blue`、`purple` 都先检查 `TalentSort` 是否为 10，再用 `matches 0..` 判断颜料数量，该条件对任何已存在的计数恒成立；`red` 只在 `red_dye_count` 为 0 时提示。
- 蓝色：`effect give @a[distance=..3] absorption 60 0`、`resistance 30 0`。紫色：`painter_skill/purple_shoot` 给予 5 s 失明、缓慢（amplifier 255）、伤害吸收（amplifier 4）、挖掘疲劳（amplifier 4）。
- 重新给予：`regive/common/highlighter/highlighter_mainhand.mcfunction`、`highlighter_offhand.mcfunction`
- 线索：`break_test` 中 `manosaba:used_highlighter` 的损坏判定没有对应的生成函数，`break_give/highlighter_break` 定义的「折断的画笔」不会被生成。
- 给予函数：`datapacks/manosaba/data/props_songbing/function/give/common/green/highlighter/highlighter.mcfunction`
- 天赋发放：`datapacks/manosaba/data/talent/function/effection/10_addition_painter/give.mcfunction`
```

### 画家的调色盘

游戏内标注为「主动天赋道具」。修改画笔当前绘制的颜色。

- 调色盘菜单实际由下蹲使用画笔打开，不是由这件物品触发。
- 菜单提示「选择画笔要装填的颜色……」，列出黄、蓝、紫三种颜料的份数与可选颜色，点击后设定画笔颜色。红色选项在数据包里被注释。
- 物品冷却 1 s。
- 这件物品自身没有接入使用判定，使用后消耗且不会回来。
- 发放时会把四种颜料的计数清零。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 菜单：`effection/highlight/palette` 由进度 `props_songbing:palette_use` 触发，该进度只匹配 `custom_data` 为 `highlighter` 的画笔且要求潜行；菜单用 `tellraw` 列出 `yellow_dye_count`、`blue_dye_count`、`purple_dye_count` 与 `[黄]`、`[蓝]`、`[紫]` 选项，点击后用 trigger 设定 `color_select`。
- 物品自身：没有对应的 `consume_item` 进度，`regive/common/highlighter/palette_mainhand.mcfunction` 与 `palette_offhand.mcfunction` 没有被调用。
- `palette_end` 清除的是 `highlighter` 标签，但该函数里筛选的是 `palette` 标签，实际不会清除任何标签。
- 给予函数：`datapacks/manosaba/data/props_songbing/function/give/common/green/highlighter/palette.mcfunction`
```

### 冈格尼尔(家用版)

游戏内标注为「weapon」。右键消耗 1 点耐久，把使用者传送到投掷物落点。

- 使用耗时 0.75 s，沿准星方向投出。
- 落地时把使用者传送到落点，物品带着新的耐久回到手中。
- 耐久上限 12，损坏后替换为线索物品「废弃长枪」。
- 物品冷却 10 s。
- 主手攻击伤害 +5、实体交互距离 +1.5、攻击速度 +1。
- 游戏内说明为「它能将你扔出去，就像钩锁一样」。
- 配方文件没有 .json 扩展名，不会生效。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 投掷：进度 `props_songbing:gungnir`（`consume_item`）触发 `effection/gungnir/gungnir_tp`，读取主手 `damage` 加 1，达到 12 时只播放盾牌损坏音效并返回，否则召唤载有雪球的 `gungnir_carrier` 盔甲架。
- 落地：`onground` 检测落地后 `on_landing` 传送带 `gungnirthrow` 标签的玩家，并调用 `regive/common/gungnir/gungnir` 按新的磨损值重发物品。
- 另一条路径：进度 `props_songbing:gungnir_ask` 触发 `asks/common/gungnir`，同样把 `gun_damage` 加 1 并重发物品。
- 损坏替换：`break_test` 在 `damage=11` 或 12 时调用 `break_give/gungnir_break`。
- 未加载的配方：`datapacks/manosaba/data/props_songbing/recipe/gungnir`
- 给予函数：`datapacks/manosaba/data/props_songbing/function/give/common/purple/gungnir.mcfunction`
```

## 红

### 「臻冰」

游戏内标注为「weapon/magical props」。手持使用，把 5 格内最近的目标定身 5 秒。

- 只有地图指定的一名玩家能使用，其他人使用提示「不想被冻死就离远些」。
- 非潜行使用为「极寒」，潜行使用为「永霜」，两者效果相同。
- 定身对象是 0.5 至 5 格内最近的非物品、非无敌实体：5 s 内无法移动与跳跃。
- 数据包里 5 s 后恢复跳跃的处理按标记筛选目标，而标记在 1 刻后就被清除，跳跃是否恢复待确认。
- 5 格内没有有效目标时提示「无目标」。
- 主手攻击伤害 +750、攻击速度 -1，副手攻击速度 +1，附魔锋利 255、横扫之刃 5，不可损坏。
- 物品冷却 0.5 s。
- 获取途径：当前地图里没有查到发放途径。

```dev
- 授权：`props_songbing:load` 按玩家 UUID 添加 `hielo` 标签，`effection/ice/target/judge` 检查该标签。
- 分流：谓词 `props_songbing:is_mainhand` 实际判断的是潜行状态；潜行走 `fr_main`，非潜行走 `gl_main`，两个函数内容相同。
- 效果：选中 0.5 至 5 格内最近的非物品、`Invulnerable:0b` 的实体，给予 5 s 缓慢（amplifier 255）并把跳跃力设为 0，5 s 后由 `normal` 恢复跳跃力 0.42。
- 恢复与表现：`normal` 按 `fr_target` 标签筛选目标，而 `fr_delay` 在 1 tick 后就移除了该标签，5 s 后筛不到目标；`fr_charge` 播放前奏粒子与玻璃破碎音效。
- 物品：`use_cooldown` 0.5 s（`cooldown_group: icy`），`consume_seconds` 0.05。
- 给予函数：`datapacks/manosaba/data/props_songbing/function/give/common/red/ice.mcfunction`
```
