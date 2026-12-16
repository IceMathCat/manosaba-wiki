# 烧火棍

**稀有度：** 蓝 · 差可之具　**来源：** [Tiroaw](../pack-tiroaw.md#%E7%83%A7%E7%81%AB%E6%A3%8D)

[← 返回道具大全](../index.md)

命中后追加火焰伤害。

- 词条为 2.0 攻击、1.6 攻速、3.0 攻击距离。
- 命中时以自身攻击力追加火焰伤害，落地时为 1.0 倍，腾空时为 1.5 倍。
- 13 刻内只追加一次。
- 附带「灼伤」：每次受伤都会额外附加伤害。
- 耐久 10 点，每次攻击消耗 1 点。
- 数据包在耐久刻度为 11 时把武器换成「冷却的烧火棍」，但最大耐久只有 10，这一替换能否发生待确认。
- 游戏内说明：「造成火焰伤害」「[灼伤]：每次受伤都会额外附加伤害」。

## 获取途径

当前页面记录：场景里的武器点位，消耗 2 点武器点数，见[武器](../../weapons.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 武器点位 | [武器点位](../../weapons.md) | — | 1 | — | 场景里的武器点位，消耗 2 点武器点数，见[武器](../../weapons.md)。 |

单次概率：物资点指一次抽取命中该组一个槽位的概率；每次搜索抽 2–4 件（万圣惊魂夜 6–8 件），每件独立选择普通池（84%）或稀有池（16%）。任务奖励指该任务奖励桶的一次槽位抽取。数量指同一来源里同概率的槽位数或奖励槽数；合计概率 = 单次概率 × 数量，物资点即一次搜索的期望件数。任务奖励概率来自 1.12 参考数据；物品页只列普通对局的物资点，万圣惊魂夜池见[按获取途径查道具](../by-source.md#万圣惊魂夜物资点)。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:blaze_rod`，`item_model` 为 `manosaba:burn_stick`，`custom_data` 为 `additional_damage:1`，最大耐久 10，`weapon` 组件每次攻击消耗 1 点，主手 `attack_damage` +1、`attack_speed` -2.4。
- `advancement/burn_stick.json`（`player_hurt_entity`）调用 `effection/additional_damage/burn_stick.mcfunction`：把 `attack_cooling` 设为 13，读取 `attack_damage`（先加 1 点临时修正）并按落地 1.0、腾空 1.5 倍写入 `attack:data`，再调用 `fire_damage` 造成 `in_fire` 伤害。
- 命中后对武器施加 `set_damage` -0.09；`damage=11` 时调用 `clues:api/broken_item/broken_replace` 换成「冷却的烧火棍」。
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/common/blue/burn_stick.mcfunction`
```

[← 返回道具大全](../index.md)
