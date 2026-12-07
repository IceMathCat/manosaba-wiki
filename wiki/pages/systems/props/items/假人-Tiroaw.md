# 假人

**稀有度：** 橙 · 瑰稀之奇　**来源：** [Tiroaw](../pack-tiroaw.md#%E5%81%87%E4%BA%BA)

[← 返回道具大全](../index.md)

在原地生成一个假人，骗过查寝的看守。

- 使用耗时 1 秒。
- 假人有 4 点生命值，外形与使用者相同，体型放大 1.5 倍。
- 假人必须留在自己的监舍区域内，查寝时才会被算作在场。
- 游戏内说明：「原地生成一个4点血量的假人，可以骗过查寝的看守」。

## 获取途径

当前页面记录：合成（1 个稻草人加 3 个针线包）。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 合成 | [合成表](../recipes.md) | — | 1 | — | 合成（1 个稻草人加 3 个针线包）。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:exposed_copper_chain`，`item_model` 为 `manosaba:standing`，`custom_data` 为 `standing:2`，最大耐久 1。
- `advancement/standing.json` 调用 `effection/standing/standing.mcfunction`，再以使用者 UUID 与朝向召唤 `mannequin`（`max_health` 4、`scale` 1.5、`Silent`）。
- `effection/standing/protect.mcfunction` 按玩家编号检查 10 段区域，每段覆盖 2 个编号，存在自己的假人时把 `punishTimer` 归零。
- 合成表：`datapacks/manosaba/data/props_tiroaw/recipe/standing.json`
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/common/orange/standing/standing.mcfunction`
```

[← 返回道具大全](../index.md)
