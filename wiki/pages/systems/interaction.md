# 交互点

交互点是地图里可以调查或右键触发的固定设施。多数交互点用放大镜对准触发，少数直接用右键操作。

## 交互点的种类

| 种类 | 怎么触发 | 作用 |
|---|---|---|
| 物资点（随机物资车） | 右键矿车后保持对准 | 逐件搜索并解锁物资 |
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

- 新版物资点不再是固定在房间家具上的盔甲架。每个刷新点由一辆头顶「⍰ 随机物资点 ⍰」的玩家头颅外观矿车表示，**右键矿车**开始搜索；用放大镜对准长按右键仍主要用于调查普通交互点。
- 右键后须保持视线朝着这辆车；搜索会逐件显示占位图标、倒计时并在最后变色提示，随后把真实物品解锁到车内。每件耗时取决于该物品名称颜色，从约 0.6 秒到 7.2 秒不等；转开视角会停止本人记录，重新右键可继续。
- 物资车每 30 秒尝试补充，单次数量随在线存活人数变化；每车普通模式 2～4 件、模拟模式 6～8 件。物品按两张 27 格加权表逐件独立抽取，不再使用旧版逐房间家具列表、三档点数或旧物品池编号。
- 刷新位置标在房间里，右键目标的车而不是脚下的刷新标记；未完成的车不会自动回收。完整规则、概率、搜索时长见[物资点](supplies.md)。

```dev
- 新模块位于 `supplies:function/supply_frame/searching_chest/`。触发仍是 `player_interacted_with_entity`：`supplies:advancement/interaction_with_minecart.json` 只匹配 `type=chest_minecart` 且 `Tags` 含 `unfinish` 的实体，奖励 `monitor/click/start`。
- 世界里的刷新标记是仅带 `chest_spawner` 的隐形盔甲架；`summon_chest/init` 在其位置生成 `chest_minecart` 并 `ride @s mount`，外观 `DisplayState:player_head`、`Silent:true`、`Invulnerable:true`、自定义名渐变橙色「⍰ 随机物资点 ⍰」。
- 旧页的 `supply` 房间标签、`surveyenable`、`supply_reward` 与 12 种具名家具物资点均不再是新版入口；`interaction/markdown.md` 的 `rscP` 等标识在函数中也未引用。保留的旧 `chest/container_reset` 只作旧容器清理。
```

## 快捷功能键（快捷栏第 9 格）

游戏过程中，快捷栏最右侧的第 9 格是统一的**功能键**：外观按当前模式变化，物品名称统一为功能键类型；**把这一格的物品丢出去**即可切换到下一个可用功能。切换时有切石机选择音效，新按钮会立即补回同一格。

| 内部序号 | 功能 | 图标外观 | 右键/持有作用 | 何时可切到 |
|---:|---|---|---|---|
| 0 | 放大镜（搜查） | 金色放大镜 | 对准普通可交互点长按右键调查；道具卡住时蹲下使用 | 始终可用；每局开始默认此项 |
| 1 | 地图 | 铁锭外观的地图功能键 | 打开地图 | 始终可用 |
| 2 | 跳过投票 | 铁锭／煤外观的跳过键 | 赞成时投跳过票；已投时显示取消跳过 | 仅当日流程允许跳过投票时；已投票时自动变为取消跳过 |
| 3 | 个人档案 | 煤外观的档案键 | 右键打开个人档案 | 仅审判阶段可用 |
| 4 | 发言 | 煤外观的发言键 | 发言 | 仅发言阶段可用 |
| 5 | 打断 | 煤外观的打断键 | 打断他人发言 | 仅可打断阶段可用 |
| 6 | 回绕 | — | 序号 6 只作循环边界，自动回到 0 | — |

- 轮换顺序为 0 → 1 → 2 → 3 → 4 → 5 → 0；不可用的功能会被自动跳过。例如不能跳过时从地图直接到档案；非审判阶段跳过档案到发言；发言与打断互斥，只有一个会出现。
- 系统也会直接切换：审判开始会把玩家切到个人档案，审判结束切回放大镜；发言或打断开放时分别切到对应功能，发言结束后回到档案。因此实际看到哪一项以当前流程为准。
- 所有功能键都占快捷栏第 9 格，不会另占地图格或跳过格。丢出的是这一格的按钮；系统会清理附近落地的功能键并补发新按钮。该按钮是特殊功能道具，不是普通可自由丢弃的物资。

```dev
- 快捷栏槽位 `hotbar.8`；物品组件 `item_name="hotbar_function_button"`、`custom_data={noDrop:1b}`。放大镜本体为 coal + `item_model="manosaba:magnify"`，名称里写有「(丢出切换功能)」。地图/跳过/档案等也是 coal 或 iron_ingot + `item_name=hotbar_function_button`，由 `interactive_props/give/` 与 `interactive_props/regive/` 重发。
- 切换入口：`framework/players/inventory/slot_limit/item_test.mcfunction` 第131行：对 `@a[tag=slot_testing]`，若附近存在 `@e[type=item,predicate=manosaba:is_function_button,limit=1]`，调用 `framework/players/inventory/inv_hotbar_function/hotbar_function_switch`。谓词 `manosaba:is_function_button` 检查 `Item.components."minecraft:item_name" == "hotbar_function_button"`；所以丢出按钮即触发。随后 `item_kill` 清掉落。
- `hotbar_function_switch`：先播放 `ui.stonecutter.select_recipe`；`unless function_switch matches 6` 加 1；然后四道跳过条件：到2时若 `manosaba:data canSkip` 不为1再加1；到3时若 `judge_start` 不为1加1；到4时若 `canSpeech` 不为1加1；到5时若 `canSpeech` 不为2加1。到6则置0。再按最终值调用 give/regive：0→magnify；1→map；2→skip（若 `skip_vote=1` 则 unskip）；3→profile；4→speech；5→interrupt。
- 初始与强制切换：`game/game_start` 把 ready 玩家 `function_switch=0`；`tribunal_start`→3，`tribunal_end`→0，`execution_start`→0；`interactive_props/effection/enable_speech`→4、`enable_interrupt`→5、`disable_speech`→3。`game_progress_1s` 对未赋值者补0。
- `give/magnify` 使用 `coal[item_model="manosaba:magnify", item_name="hotbar_function_button", custom_data={"noDrop":1b}, consumable={animation:bow,consume_seconds:1.3,...}, !max_stack_size]`；名称固定「◈ 放大镜◈ (丢出切换功能)」，lore 写长按右键调查及蹲下使用。
```

## 取餐点

食堂与会客厅各有一个取餐点，空手右键即可领取：

| 取餐点 | 所在房间 | 触发 | 结果 |
|---|---|---|---|
| 餐厅取餐点 | 食堂 | 空手右键 | 主手获得「不可名状的糊状物」 |
| 会客厅取餐点 | 会客厅 | 空手右键 | 同上 |

- 「不可名状的糊状物」是迷之炖菜，营养 6、饱和度 8。
- 食用后获得 6 秒反胃，魔女化上升。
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
