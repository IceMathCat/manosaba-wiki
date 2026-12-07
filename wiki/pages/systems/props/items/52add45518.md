# 实验型魔女因子注射剂

**稀有度：** 红 · 传世之作　**来源：** [Myc](../pack-myc.md#%E5%AE%9E%E9%AA%8C%E5%9E%8B%E9%AD%94%E5%A5%B3%E5%9B%A0%E5%AD%90%E6%B3%A8%E5%B0%84%E5%89%82)

[← 返回道具大全](../index.md)

长按 0.5 秒使用，获得 90 秒生命恢复（等级最高档），期间每秒出现不祥粒子并听到心跳声。

- 使用瞬间获得 3 秒夜视、虚弱、缓慢与 5 秒黑暗、失明，等级都是最高档，对应游戏内说明的「僵直5秒」。
- 90 秒结束后获得 180 秒中毒、30 秒缓慢 II、30 秒挖掘疲劳 III、18 秒反胃 II、6 秒黑暗 III、6 秒失明 III。
- 杀意魔女使用后额外获得永久生命恢复 I。
- 游戏内说明：「僵直5秒，获得魔女的生命恢复效果；效果结束后获得大量负面效果和3分钟中毒」。
- 使用后变为线索物品「空的注射器」。

## 获取途径

当前页面记录：任务奖励（探索 4「烈火熊熊」、调查 3「安全保障」、调查 5「焚烬鉴明」，仅预备魔女）。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 任务奖励 | 调查 5「焚烬鉴明」 | 3.33% | 1 | 3.33% | 身份：预备魔女；奖励桶：中庭 |
| 任务奖励 | 调查 3「安全保障」 | 3.33% | 1 | 3.33% | 身份：预备魔女；奖励桶：中庭 |
| 任务奖励 | 探索 4「烈火熊熊」 | 3.33% | 1 | 3.33% | 身份：预备魔女；奖励桶：中庭 |
| 任务奖励 | 调查 5「焚烬鉴明」 | 3.33% | 1 | 3.33% | 身份：共犯 / 魔女；奖励桶：中庭 |
| 任务奖励 | 调查 3「安全保障」 | 3.33% | 1 | 3.33% | 身份：共犯 / 魔女；奖励桶：中庭 |
| 任务奖励 | 探索 4「烈火熊熊」 | 3.33% | 1 | 3.33% | 身份：共犯 / 魔女；奖励桶：中庭 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `ghast_tear`，`item_model` 为 `manosaba:syringe_majo`，`custom_data` 为 `syringe_majo:1b`，`consumable` 耗时 0.5 s。
- 进度 `advancement/syringe_majo.json` 调用 `effection/common/syringe_majo/syringe_majo.mcfunction`：夜视、虚弱、缓慢各 3 s（amplifier 255），黑暗、失明各 5 s（amplifier 255），生命恢复 90 s（amplifier 255、ambient），并把 `syringeMajoMinus` 置 90。
- `syringe_majo_minus` 每秒减 1 并播放 `entity.warden.heartbeat` 与 `raid_omen` 粒子，剩 1 时调用 `syringe_majo_timeout`。
- `syringe_majo_timeout`：中毒 180 s amplifier 20、缓慢 30 s amplifier 1、挖掘疲劳 30 s amplifier 2、反胃 18 s amplifier 1、黑暗 6 s amplifier 2、失明 6 s amplifier 2，`role=4` 的玩家额外获得无限生命恢复 amplifier 0。
- 给予函数：`datapacks/manosaba/data/props_myc/function/give/common/red/syringe_majo.mcfunction`
```

[← 返回道具大全](../index.md)
