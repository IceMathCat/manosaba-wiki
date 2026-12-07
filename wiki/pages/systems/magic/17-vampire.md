# 吸血鬼（魔法 17）

近身吸血、越打越强的魔法。通常技从最近的玩家身上吸一口，解放技把自己变成吸血鬼形态，用生命上限换速度与护盾。

| 项目 | 内容 |
|---|---|
| 编号 | 17 |
| 通常技 | 生命汲取（快捷栏第 7 格） |
| 解放技 | 祭品（快捷栏第 8 格） |
| 解锁条件 | 压力值大于 50 后右键「未解锁」物品 |

## 通常技：生命汲取

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 80 MP（游戏内说明写 50 MP） |
| 冷却 | 30 s |
| 效果 | 对 4 格内最近的玩家造成 4 点伤害并给予负面效果，自己获得一层吸血鬼强化 |

- 只打 4 格内最近的玩家，造成 4 点伤害，并给予虚弱 I 与缓慢 I 各 3 s。
- 每次命中吸血鬼等级 +1。等级 1 起获得永久夜视，生命上限 +2。
- 等级 2 至 5 每级再 +2 生命上限；等级 6 起不再加生命上限，改为每次命中获得 10 s 伤害吸收。
- 每次施放都会给自己再生 III 与饱和各 3 s，是否打到人都有。
- 施放要求魔力不低于 80，实际扣除 80 MP；游戏内说明写 50 MP，以游戏内为准。

```dev
- 对 4 格内最近玩家造成 4 点 `magic` 伤害，并给 `weakness` I、`slowness` I 各 3 s。
- 每次命中吸血鬼等级（`magic17a` 相关计数）加 1；等级 1 给永久 `night_vision` 与 2 点生命上限。
- 等级 2 至 5 各再 +2 生命上限，等级 6 及以上改为给 10 s 伤害吸收。
- 每次施放给自身 `regeneration` III 3 s、`saturation` 3 s。
- 使用判定要求 MP ≥ 80，实际 `scoreboard players remove @s MP 80`。
- 效果函数：`datapacks/manosaba/data/magics/function/effection/17_vampire/`
```

## 解放技：祭品

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 5 MP（施放要求魔力不低于 90） |
| 冷却 | 8 s |
| 效果 | 进入吸血鬼形态：获得永久速度 III 与 3 s 伤害吸收 X，代价是每秒扣 1 点生命上限；再次使用取消形态 |

- 进入时立刻获得永久速度 III 与 3 s 伤害吸收 X。游戏内说明写速度 2，实际为速度 III。
- 施放要求魔力不低于 90，实际只扣 5 MP。
- 之后每秒扣 1 点生命上限，最多结算 6 次（合计 -6 上限），之后不再扣。
- 速度不会自己结束，要再按一次解除。
- 解除时速度消失。
- 形态期间每秒身上会出现一次粒子特效。

```dev
- 进入时给永久 `speed` III 与 `absorption` X 3 s，并启动每秒结算（`magic17b_20_ticks`）。
- 每 20 刻扣 1 点生命上限并累加牺牲计数，6 次后停止；`magic17b_update` 维护结算，`magic17b_again` 处理解除。
- 每秒生成 `raid_omen` 粒子。
- 使用判定：`datapacks/manosaba/data/magics/function/use/17_vampire/`
- 解锁：`datapacks/manosaba/data/magics/function/use/17_vampire/magic17_unlock.mcfunction`，判定 `witchProg` ≥ 51。
- 给予：`datapacks/manosaba/data/magics/function/magic_give/17/`
- 重新给予：`datapacks/manosaba/data/magics/function/magic_regive/17_vampire/`
```
