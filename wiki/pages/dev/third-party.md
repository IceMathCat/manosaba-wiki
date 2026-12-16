# 第三方内容

本页记录地图存档中的第三方数据包、服务端与模组，以及主包对原版内容的覆盖方式。署名见[贡献者](../reference/credits.md)。

## 音乐数据包

新版把原来的四个 NBS 音乐包合并为一个 `datapacks/skadi_nbs_combined.zip`，与主包 `manosaba` 并列。包内只有一个命名空间 `skadi_nbs`，内容是按七首曲目转换出的音符函数。

| 曲目 | 函数数 | `notes/` | `tree/` | 每刻推进值 | 积分项 |
|---|---|---|---|---|---|
| 1f1e33 | 7431 | 3647 | 3778 | 97 | `nbs_1f1e33`、`nbs_1f1e33_t` |
| aegleseeker | 7627 | 3443 | 4178 | 120 | `nbs_aegleseeke`、`nbs_aegleseeke_t` |
| amnehilesie | 5113 | 1521 | 3586 | 120 | `nbs_amnehilesi`、`nbs_amnehilesi_t` |
| andorxor | 5202 | 2413 | 2783 | 79 | `nbs_andorxor`、`nbs_andorxor_t` |
| desive | 8407 | 3826 | 4575 | 120 | `nbs_desive`、`nbs_desive_t` |
| megalovania_camellia_remix | 21971 | 10674 | 11291 | 120 | `nbs_Megalovani`、`nbs_Megalovani_t` |
| testify | 3813 | 1802 | 2005 | 47 | `nbs_testify`、`nbs_testify_t` |

合包共有 59564 个 `.mcfunction`（zip 列表 59594 项，含目录项与 `pack.mcmeta`）。每首曲子的控制函数是 `skadi_nbs:<曲目>/load`、`play`、`pause`、`stop`、`tick`、`uninstall` 六个，共 7×6 个。

机制说明：

- 曲目由 Note Block Studio 导出 NBS 后再经转换脚本生成，命名空间 `skadi_nbs` 即转换脚本的名字；脚本作者待确认。
- 包的 `minecraft:function/load` 标签有七项，分别调用七首曲子的 `load`；`minecraft:function/tick` 同样有七项，分别调用 `tick`。单曲的 `load` 建立两个积分项并把虚拟玩家 `speed` 设为该曲的每刻推进值。
- 单曲的 `play` 给执行者打上 `nbs_<曲名>` 标签，并把 `nbs_<曲名>_t` 设为 -1；`pause` 只移除标签；`stop` 移除标签并清空两个积分项。
- `tick` 每刻给带标签的玩家累加进度，再按进度调用 `tree/` 下的索引函数；索引函数按分数区间调用 `notes/` 下的音符函数。音符函数用 `playsound ... minecraft:block.note_block.<音色> record @s` 还原曲目。
- 单曲的 `uninstall` 移除标签、删除两个积分项，并用 `datapack disable "file/skadi_nbs_combined.zip"` 停用合包；旧版 testify 包文件名不一致的问题随之消失。
- 播放需要对自身执行 `function skadi_nbs:<曲目>/play`。主包 `datapacks/manosaba/` 中没有对 `skadi_nbs` 或 `nbs_` 的任何引用。
- 由此可以确认：这些包不参与游戏规则，只在有人播放时产生音效，并额外建立各自的积分项与标签。
- 合包的 `pack.mcmeta` 仍写 `pack_format: 48`（本存档 1.21.10 的数据包格式为 88），版本提示是否出现待确认。描述为 `合并数据包 (Combined)`，列出包含的七首曲名和 `Made with Note Block Studio`。

## bukkit 目录

- `datapacks/bukkit/` 只有一个 `pack.mcmeta`，没有 `data/` 目录，共 1 个文件。
- `pack.mcmeta` 的描述是 `Data pack for resources provided by Bukkit plugins`，格式范围为 `[88, 0]` 至 `[88, 0]`；新旧快照内容一致。
- 这是服务端 Paper 为插件提供的资源预留的空数据包。依据是 `level.dat` 的 `ServerBrands` 含 `fabric` 与 `Paper`，世界目录里有 Paper 的 `paper-world.yml` 与 `serverconfig/readme.txt`。
- 本存档把它列为启用（`DataPacks.Enabled` 中的 `file/bukkit`），但其中没有任何实际内容。

## 对原版内容的覆盖

主包用同名空文件覆盖原版注册内容，并改写若干原版标签。

| 目录 | 文件数 | 内容 | 作用 |
|---|---|---|---|
| `data/minecraft/advancement/` | 1481 | 全部为 `{}` | 关闭原版全部进度 |
| `data/minecraft/recipe/` | 1370 | 全部为 `{}` | 关闭原版全部合成配方 |

`data/minecraft/tags/` 下的标签（数字为 `values` 项数，含子标签引用）：

