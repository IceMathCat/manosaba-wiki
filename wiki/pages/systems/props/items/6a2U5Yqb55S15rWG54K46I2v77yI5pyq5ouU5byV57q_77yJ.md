# 魔力电浆炸药（未拔引线）

**稀有度：** 橙 · 瑰稀之奇　**来源：** [Myc](../pack-myc.md#%E9%AD%94%E5%8A%9B%E7%94%B5%E6%B5%86%E7%82%B8%E8%8D%AF)

[← 返回道具大全](../index.md)

有两种形态：未拔引线的「魔力电浆炸药」和已拔引线的「已被拔出引线的魔力电浆炸药 [再次使用丢出]」。

- 未拔引线时右键拔出引线，物品回到主手，引线开始 5 秒倒计时，每秒一声蜂鸣。
- 拔线后再次右键丢出，炸药沿准星方向飞出，剩余时间到时爆炸；丢出后同样每秒一声蜂鸣，剩余 2 秒时响起传送门音效。
- 拔线后不丢出，5 秒到时在手中爆炸。
- 拔线后把炸药丢在地上，3 格内会被吸回持有者身边。
- 爆炸半径 4 格。爆炸时 4 格内的玩家进入「触电 II 级」，4 至 7 格的玩家进入「触电 I 级」，见[伤害与异常状态](../../damage.md)。
- 物品冷却 0.5 秒。
- 游戏内说明：「右键拔出引线（引线共持续5秒）；再次右键将其丢出，造成大量雷电和爆炸伤害」。「[触电]：暂时失能，并进入一段时间的严重虚弱状态」。「[震荡]：暂时失能」。

## 获取途径

当前页面记录：物资点（杂物间·高档）；任务奖励的木桶里预置了这件道具，但预置在第 24 至 27 格，正常流程抽不到，只有随机数被惩罚或魔法改写时才可能取到。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 杂物间·高档 | 11.11% | 1 | 11.11% | — |
| 任务奖励 | 调查 5「焚烬鉴明」 | 1.11% | ×2 | 2.22% | 身份：杀意魔女；奖励桶：中庭 |
| 任务奖励 | 调查 3「安全保障」 | 1.11% | ×2 | 2.22% | 身份：杀意魔女；奖励桶：中庭 |
| 任务奖励 | 探索 4「烈火熊熊」 | 1.11% | ×2 | 2.22% | 身份：杀意魔女；奖励桶：中庭 |
| 任务奖励 | 调查 5「焚烬鉴明」 | 1.11% | ×3 | 3.33% | 身份：共犯 / 魔女；奖励桶：中庭 |
| 任务奖励 | 调查 3「安全保障」 | 1.11% | ×3 | 3.33% | 身份：共犯 / 魔女；奖励桶：中庭 |
| 任务奖励 | 探索 4「烈火熊熊」 | 1.11% | ×3 | 3.33% | 身份：共犯 / 魔女；奖励桶：中庭 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 两种形态都是 `heavy_core`，`custom_data` 分别为 `electric_grenade:0b` 与 `electric_grenade:1b`，`use_cooldown` 0.5 s。
- 进度 `advancement/electric_grenade_warm.json` 调用 `grenade_warm`：把 `electric_grenadeT` 置 50、`electric_grenadeSound` 与 `electric_grenadeSoundT` 置 10，再由 `regive/common/electric_grenade/electric_grenade_warm.mcfunction` 放回主手。
- `grenade_minus_warm` 每 2 刻把 `electric_grenadeT` 减 1（合计 100 刻），`grenade_warm_sound_minus` 每 10 刻响一次蜂鸣；`electric_grenadeT` 为 2 时清除手中物品，为 1 时在玩家位置调用 `grenade_boom`。
- 同一函数把 3 格内带 `electric_grenade:1b` 的掉落物 `PickupDelay` 置 0 并传回玩家。
- 进度 `advancement/electric_grenade.json` 调用 `grenade_act`：生成 `heavy_core` 物品实体并继承剩余引线时间，`grenade_minus` 负责它的倒计时与爆炸。
- 传送门音效只在丢出后的 `grenade_minus` 里播放：`electric_grenadeT` 为 20 时播放 `block.portal.trigger`，每声蜂鸣时让弹体发光。
- `grenade_boom`：召唤 `Fuse:0`、`ExplosionRadius:4` 的苦力怕，对 `distance=..4` 的玩家调用 `damage:damages/shock_damage/shock_moderate`，对 `distance=4.01..7` 的玩家调用 `shock_mild`。
- 给予函数：`datapacks/manosaba/data/props_myc/function/give/common/gold/electric_grenade/electric_grenade.mcfunction`
```

[← 返回道具大全](../index.md)
