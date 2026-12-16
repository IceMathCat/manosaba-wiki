# [AR]-TiCl₄(l)

**稀有度：** 紫 · 难遇之珍　**来源：** [Myc](../pack-myc.md#%5BAR%5D-TiCl%E2%82%84%28l%29)

[← 返回道具大全](../index.md)

丢出后在地上留下一团酸性烟雾，持续 20 秒。

- 烟雾每秒对 5 格内的玩家造成 1 点火焰伤害，并施加 3 秒缓慢、4 秒失明、4 秒黑暗。
- 使用者自己站在烟雾里同样受影响。
- 落地处留下线索物品「破碎的试剂瓶」。
- 游戏内说明：「丢出以创造一个半径5米的酸性致盲烟雾，每秒对其中的玩家造成1点火焰伤害」。
- 说明里的「[灼伤]：每次受伤都会额外附加伤害」在本包数据包里没有对应实现。

## 获取途径

当前页面记录：任务奖励（探索 1「庭中漫步」、探索 7「阴森之地」、探索 10「欢隅逸趣」、探索 15「午间小憩-6」；探索 4「烈火熊熊」、探索 13「午间小憩-5」、调查 3「安全保障」、调查 5「焚烬鉴明」，仅共犯、杀意魔女；探索 5「艺术鉴赏-1」，仅预备魔女）。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 娱乐室·稀有 | 0.24% | 1 | 0.24% | — |
| 物资点 | 医务室·稀有 | 0.5% | 1 | 0.5% | — |

单次概率：物资点指一次抽取命中该组一个槽位的概率；每次搜索抽 2–4 件（万圣惊魂夜 6–8 件），每件独立选择普通池（84%）或稀有池（16%）。任务奖励指该任务奖励桶的一次槽位抽取。数量指同一来源里同概率的槽位数或奖励槽数；合计概率 = 单次概率 × 数量，物资点即一次搜索的期望件数。任务奖励概率来自 1.12 参考数据；物品页只列普通对局的物资点，万圣惊魂夜池见[按获取途径查道具](../by-source.md#万圣惊魂夜物资点)。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `ghast_tear`，`item_model` 为 `minecraft:brown_candle`，`custom_data` 为 `ticl4:1b`，`consumable` 耗时 0。
- 进度 `advancement/ticl4.json` 调用 `effection/common/ticl4/ticl4_used.mcfunction`，生成带物品乘客的箭并按准星方向给动量。
- 落地判定在 `ticl4_inground_test.mcfunction`：乘客物品 `on_ground` 时调用 `ticl4_crush`；`predicate/arrow_inground.json` 检查的是箭的 `Item.components.item_name` 为 `weapon`，与该弹体不符。
- `ticl4_crush` 生成 `area_effect_cloud`：半径 4、每刻 +0.0025、持续 400 刻，并把 `ticl4SusT` 置 20。
- `ticl4_pool` 每秒调用 `ticl4_pool_effect`：对 `distance=..5` 的在场玩家造成 1 点 `in_fire` 伤害，并给予缓慢 3 s、失明 4 s、黑暗 4 s。
- 给予函数：`datapacks/manosaba/data/props_myc/function/give/common/purple/ticl4.mcfunction`
```

[← 返回道具大全](../index.md)
