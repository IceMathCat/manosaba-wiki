# 弩枪

**稀有度：** 橙 · 瑰稀之奇　**来源：** [通用道具](../common.md#%E5%BC%A9%E6%9E%AA)

[← 返回道具大全](../index.md)

游戏内标注为「远程」。发射弩箭，冷却 5 秒。

- 游戏内显示攻击力 13.0、冷却 5.0 s。
- 耐久 5 点。
- 游戏内说明为「会客厅墙上悬挂的弩，保存完好，击发功能正常」。
- 射出的光灵箭持续时间归零；射出的普通箭速度变为 2.5 倍、伤害固定为 1。
- 需要弩箭作为弹药。

## 获取途径

当前页面记录：场景里的武器点位，弩枪不参与随机，全图只有 1 个点位，消耗 4 点武器点数，见[武器](../../weapons.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 武器点位 | [武器点位](../../weapons.md) | — | 1 | — | 场景里的武器点位，弩枪不参与随机，全图只有 1 个点位，消耗 4 点武器点数，见[武器](../../weapons.md)。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品：`minecraft:crossbow`，`max_damage` 5，`use_cooldown` 5 s。
- 射击：进度 `props:crossbow_shot_mainhand`、`props:crossbow_shot_offhand` 触发 `asks/unique/crossbow_shot`，把刚射出的 `spectral_arrow` 的 `Duration` 设为 0，把普通 `arrow` 的 `Motion` 乘 2.5、`damage` 设为 1。
- 给予函数：`datapacks/manosaba/data/props/function/give/unique/crossbow/crossbow.mcfunction`
```

[← 返回道具大全](../index.md)
