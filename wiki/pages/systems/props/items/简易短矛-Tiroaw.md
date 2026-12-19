# 简易短矛

**稀有度：** 蓝 · 差可之具　**来源：** [Tiroaw](../pack-tiroaw.md#%E7%AE%80%E6%98%93%E7%9F%AD%E7%9F%9B)

[← 返回道具大全](../index.md)

词条为 4.0 攻击、4.0 攻速、2.0 攻击距离的普通近战武器；旧版「背刺」特化在当前快照中已停用。

- 词条为 4.0 攻击、4.0 攻速、2.0 攻击距离。
- 旧版「背刺命中造成 16 点伤害并折断」已不再触发；物品说明仍保留「从背后发动攻击时造成16点伤害」的文案。
- 最大耐久 7 点，耐久耗尽后变成「断裂的简易短矛」。
- 合成表文件未启用，简易短矛当前没有生效的合成表。

## 获取途径

当前页面记录：场景里的武器点位，消耗 2 点武器点数，见[武器](../../weapons.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 武器点位 | [武器点位](../../weapons.md) | — | 1 | — | 场景里的武器点位，消耗 2 点武器点数，见[武器](../../weapons.md)。 |

单次概率：物资点指一次抽取命中该组一个槽位的概率；每次搜索抽 2–4 件（万圣惊魂夜 6–8 件），每件独立选择普通池（84%）或稀有池（16%）。任务奖励指该任务奖励桶的一次槽位抽取。数量指同一来源里同概率的槽位数或奖励槽数；合计概率 = 单次概率 × 数量，物资点即一次搜索的期望件数。任务奖励概率来自 1.12 参考数据；物品页只列普通对局的物资点，万圣惊魂夜池见[按获取途径查道具](../by-source.md#万圣惊魂夜物资点)。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:breeze_rod`，`custom_data` 为 `sharp:1b`，最大耐久 7，主手 `attack_damage` +3、`entity_interaction_range` -1。
- `advancement/simple_short_spear.json`（`player_hurt_entity`）的 `item_model` 条件已改为不存在的 `manosaba:simple_short_spear1111`，且 `effection/additional_damage/simple_short_spear.mcfunction` 第 1 至 12 行（取背刺目标、16 点 `player_attack` 伤害、折断替换）已整体注释，因此实际物品不会触发背刺效果。
- 新损坏流程在耐久耗尽（`damage` 等于 `max_damage`）时按 `item_model="manosaba:simple_short_spear"` 调用 `props_tiroaw:function/break_test.mcfunction`（L2–7）替换为同一件破损物品；旧的 `damage=6` 阈值已不适用。
- `recipe/simple_short_spear.暂注` 不是 `.json`，不会被加载；其中配方为木棍加燧石。
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/common/blue/simple_short_spear.mcfunction`
```

[← 返回道具大全](../index.md)
