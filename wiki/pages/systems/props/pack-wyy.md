# 道具包：Wyy

本包目前只有一件道具：万圣糖果，置于绿色目录，物品名显示为黄色。它是魔悖周年限定的食物，食用后回复 1 点饥饿值、0.5 点饱和度，没有额外效果。包内没有合成表，也没有可用的主动技能入口。

<!-- filter: 稀有度 -->
| 名称 | 稀有度 | 效果摘要 |
|---|---|---|
| [万圣糖果](#万圣糖果) | 绿 | 可食用，回复 1 点饥饿值、0.5 点饱和度 |

## 绿

### 万圣糖果

外形诡异的糖果，魔悖周年限定食物。

- 食用耗时 0.5 s。
- 回复 1 点饥饿值、0.5 点饱和度；没有药水效果或其他附加效果。
- 物品名为黄色「万圣糖果」，说明开头写「魔悖周年限定」，食物说明为「外形诡异的食物，据说是糖果，吃下去会怎样」。
- 获取途径：没有查到发放途径。普通物资点、万圣惊魂夜物资点与任务奖励里都没有它的条目；数据包中也没有任何函数或进度引用它的给予函数。

```dev
- 给予函数：`datapacks/manosaba/data/props_wyy/function/give/common/green/halloween_candy.mcfunction`
- 物品：本体 `minecraft:sugar`，`custom_name.text` 为「万圣糖果」（yellow），`food={nutrition:1,saturation:0.5}`，`consumable={animation:eat,consume_seconds:0.5}`；没有 `custom_data`、`item_name` 或主动效果。
- 整个 `props_wyy` 只有 5 个函数文件：这个 give 函数，以及为空的 `props_tick.mcfunction`、`props_reset.mcfunction`、`scoreboard/scoreboard_init.mcfunction`；`regive/common/diary.mcfunction` 是复制自 `props_xlan` 的遗留文件，调用的仍是 `props_xlan:give/common/purple/diary`，与本包道具无关。
- 引用检查：在新快照全部 `.mcfunction` 与 `.json` 中检索 `halloween_candy` / `props_wyy:give`，除上述空实现外没有调用点。`props_wyy` 已登记进 `manosaba:props_scoreboard_init` 与 `manosaba:props_reset` 函数标签（分别指向本包空的 `scoreboard/scoreboard_init` 与 `props_reset`），但没有登记进 `manosaba:tick_running` 或 `manosaba:break_test`；由于对应函数为空，这些登记本身不产生游戏行为。
- 因此它目前只能通过外部命令单独执行给予函数获得；是否在活动里另行发放待确认。
```
