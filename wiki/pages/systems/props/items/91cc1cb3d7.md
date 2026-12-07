# 焗雪梨

**稀有度：** 蓝 · 差可之具　**来源：** [Tiroaw](../pack-tiroaw.md#%E7%84%97%E9%9B%AA%E6%A2%A8)

[← 返回道具大全](../index.md)

游戏内标注为「食物」。回复 10 点饱食度，食用后着火。

- 游戏内标注 10.0 饱食度与 10.0 饱和度，食用耗时 4 秒。
- 食用后消耗一个。
- 游戏内说明：「着火5秒」；数据包里没有找到对应的着火处理，着火 5 秒待确认。
- 不会被火焰销毁。

## 获取途径

当前页面记录：把橘雪梨放在营火上加工。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 其他 | — | — | 1 | — | 把橘雪梨放在营火上加工。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:dried_kelp`，`item_model` 为 `manosaba:grilled_pear`，`food` 为 `nutrition:10`、`saturation:10`，`custom_data` 为 `potion:9`。
- 数据包内没有以 `potion:9` 为条件的处理函数。
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/common/blue/grilled_orange.mcfunction`
```

[← 返回道具大全](../index.md)
