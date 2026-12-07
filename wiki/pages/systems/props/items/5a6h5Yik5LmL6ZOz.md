# 审判之铳

**稀有度：** 橙 · 瑰稀之奇　**来源：** [Anan](../pack-anan.md#%E5%AE%A1%E5%88%A4%E4%B9%8B%E9%93%B3)

[← 返回道具大全](../index.md)

游戏内标注为「weapon/magical props」。电磁驱动机簧，两发即止，击中目标可使其短暂丧失行动能力。

- 弹药 2 发，每次射击消耗 1 发。
- 射击冷却 0.5 s。冷却中射击提示「审判之铳正在冷却中……」。
- 弹药耗尽后提示「审判之铳已损坏，无法使用……」，无法继续射击。
- 射出的箭不造成伤害、不可拾取。命中 0.5 格内的非玩家目标时使其麻痹 1 s，并提示「一股电流贯穿了你的身体……」。
- 命中时播放雷声。
- 弩的耐久为 2 点，耗尽后应换成线索物品「损坏的审判之铳」。数据包里这条替换没有接入损坏检测。
- 回充方式在数据包里没有对应实现。

## 获取途径

当前页面记录：当前地图里没有查到发放途径。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 无 | 当前地图没有查到发放途径 | — | — | — | 当前地图里没有查到发放途径。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 初始化：`effection/stun_gun/stun_init` 把 `gun.ammo` 设为 2、`gun.cooldown` 设为 0。
- 射击：进度 `props_anan:gun_use`（`shot_crossbow`）触发 `asks/common/gun_use`，检查弹药与冷却，消耗 1 发弹药，把 `gun.cooldown` 设为 10 tick，并把最近的箭标记为 `gun_projectile`、伤害归零、不可拾取。
- 命中：`stun_tick` 每 2 tick 检查 `gun_projectile` 箭 0.5 格内的非玩家、非箭实体，命中后调用 `stun_hit`、`stun_paralyze`，给予缓慢 1 s（amplifier 254）、虚弱 1 s（amplifier 254）、漂浮 1 s（amplifier 0）并清除箭矢。
- 命中：`stun_tick` 每 2 tick 检查 `gun_projectile` 箭 0.5 格内的非玩家、非箭实体，命中后调用 `stun_hit`、`stun_paralyze`，给予缓慢 1 s（amplifier 254）、虚弱 1 s（amplifier 254）、漂浮 1 s（amplifier 0）、播放 `entity.lightning_bolt.thunder`，并清除箭矢。
- 损坏替换：`function/break_test.mcfunction` 在 `damage=2` 时调用 `break_give/stun_gun_break`；`props_anan:break_test` 不在 `datapacks/manosaba/data/manosaba/tags/function/break_test.json` 里。
- 同目录的 `stun_weather` 是按 `weather.*` 积分项计算的全局湿度机制，与本道具没有调用关系。
- 给予函数：`datapacks/manosaba/data/props_anan/function/give/common/orange/stun_gun.mcfunction`
```

[← 返回道具大全](../index.md)
