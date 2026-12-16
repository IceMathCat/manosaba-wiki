# 附魔

附魔是 beta 2.5.0 武器重做后加入的机制。当前武器都自带附魔；也可以使用局内获得的附魔道具，为另一只手持有的武器追加附魔。附魔效果会在局内第一次拾起带该附魔的武器时显示，并可在进度界面查看。

本页收录 16 个通用武器附魔、血宴，以及 3 个特殊附魔；武器自带的等级见[武器](weapons.md)。

## 附魔道具

以下道具均为对另一只手的物品使用。除磨刀工具外均为一次性消耗品。

| 道具 | 类型 | 作用 |
|---|---|---|
| 砂纸 | 磨刀工具 | 10 s 冷却、8 耐久；一定概率为另一手已有锐利的物品附魔锐利 I、打磨 I |
| 磨刀石 | 磨刀工具 | 6 s 冷却、16 耐久；一定概率为另一手已有锐利的物品附魔锐利 I、打磨 I |
| 角磨机 | 磨刀工具 | 0.5 s 冷却、50 耐久；一定概率为另一手已有锐利的物品附魔锐利 I、打磨 I；耐久耗尽后可用 3 颗能量水晶合成充满 |
| 延长手柄 | 附魔材料 | 为另一手的物品附魔延长 II |
| 风弹 | 附魔材料 | 为另一手的物品附魔猛冲 I |
| “投影仪” | 附魔材料 | 修复另一手物品的四分之一耐久，并附魔镜咒 I |
| “复印机” | 附魔材料 | 另一手物品失去三分之一耐久，并附魔赠品 I、镜咒 II |
| 汽油 | 附魔材料 | 为另一手已有附火的物品附魔附火 I、脆弱 II |
| 影子涂料 | 附魔材料 | 消耗另一手物品的 3 级锐利，并附魔影袭 III |
| 晶蔓 | 附魔材料 | 为另一手的物品附魔易碎 I、晶化 I；手持该道具 25 分钟后会死亡 |
| 万用修补剂 | 附魔材料 | 修复另一手物品的一半耐久，移除其易碎附魔，并附魔脆弱 I |

- 磨刀工具成功时，会为另一手已有锐利的物品附魔锐利 I 与打磨 I。打磨等级越高，成功概率越低；三种工具的初始概率、衰减与期望等级各不相同。
- 更新日志称，共犯、魔女、杀意魔女在做任务时有高概率获得附魔道具。具体掉落表不在本页数值范围内。

```dev
- 道具定义：`props_skadi/function/give/common/blue/sandpaper.mcfunction`、`.../purple/grindstone.mcfunction`、`.../gold/angle_grinder.mcfunction`、`.../purple/extended_handle.mcfunction`、`.../gold/wind_charge.mcfunction`、`.../purple/projector.mcfunction`、`.../red/duplicator.mcfunction`、`.../gold/gasoline.mcfunction`、`.../gold/shadow_dye.mcfunction`、`.../red/contagious_crystal.mcfunction`；万用修补剂在 `props_tiroaw/function/give/common/purple/repair_agent.mcfunction`。
- 效果实现：`props_skadi/function/effection/common/<道具>/` 与 `props_tiroaw/function/effection/repair_agent/`。磨刀工具使用内部附魔 `enchantment_skadi:sand`（打磨）与 `enchantment_skadi:rock_bottom`（谷底）记录等级；`enchantable`、`durability_correction` 也是内部辅助附魔，不计入本页 16 个通用附魔。
```

## 通用附魔

以下 16 项来自通用附魔组。最大等级以附魔定义与游戏内引导为准，二者不一致处已注明。

