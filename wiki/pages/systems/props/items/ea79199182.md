# 手杖

**稀有度：** 橙 · 瑰稀之奇　**来源：** [Tiroaw](../pack-tiroaw.md#%E6%89%8B%E6%9D%96)

[← 返回道具大全](../index.md)

游戏内标注为「独特主动道具」。改变使用者的阵营。

- 使用耗时 0.5 秒。
- 预备魔女使用后转为共犯，屏幕显示「共犯」，其他共犯看到「辅助魔女，处分掉岛上的所有预备魔女！」，4 秒后重新判定游戏结束。
- 共犯或魔女使用：提示「手杖已销毁」，手杖消失。
- 杀意魔女使用：提示「你的恨意不允许这种行为」，手杖保留。
- 游戏内说明为「交给预备魔女使用可使其转化为共犯，其余角色使用则会销毁此道具。」，数据包里杀意魔女使用会保留手杖。
- 存活玩家只剩 2 人时，场上的魔女会收到一把手杖，提示「手杖已解锁！」。

## 获取途径

当前页面记录：存活玩家只剩 2 人时，场上的魔女会得到一把手杖。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 其他 | — | — | 1 | — | 存活玩家只剩 2 人时，场上的魔女会得到一把手杖。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:bamboo`，`item_model` 为 `minecraft:netherite_hoe`，`custom_data` 为 `cane:1`，带 `damage_resistant`。
- 给予时打上 `cane_given` 标记并输出「手杖已解锁！」。
- `advancement/cane.json` 调用 `effection/cane/cane.mcfunction`：`role` 为 2 或 3 时销毁，为 4 时返还，其余把 `role` 设为 2、改写 `game:player.<编号>.role`，并 4 秒后调度 `manosaba:game/game_end/game_end_detect`。
- 阵营编号见 `datapacks/manosaba/data/manosaba/function/framework/players/role/role_assign/README.md`：1 预备魔女、2 共犯、3 魔女、4 杀意魔女。
- 外部调用：`datapacks/manosaba/data/manosaba/function/game/game_end/game_end_detect.mcfunction`
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/unique/cane/cane.mcfunction`
```

[← 返回道具大全](../index.md)
