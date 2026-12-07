# 地点总览

本页列出洋馆内的 20 个地点以及洋馆以外的传送区域。坐标可以拿来快速定位。

## 洋馆地点

坐标范围内的三个数值依次为 x、y、z 的取值区间。

### 1F

| 编号 | 名称 | 范围 x | 范围 y | 范围 z |
|---|---|---|---|---|
| 1 | 玄关大厅 | 429 至 452 | 4 至 13 | 411 至 448 |
| 2 | 会客厅 | 430 至 451 | 5 至 14 | 481 至 524 |
| 3 | 女厕 | 454 至 483 | 4 至 11 | 507 至 521 |
| 4 | 中庭 | 455 至 497 | -1 至 14 | 448 至 490 |
| 5 | 杂物处 | 495 至 507 | 5 至 11 | 506 至 518 |
| 6 | 医务室 | 508 至 545 | 4 至 15 | 535 至 560 |
| 7 | 淋浴房 | 504 至 529 | 5 至 14 | 447 至 491 |
| 8 | 食堂 | 384 至 409 | 5 至 11 | 430 至 452 |
| 9 | 后厨 | 385 至 409 | 5 至 11 | 456 至 464 |
| 10 | 接客室 | 465 至 480 | -6 至 -1 | 436 至 446 |

### 2F

| 编号 | 名称 | 范围 x | 范围 y | 范围 z |
|---|---|---|---|---|
| 11 | 二楼大厅 | 430 至 450 | 17 至 25 | 412 至 448 |
| 12 | 二楼客厅 | 431 至 450 | 17 至 25 | 481 至 523 |
| 13 | 娱乐室 | 502 至 525 | 16 至 25 | 466 至 503 |
| 14 | 诺亚的画室 | 453 至 480 | 17 至 23 | 425 至 446 |
| 18 | 图书馆 | 388 至 422 | 17 至 32 | 426 至 483 |
| 19 | 展览厅 | 454 至 499 | 17 至 31 | 493 至 517 |
| 20 | 客房 | 506 至 540 | 16 至 38 | 442 至 463 |

### B1F

| 编号 | 名称 | 范围 x | 范围 y | 范围 z |
|---|---|---|---|---|
| 15 | 监牢 | 434 至 524 | -12 至 -5 | 529 至 538 |
| 16 | 焚烧炉 | 490 至 511 | -12 至 -2 | 402 至 438 |
| 17 | 惩罚室 | 395 至 433 | -12 至 -5 | 411 至 420 |

说明：

- 进入某个地点时，屏幕会播放该地点的名称；同一地点只提示一次。
- 客房编号 20，位于 2F。

```dev
- 地点由 `location/location_titles/area_test` 每 20 刻按坐标范围判定，编号与名称同时用于字幕显示。
- 地点标题由 `location` 积分与字幕动画播放，不使用坐标；`place.md` 记录的第一组坐标即下表的区域判定原点。

| 编号 | 名称 | 区域判定原点 | 地图编号 |
|---|---|---|---|
| 1 | 玄关大厅 | 452 4 411 | Lobby1F |
| 2 | 会客厅 | 451 5 524 | LivRoom1F |
| 3 | 女厕 | 483 4 521 | Toilet |
| 4 | 中庭 | 455 -1 490 | Atrium |
| 5 | 杂物处 | 507 5 506 | Clutter |
| 6 | 医务室 | 508 4 535 | Infirmary |
| 7 | 淋浴房 | 504 5 491 | ShowerRoom |
| 8 | 食堂 | 384 5 452 | Canteen |
| 9 | 后厨 | 385 5 456 | Kitchen |
| 10 | 接客室 | 465 -6 436 | RecptionR |
| 11 | 二楼大厅 | 450 17 412 | Lobby2F |
| 12 | 二楼客厅 | 450 17 481 | LivRoom2F |
| 13 | 娱乐室 | 502 16 503 | PlayRoom |
| 14 | 诺亚的画室 | 453 17 425 | NoahStudio |
| 15 | 监牢 | 434 -12 529 | Prison |
| 16 | 焚烧炉 | 490 -2 438 | BurnRoom |
| 17 | 惩罚室 | 395 -5 420 | PunishmentRoom |
| 18 | 图书馆 | 422 17 426 | Library |
| 19 | 展览厅 | 454 17 517 | Museum |
| 20 | 客房 | 506 16 442 | GuestRoom |

- `place.md` 与判定语句的数值有出入，如娱乐室记为 501 22 504（上限 525 16 467），监牢 x 上限记为 544。上表按判定语句列出。
- 客房（20）在 `area_test_main` 中排在同文件的 1F 段，但坐标为 y 16 至 38，`place.md` 与标题函数均按 2F 处理。
```

## 地点编号

- 地点按编号 1 至 20 排列，编号同时用于地图显示器等按地点切换的界面。
- 进入地点时编号变为该地点的编号，字幕播完后改为相反的负编号，表示这个地点的标题已经播放过，不会再重复触发。
- 系统每 20 刻对所有存活玩家判定一次所在地点。

