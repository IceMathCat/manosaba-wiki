# 魔阵（魔法 12）

布置回复魔力的法阵，并能把法阵转成伤害陷阱的魔法。

| 项目 | 内容 |
|---|---|
| 编号 | 12 |
| 通常技 | 魔力法阵（快捷栏第 7 格） |
| 解放技 | 法阵反噬（快捷栏第 8 格） |
| 解锁条件 | 压力值大于 50 后右键「未解锁」解锁 |

## 通常技：魔力法阵

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 60 MP |
| 冷却 | 20 s |
| 持续时间 | 10 s |
| 效果 | 创建魔力法阵，范围内玩家每秒回复 4 MP |

- 右键使用，脚下出现一块 4 × 4 格的青色法阵，持续 10 s。
- 每 1 s 为 4 格内的玩家回复 4 MP。
- 法阵每刻缓慢旋转，边缘有末地烛粒子，中心有附魔光点，远处也能看到。
- 法阵反噬造成的伤害，算在施放该法阵的人头上，而不是算在施放法阵反噬的人头上。

```dev
- 使用判定 `magics:use/12_charge/magic_12a_ask`：`MP ≥ 60`、`cd1 = 0`；`MP -= 60`、`cd1 = 20`。
- `magic12a` 召唤 `block_display`，`block_state:cyan_concrete`，`transformation` 的 `scale` 为 `[4f,0.1f,4f]`、`translation` 为 `[-2f,-0.05f,-2f]`，`data.lifetime:200`，并把施法者 UUID 写入 `data.owner_uuid`。
- `magic12a_update`：每 20 刻对 `@a[distance=..4]` 执行 `MP += 4` 与 `MP_B_conut += 1`，同时发 `happy_villager` 粒子；`Rotation[0] += 2` 旋转；四个方向 `^ ^ ^4` 发 `end_rod` 粒子。
```

## 解放技：法阵反噬

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 80 MP |
| 冷却 | 120 s |
| 效果 | 秘密将在场的魔力法阵转换为反噬法阵，结束时周围角色根据其获得的魔力数量受到伤害和缓速惩罚 |

- 右键使用，场上所有魔力法阵被标记，到期时不再只是消失，而会执行反噬结算。
- 反噬时 7 格内的玩家获得缓慢 I 10 s，并按各自在法阵中回复过几次受到伤害：

| 在法阵中回复次数 | 伤害 |
|---|---|
| 1 次 | 5 点 |
| 2 次 | 9 点 |
| 3 次 | 12 点 |
| 4 次 | 15 点 |
| 5 次 | 17 点 |
| 6 次及以上 | 18 点 |

- 伤害属于魔法伤害，算在施放该法阵的玩家身上。
- 结算后所有玩家的回复次数清零，下一次法阵重新累计。

```dev
- 使用判定 `magics:use/12_charge/magic_12b_ask`：`MP ≥ 80`、`cd2 = 0`（不检查 `magic2`）；`MP -= 80`、`cd2 = 120`。
- 解锁判定 `magics:use/12_charge/magic12_unlock`：`witchProg=51..` 时 `magic2` 置 1、`cd2` 置 10。
- `magic12b`：给所有 `@e[type=block_display,tag=magic12a_circle]` 加 `magic12b_circle_back` 标记，音效只对自己播放。
- `magic12a_update` 在寿命归零且带 `magic12b_circle_back` 时调用 `magic12a_back`：`explosion_emitter`、`end_rod`、`entity.dragon_fireball.explode`（16 格内）。
- `magic12a_back_at` 按 `MP_B_conut` 的 1 至 6 分别 `damage 5/9/12/15/17/18 magic by @p[tag=magic12a_starter]`，并给 `slowness 10 0`；结算后 `MP_B_conut` 置 0。
- 给予：`datapacks/manosaba/data/magics/function/magic_give/12/`
- 使用判定：`datapacks/manosaba/data/magics/function/use/12_charge/`
- 效果：`datapacks/manosaba/data/magics/function/effection/12_charge/`
- 重新给予：`datapacks/manosaba/data/magics/function/magic_regive/12_charge/`
```
