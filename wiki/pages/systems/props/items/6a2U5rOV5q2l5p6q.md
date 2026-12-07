# 魔法步枪

**稀有度：** 橙 · 瑰稀之奇　**来源：** [Skadi](../pack-skadi.md#%E9%AD%94%E6%B3%95%E6%AD%A5%E6%9E%AA)

[← 返回道具大全](../index.md)

游戏内标注为「天赋主动远程」。射击消耗备弹，子弹伤害随魔女化进度提高。

- 词条：4.0 攻击，射击冷却 1 秒。
- 备弹上限 6 发。开局时和每天开始时各补充 1 发，不超过 6 发。
- 备弹为 0 时无法射击，只播放空仓音效。
- 子弹伤害为 4 点加上当前魔女化进度的十分之一（取整）。
- 子弹飞行 15 格后开始衰减，之后每飞行 5 格伤害 -1；穿过方块时每次伤害 -1，伤害归零后消失。
- 魔女化进度越低，散射越大；站在地面不动时散射减半，蹲下不动时再减半。
- 手持时屏幕显示剩余备弹。蹲下且不移动时无法移动和跳跃。
- 命中头部时目标失明并缓慢 0.25 秒。
- 射击有后坐力，视角上抬 4 度。

## 获取途径

当前页面记录：当前地图里没有查到发放途径。

| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |
|---|---|---|---|---|---|
| 无 | 当前地图没有查到发放途径 | — | — | — | 当前地图里没有查到发放途径。 |

单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。

按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。

```dev
- 物品为 `minecraft:gold_ingot`，`item_model` 为 `manosaba:nnk_rifle`，最大堆叠 1，`custom_data` 为 `nnk_rifle:1b`，使用冷却 1 s（冷却组 `manosaba:nnk_rifle`）。
- 使用后由 `advancement/nnk_rifle.json` 调用 `effection/unique/nnk_rifle/nnk_rifle_used.mcfunction`：`nnkRifleMagazine` 不为 0 时调用 `nnk_fire`，为 0 时只播放空仓音效；1 刻后由 `regive/unique/nnk_rifle/` 把物品放回。
- `nnk_fire.mcfunction`：弹匣减 1，减到 -1 时改回 5（正常流程里走不到这一步）；播放 `entity.warden.sonic_boom` 等音效，施加后坐位移（`local_motion_core {x:0,y:0,z:-0.2}`）并把视角上抬 4 度。
- 补充：`datapacks/manosaba/data/tasks/function/task_frame/daily_task_start.mcfunction` 在开局与每天开始时对 `nnkRifleMagazine` 为 0..5 的玩家加 1。
- `nnkRifleMagazine` 只在 `props_reset` 里创建积分项，没有初值，按 0 判定，所以第一次补充前无法射击。
- 伤害：`nnkRifleDamage = witchProg / 10 + 4`（整数除法）。散射：`nnkRifleDispersion = (witchProg × 200 − 20000) × −1`，站在地面且没有移动输入时除以 2，蹲下且没有移动输入时再除以 2；数值交给 `api:camera_shaking/camera_shaking_core`。
- 子弹：`nnk_rifle_bullet_flying.mcfunction` 每步前进 0.5 格，`nnkRifleBulletAge` 从 -20 起每步加 1，达到 10 后伤害减 1 并把年龄归零，经过非空气方块时伤害再减 1，伤害不大于 0 时清除；`nnk_rifle_hitbox_check.mcfunction` 按 `player_scale` 分档检查命中，`nnk_rifle_bullet_damage.mcfunction` 结算伤害并做头部判定，`nnk_rifle_headshot.mcfunction` 给予 5 刻失明、5 刻缓慢（等级 3）并加 `temp_sharp` 标签。
- `nnk_rifle_hold_tick.mcfunction`：蹲下且没有移动输入时给移动速度与跳跃力度加 `nnk_rifle_gunhold` 修正（`add_multiplied_total` −1），否则移除；并按弹匣数显示 🔫 图标。
- 给予函数：`datapacks/manosaba/data/props_skadi/function/give/unique/nnk_rifle/nnk_rifle.mcfunction`
```

[← 返回道具大全](../index.md)
