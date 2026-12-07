# 献祭匕首

**稀有度：** 橙 · 瑰稀之奇　**来源：** [Tiroaw](../pack-tiroaw.md#%E7%8C%AE%E7%A5%AD%E5%8C%95%E9%A6%96)

[← 返回道具大全](../index.md)

游戏内标注为「weapon/magic props」。献祭自己，复活一名死亡玩家。

- 按住使用键约 15 秒，屏幕依次出现「刀尖指向胸膛」「胸膛绽出血花」「刀锋刺入心脏」等标题。
- 中途松手会中断，需要重新开始。
- 献祭完成后使用者死亡，聊天栏向其他玩家列出可点击的「［复活］」。
- 点击「［复活］」的玩家复活，传送到最近的假人处，并得到一颗蒲公英种子。
- 场上没有假人时的复活位置待确认。
- 使用者倒下时屏幕显示「心脏就此停歇」。
- 词条为 4.0 攻击、4.0 攻速、3.0 攻击距离，副手移动速度 +20%。

## 获取途径

当前页面记录：合成（本体是木镐的匕首加蒲公英溶液），两种材料当前都没有发放途径，做不出来。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 合成 | [合成表](../recipes.md) | — | 1 | — | 合成（本体是木镐的匕首加蒲公英溶液），两种材料当前都没有发放途径，做不出来。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:wooden_pickaxe`，`item_model` 为 `manosaba:dagger`，`custom_data` 为 `immolate:1`，最大耐久 12，主手 `attack_damage` +3、`entity_interaction_range` -1、`attack_speed` +1，副手 `movement_speed` +0.02。
- `advancement/immolate.json`（`using_item`）调用 `effection/dandelion/immolate.mcfunction`；`asks/common/immolate.mcfunction` 在连续使用（`last_using_time` 在 0..20 刻内）时累加 `immolate`，中断时置 -1。
- 计数 0、50、100、150、200、240、260 刻播放标题，297 刻调用 `asks/unique/rebrith.mcfunction`，298 刻杀死使用者，299 刻给最近的 `mannequin` 打 `reborn_point`，300 刻显示「心脏就此停歇」。
- `rebrith` 取出触发值并调用 `effection/dandelion/rebrith_done.mcfunction`：把该玩家 `dead` 归零、`ready` 置 1、传送到 `reborn_point`、切为冒险模式并给予蒲公英种子。
- 合成表：`datapacks/manosaba/data/props_tiroaw/recipe/immolate_dagger.json`（配方产物为 `minecraft:wooden_axe`，不带属性修正与耐久）
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/unique/dandelion/immolate_dagger.mcfunction`
```

[← 返回道具大全](../index.md)
