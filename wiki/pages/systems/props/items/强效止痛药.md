# 强效止痛药

**稀有度：** 蓝 · 差可之具　**来源：** [Skadi](../pack-skadi.md#%E5%BC%BA%E6%95%88%E6%AD%A2%E7%97%9B%E8%8D%AF)

[← 返回道具大全](../index.md)

游戏内标注为「主动药物」。服用后获得 30 秒抗性提升 I，意志力略微上升。

- 使用耗时 1 秒，物品冷却 10 秒。
- 每次使用使成瘾计数 +500，计数每刻减 1。
- 计数达到 1000 时上瘾：此后每次使用最大生命上限 -1。
- 计数在 1000 至 1399 之间时，每次使用使意志力大幅上升。
- 计数达到 1500 时，每次使用附带 2.5 秒失明和 3 点伤害；1900 时再追加 6 点；2400 时再追加 12 点；2700 时直接死亡。
- 上瘾期间持续反胃、缓慢，并伴随耳鸣。
- 计数归 1 时成瘾期结束，意志力大幅下降。
- 使用后留下线索物品「空药瓶」。
- 游戏内警告：「警告：使用该道具的最坏后果是死亡。除非你知道自己在干什么，请不要使用。」

## 获取途径

当前页面记录：物资点（医务室·低档）。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 医务室·低档 | 11.11% | ×2 | 22.22% | — |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:gunpowder`，最大堆叠 4，使用冷却 10 s（冷却组 `manosaba:painkiller`），`custom_data` 为 `painkiller:1b`，`consumable` 耗时 1 s。
- 使用后由 `advancement/painkiller.json` 调用 `effection/common/painkiller/painkiller_used.mcfunction`：给予 30 s `resistance` 等级 0，`PainkillerAddictionTimer` 加 500，`dwitchProg` 减 2。
- 同一函数按计数分档：`1000..1399` 时 `dwitchProg` 再减 30；`1000..` 时调用 `props_tiroaw:api/health_operation/data_get {"data":-1}` 扣 1 点最大生命值，并把 `PainkillerAddictionBoolean` 设为 1；`1500..` 给予 50 刻失明并造成 3 点 `in_wall` 伤害，`1900..` 6 点，`2400..` 12 点，`2700..` 时 `kill`。
- `props_tick` 每刻把 `PainkillerAddictionTimer` 减 1，并对 `PainkillerAddictionBoolean` 为 1 的玩家调用 `effection/common/painkiller/painkiller_addiction_tick.mcfunction`：10 刻反胃、10 刻缓慢（等级 1）、耳鸣音效；计数为 1 时 `dwitchProg` 加 40 并清除成瘾标记。
- 使用后生成线索物品「空药瓶」。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/blue/painkiller.mcfunction`
```

[← 返回道具大全](../index.md)
