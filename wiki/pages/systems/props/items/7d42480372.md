# 鲁米诺试剂

**稀有度：** 蓝 · 差可之具　**来源：** [Tiroaw](../pack-tiroaw.md#%E9%B2%81%E7%B1%B3%E8%AF%BA%E8%AF%95%E5%89%82)

[← 返回道具大全](../index.md)

丢出一个鲁米诺瓶，使附近沾过血的玩家发出荧光。

- 使用后消耗。
- 瓶子破碎时，3 格内血迹等级不超过 4 的存活玩家会被标记。
- 荧光持续 124 − 血迹等级³ 刻，最长 124 刻（约 6.2 秒）；血迹越多，荧光越短。
- 被标记后血迹等级重置为 5，血迹消退前不会再次显形。
- 游戏内说明：「丢出一个鲁米诺瓶，使附近沾染过血迹的玩家发出荧光」。

## 获取途径

当前页面记录：物资点（杂物间·中档）。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 杂物间·中档 | 11.11% | 1 | 11.11% | — |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:potion`，`custom_data` 为 `luminol:1`，最大堆叠 2。
- `advancement/luminol.json` 调用 `asks/common/luminol/using.mcfunction`，在视线前方 1 格生成带 `item_display` 乘客的 `splash_potion`。
- `asks/common/luminol/broken_detect.mcfunction` 在瓶子破碎后对 3 格内 `bloodyLvl` 不超过 4 的玩家调用 `effection/luminol/effect.mcfunction`。
- `effect` 把 `bloodyLvl` 的三次方写入 `luminol_timer`，再把 `bloodyLvl` 设为 5、`bloodyT` 设为 0；`remove_detect` 每刻在 `luminol_timer` 不大于 124 时生成 `glow_squid_ink` 粒子并累加该值。
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/common/blue/luminol.mcfunction`
```

[← 返回道具大全](../index.md)
