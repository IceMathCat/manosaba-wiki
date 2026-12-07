# 交互点

交互点是地图里可以调查或右键触发的固定设施。多数交互点用放大镜对准触发，少数直接用右键操作。

## 交互点的种类

| 种类 | 怎么触发 | 作用 |
|---|---|---|
| 物资点 | 放大镜对准 | 搜出一件随机物资 |
| 取餐点 | 空手右键 | 领一份食物 |
| 交通点（两扇门） | 手持螺丝刀右键 | 开合垃圾滑槽门 |
| 椅子 | 右键 | 坐下 |
| 遗体 | 空手蹲下右键 | 抱起或放下遗体 |
| 设置面板 | 右键按钮 | 调整对局设置 |

```dev
`interaction/markdown.md` 记录的标识：

| 标识 | 类型 | 含义 |
|---|---|---|
| `itPoint` | tag | 交互点辨识标签 |
| `isAct` | dummy（布尔） | 该交互点是否消耗行动点数 |
| `type` | dummy | 交互点类型，1 为 common（通用） |
| `rscP` | tag | 物资点 |
| `foodP` | tag | 取餐点 |
| `transP` | tag | 交通点，另有 `inner`、`outer` 两个方向标签 |
| `specP` | tag | 特殊交互点 |

- 在当前数据包函数中，`itPoint`、`rscP`、`transP`、`specP`、`isAct` 均未被引用；行动点数机制在源码中未实现。
- 实际生效的判定使用下列标签与数据：`supply` 加 `surveyenable`（物资点）、`foodP`（取餐点）、`chair`（椅子）、`Corpse`（遗体）、`settings`（设置面板），以及 `data:{"manosaba:door_num":1/2}`（两扇门）。
```

## 物资点

- 物资点是房间里可以搜出道具的点，用放大镜对准后随机给出一件物资，之后该点失效。
- 各个房间的物资点数量、刷新节奏与物品档次见[物资点](supplies.md)。
- 常见外形有 12 种：卫生工具、通常书柜、通常储物柜、通常桌面、药品柜、奢侈品架、更衣柜(浴室)、壁炉、接客室桌面、图书馆桌面、娱乐室桌面、医务室桌面。这 12 种名称分别对应哪个房间，资料里没有写清。

```dev
- 物资点是盔甲架实体，标签为 `supply` 加房间标签，`surveyenable=1` 表示当前可取。用放大镜对准后由 `supplies:supply_frame/supply_reward` 给出一件随机物资，随后 `surveyenable` 置 0。
- 房间标签同时决定物资池的索引（`posZ` 1000 至 1011）。

| 房间标签 | 所在房间 | 物资池索引 |
|---|---|---|
| `dining_table` | 食堂 | 1000 |
| `storage_room` | 杂物处 | 1001 |
| `outside` | 室外 | 1002 |
| `atrium` | 中庭 | 1003 |
| `shower_room` | 淋浴房 | 1004 |
| `libaray` | 图书馆 | 1005 |
| `play_room` | 娱乐室 | 1006 |
| `lobby_table` | 大厅 | 1007 |
| `burn_room` | 焚烧炉 | 1008 |
| `noah_studio` | 诺亚的画室 | 1009 |
| `infirmary` | 医务室 | 1010 |
| `museum` | 展览厅 | 1011 |

- `interaction/markdown.md` 另列出上述 12 种具名物资点，标签记为 `rscP`。该标签在函数中未出现，与房间标签的对应关系待确认；房间一列按标签名推断，实体实际位置以世界数据为准。
```

## 取餐点

食堂与会客厅各有一个取餐点，空手右键即可领取：

| 取餐点 | 所在房间 | 触发 | 结果 |
|---|---|---|---|
| 餐厅取餐点 | 食堂 | 空手右键 | 主手获得「不可名状的糊状物」 |
| 会客厅取餐点 | 会客厅 | 空手右键 | 同上 |

- 「不可名状的糊状物」是迷之炖菜，营养 6、饱和度 8。
- 食用后获得 6 秒反胃，意志力下降。
- 手里拿着东西右键取餐点，会提示要空手右键。

