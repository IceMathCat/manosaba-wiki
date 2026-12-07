# 诡异的雨伞

**稀有度：** 橙 · 瑰稀之奇　**来源：** [Tiroaw](../pack-tiroaw.md#%E8%AF%A1%E5%BC%82%E7%9A%84%E9%9B%A8%E4%BC%9E)

[← 返回道具大全](../index.md)

游戏内标注为「magic props」。装备在脚部且无法卸下。

- 携带雨伞击杀其他玩家后，原本的伞会被换成它。
- 持有者头顶偶尔会落下水滴。
- 没有其他效果。
- 游戏内说明：「一把不知为何(吗？)损坏的幽灵雨伞，始终围绕在你的脚边」。

## 获取途径

当前页面记录：携带雨伞击杀其他玩家。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 其他 | — | — | 1 | — | 携带雨伞击杀其他玩家。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:copper_door`，`item_model` 为 `manosaba:broken_umbrella`，`equippable.slot` 为 `feet`，带 `binding_curse`，最大耐久 2。
- `effection/umbrella/loss_effect.mcfunction` 清除伞类物品、给予本道具并打上 `murder` 标记；`props_tick` 每刻对带标记者调用 `effection/umbrella/cry.mcfunction`。
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/unique/dandelion/cursed_umbrella.mcfunction`
```

[← 返回道具大全](../index.md)
