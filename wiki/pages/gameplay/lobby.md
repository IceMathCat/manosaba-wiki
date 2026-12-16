# 大厅

玩家进入世界后所处的区域，也是准备演定、观战、参与悖演间憩与调整设置的场所。

## 位置与作用

| 项目 | 位置 |
|---|---|
| 出生点 | -7 0 -198 |
| 大厅范围 | x -49 至 14、y -10 至 19、z -226 至 -98 |
| 间憩准备间 | -20 -9 -118 |
| 设置面板 | x -13 至 -2、y -9 至 -7、z -161 至 -160 |

- 站在大厅范围里会持续获得饱和；未参演的玩家另外获得虚弱与生命恢复。
- 离开大厅范围的未参与玩家会被传送回出生点。
- 游戏进行中，已确认死亡的玩家留在大厅观战。
- 游戏未进行时，未参与的玩家留在大厅等待下一场。
- 准备、开局与结束的完整时序见[游戏流程](flow.md)。

```dev
- 坐标判定取自 `manosaba:always_run_5t`，用于施加饱和、虚弱与生命恢复，并把离开区域的玩家传送回出生点。
```

## 进入大厅

第一次进入时会被传送到出生点，屏幕出现标题「缘梦织绘 出品」与副标题「Acacia 原著」，同时获得 7 s 失明与 8 s 黑暗。属性、物品栏、状态效果、进度、队伍与魔法冷却都会重置，属性初始值见[玩家属性](attributes.md)。

```dev
- `manosaba:always_run_5t` 每 5 刻检查一次：以 -7 0 -198 为中心 100 格内、非创造模式、`isRegis` 不为 1 的玩家执行 `manosaba:player_regis`。
- 传送到 -7 0 -198、朝向 0 0；7 s 失明、8 s 黑暗，amplifier 均为 255，隐藏粒子；停止当前声音并播放经验球拾取音效；播放 `manosaba:menu`，音量 0.3。
- 标题：主标题「缘梦织绘 出品」、副标题「Acacia 原著」，30 刻淡入、200 刻停留、30 刻淡出。
- 重置调用 `manosaba:framework/reset/player_reset`：`isRegis` 置 1、出生点设为 -7 0 -198，并重置属性、物品栏、状态效果、进度、积分项、队伍与魔法冷却。
```

## 大厅道具

| 道具 | 槽位 | 作用 | 什么时候出现 |
|---|---|---|---|
| 参与演定 | 第 5 格 | 右键准备本场演定 | 游戏未进行且不在教程中 |
| 退出演定 | 第 5 格 | 右键取消准备 | 同上 |
| 开始演定 | 第 9 格 | 右键开始 15 s 倒计时 | 游戏未进行、倒计时未进行；开启管理员确认的场次需要先确认 |
| 取消演定 | 第 9 格 | 右键中止倒计时 | 倒计时进行中 |
| 观看演定 | 第 5 格 | 旁观一名已准备且存活的玩家 | 游戏进行中，且自己已确认死亡 |
| 参与间憩 | 第 8 格 | 右键加入悖演间憩并被传送到准备间 | 小游戏未进行 |
| 取消参与 | 第 8 格 | 右键退出悖演间憩并传回大厅 | 已参与且小游戏未开始 |
| 观看教程 | 第 8 格 | 右键播放教程 | 自己未就绪；若已就绪且存活则无效 |
| 设置 | 面板 | 在设置面板处调整共犯数量、越狱进度加成与重置游戏 | 见下文 |

- 参与演定与退出演定共用第 5 格，开始演定与取消演定共用第 9 格，按当前状态互相替换。
- 参与间憩与观看教程都占第 8 格，同一槽位只显示其中一个。
- 准备大厅新增了就绪状态前缀：参与演定后名字前显示绿色「已就绪」，退出后显示红色「未就绪」。
- 每个道具的使用冷却为 3 s。
- 大厅道具不能丢弃，掉到地上的会被清除。
- 冒险模式玩家的第 5 格没有书时，大厅物品栏每秒刷新一次。

