# 妖刀

**稀有度：** 红 · 传世之作　**来源：** [Tiroaw](../pack-tiroaw.md#%E5%A6%96%E5%88%80)

[← 返回道具大全](../index.md)

游戏内标注为「weapon/magical props」。攻击时对周围所有玩家造成饥饿伤害。

- 词条为攻击 +6、攻速 -2.4，属性显示被隐藏。
- 手持时，4 格内每有一名其他存活玩家，就对每人造成 30 点饥饿伤害。
- 每命中一名玩家，使用者自己的最大生命值减少 7 点。
- 触发后有 11 刻冷却，周围没有其他玩家时不触发。
- 触发时使用者看到「你的一部分，随着他们的生命一并消逝了」。
- 被波及的玩家看到「这柄刀从未忘记，她最后许愿时灼热的颤抖」。
- 无法丢弃。
- 游戏内说明：「你用鲜血写就承诺」「以杀戮平息它的怒火」「而代价，则是你的一切」。

## 获取途径

当前页面记录：当前地图里没有查到发放途径。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 无 | 当前地图没有查到发放途径 | — | — | — | 当前地图里没有查到发放途径。 |

单次概率：物资点指一次抽取命中该组一个槽位的概率；每次搜索抽 2–4 件（万圣惊魂夜 6–8 件），每件独立选择普通池（84%）或稀有池（16%）。任务奖励指该任务奖励桶的一次槽位抽取。数量指同一来源里同概率的槽位数或奖励槽数；合计概率 = 单次概率 × 数量，物资点即一次搜索的期望件数。任务奖励概率来自 1.12 参考数据；物品页只列普通对局的物资点，万圣惊魂夜池见[按获取途径查道具](../by-source.md#万圣惊魂夜物资点)。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:beacon`，`item_model` 为 `manosaba:katana`，带 `binding_curse`，最大堆叠 1，主手 `attack_damage` +6、`attack_speed` -2.4。
- `props_tick` 对主手或副手持有该物品、`attack_cooling` 为 0 的存活玩家调用 `effection/activatied_katana/activatied_katana.mcfunction`：统计 4 格内其他存活玩家并把 `PropsBool` 减 7，为 0 时返回；否则对每人造成 30 点 `starve` 伤害，把 `attack_cooling` 设为 11，再以 `PropsBool` 调用 `api/health_operation/data_get`。
- 血液献祭时 `asks/common/blood_sacrifice/detect.mcfunction` 只对 `minecraft:bell` 版的妖刀调用 `regive/common/activatied_katana/`。
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/common/red/activatied_katana.mcfunction`
```

[← 返回道具大全](../index.md)
