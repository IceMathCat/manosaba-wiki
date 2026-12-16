# 道具包：Xlan

本包有四件道具：橙色两件、绿色一件、紫色一件。锚迹星盘与脉冲型魔因干扰器来自物资点和任务奖励；拖把与少女的日记? 没有查到正常发放途径。包内没有合成表。

<!-- filter: 稀有度 -->
| 名称 | 稀有度 | 效果摘要 |
|---|---|---|
| [锚迹星盘](#锚迹星盘) | 橙 | 查询一名玩家的近两次地点，生成线索「星盘碎片」 |
| [脉冲型魔因干扰器](#脉冲型魔因干扰器) | 橙 | 投掷物，引爆后令 5 格内杀意魔女生命上限减半 15 s |
| [拖把](#拖把) | 绿 | 清除 1.5 格内的血迹展示实体 |
| [少女的日记?](#少女的日记) | 紫 | 首次使用绑定主人，当前没有可读内容 |

## 橙

### 锚迹星盘

使用后列出在线玩家，选择一人即可获取其最近两次到达地点的线索物品「星盘碎片」。

- 使用耗时 1 s，使用后即消耗。
- 点击聊天栏中的「[查询]」选择目标；选定前可反复打开，物品不会消失。
- 只能查询有编号的玩家。目标没有地点记录时显示「无记录」。
- 会显示目标玩家名，以及「上一次地点 → 最近地点」两段地点名；地点表共 20 项，包括玄关大厅、会客厅、女厕、中庭、杂物处、医务室、淋浴房、食堂、后厨、接客室、二楼大厅、二楼客厅、娱乐室、诺亚的画室、监牢、焚烧炉、惩罚室、图书馆、展览厅、客房。
- 消耗后赠送一个线索物品「星盘碎片」：本体为矮草，外观为唱片碎片，属于可调查线索，说明写着目标与两次地点。
- 获取途径：物资点（图书馆·稀有、娱乐室·稀有）；任务奖励（探索 6「阅读时光」，仅预备魔女；探索 10「欢隅逸趣」，仅杀意魔女）。

```dev
- 使用：进度 `props_xlan:compass` 触发 `props_xlan:asks/common/compass`，先设置 `compassChoose=0`、加 `compassWaiting` 标签并使 trigger 可用，再由 `effection/common/compass/choose` 列出玩家；点击后由 `props_tick` 轮询 `compassChoose` 并调用 `cast`。
- 地点记录：`props_xlan:function/props_tick.mcfunction` 每 tick 把 `@s location` 的绝对值存入 `compassLoc`；与 `location_last` 不同时把旧值移入 `location_prev`，再更新 `location_last`。`location` 积分项由主框架维护。
- 查询：`cast` 调 `params_get` 取目标名字与 `location_prev`、`location_last`，`build_lore` 用 `xlan:area_names` 的 20 个地点名拼 lore，`give_evidence` 用宏生成「星盘碎片」。
- 积分项：`compassChoose`（trigger）、`location_last`、`location_prev`、`compassLoc`；重置写在 `props_xlan:props_reset`。
- 给予函数：`datapacks/manosaba/data/props_xlan/function/give/common/gold/compass.mcfunction`
```

### 脉冲型魔因干扰器

投掷物。碰撞后引爆，使半径 5 格内的杀意魔女生命上限降低一半，持续 15 秒。

- 一次性投掷物，堆叠上限 1。
- 只影响杀意魔女；范围内的其他身份不受影响。
- 生命上限按 50% 乘算削减；15 s 后自动移除修饰器并提示「不适感消失了」。
- 物品说明写 15 s，飞行展示实体的 lore 误写 30 s；实现是 300 tick（15 s）。
- 获取途径：物资点（大厅桌面·稀有）；任务奖励（探索 12「午间小憩-4」，预备魔女、杀意魔女）。

```dev
- 使用：进度 `props_xlan:interferer_majo` 触发 `asks/common/interferer_majo` → `effection/common/interferer_majo/interferer_majo`。
- 投掷：在视线前方 1 格放 marker 计算方向向量，生成 `interferer_majo_arrow` 箭矢（`damage:0`、`pickup:0`、无音效）并骑乘展示物品；每 tick 的 `interferer_majo_loop` 推进，`interferer_majo_explode` 在碰撞时对 5 格内 `role=4,ready=1,dead=0` 的玩家调用 `interferer_majo_eff`。
- 效果：`attribute @s max_health modifier add props_xlan:interferer_majo -0.5 add_multiplied_total`，`interfererMajoT=300`；`interferer_majo_minus` 每秒减 20，归零时移除修饰器。
- 积分项：`interfererMajoT`、`hdg_x`、`hdg_y`、`hdg_z`；`props_reset` 会清积分项、修饰器、残留箭与展示实体。
- 给予函数：`datapacks/manosaba/data/props_xlan/function/give/common/gold/interferer_majo.mcfunction`
```

## 绿

### 拖把

使用后清扫附近 1.5 格内的血迹。

- 使用耗时 1 s，最多堆叠 1。
- 只清除 1.5 格内带血迹标记的方块展示实体。
- 物品定义了 8 点耐久，但当前没有扣耐久或损坏逻辑，使用不会消耗。
- 获取途径：当前地图的物资点、万圣惊魂夜物资点与任务奖励里都没有查到发放途径。

```dev
- 使用：进度 `props_xlan:mop` 触发 `asks/common/mop` → `effection/common/mop`：`execute at @s run kill @e[type=minecraft:block_display,tag=blood,distance=..1.5]`。
- 给予函数：`datapacks/manosaba/data/props_xlan/function/give/common/green/mop.mcfunction`
```

## 紫

### 少女的日记?

一本记录少女过往的日记；第一次打开时以使用者为主人，其他玩家打不开。

- 物品冷却 5 s，使用后会在 1 刻后归还，不会真正消耗。
- 只有存活且处于对局中的玩家可以使用；其他情况静默返回。
- 第一个打开它的玩家成为主人；主人以外的人使用提示「你并没有力气打开它...」。
- 当前没有可读的日记文本，也没有线索产出；阅读内容待补充。
- 获取途径：当前地图的物资点、万圣惊魂夜物资点与任务奖励里都没有查到发放途径。

```dev
- 使用：进度 `props_xlan:diary` 触发 `asks/common/diary`；先加 `diary_return` 并调度 `regive/common/diary` 1 刻后重发，再检查 `ready=1,dead=0,Playing=1`、绑定主人，最后调用 `effection/common/diary/read`（现为 `say 1`）。
- 积分项：`diary_owner`（dummy，`#bound` 虚拟玩家也存一份）；`props_reset` 会 `scoreboard players reset * diary_owner`，即主人绑定随全局重置清空。
- 给予函数：`datapacks/manosaba/data/props_xlan/function/give/common/purple/diary.mcfunction`
```