```dev
- 写入：`lobby:trigger_items/lobby_inv_effect` 与 `manosaba:framework/players/inventory/inv_noplaying`。槽位按 hotbar 编号加 1 换算为第 1 至第 9 格，第 8 格对应 `hotbar.7`。
- 道具定义：`datapacks/manosaba/data/lobby/function/trigger_items/item/`；效果：`datapacks/manosaba/data/lobby/function/trigger_items/effection/`。
- 冷却组：`manosaba:ready`、`manosaba:start`、`manosaba:spect`、`manosaba:tutorial`、`minigame:ready`。
- 道具带 `noDrop` 标记，掉落的道具由 `lobby:trigger_items/item_kill` 清除。
- 刷新：`lobby:trigger_items/inv_test_progress` 每秒检查第 5 格，没有书时刷新大厅物品栏。
```

## 准备与开始

| 规则 | 内容 |
|---|---|
| 准备队列上限 | 20 人，达到上限时提示「加入失败，准备队列已满！」，并保持未准备 |
| 开始人数下限 | 4 名已准备玩家，不足时提示「至少需要四名玩家才可开始游戏！」 |
| 倒计时 | 15 s，每秒递减 |
| 名额锁定 | 剩 2 s 时本场名单锁定 |
| 开始 | 剩 1 s 时再等 1 s 进入游戏 |

倒计时期间动作栏会依次显示当前进度：

| 剩余秒数 | 动作栏文本 |
|---|---|
| 15 至 12 | 虚拟场景构建中 |
| 11 至 8 | 交互项目生成中 |
| 7 至 4 | 参演信息导入中 |
| 3 至 2 | 神经网络接入中 |
| 1 | 演定实例构建完毕 |

- 每段报数用一组音高更高的音符盒，剩 1 s 时额外播放按钮音效。
- 标题副标题每秒显示剩余秒数。
- 剩 1 s 时大厅道具会被清理。
- 使用取消演定时全体声音停止，道具换回开始演定。
- 准备与取消准备都会广播给全服，并在末尾显示当前已就绪人数与在线人数；准备为「玩家 X 将参演本场『囚庭演定』 ... [已就绪 / 在线]」，取消时改为「将不再参演」并显示剩余人数。

