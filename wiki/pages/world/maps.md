# 游戏内地图

游戏内地图是物品栏里的道具「◈ 地图显示器 ◈」。它不是原版地图，而是在玩家手持时于屏幕上方叠加显示一张平面图。

## 道具

| 项目 | 内容 |
|---|---|
| 名称 | ◈ 地图显示器 ◈ |
| 槽位 | 快捷栏第 9 格（快捷功能栏） |
| 外观 | 铁锭，外观做成原版地图 |
| 类型 | 物品栏道具 |
| 效果 | 手持时在屏幕上显示场景地图，使用时切换地图层级 |

```dev
- 基础物品为铁锭，物品模型 `minecraft:filled_map`，槽位 `hotbar.8`；物品名为 `hotbar_function_button`，与放大镜、跳过投票等功能共用快捷栏第 9 格。
- 物品带 `custom_data={noDrop:1b,map:1b}`。
- 道具由 `datapacks/manosaba/data/manosaba/function/interactive_props/regive/map.mcfunction` 发放。
```

## 显示方式

- 主手拿着地图显示器时，屏幕上方显示地图。
- 楼层选对时，在某个地点内显示该地点的局部图；不在任何已登记地点时，显示当前选中楼层的整层平面图。
- 地图图片由资源包提供，只装世界存档时看不到这些图片。
- 地点与房间的对应关系见[地点总览](locations.md)。

```dev
- `manosaba:framework/players/map/map_display` 每刻运行一次，只对主手持有地图显示器的玩家生效（谓词 `manosaba:handle_map`）。
- 显示时把标题时间设为 0 刻淡入、10 刻停留、5 刻淡出，并清空副标题；标题内容是一个字符加一个字体名，字体图片由资源包提供，世界存档里没有资源包。
- 地点编号（积分项 `location`，取负值）决定显示哪张图：地点 1 至 10 用 `manosaba:map1f_1` 至 `manosaba:map1f_10`，地点 11 至 14、18 至 20 用 `manosaba:map2f_11` 等，地点 15 至 17 用 `manosaba:mapb1f_15` 等。
- 玩家不在任何已登记的地点时，显示整层地图，字体为 `manosaba:map1f`、`manosaba:map2f` 或 `manosaba:mapb1f`。
```

## 楼层切换

- 使用地图显示器切换楼层，顺序为 B1F、1F、2F 循环。
- 开局时先显示 B1F。

```dev
- 积分项 `map_display` 记录当前显示的楼层：0 为 B1F、1 为 1F、2 为 2F，初始值为 0。
- 使用地图显示器时，进度 `manosaba:map_use` 调用 `manosaba:interactive_props/effection/map_change`，按 0、1、2、0 的顺序循环。
```

## 旧版地图数据

- 存档里还留着 46 个旧版地图数据文件，和现在的地图显示器没有关联，游戏里不会显示这些图（待确认）。

```dev
- `data/` 目录里有 46 个 `map_N.dat` 文件。数据包的函数没有引用任何地图编号，地图显示器也没有 `map_id` 组件，这些文件应是旧版实现留下的数据（待确认）。

文件位置：

- 道具：`datapacks/manosaba/data/manosaba/function/interactive_props/regive/map.mcfunction`
- 切换楼层：`datapacks/manosaba/data/manosaba/function/interactive_props/effection/map_change.mcfunction`
- 显示：`datapacks/manosaba/data/manosaba/function/framework/players/map/`
- 触发：`datapacks/manosaba/data/manosaba/advancement/map_use.json`
- 谓词：`datapacks/manosaba/data/manosaba/predicate/handle_map.json`
```
