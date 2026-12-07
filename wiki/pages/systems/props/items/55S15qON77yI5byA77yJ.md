# 电棍（开）

**稀有度：** 橙 · 瑰稀之奇　**来源：** [Tiroaw](../pack-tiroaw.md#%E7%94%B5%E6%A3%8D)

[← 返回道具大全](../index.md)

游戏内标注为「独特主动钝拙近战」。有开与关两种状态。

- 电棍（关）：词条为 2.0 攻击、4.0 攻速、3.0 攻击距离。使用后开启电源，提示「电源已开启」。
- 电棍（开）：词条为 4.0 攻击、4.0 攻速、3.0 攻击距离。使用后关闭电源，提示「电源已关闭」。
- 两种状态都有 1 秒使用冷却。
- 开状态命中时以自身攻击力追加电击伤害，落地 1.0 倍，腾空 1.5 倍，并附带「触电」：暂时失能，并进入一段时间的严重虚弱状态。
- 开状态每次命中会改动 0.2 点电量刻度；能量水晶每次充能改动 0.5 点。
- 电量刻度达到 5 以上时提示「电量不足，已关闭」并自动关闭；刻度与实际电量的对应关系待确认。
- 耐久 6 点。

## 获取途径

当前页面记录：场景里的武器点位，固定 1 处，消耗 4 点武器点数，见[武器](../../weapons.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 武器点位 | [武器点位](../../weapons.md) | — | 1 | — | 场景里的武器点位，固定 1 处，消耗 4 点武器点数，见[武器](../../weapons.md)。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 关为 `minecraft:copper_bulb`（`damage=6`），开为 `minecraft:oxidized_copper_bulb`（`damage=0`，`custom_data` 为 `additional_damage:2`），`item_model` 均为 `manosaba:electric_baton`，最大耐久 6，冷却组 `energy_props`。
- `advancement/electric_baton_off.json`、`electric_baton_on.json` 分别调用 `asks/unique/electric_baton/off.mcfunction`、`on.mcfunction`，1 刻后进入 `regive/unique/electric_baton/` 下对应函数。
- `advancement/electric_baton.json`（`player_hurt_entity`）调用 `effection/additional_damage/electric_baton.mcfunction`：读取物品 `damage` 到 `power_point`，为 6 及以上时返回；否则按攻击力造成 `lightning_bolt` 伤害，施加 `set_damage` -0.2，`power_point` 不小于 5 时关闭。
- 武器系统另有同名物品：`datapacks/manosaba/data/manosaba/function/weapon/main/summon/baton/`
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/unique/electric_baton/`
```

[← 返回道具大全](../index.md)
