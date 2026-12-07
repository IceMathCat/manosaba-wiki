# 诡血结晶（天赋「血族亲信」专属）

**稀有度：** 红 · 传世之作　**来源：** [Mtiao](../pack-mtiao.md#%E8%AF%A1%E8%A1%80%E7%BB%93%E6%99%B6)

[← 返回道具大全](../index.md)

游戏内标注为「独特主动道具」。使用后最大生命值变为 1，并获得伤害吸收。

普通形态：

- 最大生命值变为 1，获得伤害吸收 III。
- 游戏内说明为 3 分钟后恢复，数据包计时为 3600 s。

天赋「血族亲信」专属形态：

- 游戏内标注为「主动天赋道具」。
- 伤害吸收为 VII。
- 游戏内说明为 6 分钟后恢复，数据包计时为 7200 s。

两种形态共用的规则：

- 使用耗时 1.5 s。
- 计时期间每秒获得生命恢复 II 与抗性提升 I。游戏内说明为生命恢复 III 与抗性提升 II。
- 计时结束后最大生命值恢复到 20，伤害吸收被清除。
- 处于血族状态时受到火焰伤害会额外受 2 点伤害。
- 使用后主手换成线索物品「血族须知」。

## 获取途径

当前页面记录：只能由吸血鬼之牙转换获得，而正常使用吸血鬼之牙时转换条件对不上，实际拿不到这件道具。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 其他 | — | — | 1 | — | 只能由吸血鬼之牙转换获得，而正常使用吸血鬼之牙时转换条件对不上，实际拿不到这件道具。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 发放：`break_give/vampire.mcfunction` 调用 `give/unique/vampire/blood_crystallization`，按 `TalentSort` 是否为 4 给出两套 lore。
- 使用：进度 `props_mtiao:blood_crystallization` 触发 `effection/vampire/crystallization`，添加 `vampire` 标签，把最大生命值基础值设为 1，给予无限时长伤害吸收（amplifier 2，天赋 4 时 amplifier 6），并把 `vampire` 积分项设为 3600（天赋 4 时 7200）。
- 计时：`vampire_tick` 每秒把 `vampire` 减 1，给予无限时长抗性提升（amplifier 0）与生命恢复（amplifier 1）；减到 1 时 `health` 把最大生命值恢复为 20、清除伤害吸收并停止循环。
- 怕火：进度 `props_mtiao:vampire_fire`（`entity_hurt_player`，伤害类型 `minecraft:is_fire` 且非投射物，玩家带 `vampire` 标签）触发 `fire`，追加 2 点 `damage:extra_damage`。
- 线索：`crystallization` 把主手换成线索物品「血族须知」。
- 给予函数：`datapacks/manosaba/data/props_mtiao/function/give/unique/vampire/blood_crystallization.mcfunction`
```

[← 返回道具大全](../index.md)
