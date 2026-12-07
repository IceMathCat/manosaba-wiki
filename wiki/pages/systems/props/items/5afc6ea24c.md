# 任意之书

**稀有度：** 紫 · 难遇之珍　**来源：** [Skadi](../pack-skadi.md#%E4%BB%BB%E6%84%8F%E4%B9%8B%E4%B9%A6)

[← 返回道具大全](../index.md)

游戏内没有标注类型行。使用后按当前魔女化进度提升或降低意志力。

- 物品冷却 90 秒。
- 每次使用先掷 1 到 200：掷出 1 进入特殊结果，2 到 100 按进度分档结算，101 到 200 没有效果。
- 分档结算（进度越高，意志力越低）：0 至 19 时意志力大幅上升，提示「*  书中描绘了一个童话般美好的世界，你的意志力大幅上升了」；20 至 39 时上升；40 至 59 时不变；60 至 79 时下降；80 及以上时大幅下降，提示「*  你读到了极致的混沌邪恶，无差别杀人魔，人吃人，酷刑，世界末日... 然后，你读到了魔女审判，和你自己... 你的意志力大幅降低了」。
- 特殊结果（约二百分之一）：立刻失明 0.5 秒，1 秒后意志力大幅下降，随后约 5 秒内屏幕不断闪现物理公式与「我已全知」，最后得到一把名为「S=k lnΩ」的剑。书本不会回到手中。
- 其余情况下书本在 2 刻后回到手中。

## 获取途径

当前页面记录：当前地图里没有查到发放途径。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 无 | 当前地图没有查到发放途径 | — | — | — | 当前地图里没有查到发放途径。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:gunpowder`，`item_model` 为 `manosaba:infinite_book`，最大堆叠 1，`custom_data` 为 `infinite_book:1b`，使用冷却 90 s（冷却组 `manosaba:infinite_book`）。
- 使用后由 `advancement/infinite_book.json` 调用 `effection/common/infinite_book/infinite_book_used.mcfunction`：加 `InfiniteBookUsed` 标签并排入 2 刻后的 `infinite_book_used_2t.mcfunction`（按标签重新给予书本）；`InfiniteBookRandom` 取 1..200，1 调 `infinite_book_special`，2..100 调 `infinite_book_regular`。
- `infinite_book_regular.mcfunction` 按 `witchProg` 分档改 `dwitchProg`：0..19 减 5，20..39 减 2，40..59 不变，60..79 加 2，80 及以上加 5，各附一句提示。
- `infinite_book_special.mcfunction`：10 刻失明，移除 `InfiniteBookUsed` 标签（书本不再回来），20 刻后由 `infinite_book_special_20t.mcfunction` 把 `dwitchProg` 设为 100、`InfiniteBookSpecialEffect` 设为 100。
- `props_tick` 每刻调用 `infinite_book_special_tick.mcfunction`：计数 30 及以上时每刻从 `overwhelm/1..50` 随机显示一条公式标题；29 时显示「我已全知」；2 至 15 时显示重复的「一切」「全知」文字；1 时给予 `netherite_sword`（名称「S=k lnΩ」，`item_model` 为 `manosaba:entropy`，攻击伤害 +1.380649、攻击速度 +6.626070、交互距离 +2.997925，耐久 12）。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/purple/infinite_book.mcfunction`
```

[← 返回道具大全](../index.md)
