# 幽灵（魔法 20）

隐身加零重力潜行，或用一次几乎不可能再用第二次的死亡诅咒，把对手的生命上限压到 1 点。

| 项目 | 内容 |
|---|---|
| 编号 | 20 |
| 通常技 | 幽灵形态（快捷栏第 7 格） |
| 解放技 | 死亡诅咒（快捷栏第 8 格） |
| 解锁条件 | 压力值大于 50 后右键「未解锁」物品 |

## 通常技：幽灵形态

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 50 MP |
| 冷却 | 3 s |
| 效果 | 在正常形态和幽灵形态间切换。幽灵形态获得隐身和零重力，维持 12 s 几乎是极限 |

- 开启：重力关闭、获得永久隐身，提示「[幽灵] 已启用幽灵形态」。
- 隐身不会自己消失，但开启满 12 s 后开始每 2 s 掉 2 点生命，直到解除形态。12 s 是安全上限。
- 解除：重力恢复、隐身清除，获得 4 s 缓降，提示「[幽灵] 已禁用幽灵形态」。
- 解除后掉血也一起停。

```dev
- 开启：重力基数置 0，给永久 `invisibility`，状态 `ghost_state` 记为 1。
- 12 s 后 `magic20a_fire` 每 2 s 对自身造成 2 点 `magic` 伤害，直到解除。
- 关闭：恢复默认重力、清隐身、给 `slow_falling` II 4 s，状态归 0，并取消伤害循环。
- 切换入口 `magic20a_toggle.mcfunction`；效果目录 `datapacks/manosaba/data/magics/function/effection/20_ghost/`
```

## 解放技：死亡诅咒

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 100 MP |
| 冷却 | 999 s |
| 效果 | 指向敌人，将其生命值上限变为 1。自己永久获得凋零效果 |

- 施放瞬间自己就获得永久凋零 I，会一直掉血，没有解除办法。
- 沿准星最多 30 格，遇到方块或命中其他玩家、生物即停止。
- 命中后目标生命上限直接变成 1 点，之后任何一次伤害都能打倒他。
- 冷却 999 s，实际每局只能用一次。

```dev
- 施放时给自身永久 `wither` I。
- 从眼睛位置沿视线推进射线，最多 30 格（`magic20b_cast_step`、`magic20b_cast_at`）。
- 命中后把目标生命上限基数设为 1。
- `cd2` 置 999，而冷却递减只处理 1 至 998，因此该技能每局只触发一次。
- 使用判定：`datapacks/manosaba/data/magics/function/use/20_ghost/`
- 解锁：`datapacks/manosaba/data/magics/function/use/20_ghost/magic20_unlock.mcfunction`，判定 `witchProg` ≥ 51。
- 给予：`datapacks/manosaba/data/magics/function/magic_give/20/`
- 重新给予：`datapacks/manosaba/data/magics/function/magic_regive/20_ghost/`
```