| 名称 | 最大等级 | 效果 |
|---|---|---|
| 锐利 | XX | 每级 +0.25 面板伤害；攻击造成可叠加的流血，并消耗 1 级锐利（不低于 1 级）。 |
| 沉重 | X | 每级 +0.5 面板伤害，攻击对目标施加钝伤；3 s 内连续攻击时，每次攻击降低 10% 攻击速度并获得可叠加的饥饿。物品放在背包中时，每级 -3% 移动速度、-2% 跳跃高度。 |
| 背刺 | VIII | 从背后攻击时额外造成 50%×等级×本次伤害的伤害。 |
| 附火 | VIII | 攻击额外造成 25%×等级×本次伤害的火焰伤害；每 30 s 衰减 1 级；没有手持带附火的物品时每秒受到 0.5 点火焰伤害；在水中或受到冻伤伤害时层数快速衰减。 |
| 天启 | XX | 每级 +0.5 面板伤害；攻击会叠加 1 级天启，并失去 2×等级点魔力值，同时失去除抗性提升之外的所有药水效果。 |
| 易碎 | XX | 每级 +0.25 面板伤害；攻击叠加 1 级易碎（最高 10 级）；易碎达到 5 级后，攻击造成可叠加的流血。 |
| 双持 | I | 攻击时若副手也持有带双持附魔的物品，获得 5 s 急迫 IV，并交换主副手物品。 |
| 赠品 | I | 副手为空且手持时，移除该附魔并在副手获得一个此物品的复制品。 |
| 晶化 | I | 手持者及被晶化武器攻击到的玩家启动晶化计时器；最大生命值、攻击速度、移动速度和跳跃高度乘以（1 − 秒数 ÷ 1500）；攻击会对自身造成 0.5 点荆棘伤害。 |
| 爆震 | I | 手持 1 s 后攻击：自身弹起，对前方 -45° 至 45°、半径 4 的扇形范围内玩家造成 4 点伤害、眩晕 1 s 并小幅击飞。若从不低于 2 格的高度坠落时攻击，则改为造成等同坠落高度×2 的伤害（最高 20）；成功下落攻击会击飞附近 6 格内所有玩家，造成 1.5 s 眩晕并给予其 4 点伤害。若一击杀死玩家，此击飞伤害和眩晕时长翻倍。 |
| 延长 | X | 每级 +0.1 攻击距离，-5% 攻击速度。 |
| 猛冲 | 5（引导写 X） | 攻击时向前冲刺，距离随等级增加；源码每级为 0.25 格。 |
| 镜咒 | X | 手持时最大生命值 -10%×等级，并持续获得等级等同于附魔等级的虚弱。 |
| 空无 | X | 攻击使目标失去等同于空无等级的最大生命值，冷却 0.5 s。 |
| 影袭 | XV | 每级 +4% 移动速度、+0.75 面板伤害；攻击消耗 1 级影袭，击杀玩家时增加 2 级；影袭等级超过 10 时手持会获得 10 s 黑暗；超过 12 时攻击自身会受到伤害；被影袭攻击到的玩家获得 8 s 黑暗。 |
| 脆弱 | 20（引导写 X） | 攻击时额外消耗 10%×等级耐久。 |
| 血宴 | V | 消耗 1 层血宴立即结算并清空目标流血，附加短暂失明和特殊血迹；根据结算伤害刷新锐利附魔等级；结算伤害与血宴等级的平方成正比，且不超过目标最大生命值的 70%。 |

- 附魔等级为罗马数字；表中的面板加成均为每级追加值。武器的实际伤害要把这些加成加到武器基础面板上。
- 附火、天启、易碎、脆弱与血宴在 beta 2.5.0 pre 1.5 有调整：附火每级额外伤害改为 25%；天启每级耗蓝改为 2 点；脆弱修复了部分附魔不生效与附魔后不耗耐久的问题；血宴的结算倍率小幅提高。当前源码已按调整后的数值实现。
- 最大等级存在三处文本不一致：猛冲的附魔定义上限为 5，但引导文本写 X，且“械翼”自带猛冲 VII；脆弱定义上限为 20，引导文本写 X；猛冲与脆弱的实际可用上限是否按定义或引导限制，待确认。

