# 烟花（魔法 10）

以烟花制造发光与闪光的照明型魔法。

| 项目 | 内容 |
|---|---|
| 编号 | 10 |
| 通常技 | 照（快捷栏第 7 格） |
| 解放技 | 花（快捷栏第 8 格） |
| 解锁条件 | 压力值大于 50 后右键「未解锁」解锁 |

## 通常技：照

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 80 MP |
| 冷却 | 60 s |
| 效果 | 向头顶释放烟花，获得 30 秒发光效果，对周围人造成闪光效果 |

- 右键使用，头顶上方 3 格出现一枚烟花，每刻上升 0.4 格，2 s 后爆炸消失，爆炸声 40 格内都能听到。
- 自己获得发光，持续 30 s。
- 15 格内的冒险模式玩家屏幕会整屏闪一下，并听到耳鸣声。
- 施放时所有玩家都会听到烟花发射声。

```dev
- 使用判定 `magics:use/10_firework/magic_10a_ask`：`MP ≥ 80`、`cd1 = 0`；`MP -= 80`、`cd1 = 60`。
- `magic10a`：在 `~ ~3 ~` 召唤 `marker`，`data.lifetime:40`、`data.owner_uuid` 记为施法者 UUID；`effect give @s glowing 30 0`。
- `title @a[distance=0.01..15,gamemode=adventure] title {text:"\u0001",font:"manosaba:flash"}` 与 `playsound manosaba:ear_ringing`。
- `magic10a_update`：每刻 `tp @s ~ ~0.4 ~`，`firework` 粒子拖尾；寿命归零时 `particle firework` 加 `entity.firework_rocket.blast` 并 `kill @s`。
- 发射音效 `entity.firework_rocket.launch`。
```

## 解放技：花

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 80 MP |
| 冷却 | 10 s |
| 效果 | 向前方释放四个烟花，穿过的角色获得 10 s 发光，清除隐身 |

- 右键使用，眼睛前方 2 格处生成四个烟花，方向相对视线偏转 −15、−5、+5、+15 度。
- 每个烟花每刻前进 0.6 格，最多飞行 4 s；碰到非空气方块时提前消失。
- 烟花经过时，4 格内的角色获得 10 s 发光，4 格内玩家的隐身被清除。

```dev
- 使用判定 `magics:use/10_firework/magic_10b_ask`：`MP ≥ 80`、`cd2 = 0`（不检查 `magic2`）；`MP -= 80`、`cd2 = 10`。
- 解锁判定 `magics:use/10_firework/magic10b_unlock`：`witchProg=51..` 时 `magic2` 置 1、`cd2` 置 10。
- `magic10b` 用 `anchored eyes positioned ^ ^ ^` 与 `rotated ~-15 ~` 等四个角度召唤 `marker`，`data.lifetime:80`，并把玩家 `Rotation[0]` 减去对应角度写入 `Rotation[0]`。
- `magic10b_update`：`tp @s ^ ^ ^0.6`，`firework` 与 `flame` 粒子；`effect give @e[type=!marker,type=!armor_stand,distance=..4] glowing 10 0`、`effect clear @a[distance=..4] invisibility`；`unless block ~ ~ ~ #minecraft:air` 时 `kill @s`。
- 给予：`datapacks/manosaba/data/magics/function/magic_give/10/`
- 使用判定：`datapacks/manosaba/data/magics/function/use/10_firework/`
- 效果：`datapacks/manosaba/data/magics/function/effection/10_firework/`
- 重新给予：`datapacks/manosaba/data/magics/function/magic_regive/10_firework/`
```