```dev
- 取餐点为 `interaction` 实体，标签 `foodP`，由 `manosaba:interaction/food/food_summon` 在脚下对齐半格处生成；空手右键触发 `manosaba:interaction/food/interaction`。
- 食用时进度 `manosaba:stew` 调用 `stew_effect`：获得 6 s 反胃，`dwitchProg` 加 2。
```

## 交通点

设计文档里列了三种交通点：焚烧炉、浴室、诺亚的画室。游戏里只有两扇门。

| 门 | 坐标 | 怎么用 |
|---|---|---|
| 诺亚的画室门 | 481 18 428 与 481 18 429 | 手持螺丝刀右键开合；开门后下蹲右键会被传送到 481 18 429 |
| 浴室门 | 539 6 460 至 539 6 462 | 手持螺丝刀右键开合 |
| 焚烧炉 | 待确认 | 游戏里没有对应的门 |

- 没拿螺丝刀右键，会提示「垃圾滑槽门被螺丝固定着，无法打开」。
- 开门时门内的方块会被替换为空气，门上方铺一层磨制安山岩；关门时反过来。
- 每次重置时门会重新生成并置于关闭状态。

```dev
- 门以 `interaction` 实体承载，按 `data:{"manosaba:door_num"}` 区分；`door_reset` 在重置时重新生成。
- `door_num` 1 为 481 18 428 与 481 18 429 两格，高 2、宽 1.1；`door_num` 2 为 539 6 460 至 539 6 462 三格，高 3、宽 1.1。
- 螺丝刀为 `trial_key` 带 `custom_data={screwdriver:1}`。
- 开门后的传送由 `manosaba:interaction/door/noah_studio/interaction.mcfunction` 完成。
```

## 特殊交互点

### 椅子

- 娱乐室等处的椅子可以直接右键坐下。

```dev
- `chair_summon` 在半格对齐的位置生成 `scale` 0.5 的盔甲架，标签 `chair`。
- `chair_place` 每 2 刻把落地的 `chair` 盔甲架换成 `interaction` 实体（`height` 0.1、`width` 1.1，标签 `chair`）。
- 右键椅子触发进度 `manosaba:interaction/chair`，调用 `chair/interaction` 让玩家坐上该 `interaction` 实体。
```

### 遗体

- 空手蹲下右键遗体，把遗体抱起；再蹲下右键放下。
- 没蹲下时右键会提示要蹲下才能抱起，并提示调查遗体要先用放大镜指向别处。

```dev
- 尸体上附带标签 `Corpse` 的 `interaction` 实体。
- 空手蹲下右键触发 `manosaba:interaction/corpse`：抱起时加 `carrying` 标签、重力置 0；放下时重力还原 0.08。
```

### 设置面板

设置区在 -12 -8 -160 一带，有一块文字展示与若干按钮：

| 控件 | 作用 |
|---|---|
| 共犯数量 加、减 | 调整每局的共犯数量，默认 9，上限 9 |
| 共犯数量锁定 | 只有管理员能切换；锁定后不能再调整 |
| 重置游戏 | 场上有存活玩家时提示游戏正在进行中无法重置；否则重置游戏 |
| 游戏模式 | 显示「囚庭演定」 |
| 越狱进度加成 加、减 | 每次加 3，上限 15（即 15%） |
| 越狱进度加成锁定 | 锁定后不能再调整 |

```dev
- `manosaba:interaction/settings/settings_frame/init` 在 -13 -8 -161 至 -2 -9 -161 一带生成文字展示与 `interaction` 实体，标签 `settings`。
- 按钮标签：`add_acommplice`、`remove_acommplice`、`acommplice_num_lock`（仅 `isAdmin=1` 可切换）、`reset_button`、`add_exitprog`、`remove_exitprog`、`exitprog_lock`。
- 共犯数量写入 `manosaba:data` 的 `accomplice_per_player`；越狱进度加成写入 `manosaba:data` 的 `exit_addition`。
- 重置按钮调用 `manosaba:debug/reload` 与 `manosaba:debug/minigame_reload`。

文件位置：

- 标识与设计说明：`datapacks/manosaba/data/manosaba/function/interaction/markdown.md`
- 交互点函数：`datapacks/manosaba/data/manosaba/function/interaction/`
- 交互进度：`datapacks/manosaba/data/manosaba/advancement/interaction/`
- 物资点：`datapacks/manosaba/data/supplies/function/`
```
