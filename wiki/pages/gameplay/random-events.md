# 随机事件

随机事件原本是为任务轮次准备的附加事件。现在玩家遇不到它：地图里只有分配与检定的框架和几个预留数值，没有任何具体事件。

## 原定的设计

- 原设想每个游戏日开始时抽一次签，为当天三轮任务各记录三项：是否发生、事件编号、在任务内第几个计数发生。
- 任务开始时再读取当天该轮次的记录，决定这一轮是否触发、触发哪个事件、在第几个计数触发。
- 地图里没有写入这些记录的随机取值语句，也没有按触发计数执行事件的进程。分配概率、编号范围与触发时刻都不确定，待确认。

```dev
- 说明文档：`datapacks/manosaba/data/manosaba/function/random_event/frame.md`。
- 计分项初始化：`datapacks/manosaba/data/manosaba/function/random_event/score/scoreboard_init.mcfunction`。
- 每日分配写入 `t1Random` 至 `t3Random`、`t1RanID` 至 `t3RanID`、`t1Rantick` 至 `t3Rantick`；任务开始时转为本轮使用的 `isRandom`、`RanID`、`Rantick`。
- 数据包内没有找到执行检定的函数，也没有按 `Rantick` 计时触发事件的进程。
- `frame.md` 还预留「个人随机事件」一节，对应计分项在初始化文件中为空节。
```

## 事件列表

| 事件名 | 触发条件 | 效果 |
|---|---|---|
| 无 | 未定义 | 地图里没有具体事件的定义，事件名、触发条件与效果待确认 |

- 没有事件名称表、编号对应表或事件效果，因此列不出事件条目。
- 个人随机事件同样没有实现。

```dev
| 计分项 | 含义 |
|---|---|
| `t1Random` 至 `t3Random` | 第 1 至 3 轮任务是否发生随机事件 |
| `t1RanID` 至 `t3RanID` | 第 1 至 3 轮的事件编号 |
| `t1Rantick` 至 `t3Rantick` | 第 1 至 3 轮事件发生在任务内的计数 |
| `isRandom` | 本轮是否触发 |
| `RanID` | 本轮触发的事件编号 |
| `Rantick` | 本轮的触发计数 |
```