```dev
- 倒计时由 `lobby:game_start/minus_start` 启动，`minus_progress` 每秒运行一次。
- 剩 2 s 时把 `manosaba:data Gaming` 设为 -1；剩 1 s 时 1 s 后调用 `manosaba:game/game_start`，1 刻后调用 `lobby:trigger_items/item_kill` 清理大厅道具。
- 取消演定：停止全体声音，把道具换回开始演定，清除每秒调度，把 `#lobby:start lobby_minus` 设为 0。
- 剩余秒数同时写入标题副标题。
- 准备：`ready` 成功时把玩家加入 `ready` 队伍并写入就绪前缀，`unready` 与教程返回时加入 `unready` 队伍；前缀定义在 `manosaba:function/teamload`。
- 准备判定会先统计在线与已就绪人数，达到 `maxPlayer` 时由 `ready_fail_max` 拒绝并提示队列已满；已就绪且 `dead=0` 的玩家使用观看教程会被直接拒绝。
```

## 管理员确认

- 开启管理员确认的场次里，开始演定与取消演定会先弹出确认提示。
- 提示中的【我确认】给予管理员身份，之后需要再次使用道具才会开始或取消。

```dev
- 条件：`manosaba:data needAdmin` 为 1 且自己的 `isAdmin` 不为 1。
- 【我确认】执行 `lobby:trigger_items/effection/permission_check`，把自己的 `isAdmin` 设为 1。
```

## 设置面板

| 项目 | 取值范围 | 说明 |
|---|---|---|
| 共犯数量 | 6 至 9 | 默认 9，面板显示为「每 N 人」；分配规则见[阵营与身份](factions.md) |
| 越狱进度加成 | 0 至 15，步长 3 | 面板显示为 +0% 至 +150% |
| 重置游戏 | 无 | 重新载入游戏与悖演间憩 |
| 游戏模式 | 无 | 固定显示「囚庭演定」 |

- 共犯数量到 9 或 6 时提示「共犯数量已达到上限」或「共犯数量已达到下限」，对应的箭头变为灰色。
- 越狱进度加成到 15 或 0 时提示「越狱进度加成系数已达上限」或「越狱进度加成系数已达下限」。
- 越狱进度加成会加进每天算出的越狱进度系数，见[任务系统](tasks.md)。
- 有已准备且存活的玩家时重置会被拒绝，并提示「游戏正在进行中，无法重置」。
- 两项设置各有一个锁按钮，只有管理员能切换锁定状态；锁定时箭头无效并提示「已锁定」。

```dev
- 面板由文本展示实体与交互实体组成，随 `manosaba:interaction/interaction_reset` 重建；源码在 `datapacks/manosaba/data/manosaba/function/interaction/settings/`。
- 共犯数量存于 `manosaba:data accomplice_per_player`，默认 9，加减每次 1。
- 越狱进度加成：`tasks:task_frame/exitprog/set` 先把 `exit_factor` 设为 20，加上本项数值，再减去存活玩家数的一半。
- 重置游戏调用 `manosaba:debug/reload` 与 `manosaba:debug/minigame_reload`。
- 锁定状态由 `isAdmin` 为 1 的玩家切换。
```

## 大厅里的状态

- 游戏未进行时，全体每 5 刻获得 30 s 饱和。
- 站在大厅范围内每 5 刻获得 3 s 饱和；未参演的玩家另获 3 s 虚弱与 5 s 生命恢复。
- 已准备且已死亡的玩家每 5 刻获得 30 s 饱和。
- 游戏未进行时，处于旁观模式且不是管理员的玩家会被设回冒险模式。
- 未参与的玩家离开大厅范围会被重置并传送回出生点。大厅外还有一处不会被传送回去的区域，它的用途待确认。
- 旁观者与教程中的玩家可以用 /trigger hub 返回大厅。

```dev
- 周期判定在 `manosaba:always_run_5t.mcfunction`，饱和、虚弱与生命恢复的 amplifier 均为 255。
- 设回冒险模式的条件：旁观模式、`isAdmin` 为 0、`tutorialT` 为 0。
- 传送条件：冒险模式、`Playing` 为 0、`tutorialT` 为 0、不在 `noclib` 队伍，且离开大厅区域与豁免区域。命中时先执行 `player_reset` 再执行 `player_pos`，传送到 -7 0 -198 并朝向 -7 0 -197。
- 豁免区域：x -8 至 9、y -62 至 -45、z 85 至 102，用途待确认。
```

## 管理员身份

- 管理员身份来自开始演定与取消演定时确认提示里的【我确认】。
- 管理员可以解锁设置面板里被锁定的两项设置。
- 游戏未进行时，管理员不会被强制切回冒险模式，因此可以保持旁观。
- 创造模式的管理员能看到存活玩家的身份颜色粒子。

```dev
- `isAdmin` 只由 `lobby:trigger_items/effection/permission_check` 置 1。前提是 `manosaba:data needAdmin` 为 1，该值在 `manosaba:framework/reset/data_reset` 中初始化为 0，改为 1 的方式待确认。
- 身份颜色粒子：`manosaba:debug/see_player`，条件为创造模式、`isAdmin` 为 1、在 `noclib` 队伍。

源码位置：

- 大厅函数：`datapacks/manosaba/data/lobby/function/`
- 注册：`datapacks/manosaba/data/manosaba/function/player_regis.mcfunction`
- 玩家重置：`datapacks/manosaba/data/manosaba/function/framework/reset/`
- 大厅周期判定：`datapacks/manosaba/data/manosaba/function/always_run_5t.mcfunction`
- 设置面板：`datapacks/manosaba/data/manosaba/function/interaction/settings/`
- 倒计时：`datapacks/manosaba/data/lobby/function/game_start/`
- 间憩入口：`datapacks/manosaba/data/minigames/function/lobby_inv/`
```
