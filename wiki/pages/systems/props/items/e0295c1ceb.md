# 钥匙（8 把）

**稀有度：** 白 · 冗杂之物　**来源：** [Tiroaw](../pack-tiroaw.md#%E9%92%A5%E5%8C%99)

[← 返回道具大全](../index.md)

八把钥匙分别打开对应房间的上锁私人储物箱。

- 八把钥匙：医务室钥匙、诺亚画室钥匙、楼梯隔间钥匙、杂物间钥匙、焚烧室钥匙-1、焚烧室钥匙-2、娱乐室钥匙-1、娱乐室钥匙-2。
- 钥匙不会被火焰销毁。
- 游戏内说明：「可以打开与之对应的上锁的木桶」。
- 焚烧室的两把钥匙里，钥匙-2 在 100 级档也会出现，钥匙-1 不会。

## 获取途径

当前页面记录：物资点（医务室·低档、娱乐室·低档、杂物间·低档、焚烧室·低档、画室·低档）。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 物资点 | 当前页面记录 | — | 1 | — | 物资点（医务室·低档、娱乐室·低档、杂物间·低档、焚烧室·低档、画室·低档）。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 均为 `minecraft:trial_key`，`custom_data` 分别为 `infirmary:1`、`nova_studio:1`、`stair_storage_room:1`、`storage_room:1`、`burnroom:1`、`burnroom:2`、`playroom:1`、`playroom:2`，带 `item_name="unique"` 与 `damage_resistant={"#is_fire"}`。
- 对应木桶在 `datapacks/manosaba/data/supplies/function/supply_frame/chest/container_reset.mcfunction` 里以 `lock` 组件登记。
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/common/white/keys/`
```

[← 返回道具大全](../index.md)
