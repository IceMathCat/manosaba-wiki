# 点亮的灯笼

**稀有度：** 绿 · 堪用之品　**来源：** [通用道具](../common.md#%E7%82%B9%E4%BA%AE%E7%9A%84%E7%81%AF%E7%AC%BC)

[← 返回道具大全](../index.md)

手持时照亮，持续损耗耐久。

- 手持时每秒损耗 1 点耐久，耐久耗尽后物品消失。
- 游戏内说明为「造型别致的灯笼，可以照亮黑暗」。
- 再次使用切回「灯笼」，保留当前耐久。
- 物品冷却 1 s。

## 获取途径

当前页面记录：由「灯笼」使用后点亮得到。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 其他 | — | — | 1 | — | 由「灯笼」使用后点亮得到。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品本体 `minecraft:lantern`；进度 `props:lantern_on` 触发 `asks/common/lantern_on`，由 `regive/common/lantern/on` 换回熄灭形态。
- 耐久：`props_tick` 每 tick 调用 `regive/common/lantern/lantern_damage`，用 `PropsTime` 与 `LanternTime` 控制为每 20 tick 推进 1 点；`damage_mainhand` 在 `TempDamage` 达到 90 时清空物品并播放损坏音效。
- 给予函数：`datapacks/manosaba/data/props/function/give/common/lantern/lantern_on.mcfunction`
```

[← 返回道具大全](../index.md)
