# 洞察（魔法 21）

先标记一名玩家，再对被标记者反复施咒削减生命上限的魔法。诅咒叠到第五次直接致死。

| 项目 | 内容 |
|---|---|
| 编号 | 21 |
| 通常技 | 洞察之眼（快捷栏第 7 格） |
| 解放技 | 诅咒之眼（快捷栏第 8 格） |
| 解锁条件 | 压力值大于 60 后右键「未解锁」物品 |

## 通常技：洞察之眼

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 15 MP |
| 冷却 | 2 s |
| 效果 | 面向最近的玩家，标记其为被洞察状态 |

- 施放瞬间人物会自动转向最近的存活玩家，对方收到「你已被洞察！」。
- 自己收到「已洞察目标：」加对方名字，可以确认锁的是谁。
- 每次施放都覆盖上一次的标记，解放技只认最近一次的这个人。
- 标记本身不造成伤害，也没有减益。

```dev
- 施放时把自身朝向转为面向最近的存活玩家，并打上 `eye_insight` 标记。
- 把目标玩家编号写入施法者的 `eye_insight_num`，供解放技定位。
- 标记立即移除，只留编号；施法者侧标记为 `eye_caster`。
- 效果函数：`datapacks/manosaba/data/magics/function/effection/21_eye/magic21a_mark.mcfunction`
```

## 解放技：诅咒之眼

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 90 MP |
| 冷却 | 120 s |
| 效果 | 对被洞察的玩家施加诅咒。生命值上限永久 -5，获得失明、缓慢、虚弱。受诅咒五次将死亡 |

- 只作用于最近一次洞察到的玩家，不要求对方仍带着标记。
- 每次施咒都给目标失明 I、缓慢 II、虚弱 II 各 10 s。
- 生命上限按 -5 × 已中咒次数削减：第一次 -5，第二次 -10，第三次 -15，第四次 -20。
- 第五次诅咒直接杀死目标。
- 目标聊天栏显示「你遭到了诅咒！ [N/5]」，第四次会多一句「再诅咒一次将死亡！」，第五次显示「致命诅咒！」。

```dev
- 对编号等于施法者 `eye_insight_num` 的玩家施咒，每次把 `eye_curse_count` 加 1。
- 生命上限修饰符按 `-5 × 次数` 重设，5 次起固定 -25；第 5 次直接击杀目标。
- 失明 I、缓慢 II、虚弱 II 各 10 s；tellraw 分支写在 `magic21b_curse.mcfunction`。
- 使用判定不再检查目标是否仍处于被洞察状态，源码中该条件已注释。
- 使用判定：`datapacks/manosaba/data/magics/function/use/21_eye/`
- 解锁：`datapacks/manosaba/data/magics/function/use/21_eye/magic21_unlock.mcfunction`，判定 `witchProg` ≥ 61。
- 给予：`datapacks/manosaba/data/magics/function/magic_give/21/`
- 重新给予：`datapacks/manosaba/data/magics/function/magic_regive/21_eye/`
```
