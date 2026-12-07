# 真正的手枪

**稀有度：** 橙 · 瑰稀之奇　**来源：** [Myc](../pack-myc.md#%E7%9C%9F%E6%AD%A3%E7%9A%84%E6%89%8B%E6%9E%AA)

[← 返回道具大全](../index.md)

游戏内标注为「独特远程」。弹容 6 的左轮，右键射击，冷却 0.5 秒。

- 拿到时枪内已有 3 发子弹。
- 每射一发生成一支可穿透 4 个目标的箭，箭的伤害值为 1.5；游戏内说明显示攻击伤害 16.0，两者不一致，实际伤害计算未验证。
- 射击后视角上抬到前方 10 格、上方 0.4 格的位置。
- 弹药打空后不能再射击，需要用 .357 Magnum (125gr) FMJ 装填。
- 创造模式下射击不消耗弹药。
- 游戏内说明：「一把很有分量的手枪,击发功能正常。」

## 获取途径

当前页面记录：场景里的武器点位，固定 1 处，消耗 4 点武器点数，见[武器](../../weapons.md)。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 武器点位 | [武器点位](../../weapons.md) | — | 1 | — | 场景里的武器点位，固定 1 处，消耗 4 点武器点数，见[武器](../../weapons.md)。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `iron_ingot`，`item_model` 为 `manosaba:revolver`，`max_damage` 为 6（已用弹药数），给予时 `damage` 为 3，`use_cooldown` 组 `manosaba:revolver`、0.5 s。
- 进度 `advancement/realgun.json` 调用 `asks/unique/realgun.mcfunction`，主手不是手枪时改用副手。
- `effection/unique/realgun/mainhand`：`RGammo` 为 6 及以上时不射击；生成 `damage:1.5`、`PierceLevel:4`、`life:1199`、`Invulnerable` 的箭，乘客是 `bamboo_button` 的物品展示；后坐力为 `positioned ^ ^0.4 ^10 run rotate @s facing ~ ~ ~`；创造模式不计数。
- 射击与装填后由 `regive/unique/realgun/mainhand_delay` 或 `offhand_delay` 重新给予；重新给予的版本没有 `item_name="weapon"`。
- 武器点位版本定义在 `datapacks/manosaba/data/manosaba/function/weapon/main/summon/revolver/revolver_all.mcfunction`。
- 给予函数：`datapacks/manosaba/data/props_myc/function/give/unique/real_gun/realgun_give.mcfunction`
```

[← 返回道具大全](../index.md)
