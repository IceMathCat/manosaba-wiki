# 吸血鬼之牙

**稀有度：** 红 · 传世之作　**来源：** [Mtiao](../pack-mtiao.md#%E5%90%B8%E8%A1%80%E9%AC%BC%E4%B9%8B%E7%89%99)

[← 返回道具大全](../index.md)

游戏内标注为「主动天赋道具」。使用后对自身造成 19 点伤害。

- 使用耗时在数据包里被设成极长，实际几乎无法用完。
- 物品冷却 120 s。
- 主手攻击伤害 +1、交互距离 -1。
- 物品初始已磨损 99 点，上限 100，使用后磨损再加 1 点。
- 游戏内说明为「受到19点伤害，该道具将转换为诡血结晶」。转换判定要求磨损为 0，使用前后都达不到，正常使用不会转换成「诡血结晶」。
- 道具包内另有一份同名定义，游戏内标注为「独特主动钝拙近战」，词条为 2.0 攻击、3.0 攻速、3.0 攻击距离，说明为「该道具获取渠道已被优化，无法正常获取使用」，数据包里没有发放它的途径。

## 获取途径

当前页面记录：由天赋「血族亲信」发放。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 天赋 | 天赋发放 | — | 1 | — | 由天赋「血族亲信」发放。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 实际发放：`datapacks/manosaba/data/talent/function/effection/4_addition_vampire/give.mcfunction`，`custom_data` 为 `{sharp:1b,vampire:1}`，攻击伤害 +1、交互距离 -1、攻击速度 +0，`consume_seconds` 为 1000000000，`use_cooldown` 120 s。
- 使用：进度 `props_mtiao:vampire_using`（`using_item`，要求 `custom_data` 含 `sharp:1b`）触发 `effection/vampire/hurt`，对自身造成 19 点 `indirect_magic` 伤害并把耐久加 1。
- 转换：`hurt` 与 `function/break_test.mcfunction` 都要求 `damage=0` 才调用 `break_give/vampire`，而物品初始 `damage` 为 99（上限 100）。
- 未被调用的定义：`datapacks/manosaba/data/props_mtiao/function/give/unique/vampire/vampire.mcfunction`，`custom_data` 只有 `vampire:1`，因此也匹配不到 `vampire_using` 进度。
```

[← 返回道具大全](../index.md)
