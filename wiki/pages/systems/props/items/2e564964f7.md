# 雨伞（橙）

**稀有度：** 橙 · 瑰稀之奇　**来源：** [Tiroaw](../pack-tiroaw.md#%E9%9B%A8%E4%BC%9E)

[← 返回道具大全](../index.md)

紫色与橙色两种，游戏内名称都是「雨伞」。

- 紫伞：手持时额外获得 4 护甲值；按住使用键获得 1 秒缓降。
- 橙伞：伞尾系着蒲公英的茎秆，游戏内说明为「拿着它总有一种莫名的安心」。
- 橙伞同样带缓降，另有死亡保护：死亡时抵消致命伤害，清除全部状态，获得 10 秒隐形、10 秒生命恢复 I、5 秒伤害吸收。
- 橙伞放在背包或副手时，死亡保护由死亡判定触发，伤害吸收为 IV 级；物品自带的死亡保护里伤害吸收为 II 级。
- 携带任意一把伞击杀其他玩家时，伞会被清空并换成「诡异的雨伞」。
- 耐久 2 点。

## 获取途径

当前页面记录：紫伞由加木棍或扫帚棍合成的坏掉的雨伞再加针线包合成；橙伞由紫伞加光秃秃的蒲公英或滨菊合成。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 合成 | [合成表](../recipes.md) | — | 1 | — | 紫伞由加木棍或扫帚棍合成的坏掉的雨伞再加针线包合成；橙伞由紫伞加光秃秃的蒲公英或滨菊合成。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 紫伞为 `minecraft:waxed_exposed_copper_door`，`custom_data` 为 `umbrella:1`，`armor` 修正 +4，最大耐久 2，使用耗时 32767（按住）。
- 橙伞（给予版）为 `minecraft:oxidized_copper_door`，`item_model` 为 `manosaba:decorated_umbrella`，`custom_data` 为 `umbrella:1`，带 `death_protection`。
- `advancement/normal_umbrella.json`（`using_item`，条件 `umbrella:1`）调用 `effection/umbrella/normal_umbrella.mcfunction`，给予 1 秒 `slow_falling` 等级 1。
- `advancement/kill_other.json`（`player_killed_entity`，背包内有 `umbrella:1`）调用 `effection/umbrella/loss_effect.mcfunction`。
- `dead_test/prop_dead_test.mcfunction` 检测背包或副手的 `decorated_umbrella`，调用 `asks/common/umbrella_protection/death.mcfunction`（`invisibility` 等级 1、`regeneration` 等级 0、`absorption` 等级 3）。
- 合成表：`recipe/broken_umbrella_2.json`、`recipe/decorated_umbrella.json`；配方产出的橙伞 `item_model` 为 `manosaba:umbrella`，死亡保护为 `invisibility` 等级 0、`absorption` 等级 1。
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/common/purple/umbrella/umbrella.mcfunction`、`datapacks/manosaba/data/props_tiroaw/function/give/unique/dandelion/decorated_umbrella.mcfunction`
```

[← 返回道具大全](../index.md)
