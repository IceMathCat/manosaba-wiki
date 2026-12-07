# 隐身（魔法 8）

以短距隐身、留下假身与提前归位构成的潜行向魔法。

| 项目 | 内容 |
|---|---|
| 编号 | 8 |
| 通常技 | 微步（快捷栏第 7 格） |
| 解放技 | 出窍（快捷栏第 8 格） |
| 解锁条件 | 压力值大于 40 后右键「未解锁」解锁 |

## 通常技：微步

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 20 MP |
| 冷却 | 10 s |
| 效果 | 短暂隐身并加速 |

- 右键使用。当前没有隐身时，获得隐身与速度 VII，持续 12 刻（0.6 s），随即清除。
- 当前已处于隐身状态时，改为获得速度 IV 1 s。
- 已解锁解放技时，每次使用使出窍的冷却减少 1 s。
- 魔力值不到 20 也能施放：判定只要求魔力值不低于 5，施放后仍扣除 20 MP，魔力值可能降到 0 以下。

```dev
- 使用判定 `magics:use/8_invisibility/magic_8a`：`MP=5..`、`cd1=0`；`MP -= 20`、`cd1 = 10`。
- `magic8a` 分两支：`predicate=magics:8_invisibility/magic8a_uninv`（当前没有隐身）时执行 `magic8a_uninv`，给 `invisibility infinite 0` 与 `speed infinite 6`，12 刻后由 `magic8a_uninv_end` 清除；否则只给 `speed 1 3`。
- `magic2=1` 且 `cd2=1..` 时 `cd2 -= 1`。
```

## 解放技：出窍

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 80 MP |
| 冷却 | 180 s |
| 持续时间 | 5 至 10 s（按压力值） |
| 效果 | 原地留下一个假身，本体隐身并加速，再次使用可以回到假身位置 |

- 右键使用后，原地出现一个使用你自己皮肤的人形假身，体型是你的 1.5 倍，带初始速度与朝向，血量与施放时相同，可以被打死。
- 自己获得隐身 10 s 与移动速度加成 +0.02。
- 持续期间第 8 格的技能物品换成「回魂」，右键可提前结束。
- 持续时间随压力值提升：

| 压力值 | 持续时间 |
|---|---|
| 50 及以下 | 5 s |
| 51 至 60 | 6 s |
| 61 至 70 | 7 s |
| 71 至 80 | 8 s |
| 81 至 90 | 9 s |
| 91 至 100 | 10 s |

- 物品说明称假身被打死时效果也会提前结束；这一条待确认。结束时隐身与速度加成一并清除，假身消失。

```dev
- 使用判定 `magics:use/8_invisibility/magic_8b`：`MP ≥ 80`、`cd2 = 0`（不检查 `magic2`）；`MP -= 80`、`cd2 = 180`。
- 解锁判定 `magics:use/8_invisibility/magic8b_unlock`：`witchProg=41..` 时 `magic2` 置 1、`cd2` 置 10。
- `magic8b_summon` 召唤 `mannequin`，`profile:{id:$(UUID)}`、`attributes:[{id:scale,base:1.5f}]`、`Health:$(Health)`、`Motion:[0.01,0.4,-0.4]`、`Rotation:$(Rotation)`，Tags `8b_npc`，并 `team join` 到施法者所在队伍。
- `effect give @s invisibility 10 0`；`attribute movement_speed modifier add magic_8b 0.02`。
- 六档时长由 `witchProg` 决定，分别 `schedule ... magic8b_end 5s` 至 `10s`。
- `magic8b_end`：清除 `invisibility`、移除 `magic_8b`、`kill @n[tag=8b_npc]`，并重新给予解放技物品。
```

## 第三技：回魂

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 无 |
| 冷却 | 无 |
| 效果 | 提前结束隐身和额外速度，回到假身的位置；如果假身死亡也会提前结束效果 |

- 只在出窍持续期间出现在快捷栏第 8 格。
- 右键后出窍立即结束，隐身与速度加成清除，假身消失。
- 物品说明称会「回到假身的位置」；实际是把假身移到自己脚下再清除，自己的位置不会改变。

```dev
- 回魂物品由 `magics:magic_regive/8_invisibility/magic8c_regive` 给予，`item_model=magics:magic_8c`，`custom_data={"noDrop":1b}`。
- 触发 `magics:use/8_invisibility/magic_8c`：先 `schedule clear ... magic8b_end`，再 `tp @n[tag=8b_npc]`，最后执行 `magic8b_end`，因此使用者不会被传送。
- 给予：`datapacks/manosaba/data/magics/function/magic_give/8/`
- 使用判定：`datapacks/manosaba/data/magics/function/use/8_invisibility/`
- 效果：`datapacks/manosaba/data/magics/function/effection/8_invisibility/`
- 回魂物品：`datapacks/manosaba/data/magics/function/magic_regive/8_invisibility/magic8c_regive.mcfunction`
- 回魂触发：`datapacks/manosaba/data/magics/advancement/8_invisibility/magic8c.json`
```
