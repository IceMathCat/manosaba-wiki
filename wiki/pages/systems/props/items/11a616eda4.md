# 石料

**稀有度：** 绿 · 堪用之品　**来源：** [Tiroaw](../pack-tiroaw.md#%E7%9F%B3%E6%96%99)

[← 返回道具大全](../index.md)

游戏内标注为「主动钝拙近战」。按住使用键向前重击，命中后碎裂。

- 词条为 5.0 攻击、1.0 攻速、3.0 攻击距离，手持时移动速度 -20%。
- 命中前方 1.8 格、半径 1.5 格内的一名玩家，造成 12 点钝器伤害。
- 命中后石料变成「碎石」。
- 判定在开始使用 5 刻后进行，过早松手不会触发。
- 游戏内说明：「对前方1.8格的玩家造成12点钝器伤害，若重击成功该武器损毁」。

## 获取途径

当前页面记录：场景里的武器点位，消耗 1 点武器点数，见[武器](../../weapons.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 武器点位 | [武器点位](../../weapons.md) | — | 1 | — | 场景里的武器点位，消耗 1 点武器点数，见[武器](../../weapons.md)。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:stone`，`custom_data` 为 `blunt:1b`，`item_name="weapon"`，主手 `attack_damage` +4、`attack_speed` -3、`movement_speed` -0.02。
- `advancement/stone.json`（`using_item`）调用 `effection/stone/stone.mcfunction`，5 刻后 `hold_check` 在 `last_using_time` 不在 0..2 时转入 `attack`。
- `attack` 对 `^ ^ ^1.8`、`distance=..1.5` 的玩家造成 12 点 `player_attack` 伤害，再调用 `clues:api/broken_item/broken_replace` 换成「碎石」。
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/common/green/stone.mcfunction`
```

[← 返回道具大全](../index.md)
