# 动能辅助装置

**稀有度：** 橙 · 瑰稀之奇　**来源：** [Skadi](../pack-skadi.md#%E5%8A%A8%E8%83%BD%E8%BE%85%E5%8A%A9%E8%A3%85%E7%BD%AE)

[← 返回道具大全](../index.md)

手持时摔落阈值升高，使用后向前冲刺一段距离。

- 主手或副手拿着时摔落阈值 +4 格。
- 物品冷却 20 秒，使用后向前冲刺并略微抬升。
- 冲刺的具体速度与距离待确认。
- 游戏内说明：「手持时摔落阈值升高；使用后向前冲刺一段距离」。

## 获取途径

当前页面记录：任务奖励的木桶里预置了这件道具，但预置在第 24 至 27 格，正常流程抽不到，只有随机数被惩罚或魔法改写时才可能取到。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 任务奖励 | 探索 10「欢隅逸趣」 | 1.11% | 1 | 1.11% | 身份：杀意魔女；奖励桶：娱乐室 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:gunpowder`，`item_model` 为 `manosaba:dynamic_auxiliary_device`，最大堆叠 1，使用冷却 20 s（冷却组 `manosaba:dynamic_auxiliary_device`），`custom_data` 为 `dynamic_auxiliary_device:1b`。
- 主手与副手各带 `safe_fall_distance` 修正 +4。
- 使用后由 `advancement/dynamic_auxiliary_device.json` 调用 `effection/common/dynamic_auxiliary_device/dynamic_auxiliary_device_used.mcfunction`：加 `dynamic_auxiliary_device` 标签，`dynamicAuxiliaryDeviceEffect` 加 10，调用 `api:explosion_motion/absolute_motion_core {x:0,y:0.3,z:0}` 与 `local_motion_core {x:0,y:0,z:1}`，播放喷气音效并生成白烟粒子；1 刻后由 `regive/common/dynamic_auxiliary_device/` 把物品放回。
- `dynamic_auxiliary_device_tick.mcfunction` 逐刻把 `dynamicAuxiliaryDeviceEffect` 减 1，大于 0 时生成 `cloud` 粒子，计数为 8 时播放 `block.note_block.bit`。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/gold/dynamic_auxiliary_device.mcfunction`
```

[← 返回道具大全](../index.md)
