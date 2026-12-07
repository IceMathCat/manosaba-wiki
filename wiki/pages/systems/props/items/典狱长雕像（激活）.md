# 典狱长雕像（激活）

**稀有度：** 橙 · 瑰稀之奇　**来源：** [Tiroaw](../pack-tiroaw.md#%E5%85%B8%E7%8B%B1%E9%95%BF)

[← 返回道具大全](../index.md)

一套四件的监控道具，游戏内标注为「magical props」或「weapon/magical props」。

- 典狱长：一只猫头鹰使魔，可以戴在头上，没有其他效果。
- 典狱长雕像：摆在桌上的雕像，不能直接使用；手持它时使用匕首，会被激活成「被血液激活的雕像」，提示「雕像轻微颤动，你的眼中逐渐出现了另一个视野...」。
- 被血液激活的雕像：游戏内名称仍是「典狱长雕像」。使用 1 秒后在脚下部署一个所有人都能看到的雕像，并拿到「典狱长之眼」。
- 典狱长之眼：使用 1 秒进入监控视角，提示「按下shift键可退出监控」。监控期间获得隐形、抗性与虚弱，快捷栏被禁用。
- 当前状态不允许进入监控时提示「当前状态无法进入监控」。
- 在 3 格内对着已部署的雕像使用之眼，会收回雕像；距离 3 格以外使用时进入监控。
- 附近没有自己部署的雕像时提示「你没有部署过任何其他雕像」。
- 监控中死亡或离开雕像时自动退出。

## 获取途径

当前页面记录：当前地图里没有查到发放途径。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 无 | 当前地图没有查到发放途径 | — | — | — | 当前地图里没有查到发放途径。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 四件载体：`minecraft:copper_block`（典狱长，`equippable` 为头）、`minecraft:exposed_copper`（雕像，未激活）、`minecraft:waxed_exposed_copper`（激活，`custom_data` 为 `monitor:1`）、`minecraft:open_eyeblossom`（之眼，`custom_data` 为 `monitor:2`）。
- 激活：`asks/common/blood_sacrifice/detect.mcfunction` 在主手或副手为未激活雕像时调用 `regive/unique/prison_warden/main_wooden` 或 `off_wooden`。
- 部署：`advancement/place_monitor.json` 调用 `effection/prison_warden/place.mcfunction`，生成带 `monitor` 标签的 `item_display`（scale 1.5），并给予之眼。
- 使用之眼：`advancement/using_monitor.json` 调用 `effection/prison_warden/using_eye.mcfunction` 与 `asks/unique/prison_warden/using_eye.mcfunction`。
- 监控：`effection/prison_warden/player_modify.mcfunction` 施加无限 `invisibility`、`resistance` 等级 5、`weakness` 等级 200，并调用 `api:forbid_hotbar/enter`。
- 退出：`asks/unique/prison_warden/detect.mcfunction` 在不再骑乘 `item_display` 时调用 `close_monitor`；`dead_test/prop_dead_test.mcfunction` 在死亡时同样调用。
- `effection/deny/wooden_prison_warden.mcfunction` 的提示在 `main_wooden` 中已被注释，不会触发。
- 给予函数：`datapacks/manosaba/data/props_tiroaw/function/give/unique/prison_warden/`
```

[← 返回道具大全](../index.md)
