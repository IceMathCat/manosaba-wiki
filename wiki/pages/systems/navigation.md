# 导航

导航用不可见的标记在地图上演示前往目的地的路线。目前只有 1F 与 B1F 之间的一段路线演示做了出来，按目的地寻路还没有实装，2F 的上下楼路线也还没有。

## 标识外观

- 标记都是不可见的盔甲架，玩家看不到实体本身。
- 玩家能看到的是演示运行时移动的光点，光点经过处会放出末地烛的白色粒子。
- 标记分两类：一般路径点，按楼层、目的地与用途分组；楼层之间的路线点，按预设路线排列。

```dev
两种标识实体均为不可见、`scale` 0.1 的盔甲架。

| 实体 | CustomName | Tags |
|---|---|---|
| 通常路径点 | `WayPoint(通常) / <目的地名>` | `<*楼层>`、`<*WayPoint>`、`<Location>-目的地`、`<FSwitch>-楼层衔接处` |
| 楼层衔接路线预设 | `WayLine(通常) / <目的地名>` | `<*Line1/2>`、`1:-1->1`、`2:1->2`、`<*WayLine>`、`<FSwitch>-楼层衔接处` |

- `1:-1->1` 表示 Line1 由 -1 层到 1 层，`2:1->2` 表示 Line2 由 1 层到 2 层。
- `navi.md` 中的星号只是文档标记，用于指出该位置填的是何种信息；源码里实际使用的是不带星号的 `1F`、`B1F`、`WayPoint`、`WayLine`、`Line1`、`FSwitch` 等标签。
- 说明见 `datapacks/manosaba/data/manosaba/function/location/navigation/navi.md`。
```

## 1F 与 B1F 的路线演示

- 演示分两条：从 1F 下楼到 B1F，以及从 B1F 上楼到 1F。
- 光点在路线起点出现，每刻前进 1 格（每秒 20 格），朝最近的未经过路线点移动。
- 光点经过 0.6 格以内的路线点，该点就算已被走过，之后不再作为目标。
- 全部路线点都走完后光点消失，状态归零，可以再走一轮。
- 玩家站在 1F 或 B1F 的楼层衔接点 1.2 格以内，会被记作已经到达过该层。

```dev
当前源码只实现了 Line1（1F 与 B1F 之间）的路线演示，函数位于 `location/navigation/fswitch/line1/`。

| 函数 | 触发条件 | 作用 |
|---|---|---|
| `start_down` | 1F 的 `tag=FSwitch`、`tag=WayPoint` 盔甲架 | 在该点生成动点（`tag=Line1down`），把全部 `Line1` 路线点的 `line1down` 置 0，自己置 1，调用 `guide_down` |
| `guide_down` | `start_down` 调用 | 每刻让动点朝最近的 `line1down=0` 的 `Line1` 路线点前进 1 格，并在动点位置放 `end_rod` 粒子；动点经过 0.6 格内的路线点时把该点的 `line1down` 置 1 |
| `end_down` | 所有 `Line1` 路线点都已置 1 | 清除动点，重置路线点状态；若仍有玩家处于 `line1down=1` 则重新调用 `start_down` |
| `start_up`、`guide_up`、`end_up` | 与上三者对称 | B1F 到 1F 的演示，使用 `Line1up` 动点与 `line1up` 状态 |

- 到达判定：`guide_down` 中，B1F 的 `tag=FSwitch`、`tag=WayPoint` 点 1.2 格内的存活玩家 `line1down` 置 0；`guide_up` 则以 1F 的同名点位判定 `line1up`。
- 动点每刻只有 1 格步长，自调用间隔为 1 刻。
```

## 按目的地寻路（未实装）

设计上，玩家选定目的地后应当由系统算出一条路线。设想中的算法：

- 1F 与 2F 是闭合回环：从当前位置随机选一侧开始走，到终点时比较两条路线的步数，取较短的一条。
- B1F 先导向一个中间点，再从中间点分配路线。

游戏里没有实现这部分：玩家现在选不了目的地，也看不到按目的地算出的路线。

```dev
- `location/navigation/` 下除 `line1` 的楼层衔接演示外，只有 `fswitch/display_assign`（空文件）与 `reset/navi_reset`。
- `display_assign` 为空文件；`Line2` 只有 `navi_reset` 重置其 `line2up`、`line2down`，没有对应的生成与演示函数，2F 的楼层衔接尚未实现，待确认。
```

## 重置

每局开始与重置时，路线演示的状态与玩家的到达记录都归零。

```dev
- `location/reset/navi_reset` 把全部 `Line1`、`Line2` 路线点的 `line1up`、`line1down`、`line2up`、`line2down` 与全体玩家的同名积分置 0。
- 相关积分项由 `location/score/scoreboard_init` 建立，同文件还建立了地点显示用的 `location`、`isTitle`、`titleT`。

文件位置：

- 说明：`datapacks/manosaba/data/manosaba/function/location/navigation/navi.md`
- 楼层衔接：`datapacks/manosaba/data/manosaba/function/location/navigation/fswitch/line1/`
- 重置：`datapacks/manosaba/data/manosaba/function/location/reset/navi_reset.mcfunction`
- 积分项：`datapacks/manosaba/data/manosaba/function/location/score/scoreboard_init.mcfunction`
```
