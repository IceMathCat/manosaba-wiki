# 冰霜（魔法 1）

以冰晶弹远程攻击、以凝剑近战的魔法组合。

| 项目 | 内容 |
|---|---|
| 编号 | 1 |
| 通常技 | 冰晶弹（快捷栏第 7 格） |
| 解放技 | 凝剑（快捷栏第 8 格） |
| 解锁条件 | 压力值大于 50 后右键「未解锁」解锁 |

## 通常技：冰晶弹

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 30 MP |
| 冷却 | 5 s |
| 效果 | 向前发射一枚受重力影响的冰晶，命中造成 2 点伤害并使目标缓慢 II 30 s |

- 右键使用，从眼睛高度沿视线方向射出，没有初始偏差。
- 弹体看起来是带附魔光泽的冰块，飞行速度 1.5 至 3.0 格每刻（tick），压力值越高越快。
- 命中造成 2 点伤害，并让目标获得缓慢 II，持续 30 s。
- 命中不会让冰晶停下，可以继续飞行命中后面的目标；飞行 1199 刻（约 60 s）后消失。
- 魔力值不足 30 或冷却未归零时右键无效。

```dev
- 生成箭矢作弹体，外观替换为 `ice` 物品（`enchantment_glint_override`），从 `anchored eyes` 沿视线生成，`Motion` 无偏差。
- 速度快慢由 `Motion` 各轴 = 视线方向分量 × (100 + `witchProg`) × 0.000015，即 `0.015 × (100 + witchProg)` 格每刻。
- 箭矢参数：`damage:2`、`PierceLevel:10`、`life:1199`、`SoundEvent:block.glass.break`；`potion_contents` 给 `slowness` amplifier 1、duration 600。
- 使用判定 `magics:use/1_ice/magic_1a_ask`：`MP=30..`、`cd1=0`、`MagicSort=1`。
- 解锁判定 `magics:use/1_ice/magic1b_unlock`：`witchProg=51..` 时 `magic2` 置 1、`cd2` 置 10。
- `magics:effection/1_ice/magic1a`：`MP -= 30`、`cd1 = 5`。
```

## 解放技：凝剑

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 100 MP |
| 冷却 | 180 s（基础冷却） |
| 持续时间 | 10 s |
| 效果 | 凝聚出一把能够短时间存在的冰晶剑 |

- 施放后第 8 格的解放技物品变成冰晶剑，10 s 后自动换回。
- 冰晶剑：攻击力 +5、攻击速度 −3、横扫伤害比例 +0.5，耐久 999。物品说明写作「坚冰所凝成的长剑，锋利程度尚可」。
- 冷却 = 180 s − 2 s ×（压力值 − 50）。压力值 50 时 180 s，压力值越高冷却越短。
- 使用需要魔力值 100、冷却归零，并且已经解锁解放技。
- 刚解锁时解放技的冷却从 10 s 开始计算。

```dev
- 使用判定 `magics:use/1_ice/magic_1b_ask`：`MP ≥ 100`、`cd2 = 0`、`magic2 = 1`。
- `magics:effection/1_ice/magic1b`：`MP -= 100`；`cd2` 先置 180，再两次减去 `(witchProg - 50)`。
- 第 8 格替换为 `magics:magic1b_inhand` 模型的长剑，`max_damage=999`、`damage=0`、`custom_data={sharp:1b}`；`attribute_modifiers` 为 attack_damage +5、attack_speed -3、sweeping_damage_ratio +0.5。
- 10 s 后由 `magics:effection/1_ice/magic1b_over` 换回解放技物品。
- 音效 `block.beacon.activate`。
- 给予：`datapacks/manosaba/data/magics/function/magic_give/1/`
- 使用判定：`datapacks/manosaba/data/magics/function/use/1_ice/`
- 效果：`datapacks/manosaba/data/magics/function/effection/1_ice/`
- 重新给予：`datapacks/manosaba/data/magics/function/magic_regive/1_ice/`
```
