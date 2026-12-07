# 医生（魔法 2）

用感知判断身边玩家的魔女化程度，再用诊断看清其身份与状态的辅助魔法。

| 项目 | 内容 |
|---|---|
| 编号 | 2 |
| 通常技 | 感知（快捷栏第 7 格） |
| 解放技 | 诊断（快捷栏第 8 格） |
| 解锁条件 | 压力值大于 50 后右键「未解锁」解锁 |

## 通常技：感知

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 70 MP（已解锁解放技时 35 MP） |
| 冷却 | 35 s（已解锁解放技时 15 s） |
| 效果 | 检查自身周围 3.5 格内除你以外的玩家魔女化状态 |

- 右键使用，检查 3.5 格内除你以外的存活玩家。
- 未解锁解放技时只有两种结果：附近有人压力值不低于 50，或附近有伪造的压力值，提示「周围的魔力像暗流涌动」；否则提示「周围的魔力比较平静，目前是的」。
- 已解锁解放技时分三档：有人不低于 60 提示「周围的魔力像暗流涌动」，有人不低于 35 提示「周围的魔力有微弱波动」，其余提示「周围的魔力比较平静，目前是的」。
- 已解锁解放技后，魔力消耗与冷却都减半，并使诊断的冷却减少 10 s（最低减到 1 s）。
- 物品说明称解锁后通常技的覆盖范围翻倍。实际检索范围在两种状态下都是 3.5 格；解锁后变化的是自己能看到的光环，半径从 3.5 格变为 6 格。

```dev
- 使用判定 `magics:use/2_doctor/magic_2a_ask`：`magic2 = 0` 时要求 `MP ≥ 70`，`magic2 = 1` 时要求 `MP ≥ 35`，两种都要求 `cd1 = 0`。
- 解锁判定 `magics:use/2_doctor/magic2b_unlock`：`witchProg=51..` 时 `magic2` 置 1、`cd2` 置 10，并启动 `magic2b_tick`。
- `magics:effection/2_doctor/magic2a_r1`：`MP -= 70`、`cd1 = 35`；`magic2a_r2`：`MP -= 35`、`cd1 = 15`，并对 `cd2` 减 10、低于 1 时置 1。
- 检索条件 `distance=0.1..3.5`、`dead=0`；伪造压力用 `fake_pressure=0..`，阈值用 `witchProg=50..` / `60..` / `35..`。
- 施放时召唤隐形盔甲架（`data:{doctor:a}`），`magic2a_tick` 每刻旋转 10 度，向 `^ ^ ^3.5` 与 `^ ^ ^-3.5` 发 `glow` 粒子，只对 `tag=magic2a`（施法者）可见；解锁后改用 `data:{doctor:b}` 的架，半径 6。
```

## 解放技：诊断

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 100 MP |
| 冷却 | 210 s（基础冷却） |
| 持续时间 | 3 s |
| 效果 | 精确看到周围玩家头顶的状态粒子，持续 3 s |

- 施放后 3 s 内，6 格内每名玩家头顶出现粒子，按身份与压力值分四种：魔女、杀意魔女、压力值不低于 50 的预备魔女与共犯、压力值低于 50 的预备魔女与共犯。
- 只有施法者本人能看到这些粒子。
- 冷却 = 210 s − 2 s ×（压力值 − 60）。压力值 60 时 210 s，压力值越高冷却越短。
- 施放时自己头顶出现半径 6 格的旋转光环，只有自己能看到。

```dev
- 使用判定 `magics:use/2_doctor/magic_2b_ask`：`MP ≥ 100`、`cd2 = 0`、`magic2 = 1`。
- `magics:effection/2_doctor/magic2b`：`MP -= 100`；`cd2` 先置 210，再两次减去 `(witchProg - 60)`；给 `distance=0.1..6` 的玩家加 `magic2b` 标记，3 s 后由 `magic2b_over` 清除。
- `magic2b_tick` 按 `role` 与 `witchProg` 选择粒子：`role=3` 用 `raid_omen`，`role=4`（杀意魔女）用 `reverse_portal`，`role=1/2` 且 `witchProg=50..` 用 `wax_on`，`role=1/2` 且 `witchProg=..49` 用 `composter`；粒子位置 `~ ~3 ~`。
- 光环由隐形盔甲架画出：每刻旋转 10 度，`particle glow ^ ^ ^6` 与 `^ ^ ^-6`，只对 `tag=magic2a` 可见。
- 给予：`datapacks/manosaba/data/magics/function/magic_give/2/`
- 使用判定：`datapacks/manosaba/data/magics/function/use/2_doctor/`
- 效果：`datapacks/manosaba/data/magics/function/effection/2_doctor/`
- 重新给予：`datapacks/manosaba/data/magics/function/magic_regive/2_doctor/`
```
