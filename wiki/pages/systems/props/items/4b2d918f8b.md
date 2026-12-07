# 推一推（挡位 2）

**稀有度：** 白 · 冗杂之物　**来源：** [物资池道具](../general.md#%E6%8E%A8%E4%B8%80%E6%8E%A8)

[← 返回道具大全](../index.md)

游戏内标注为「magical weapon」。轻轻推一下你的朋友，友善交流专用，右键切换挡位。

- 攻击伤害 0.01、攻击距离 3.0；切换后的完整版说明里显示攻击速度 4.0。
- 右键按住 1 s 切换到下一挡位，三个挡位循环；切换之后每次只需 0.2 s。
- 挡位 0：击退 -99%。
- 挡位 1：击退正常。
- 挡位 2：击退 +100%。
- 切换后物品的说明会换成带数值行的完整版，游戏内标注为「主动钝拙近战？」。

## 获取途径

当前页面记录：物资点（娱乐室·低档）。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 娱乐室·低档 | 11.11% | ×2 | 22.22% | — |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 挡位切换：`datapacks/manosaba/data/props_tiroaw/advancement/twitch_0.json`、`twitch_1.json`、`twitch_2.json` 分别匹配 `twitch` 为 2、0、1 的物品，奖励 `props_tiroaw:regive/common/twitch/twitch_0`、`twitch_1`、`twitch_2`。
- 三种挡位：`datapacks/manosaba/data/props_tiroaw/function/give/common/white/twitch/twitch_0.mcfunction`（击退 -0.99）、`twitch_1.mcfunction`（无击退修正）、`twitch_2.mcfunction`（击退 +1）；物资点版本与完整版的 `consume_seconds` 分别为 1 与 0.2。
- 说明里的攻击速度 4.0 只是显示值，物品没有攻击速度修饰。
- 给予函数：`datapacks/manosaba/data/general_props/function/give/white/white2.mcfunction`，`custom_data` 为 `twitch:0`，攻击伤害 -0.99、击退 -0.99。
```

[← 返回道具大全](../index.md)
