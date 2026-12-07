# 癫狂之触

**稀有度：** 紫 · 难遇之珍　**来源：** [Mtiao](../pack-mtiao.md#%E7%99%AB%E7%8B%82%E4%B9%8B%E8%A7%A6)

[← 返回道具大全](../index.md)

游戏内标注为「主动天赋道具」。把天赋「狂嗜无度」的状态切换为「癫狂」。

- 使用耗时 2 s，物品冷却 90 s，使用后物品会回到手中。
- 状态持续约 50 s。
- 状态期间镜头持续摇晃，使用者获得 15% 攻击伤害加成，移动速度提升到原来的 1.8 倍。
- 使用时获得 3 s 黑暗与 3 s 缓慢。
- 状态期间每 9 s 出现一次幻听：洞穴环境声、1 s 隐身、2 s 失明、1 s 缓慢。
- 其他处于该状态的非天赋玩家每 9 s 受到 2 点伤害、5 s 失明、5 s 缓慢与恶魂音效。

## 获取途径

当前页面记录：由天赋「狂嗜无度」发放。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 天赋 | 天赋发放 | — | 1 | — | 由天赋「狂嗜无度」发放。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 使用：进度 `props_mtiao:tablet` 触发 `effection/tablet/consume`，把 `scatter` 设为 1000，给予 3 s 黑暗与 3 s 缓慢，并对 `TalentSort=23` 的玩家添加 `scatter` 攻击伤害修正（0.15，`add_multiplied_total`）、把移速基础值设为 0.18。
- 状态循环：`datapacks/manosaba/data/talent/function/effection/23_ability_narcolepsy/scatter.mcfunction` 每 tick 把 `scatter` 减 1 并调用 `api:camera_shaking/camera_shaking_core`；归零时移除攻击伤害修正、恢复移速 0.1。
- 幻听：`scatter` 期间 `hallucination` 归零时调用 `hallucination.mcfunction`，对天赋持有者播放洞穴环境声并给予 1 s 隐身、2 s 失明、1 s 缓慢（amplifier 2），对其他 `scatter` 大于 0 的玩家造成 2 点伤害、5 s 失明、5 s 缓慢（amplifier 3）与恶魂音效；随后把 `hallucination` 设为 180。
- 重新给予：`regive/common/tablet_mainhand.mcfunction`、`tablet_offhand.mcfunction`
- 给予函数：`datapacks/manosaba/data/props_mtiao/function/give/unique/tablet/tablet.mcfunction`
- 天赋发放：`datapacks/manosaba/data/talent/function/effection/23_ability_narcolepsy/give.mcfunction`
```

[← 返回道具大全](../index.md)
