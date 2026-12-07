# 蕴含魔法的镜子碎片（每天抵挡一次）

**稀有度：** 紫 · 难遇之珍　**来源：** [Skadi](../pack-skadi.md#%E8%95%B4%E5%90%AB%E9%AD%94%E6%B3%95%E7%9A%84%E9%95%9C%E5%AD%90%E7%A2%8E%E7%89%87)

[← 返回道具大全](../index.md)

游戏内是两种同名碎片，效果不同。

- 抵消致命伤害的碎片：手持时抵消一次致命伤害并清空全部状态，随后最大生命值变为 1，提示「* 你绽开的伤口长出了玻璃纤维，然后，你整个人都变成了玻璃质的...」。
  - 触发后你的所有近战攻击都视为使用锐器，受到玩家伤害时额外受到 2 点荆棘伤害。
  - 触发后的状态没有结束条件，只在道具系统重置时清除。
- 每天抵挡一次的碎片：游戏内说明为「每天仅一次，可以抵挡任何非窒息伤害（会消耗耐久）」。抵挡伤害的实现与「每天一次」的计数方式在数据包里没有对应，待确认。

## 获取途径

当前页面记录：物资点（淋浴间·高档）；任务奖励的木桶里预置了这件道具，但预置在第 24 至 27 格，正常流程抽不到，只有随机数被惩罚或魔法改写时才可能取到。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 淋浴间·高档 | 11.11% | 1 | 11.11% | — |
| 任务奖励 | 探索 3「沐雨流光」 | 1.11% | 1 | 1.11% | 身份：杀意魔女；奖励桶：户外 |
| 任务奖励 | 调查 4「濯尘凝露」 | 1.11% | 1 | 1.11% | 身份：杀意魔女；奖励桶：户外 |
| 任务奖励 | 探索 3「沐雨流光」 | 1.11% | 1 | 1.11% | 身份：预备魔女；奖励桶：户外 |
| 任务奖励 | 调查 4「濯尘凝露」 | 1.11% | 1 | 1.11% | 身份：预备魔女；奖励桶：户外 |
| 任务奖励 | 探索 3「沐雨流光」 | 1.11% | 1 | 1.11% | 身份：共犯 / 魔女；奖励桶：户外 |
| 任务奖励 | 调查 4「濯尘凝露」 | 1.11% | 1 | 1.11% | 身份：共犯 / 魔女；奖励桶：户外 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 两种碎片共用名称「蕴含魔法的镜子碎片」（`item_name` 为紫色粗体），以 `custom_data` 区分：`mirror_shard:1b` 的载体是 `minecraft:nether_star`，`holy_mantle:1b` 的载体是 `minecraft:gunpowder`，最大堆叠都是 1。
- `mirror_shard` 带 `death_protection`（`clear_all_effects`）；死亡触发后由 `advancement/mirror_shard.json`（`used_totem`）调用 `effection/common/mirror_shard/mirror_shard_used.mcfunction`，把基础最大生命值设为 1 并给予 `props_skadi:mirror_shard_status`。
- `advancement/mirror_shard_additional_sharp.json`（`entity_hurt_player`，条件写在伤害来源上：来源是带 `mirror_shard_status` 的玩家）调用 `mirror_shard_additional_sharp.mcfunction`，执行 `clues:advance/sharp`。
- `advancement/mirror_shard_damage_check.json`（`entity_hurt_player`，自己带 `mirror_shard_status` 且来源是玩家）调用 `mirror_shard_damage_check.mcfunction`，造成 2 点 `thorns` 伤害。
- `props_tick` 对带 `mirror_shard_status` 的玩家持续生成玻璃粒子；`props_reset` 重置时撤销该进度。`mirrorShardStatus` 积分项只在重置时创建，没有被使用。
- `holy_mantle` 在整个数据包里只有给予函数，没有判定函数。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/common/purple/mirror_shard.mcfunction`、`datapacks/manosaba/data/props_skadi/function/give/common/gold/holy_mantle.mcfunction`
```

[← 返回道具大全](../index.md)
