# 东方宗师(开)

**稀有度：** 紫 · 难遇之珍　**来源：** [Songbing](../pack-songbing.md#%E4%B8%9C%E6%96%B9%E5%AE%97%E5%B8%88)

[← 返回道具大全](../index.md)

开启后获得 15 秒速度 II、跳跃提升 III 与伤害吸收 II，再次使用关闭并清除增益。

关形态「东方宗师(关)」：

- 使用耗时 1 s，切换为「东方宗师(开)」，并获得 15 s 速度 II、跳跃提升 III、伤害吸收 II。

开形态「东方宗师(开)」：

- 使用耗时 1 s，切回「东方宗师(关)」，并清除速度、跳跃提升与伤害吸收。
- 手持开形态时每秒损耗 1 点耐久。耐久上限 45，耗尽后物品损坏消失。

两种形态共用的规则：

- 物品冷却 10 s。

## 获取途径

当前页面记录：关形态可由三略、孙子兵法、九字真言各 1 无序合成，见[合成表](../recipes.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 合成 | [合成表](../recipes.md) | — | 1 | — | 关形态可由三略、孙子兵法、九字真言各 1 无序合成，见[合成表](../recipes.md)。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 切换：进度 `props_songbing:eastern_on`、`props_songbing:eastern_off`（`consume_item`，按 `item_model` 区分）触发 `asks/common/eastern_on`、`eastern_off`，再由 `regive/common/master/on`、`off` 换回物品。
- 增益：`effection/eastern/eastern_give` 给予 15 s 速度（amplifier 1）、跳跃提升（amplifier 2）、伤害吸收（amplifier 1）；`eastern_clear` 清除三种效果。
- 耐久：`props_tick` 每 tick 调用 `regive/common/master/eastern_damage`，用 `BookTime` 与 `OrientalTime` 控制为每 20 tick 推进 1 点；`damage_mainhand` 在 `BookDamage` 达到 45 时清空物品并播放损坏音效。
- 配方：`datapacks/manosaba/data/props_songbing/recipe/eastern_master.json`
- 给予函数：`datapacks/manosaba/data/props_songbing/function/give/common/purple/eastern_master/eastern_master_off.mcfunction`、`eastern_master_on.mcfunction`
```

[← 返回道具大全](../index.md)
