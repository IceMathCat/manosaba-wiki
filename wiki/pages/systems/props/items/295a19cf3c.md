# 台球杆

**稀有度：** 蓝 · 差可之具　**来源：** [Tiroaw](../pack-tiroaw.md#%E5%8F%B0%E7%90%83%E6%9D%86)

[← 返回道具大全](../index.md)

没有额外效果，只按词条结算。

- 词条为 4.0 攻击、1.6 攻速、4.0 攻击距离。
- 耐久 7 点，降到 6 点时变成「断裂的台球杆」。
- 游戏内说明只有外观描述：「一根木质的台球杆。」

## 获取途径

当前页面记录：场景里的武器点位，消耗 2 点武器点数，见[武器](../../weapons.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 武器点位 | [武器点位](../../weapons.md) | — | 1 | — | 场景里的武器点位，消耗 2 点武器点数，见[武器](../../weapons.md)。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:breeze_rod`，`item_model` 为 `manosaba:cue`，`custom_data` 为 `blunt:1b`，`item_name="weapon"`，最大耐久 7，主手 `attack_damage` +3、`attack_speed` -2.4、`entity_interaction_range` +1。
- 本命名空间内没有专属效果函数；`function/break_test.mcfunction` 在 `damage=6` 时换成「断裂的台球杆」。
- 武器系统另有同名物品：`datapacks/manosaba/data/manosaba/function/weapon/main/summon/cue/`
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/common/blue/cue.mcfunction`
```

[← 返回道具大全](../index.md)
