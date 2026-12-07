# 折射（魔法 5）

把自身送入镜中世界、并在原地图对应位置留下痕迹的位移型魔法。

| 项目 | 内容 |
|---|---|
| 编号 | 5 |
| 通常技 | 折射（快捷栏第 7 格） |
| 解放技 | 衍射（快捷栏第 8 格） |
| 解锁条件 | 压力值大于 70 后右键「未解锁」解锁 |

## 通常技：折射

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 80 MP |
| 冷却 | 120 s |
| 持续时间 | 10 s（未解锁解放技）；20 s（已解锁解放技） |
| 效果 | 最大生命值 -4，进入镜中世界，持续 10 秒。期间在地图对应位置产生其他玩家可见的粒子，耗尽后传送到原地图的对应位置。只有你可以进入镜中世界，在持续时间内试图离开镜中世界会直接死亡 |

- 右键使用后进入镜中世界。持续 10 s；解锁解放技后延长到 20 s。
- 未解锁解放技时施放会先失去 4 点最大生命值上限，解锁后不再失去。
- 如果当时正在搬运遗体，施放时会把遗体先放下。
- 你在镜中世界走动时，原地图对应位置会出现粒子，其他玩家能看见。
- 计时结束后传送到原地图的对应位置。若该位置不是空气，屏幕上提示「地图对应位置不是空气」并附「请尽快调换位置，否则将受到伤害」，2 s 后重试。第一次只提示；之后每次重试还会受到 2 点饥饿伤害并失去 1 点最大生命值上限，直到落点为空气才完成传送。
- 在镜中世界里离中心点超过 1000 格会直接死亡，对应物品说明的「离开即死」。

```dev
- 使用判定 `magics:use/5_reflect/magic_5a_ask`：`MP ≥ 80`、`cd1 = 0`；`MP -= 80`、`cd1 = 120`。
- `magics:effection/5_reflect/magic5a`：先 `manosaba:interaction/corpse/putdown`，再 `reflect5_time` 加 200 刻（`magic2=0`）或 400 刻（`magic2=1`）；未解锁时 `props_tiroaw:api/health_operation/data_get {"data":-4}`。
- 传送到 `~-22 ~-26 ~-10072` 的镜中世界；`magic5a_tick` 每刻减 `reflect5_time`，归零时调用 `magic5a_teleport_back`。
- `magic5a_teleport_back`：落点 `~22 ~26 ~10072`，非空气时 `title` 提示、`damage 2 starve`、`health_operation {"data":-1}`、`reflect5_time += 40`；第一次只提示与加 `reflect5_teleport_back_warning` 标记。
- `magic5a_in_mirror_tick`：`electric_spark` 粒子标出原地图位置；离开中心 `454.5 -18 -9602.5` 超过 1000 格则 `kill @s`。
```

## 解放技：衍射

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 无 |
| 冷却 | 无限 |
| 效果 | 被动：使用通常技时不再失去最大生命值，持续时间延长至 20 秒；镜中世界中以粒子显示地图内所有存活玩家的相对位置；离开镜中世界后获得 3 s 力量 I、隐身、速度 I |

- 解锁后通常技不再扣最大生命值上限，持续时间变为 20 s。
- 在镜中世界里能看到地图上其他存活玩家的位置。
- 成功回到原地图时获得 3 s 的力量 I、隐身与速度 I。
- 解锁后没有可再施放的主动效果。

```dev
- 解锁判定 `magics:use/5_reflect/magic5b_unlock`：`witchProg=71..` 时 `magic2` 置 1、`cd2` 置 6666。
- 冷却递减只处理 1 至 998，`cd2` 不会归零；`magic_5b_ask` 也只重新给予物品，不调用任何效果。
- `magic5a_in_mirror_tick` 中 `magic2=1` 时，对每个 `dead=0`、`ready=1` 的玩家在其对应位置（`~-22 ~-26 ~-10072`）生成 `end_rod` 粒子（`force`）。
- `magic5a_teleport_back` 落点为空气且 `magic2=1` 时给予 `invisibility`、`speed`、`strength` 各 3 s。
- 给予：`datapacks/manosaba/data/magics/function/magic_give/5/`
- 使用判定：`datapacks/manosaba/data/magics/function/use/5_reflect/`
- 效果：`datapacks/manosaba/data/magics/function/effection/5_reflect/`
- 重新给予：`datapacks/manosaba/data/magics/function/magic_regive/5_reflect/`
```
