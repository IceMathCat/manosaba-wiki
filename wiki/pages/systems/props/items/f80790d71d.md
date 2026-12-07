# 无水乙醇

**稀有度：** 绿 · 堪用之品　**来源：** [Skadi](../pack-skadi.md#%E6%97%A0%E6%B0%B4%E4%B9%99%E9%86%87)

[← 返回道具大全](../index.md)

丢出后在地上留下一片酒精区域，可以被火柴点燃。

- 区域持续 10 秒，初始半径 2 格并逐渐扩大。
- 区域被点燃后，范围内的玩家受到火焰伤害。游戏内说明为每秒 1.5 点；数据包对带该区域效果的玩家每刻结算 1.5 点，实际频率待确认。
- 附带「灼伤」：每次受伤都会额外附加伤害，见[伤害与异常状态](../../damage.md)。
- 丢出后原地留下线索物品「破碎的试剂瓶」。
- 是简易莫洛托夫的合成材料之一。游戏内说明还写它能合成简易高爆烟雾弹，数据包里没有对应合成表。

## 获取途径

当前页面记录：物资点（医务室·中档）。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 医务室·中档 | 11.11% | ×2 | 22.22% | — |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:black_glazed_terracotta`，最大堆叠 1，`custom_data` 为 `ethanol:1b`。
- 使用后由 `advancement/ethanol.json` 调用 `effection/common/ethanol/ethanol_used.mcfunction`，投出 `lingering_potion`（`potion_contents.custom_color` 为 8647167）。
- `props_tick` 按该颜色调用 `effection/common/ethanol/ethanol_cloud_replace.mcfunction`：生成半径 2、每刻增长 0.005、持续 200 刻、粒子为 `splash` 的区域效果云，`Tags` 含 `ignitable`，并留下「破碎的试剂瓶」。
- 云的 `potion_contents.custom_color` 为 8647166，`props_tick` 每刻对它调用 `ethanol_cloud_tick.mcfunction`；带 `ignited` 标记时改用 `flame` 粒子、播放燃烧音效，并写入 `unluck` 等级 102、持续 2 刻的效果条目。
- `props_tick` 每刻对带 `unluck` 等级 102 的存活玩家造成 1.5 点 `in_fire` 伤害。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/green/ethanol.mcfunction`
```

[← 返回道具大全](../index.md)