| 文件 | 项数 | 作用 |
|---|---|---|
| `function/load.json` | 4 | 加载时执行 `manosaba:framework/load_report`、`lobby:trigger_items/inv_test_progress`、`manosaba:always_run_5t`、`lobby:tutorials/offline_exit_test` |
| `function/tick.json` | 0 | 主包不保留每刻运行的常驻函数 |
| `block/climbable.json` | 11 | 重写可攀爬方块列表：梯子、藤蔓、脚手架、垂泪藤、缠怨藤、洞穴藤、铁链、绯红活板门等 |
| `items/food.json` | 41 | 两个子标签与 39 项食物，重写食物列表 |
| `damage_type/bypasses_armor.json` | 20 | 重写无视护甲的伤害类型 |
| `damage_type/bypasses_cooldown.json` | 7 | 绕过原版受伤冷却：`damage:extra_damage`、`props_tiroaw:soul_damage`、`damage:passcd_freeze`、`damage:passcd_burn`、`damage:passcd_shock`、`minecraft:arrow`、`minecraft:out_of_world` |
| `damage_type/bypasses_resistance.json` | 3 | 无视抗性提升：`props_tiroaw:soul_damage`、`minecraft:out_of_world`、`minecraft:generic_kill` |
| `damage_type/bypasses_shield.json` | 16 | 无视盾牌的伤害类型（含 `#minecraft:bypasses_armor` 与若干自定义伤害） |
| `damage_type/no_knockback.json` | 33 | 不产生击退的伤害类型 |
| `damage_type/is_fire.json` | 8 | 火焰类伤害，含 `damage:passcd_burn` |
| `damage_type/is_freezing.json` | 2 | 冰冻类伤害，含 `damage:passcd_freeze` |
| `damage_type/is_lightning.json` | 2 | 闪电类伤害，含 `damage:passcd_shock` |
| `enchantment/curse.json` | 21 | 诅咒类附魔列表，含若干自定义附魔 |
| `enchantment/tooltip_order.json` | 18 | 附魔提示排序，含自定义附魔 |

此外还有各命名空间自用的标签，例如 `data/api/tags/block/pointer_bypasses.json`（25 项，供指针判定跳过可穿透方块）和 `data/props/tags/damage_type/bypasses_foil.json`（仍存在，供简易短矛的 `bypassed_by` 使用）。

## 自定义伤害类型

新版共有 6 个伤害类型定义：`damage` 命名空间 4 个，`props_anan` 与 `props_tiroaw` 各 1 个。

| 类型 | 定义文件 | 参数 | 用途 |
|---|---|---|---|
| `damage:extra_damage` | `data/damage/damage_type/extra_damage.json` | `exhaustion` 0.0，`message_id` `undefined.xixi`，`scaling` `when_caused_by_living_non_player` | 通用追加伤害：出血、灼伤、压力惩罚、附魔追加伤害等 |
| `damage:passcd_burn` | `data/damage/damage_type/passcd_burn.json` | `exhaustion` 0.0，`message_id` `undefined.gugu`，`scaling` `when_caused_by_living_non_player` | 绕过受伤冷却的灼烧伤害，用于附火与魔法 4 号等 |
| `damage:passcd_freeze` | `data/damage/damage_type/passcd_freeze.json` | 同上 | 绕过受伤冷却的冰冻伤害，用于魔法 13 号等 |
| `damage:passcd_shock` | `data/damage/damage_type/passcd_shock.json` | `message_id` `undefined.guga`，其余同 `passcd_burn` | 绕过受伤冷却的电击伤害，用于魔法 7 号、附魔等 |
| `props_anan:damage` | `data/props_anan/damage_type/damage.json` | `message_id` `divine`，`effects` `hurt`，`scaling` `never`，`exhaustion` 0 | 道具「审 判」的锁定伤害：不潜行 10 点，潜行 5 点 |
| `props_tiroaw:soul_damage` | `data/props_tiroaw/damage_type/soul_damage.json` | `message_id` 空，`scaling` `always`，`exhaustion` 0 | 源码中没有找到以它调用 `damage` 的命令，用途待确认 |

`damage:extra_damage` 与 `props_tiroaw:soul_damage` 同时在 `bypasses_cooldown`、`bypasses_shield`、`no_knockback` 中，`soul_damage` 另在 `bypasses_resistance` 中。三个 `passcd_*` 只列入 `bypasses_cooldown` 并通过对应的 `is_fire`、`is_freezing`、`is_lightning` 归类。

## 自定义附魔

附魔定义从 3 个增加到 24 个，分属 `enchantment_lamiris`、`enchantment_myc`、`enchantment_skadi` 三个命名空间；旧 `magics` 的祝福、诅咒已随该命名空间删除。以下名称取自各定义文件的 `description`。

