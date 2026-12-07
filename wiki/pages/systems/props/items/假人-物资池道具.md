# 假人

**稀有度：** 橙 · 瑰稀之奇　**来源：** [物资池道具](../general.md#%E5%81%87%E4%BA%BA)

[← 返回道具大全](../index.md)

游戏内标注为「magic_props」。使用后在原地生成一个与你外观相同的假人。

- 使用耗时 1 s，使用后消耗。
- 假人体型 1.5 倍，生命值 4 点，不会发出声音。
- 游戏内说明为「缝上了外套的假人，远看与真人无异」。
- 合成出来的那一件游戏内标注为「主动道具」。

## 获取途径

当前页面记录：合成（1 个稻草人加 3 个针线包），见[合成表](../recipes.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 合成 | [合成表](../recipes.md) | — | 1 | — | 合成（1 个稻草人加 3 个针线包），见[合成表](../recipes.md)。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品本体 `minecraft:exposed_copper_chain`，模型 `manosaba:standing`，`custom_data` 为 `standing:2`；进度 `props_tiroaw:standing` 触发 `props_tiroaw:effection/standing/mannequin`，按使用者 UUID 与朝向召唤 mannequin（scale 1.5、max_health 4、Silent）。
- 配方：`datapacks/manosaba/data/props_tiroaw/recipe/standing.json`
- 给予函数：`datapacks/manosaba/data/general_props/function/give/orange/orange7.mcfunction`
```

[← 返回道具大全](../index.md)