```dev
| 积分项 | 地点 | 楼层 |
|---|---|---|
| -1 / 1 | 玄关大厅 | 1F |
| -2 / 2 | 会客厅 | 1F |
| -3 / 3 | 女厕 | 1F |
| -4 / 4 | 中庭 | 1F |
| -5 / 5 | 杂物处 | 1F |
| -6 / 6 | 医务室 | 1F |
| -7 / 7 | 淋浴房 | 1F |
| -8 / 8 | 食堂 | 1F |
| -9 / 9 | 后厨 | 1F |
| -10 / 10 | 接客室 | 1F |
| -11 / 11 | 二楼大厅 | 2F |
| -12 / 12 | 二楼客厅 | 2F |
| -13 / 13 | 娱乐室 | 2F |
| -14 / 14 | 诺亚的画室 | 2F |
| -15 / 15 | 监牢 | B1F |
| -16 / 16 | 焚烧炉 | B1F |
| -17 / 17 | 惩罚室 | B1F |
| -18 / 18 | 图书馆 | 2F |
| -19 / 19 | 展览厅 | 2F |
| -20 / 20 | 客房 | 2F |

- 每 20 刻由 `location_titles/area_test/area_test_ask` 对全部存活玩家执行一次判定。
- 地图显示器（`manosaba:interactive_props/regive/map`）本身不使用 `location` 积分，两者如何联动待确认。
```

## 洋馆以外的区域

下列坐标取自数据包的传送语句，用途按调用处判定。

| 区域 | 坐标 | 用途 |
|---|---|---|
| 大厅 | -7 0 -198 | 玩家注册时传送、死亡后返回、小游戏结束返回 |
| 小游戏准备区（「悖演间憩」） | -20 -9 -118 | 报名参加小游戏时传送至此等待 |
| 设置区 | -12 -8 -160 | 设置面板的文字展示与交互点，范围约 -13 -8 -161 至 -2 -9 -161 |
| 处刑装置 | -113.5 32.5 469.5 | 处刑动画的舞台与视线焦点；动画帧覆盖 x -115.5 至 -112.9、y 32 至 36、z 463.5 至 472.5 |
| 小游戏场地：掘战游戏 | 231 -8 1035.5 | 掘战游戏开始与区域判定中心 |
| 小游戏场地：描边射手 | 23.5 32 2078.5 | 描边射手开始传送点 |
| 小游戏场地：末影掘战 | -55.5 75 3977.5 | 末影掘战开始与淘汰回传点；反恐精英的淘汰回传也使用该坐标 |
| 教程 | 0 0 0 | 进入教程场景的起始传送点 |
| 诺亚的画室入口 | 481 18 429 | 画室门开启后下蹲右键的传送点 |
| 绘卷通关点 | 476 17 439 | 绘卷（音乐小游戏）通关后的回传点与粒子、音效位置 |
| 绘卷目的地 | -1007.9999 1 -1007.9999 | 绘卷传送目的地，进入后开始音符小游戏 |
| 迟到惩罚点 | 441 5.2 478 | 迟到玩家被逮捕时的传送点 |
| 审判庭 | 待确认 | 玩家座位由场上的座位标记决定；处刑焦点为 -113.5 32.5 469.5，观察者传送至 439 -11 532 |
| 惩罚室受刑点 | 427 -11 426 等 6 点 | 惩罚任务完成后按序号传送到对应位置 |

说明：

- 大厅与小游戏准备区互为往返点：取消报名或小游戏结束时，玩家回到 -7 0 -198。
- -20 -9 -118 在任务资料中被称为间歇大厅，游戏里只在报名小游戏时用到。
- 处刑装置与审判庭相距很远，处刑时玩家会被传送过去。

```dev
| 区域 | 来源函数 |
|---|---|
| 大厅 | `manosaba/function/player_regis.mcfunction`、`manosaba/function/framework/dead/dead_effect.mcfunction` |
| 小游戏准备区 | `minigames/function/lobby_inv/trigger_items/effection/miniready.mcfunction` |
| 设置区 | `manosaba/function/interaction/settings/settings_frame/init.mcfunction` |
| 处刑装置 | `manosaba/function/framework/tribunal/tribunal_tele.mcfunction`、`.../tribunal/execution/anim/*/frames/` |
| 掘战游戏 | `minigames/function/mini2/game_start.mcfunction` |
| 描边射手 | `minigames/function/mini3/game_start.mcfunction` |
| 末影掘战 | `minigames/function/mini5/game_start.mcfunction`、`mini6/main/eliminate.mcfunction` |
| 教程 | `lobby/function/tutorials/tutorial_1/tutorial1_start.mcfunction` |
| 诺亚的画室入口 | `manosaba/function/interaction/door/noah_studio/interaction.mcfunction` |
| 绘卷通关点 | `props/function/effection/common/scroll/scroll_escape.mcfunction` |
| 绘卷目的地 | `props/function/effection/common/scroll/transport_scroll.mcfunction`、`props/function/props_tick.mcfunction` |
| 迟到惩罚点 | `tasks/function/frist_day_task/arrest/arrest.mcfunction` |
| 审判庭 | `manosaba/function/framework/tribunal/tribunal_tele.mcfunction`、`tribunal_end.mcfunction` |
| 惩罚室受刑点 | `tasks/function/back_prison/punish/punish.mcfunction` |

- 审判庭内玩家的座位坐标未写在函数里，只在 `tribunal_tele`、`tribunal_nomove` 中以实体位置为基准；座位为世界中 `tag=judgeP` 的盔甲架，惩罚位置按 `punishPos` 1 至 6 选取。
- 绘卷目的地沿途触发者附近的展示实体也传送到该坐标。

文件位置：

- 地点表：`datapacks/manosaba/data/manosaba/function/location/location_titles/place.md`
- 区域判定与标题：`datapacks/manosaba/data/manosaba/function/location/location_titles/`
- 地点积分项：`datapacks/manosaba/data/manosaba/function/location/score/scoreboard_init.mcfunction`
- 审判庭：`datapacks/manosaba/data/manosaba/function/framework/tribunal/`
- 小游戏：`datapacks/manosaba/data/minigames/function/`
```