```dev
- 定义：`enchantment_skadi/enchantment/*.json`；引导描述：`enchantment_skadi/advancement/*_description.json` 与 `enchantment_skadi/function/*/*_description.mcfunction`。首次持有时 `enchantment_skadi/function/enchantment_description.mcfunction` 检查主手物品并授予对应描述进度。
- 效果函数：`enchantment_skadi/function/{sharp,heavy,backstabbing,ablaze,apocalypse,fragile,dual_wield,gift,crystallise,knockdown,lengthen,lunge,mirror_curse,nihil,shadow,vulnerable}/`。
- 附火：`ablaze/ablaze_damage_calculate.mcfunction` 以 0.25 为基数再乘等级；`ablaze_scald.mcfunction` 为 `damage @s 0.5 in_fire`。引导文本写「每秒 1 点」，但代码与实际 advancement 描述均为 0.5，以代码为准。
- 天启：`apocalypse/apocalypse_attacker.mcfunction` 两次扣除 `apocalypse_level` 点 MP。易碎：`fragile/fragile_attacker.mcfunction` 以 `levels:{max:19}` 条件给主手增加 1 级；引导文本补充「不会高于 10 级」。
- 爆震：`knockdown/knockdown_attacker.mcfunction`、`knockdown_fail_attacker.mcfunction`、`knockdown_success_attacker.mcfunction`；引导文本与代码为 4 点伤害，旧 advancement JSON 仍写 6 点。
- 猛冲：`lunge/lunge_attacker.mcfunction` 以 `0.25` 为系数，`lunge_level_effect.mcfunction` 调用 `api:explosion_motion/local_motion_core {x:0,y:0,z:$(level)}`。脆弱：`vulnerable/vulnerable_attacker.mcfunction` 取 `-0.1` 乘等级，`vulnerable_macro.mcfunction` 调 `set_damage damage:$(level),add:1b`。
- 血宴不在 `enchantment_skadi` 中，而在 `enchantment_lamiris/enchantment/blood_feast.json`（`max_level:5`、`supported_items:[]`）；结算见 `enchantment_lamiris/function/blood_feast/bleed_settleup.mcfunction`：`BloodFeastDamage=level^2×4×bleed_stat`，按 `bleed_degree` 1/2/3/4 分别除以 30/15/8/4，再与 `max_health×70` 取小。`blood_feast_sharp.mcfunction` 按结算值除以 100 刷新锐利等级（上限 20）。当前仅 `props/function/give/common/bleed_katana/bleed_katana.mcfunction` 自带 `blood_feast:1`。
```

## 霜弦使相关附魔

以下 3 项来自霜弦使相关的特殊附魔组，不是常规武器的自带附魔，也没有列在通用附魔表中。

| 名称 | 最大等级 | 效果 |
|---|---|---|
| 多重射术 | 3 | 弓或弩射出的弹射物数量每级 +2，散布每级 +6；射出后从主手清除该附魔。 |
| 皓雪箭术 | 1 | 弓或弩的弹射物穿透 +10；箭矢伤害 -1.3；射击不消耗物品耐久；命中后给予目标 3 s 缓慢 II、3 s 缓降 II 与雪花粒子。 |
| 弹射物免疫 | 255 | 仅鞍可用；对弹射物伤害的防护首级 +100，之后每级再 +20。 |

```dev
- 定义：`enchantment_myc/enchantment/m13/multishot.json`、`.../m13/snow_archery.json`、`.../m15/projectile_bypass.json`。
- 多重射术：`minecraft:projectile_count` 的线性值为 base 2、每级 +2；`minecraft:projectile_spread` base 6、每级 +6；`projectile_spawned` 调用 `enchantment_myc:m13/multishot_clear`，用 `set_enchantments` 把多重射术置 0。
- 皓雪箭术：`projectile_piercing` base 10、每级 +1；`damage` base -1.3、每级 -0.2（仅直接攻击者为 `#minecraft:arrows`）；`item_damage` 置 0；命中效果 `m13/basic_victim_effect.mcfunction`：`effect give @s slowness 3 1`、`slow_falling 3 1`；另有 `m13/spectral_eff_clear.mcfunction`。
- 弹射物免疫：`minecraft:damage_protection` base 100、每级 +20，条件为伤害来源标签 `minecraft:is_projectile`；`slots:["armor","saddle"]`、`supported_items:"saddle"`。
```
