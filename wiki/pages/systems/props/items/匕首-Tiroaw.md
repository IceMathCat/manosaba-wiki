# 匕首

**稀有度：** 橙 · 瑰稀之奇　**来源：** [Tiroaw](../pack-tiroaw.md#%E5%8C%95%E9%A6%96)

[← 返回道具大全](../index.md)

使用后会触发血液献祭。

- 词条为 4.0 攻击、5.0 攻速、2.5 攻击距离；放在副手时移动速度 +20%。
- 耐久 12 点，降到 11 点时变成「损坏的匕首」。
- 使用 1 秒后触发血液献祭：得到一把新的匕首，并染上「静脉出血」。
- 手持[典狱长雕像](./%E5%85%B8%E7%8B%B1%E9%95%BF%E9%9B%95%E5%83%8F.md)时使用匕首，会把雕像激活。
- 游戏内说明：「一把普通的匕首? 做工较为精细。」

## 获取途径

当前页面记录：场景里的武器点位，固定 1 处，消耗 4 点武器点数，见[武器](../../weapons.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 武器点位 | [武器点位](../../weapons.md) | — | 1 | — | 场景里的武器点位，固定 1 处，消耗 4 点武器点数，见[武器](../../weapons.md)。 |

单次概率：物资点指一次抽取命中该组一个槽位的概率；每次搜索抽 2–4 件（万圣惊魂夜 6–8 件），每件独立选择普通池（84%）或稀有池（16%）。任务奖励指该任务奖励桶的一次槽位抽取。数量指同一来源里同概率的槽位数或奖励槽数；合计概率 = 单次概率 × 数量，物资点即一次搜索的期望件数。任务奖励概率来自 1.12 参考数据；物品页只列普通对局的物资点，万圣惊魂夜池见[按获取途径查道具](../by-source.md#万圣惊魂夜物资点)。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:breeze_rod`，`item_model` 为 `manosaba:dagger`，`custom_data` 为 `sharp:1b`，最大耐久 12，主手 `attack_damage` +3、`entity_interaction_range` -0.5、`attack_speed` +1，副手 `movement_speed` +0.02。
- `advancement/blood_sacrifice.json`（`consume_item`，条件 `item_model` 为 `manosaba:dagger`）调用 `asks/common/blood_sacrifice/detect.mcfunction`：给予新匕首，把 `bleed_degree` 设为 3、`bleed_stat` 设为 160，并按手位激活雕像或 `minecraft:bell` 版的妖刀。
- `function/break_test.mcfunction` 在 `damage=11` 时换成「损坏的匕首」。
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/common/orange/dagger.mcfunction`
```

[← 返回道具大全](../index.md)
