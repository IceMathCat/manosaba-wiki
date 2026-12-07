# 配剑

**稀有度：** 橙 · 瑰稀之奇　**来源：** [通用道具](../common.md#%E9%85%8D%E5%89%91)

[← 返回道具大全](../index.md)

游戏内标注为「锐利近战」。攻击伤害 4.0、攻击速度 1.6、攻击距离 3.0。

- 耐久 6 点。
- 可以格挡：举起 0.2 s 后生效，只有特定伤害类型能绕过。
- 游戏内说明为「保养的很好，剑刃锋利，可以轻易穿刺怪物的胸膛」。

## 获取途径

当前页面记录：由天赋「踵武前贤」发放。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 天赋 | 天赋发放 | — | 1 | — | 由天赋「踵武前贤」发放。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 属性修饰：主手攻击伤害 +4、攻击速度 -2.4；`max_damage` 6，`custom_data` 为 `sharp:1b`。
- 格挡：`blocks_attacks` 的 `block_delay_seconds` 为 0.2，`bypassed_by` 为 `#props:bypasses_foil`。
- 给予函数：`datapacks/manosaba/data/props/function/give/unique/simple_spear/foil.mcfunction`
- 天赋发放：`datapacks/manosaba/data/talent/function/effection/22_addition_foil/give.mcfunction`
```

[← 返回道具大全](../index.md)