| 命名空间 | 附魔（游戏内名称 · 最高等级） |
|---|---|
| `enchantment_lamiris` | `blood_feast` 血宴 · 5 |
| `enchantment_myc` | `m13/multishot` 多重射术 · 3（弓、弩）；`m13/snow_archery` 皓雪箭术 · 1（弓、弩）；`m15/projectile_bypass` 弹射物免疫 · 255（鞍） |
| `enchantment_skadi` | `ablaze` 附火 · 8；`apocalypse` 天启 · 20；`backstabbing` 背刺 · 8；`crystallise` 晶化 · 1；`dual_wield` 双持 · 1；`durability_correction`（无显示名）· 1；`enchantable` 可附魔 · 1；`fragile` 易碎 · 20；`gift` 赠品 · 1；`heavy` 沉重 · 10；`knockdown` 爆震 · 1；`lengthen` 延长 · 10；`lunge` 猛冲 · 5；`mirror_curse` 镜咒 · 10；`nihil` 空无 · 10；`rock_bottom` 谷底 · 20；`sand` 打磨 · 5；`shadow` 影袭 · 15；`sharp` 锐利 · 20；`vulnerable` 脆弱 · 20 |

补充：`enchantment_skadi` 的绝大多数附魔作用于主手 `#minecraft:enchantable/sharp_weapon`；`crystallise` 还允许副手。`enchantment_skadi` 下有 86 个效果函数、1 个物品修饰器目录，`enchantment_lamiris` 有 17 个函数、`enchantment_myc` 有 7 个函数。各附魔的完整效果、获取途径与平衡数值见附魔模块源码；本页只确认定义与命名。

## 模组与运行环境

`level.dat` 记录的服务端品牌为 `fabric` 与 `Paper`，`WasModded` 为 1。模组清单本身不在存档内，下表按存档中的内置数据包名与数据目录确认。

| 名称 | 用途 | 是否必需 |
|---|---|---|
| Paper | 服务端核心，提供 `bukkit` 数据包、`paper-world.yml` 与 `serverconfig/` | 否 |
| Fabric | 模组加载器，提供内置数据包 `fabric` | 否 |
| Fabric API | 提供内置数据包 `fabric-convention-tags-v2` | 否 |
| Axiom | 建造与编辑工具，提供内置数据包 `axiom` 与游戏规则 `axiomPlayerInvulnerability`、`axiomDoTrampleFarmland` | 否 |
| Ok Zoomer | 视角缩放，提供内置数据包 `ok_zoomer` | 否 |
| Voxy | 远景渲染，在世界目录生成 `voxy/` | 否 |
| Syncmatica | 结构投影同步，在世界目录生成 `syncmatica/` | 否 |
| MC WiFi PnP | 局域网开放，生成 `mcwifipnp.json` | 否 |

说明：

- `是否必需` 按“缺失后地图仍可运行”判断。地图逻辑只依赖原版与 `manosaba` 数据包，上述模组缺失时游戏会忽略同名的内置数据包。
- `mcwifipnp.json` 的设置为端口 25565、人数上限 20、冒险模式、开启作弊；新旧快照文件一致。
- 旧快照世界根目录的 `xaeromap.txt` 在新快照中已不存在，因此不再列出 Xaero's Minimap；这是否只是该次导出未生成待确认。
- 新快照 `datapacks/` 下另有 `manosaba.zip`，但 `level.dat` 只启用 `file/manosaba` 目录；该 zip 与目录内容有 153 个文件不同且缺 25 个文件，应视为旧备份（待确认），不要据它改文档。
- 建造与导出用的工具（Note Block Studio、`skadi_nbs`）见[贡献者](../reference/credits.md)。

## 文件位置

- 音乐数据包：`datapacks/skadi_nbs_combined.zip`
- bukkit 数据包：`datapacks/bukkit/pack.mcmeta`
- 原版覆盖：`datapacks/manosaba/data/minecraft/advancement/`、`datapacks/manosaba/data/minecraft/recipe/`、`datapacks/manosaba/data/minecraft/tags/`
- 自定义伤害类型：`datapacks/manosaba/data/damage/damage_type/extra_damage.json`、`passcd_burn.json`、`passcd_freeze.json`、`passcd_shock.json`、`datapacks/manosaba/data/props_anan/damage_type/damage.json`、`datapacks/manosaba/data/props_tiroaw/damage_type/soul_damage.json`、`datapacks/manosaba/data/props/tags/damage_type/bypasses_foil.json`
- 自定义附魔：`datapacks/manosaba/data/enchantment_skadi/enchantment/`、`datapacks/manosaba/data/enchantment_lamiris/enchantment/blood_feast.json`、`datapacks/manosaba/data/enchantment_myc/enchantment/`
- 服务端与模组配置：`level.dat`、`paper-world.yml`、`serverconfig/`、`mcwifipnp.json`、`voxy/`、`syncmatica/`
