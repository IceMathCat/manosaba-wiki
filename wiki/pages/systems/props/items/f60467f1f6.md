# 西洋长剑

**稀有度：** 红 · 传世之作　**来源：** [Skadi](../pack-skadi.md#%E8%A5%BF%E6%B4%8B%E9%95%BF%E5%89%91)

[← 返回道具大全](../index.md)

游戏内标注为「主动锐利近战」。使用后招架，后撤之后可以猛冲。

- 词条：2.0 攻击、1.8 攻速、3.1 攻击距离，使用冷却 10 秒。
- 招架：使用后 1 秒内受伤即招架成功，显示「🛡」；招架失败则获得 4 秒虚弱 II，并禁用后撤 4 秒。
- 招架期间获得 1 秒抗性提升 V。
- 后撤：主手手持并在地面上蹲下时，消耗饱食度向后撤一步，冷却 1 秒。
- 猛冲窗口只在物品的 10 秒冷却结束后才出现。
- 猛冲：后撤后 0.5 至 0.6 秒内使用可以向前猛冲，攻击力 +18，持续约 0.5 秒。
- 刚好在 0.55 秒使用时为完美，额外获得 1 秒抗性提升 III；偏早显示「Early 🗡 Early」，偏晚显示「Late 🗡 Late」，窗口外使用显示「∅」。
- 猛冲命中时显示「¤」。

## 获取途径

当前页面记录：场景里的武器点位，40% 概率保留 1 处，消耗 5 点武器点数，见[武器](../../weapons.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 武器点位 | [武器点位](../../weapons.md) | — | 1 | — | 场景里的武器点位，40% 概率保留 1 处，消耗 5 点武器点数，见[武器](../../weapons.md)。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:netherite_sword`，`item_model` 为 `manosaba:rapier`，`custom_data` 为 `sharp:1b`，不可损坏，`use_cooldown` 10 s（冷却组 `manosaba:rapier`）；属性修正为主手攻击伤害 +1、交互距离 +0.1、攻击速度 -2.2。
- 使用后由 `advancement/rapier.json`（`consume_item`，`item_model` 为 `manosaba:rapier`）调用 `effection/common/rapier/rapier_used.mcfunction`：`rapierBackStepTimer` 大于 0 时加 `rapier_lunge_check` 标签；每次使用把 `rapierLungeCD` 加 200（10 秒）；不在后撤窗口时给予 1 s `resistance` 等级 4 与 1 s `weakness` 等级 127，并把 `rapierBlockTimer` 加 21；1 刻后由 `regive/common/rapier/` 把物品放回。另有一行把 `rapierBackStepTimer` 写进虚拟玩家 `test` 的 `rapierLungeCD`，不生效。
- 招架：`advancement/rapier_block.json`（`entity_hurt_player`，`rapierBlockTimer` 为 2 至 21）调用 `rapier_block_success.mcfunction`，显示「🛡」；`rapier_block_tick.mcfunction` 在计时归 1 且未成功时给予 4 s `weakness` 等级 1，并把 `rapierBackStepCD` 设为 80（4 秒）。
- 后撤：`rapier_hold_tick.mcfunction` 在主手持有且下蹲时调用 `rapier_hold_shift.mcfunction`；`rapierBackStepCD` 与 `rapierLungeCD` 都不大于 0 且脚下不是空气时，施加 1 s `hunger` 等级 15，位移 `absolute_motion_core {x:0,y:0.2,z:0}` 与 `local_motion_core {x:0,y:0,z:-0.6}`，把 `rapierBackStepTimer` 设为 30、加 `rapier_lunge_valid` 标签，`rapierBackStepCD` 加 20。
- 猛冲：`rapier_hold_charge.mcfunction` 在带 `rapier_lunge_check` 标签且 `rapierBackStepTimer` 为 17 至 19 时（使用发生在下一刻，对应计时 18 至 20）位移 `local_motion_core {x:0,y:0,z:2}` 与 `absolute_motion_core {x:0,y:-0.8,z:0}`，加攻击伤害 +18、攻击速度 +1024 的 `manosaba:rapier` 修正，计时归 8 时移除；计时 18 时给予 1 s `resistance` 等级 2 并显示 Perfect，19 显示 Early，17 显示 Late。
- 猛冲命中：`advancement/rapier_lunge_hit.json`（`player_hurt_entity`，`rapierBackStepTimer` 为 8 至 19 且 `rapierLungeSuccessBoolean` 为 1）调用 `rapier_lunge_hit.mcfunction`，显示「¤」。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/red/rapier.mcfunction`
```

[← 返回道具大全](../index.md)
