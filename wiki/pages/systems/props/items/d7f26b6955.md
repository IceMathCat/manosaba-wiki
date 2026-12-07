# 仪礼剑（已激活）

**稀有度：** 红 · 传世之作　**来源：** [Myc](../pack-myc.md#%E4%BB%AA%E7%A4%BC%E5%89%91)

[← 返回道具大全](../index.md)

只有魔女能得到它，固定放在快捷栏第 5 格。游戏内标注为「独特主动道具」，激活后标注为「独特锐利近战」。

获取时机：

- 第 1 天第 2 轮任务结束时，所有存活的魔女收到提示「<-仪礼剑已解锁->」并得到仪礼剑。
- 同一时刻全场玩家的抗性提升效果被清除。

未激活形态「仪礼剑(未激活)」：

- 右键使用后激活，激活瞬间攻击冷却被重置，可以立刻挥砍。
- 使用后进入冷却，冷却按本局参与人数：4 至 6 人 400 秒、7 至 9 人 350 秒、10 至 12 人 300 秒、13 至 15 人 250 秒、16 至 18 人 200 秒、19 至 20 人 180 秒。
- 游戏内说明：「变化为剑形态持续10秒 ,可作为致命武器使用」「在未激活时手持该物品其他玩家不可见」。后一句在本包数据包里没有对应实现。

已激活形态「仪礼剑[已激活]」：

- 激活后快捷栏第 5 格换成一把不可损坏的剑，持续 10 秒；期间经验等级被设为 10 级并每秒减 1 级，10 秒后换回未激活形态。
- 攻击伤害 21.0、攻击速度 1.0、攻击距离 3.0 格，带「横扫之刃 III」。
- 已激活的仪礼剑必须留在快捷栏第 5 格，移到其他格子或同时持有两把时会被清除。

## 获取途径

当前页面记录：第 1 天第 2 轮任务结束时由任务系统发给所有存活的魔女。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 其他 | — | — | 1 | — | 第 1 天第 2 轮任务结束时由任务系统发给所有存活的魔女。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 未激活形态为 `breeze_rod`，`item_model` 为 `manosaba:ceremonial_deactived`，`unbreakable`，`custom_data` 为 `noDrop:1b`，`use_cooldown` 组 `manosaba:ceremonial`，秒数由 `give/unique/ceremonial_sword/ceremonial_give.mcfunction` 按 `manosaba:data ready` 分档传入。
- 解锁：`datapacks/manosaba/data/tasks/function/task_frame/task_end.mcfunction` 在 `day=1`、`taskC=2` 时对 `role=3`、`dead=0` 的玩家调用 `props_myc:effection/unique/ceremonial/ceremonial_unlock`，提示后置 `cereUnlock=1`、重新给予，并执行 `effect clear @a resistance`。
- 进度 `advancement/ceremonial.json` 调用 `asks/unique/ceremonial.mcfunction`：`cereUnlock` 为 0 时直接返回；否则把攻击速度基础值先置 100 再置 4 以重置攻击冷却，并调用 `ceremonial_actived`。
- `ceremonial_actived` 把 `cereT` 置 11、把经验设为 10 级，并由 `regive/unique/ceremonial/ceremonial_actived_regive.mcfunction` 把快捷栏第 5 格换成 `netherite_sword`。
- 已激活形态：`item_model` 为 `manosaba:ceremonial_sword`，`custom_data` 为 `noDrop:1b` 与 `sharp:1b`，`unbreakable`，属性为攻击伤害 +20、攻击速度 -3.0、横扫伤害比例 +0.65（说明显示 21.0、1.0、横扫之刃 III）。
- `ceremonial_minus` 每秒把 `cereT` 与经验等级各减 1，`cereT` 为 1 时调用 `ceremonial_regive` 换回未激活形态。
- `function/props_tick.mcfunction` 每刻检查：持有两把及以上已激活形态时全部清除；已激活形态不在快捷栏第 5 格时清除。
- 给予函数：`datapacks/manosaba/data/props_myc/function/give/unique/ceremonial_sword/ceremonial_give_macro.mcfunction`
```

[← 返回道具大全](../index.md)
