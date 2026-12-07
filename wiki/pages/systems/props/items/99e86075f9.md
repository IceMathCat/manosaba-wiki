# 未知的药水

**稀有度：** 蓝 · 差可之具　**来源：** [物资池道具](../general.md#%E6%9C%AA%E7%9F%A5%E7%9A%84%E8%8D%AF%E6%B0%B4)

[← 返回道具大全](../index.md)

八种名称与外观完全相同的药水。

- 使用耗时 1.6 s。
- 八种实际效果与[通用道具](../common.md)里的未知的药水相同。

## 获取途径

当前页面记录：物资点（医务室·低档、医务室·中档、医务室·高档）；集体任务「有备无患」成功时，全体玩家各随机得到一瓶。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 医务室·低档 | 11.11% | ×3 | 33.33% | — |
| 物资点 | 医务室·中档 | 11.11% | ×3 | 33.33% | — |
| 物资点 | 医务室·高档 | 11.11% | ×2 | 22.22% | — |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 给予函数：`datapacks/manosaba/data/general_props/function/give/blue/potion/potion1.mcfunction` 至 `potion8.mcfunction`，`custom_data.potion` 依次为 5、1、7、4、3、6、8、2。
- 随机发放：`datapacks/manosaba/data/general_props/function/random/potion/random.mcfunction` 用 `random value 1..8` 取一瓶，由 `datapacks/manosaba/data/tasks/function/group/1_collect_drug/group1_success.mcfunction` 对全体玩家调用。
```

[← 返回道具大全](../index.md)
