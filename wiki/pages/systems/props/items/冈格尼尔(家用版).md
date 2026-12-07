# 冈格尼尔(家用版)

**稀有度：** 紫 · 难遇之珍　**来源：** [Songbing](../pack-songbing.md#%E5%86%88%E6%A0%BC%E5%B0%BC%E5%B0%94%28%E5%AE%B6%E7%94%A8%E7%89%88%29)

[← 返回道具大全](../index.md)

游戏内标注为「weapon」。右键消耗 1 点耐久，把使用者传送到投掷物落点。

- 使用耗时 0.75 s，沿准星方向投出。
- 落地时把使用者传送到落点，物品带着新的耐久回到手中。
- 耐久上限 12，损坏后替换为线索物品「废弃长枪」。
- 物品冷却 10 s。
- 主手攻击伤害 +5、实体交互距离 +1.5、攻击速度 +1。
- 游戏内说明为「它能将你扔出去，就像钩锁一样」。
- 配方文件没有 .json 扩展名，不会生效。

## 获取途径

当前页面记录：当前地图里没有查到发放途径。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 无 | 当前地图没有查到发放途径 | — | — | — | 当前地图里没有查到发放途径。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 投掷：进度 `props_songbing:gungnir`（`consume_item`）触发 `effection/gungnir/gungnir_tp`，读取主手 `damage` 加 1，达到 12 时只播放盾牌损坏音效并返回，否则召唤载有雪球的 `gungnir_carrier` 盔甲架。
- 落地：`onground` 检测落地后 `on_landing` 传送带 `gungnirthrow` 标签的玩家，并调用 `regive/common/gungnir/gungnir` 按新的磨损值重发物品。
- 另一条路径：进度 `props_songbing:gungnir_ask` 触发 `asks/common/gungnir`，同样把 `gun_damage` 加 1 并重发物品。
- 损坏替换：`break_test` 在 `damage=11` 或 12 时调用 `break_give/gungnir_break`。
- 未加载的配方：`datapacks/manosaba/data/props_songbing/recipe/gungnir`
- 给予函数：`datapacks/manosaba/data/props_songbing/function/give/common/purple/gungnir.mcfunction`
```

[← 返回道具大全](../index.md)
