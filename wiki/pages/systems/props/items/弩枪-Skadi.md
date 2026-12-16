# 弩枪

**稀有度：** 蓝 · 差可之具　**来源：** [Skadi](../pack-skadi.md#%E5%BC%A9%E6%9E%AA)

[← 返回道具大全](../index.md)

可近战远程，[弩箭](./%E5%BC%A9%E7%AE%AD.md) 16.0 伤害、近战 1.5 伤害。

- [弩箭](./%E5%BC%A9%E7%AE%AD.md)伤害 16.0、射击间隔 2.0 秒；近战伤害 1.5、攻击速度 0.5、攻击距离 3.0 格。
- 最大耐久 8
- 会客厅墙上悬挂的弩，保存完好，击发功能正常。
- 英文名叫crossbow，所以又叫十字弓。
- 单靠弩弓的弹性势能也能将箭矢加速到80m/s，虽然上膛较慢，但拥有毁灭性的单发威力。
- DANK1NG▄︻┻┳═一☠ZywOo

## 获取途径

当前页面记录：场景里的武器点位，消耗 2 点武器点数，见[武器](../../weapons.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 武器点位 | [武器点位](../../weapons.md) | — | 1 | — | 场景里的武器点位，消耗 2 点武器点数，见[武器](../../weapons.md)。 |

单次概率：物资点指一次抽取命中该组一个槽位的概率；每次搜索抽 2–4 件（万圣惊魂夜 6–8 件），每件独立选择普通池（84%）或稀有池（16%）。任务奖励指该任务奖励桶的一次槽位抽取。数量指同一来源里同概率的槽位数或奖励槽数；合计概率 = 单次概率 × 数量，物资点即一次搜索的期望件数。任务奖励概率来自 1.12 参考数据；物品页只列普通对局的物资点，万圣惊魂夜池见[按获取途径查道具](../by-source.md#万圣惊魂夜物资点)。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:crossbow`，`item_model` 为 `minecraft:crossbow`，`item_name` 为 `weapon`，`custom_data` 为 `crossbow:1b`，`max_damage` 为 8，初始 `damage` 为 0。
- 附魔：`enchantment_skadi:heavy` 3 级。
- 带 `attribute_modifiers` 组件。
- 效果入口：`function/effection/common/crossbow/`。
- 武器点位版本：`datapacks/manosaba/data/manosaba/function/weapon/main/summon/crossbow/crossbow_all.mcfunction`（消耗 2 点）。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/blue/crossbow.mcfunction`。
```

[← 返回道具大全](../index.md)
