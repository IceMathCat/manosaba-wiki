# 可破坏物

可破坏物目前只有洋馆里的三处吊灯。吊灯被近战攻击或弹射物击中后断裂下落，落地时对范围内所有实体造成 20 点伤害。每盏灯一局只会被打断一次，下一局开始时复位。

## 三处吊灯

| 吊灯 | 位置 | 落地高度 |
|---|---|---|
| 二楼大厅吊灯 | 439 21 423 与 439 21 435 | y 17 |
| 惩罚室吊灯 | 402 -6 413 与 420 -6 413 | y -12 |
| 娱乐室吊灯 | 510 24 487 | y 17 |

位置一栏用「x y z」写坐标。二楼大厅与惩罚室的吊灯各由两个根实体标出，娱乐室只有一处。

```dev
- 坐标登记：`datapacks/manosaba/data/destructible/function/light/light_init.mcfunction`，逐个登记根实体 UUID、坐标与落地高度。
- 根实体为带 `light` 标签的交互实体（`interaction`），另带 `destructible`、`light1`/`light2`/`light3`、`root`。

| 吊灯 | 标记尺寸（height / width） |
|---|---|
| 二楼大厅吊灯 | 4 / 1.2 |
| 惩罚室吊灯 | 2 / 0.5 |
| 娱乐室吊灯 | 3 / 1 |

- 尺寸与标签来自 `datapacks/manosaba/data/destructible/description.md`。
```

## 触发

- 近战：走到吊灯下方用近战武器攻击灯体，即可打断。
- 弹射物：用弓箭等弹射物击中灯体，同样会打断。
- 触发时播放铁链断裂的音效，灯体随即开始下落。
- 同一盏灯一局只会触发一次，触发之后无法再次打断。

```dev
- 近战：`light_check` 每刻检查带 `light` 标签的交互实体，若其 `attack` 数据存在（玩家左键命中），调用 `light_break`。
- 弹射物：`light1_check_projectile`、`light2_check_projectile`、`light3_check_projectile` 各自在灯体上方划出判定区（light1 为 2×3×2，light2 为 0×2×1，light3 为 2×1×2 的偏移框），区内存在已离开发射者的弹射物（`LeftOwner:true`）时同样触发。
- 触发后把根实体 `DestructibleBreak` 置 1、`LightFalling` 置 1，记录触发时刻到 `DestructibleTime`。
```

## 下落

- 灯体断开后从原位逐格下落，原位置随之清空，不会留下残影。
- 落到落地高度后破碎，触发落地效果。

```dev
- `main/destructible_tick` 每刻自循环，对已触发且仍在下降的根实体调用 `lightN_fall`。
- 每刻先清空灯体原来占据的区域，再按自由落体计算当前位置：`高度 = int((t² + 24) × 0.0204166667)`，`t` 为自触发起经过的刻数。
- 灯体由模板结构逐格 `clone` 到新位置；娱乐室吊灯额外用 `light3_fill_top` 以 `masked` 方式补上顶部装饰。
- 当 `LightPosY` 减高度后的值不大于落地高度时，取落地高度并调用 `lightN_break`，下落结束。
```

## 落地效果

| 吊灯 | 波及范围（宽×高×深） | 伤害 |
|---|---|---|
| 二楼大厅 | 5×5×5 格 | 20 点 |
| 惩罚室 | 4×3×5 格 | 20 点 |
| 娱乐室 | 6×3×5 格 | 20 点 |

落地时播放爆炸粒子与重物砸地的音效。伤害对范围内的玩家与怪物都生效。

```dev
| 吊灯 | 破碎模型来源 | 伤害来源 |
|---|---|---|
| 二楼大厅 | 1009 42 1036 至 1014 47 1041 | `falling_block` 20 点 |
| 惩罚室 | 1010 42 1044 至 1014 45 1049 | `falling_block` 20 点 |
| 娱乐室 | 1012 42 1052 至 1018 45 1057 | `falling_block` 20 点 |

- 伤害范围以 dx / dy / dz 写出，依次为 5 / 5 / 5、4 / 3 / 5、6 / 3 / 5。
- 音效 `item.mace.smash_ground_heavy`，粒子 `explosion_emitter`；伤害对落点范围内的实体逐个施加，包括玩家与怪物。
```

## 清理与复位

- 吊灯被打断后不会自行恢复，这一局剩下的时间里那处位置一直是空的。
- 每局开始时吊灯会恢复完整，可以再次被打断。

```dev
- 清理：每次下落前调用 `lightN_clear`，按灯体包围盒（light1 与娱乐室为 6×6×6 区域，惩罚室为 5×4×6 区域）执行 `fill air strict`。
- 复位：`destructible_init` 重新调用各 `lightN_init`，从模板 `clone` 回完整灯体，并把所有可破坏实体的 `DestructibleBreak`、`LightFalling` 归零。
- `destructible_init` 在游戏开始（`game_start.mcfunction`）与调试用状态切换时调用。

文件位置：

- 说明：`datapacks/manosaba/data/destructible/description.md`
- 坐标登记：`datapacks/manosaba/data/destructible/function/light/light_init.mcfunction`
- 判定与下落：`datapacks/manosaba/data/destructible/function/light/`
- 公共函数：`datapacks/manosaba/data/destructible/function/public/`
- 主循环：`datapacks/manosaba/data/destructible/function/main/`
```
