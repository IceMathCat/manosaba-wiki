# 第三方内容

本页记录地图存档中的第三方数据包、服务端与模组，以及主包对原版内容的覆盖方式。署名见[贡献者](../reference/credits.md)。

## 音乐数据包

四个 NBS 音乐包放在 `datapacks/` 下，与主包 `manosaba` 并列。每个包只提供一个命名空间 `skadi_nbs`，内容是按曲目转换出的音符函数。

| 包名 | 文件数 | 函数数 | 用途 | 加载方式 |
|---|---|---|---|---|
| `aegleseeker.zip` | 7630 | 7627 | 播放曲目 aegleseeker | 放入 `datapacks/` 并在存档中启用，自带 `minecraft:load` 与 `minecraft:tick` 标签 |
| `amnehilesie.zip` | 5116 | 5113 | 播放曲目 amnehilesie | 同上 |
| `andorxor.zip` | 5205 | 5202 | 播放曲目 andorxor | 同上 |
| `testify (1).zip` | 3816 | 3813 | 播放曲目 testify | 同上 |

文件数不含目录项。每个包的控制函数是 `load`、`play`、`pause`、`stop`、`tick`、`uninstall` 六个。

| 包名 | `notes/` 函数 | `tree/` 函数 | 每刻推进值 | 积分项 |
|---|---|---|---|---|
| aegleseeker | 3443 | 4178 | 120 | `nbs_aegleseeke`、`nbs_aegleseeke_t` |
| amnehilesie | 1521 | 3586 | 120 | `nbs_amnehilesi`、`nbs_amnehilesi_t` |
| andorxor | 2413 | 2783 | 79 | `nbs_andorxor`、`nbs_andorxor_t` |
| testify | 1802 | 2005 | 47 | `nbs_testify`、`nbs_testify_t` |

机制说明：

- 四个包由 Note Block Studio 导出 NBS 曲目后经转换脚本生成，命名空间 `skadi_nbs` 即转换脚本的名字；脚本作者待确认。
- `load` 建立两个积分项，并把虚拟玩家 `speed` 设为每刻推进值。
- `play` 给执行者打上 `nbs_<曲名>` 标签，并把 `nbs_<曲名>_t` 设为 -1；`pause` 只移除标签；`stop` 移除标签并清空两个积分项。
- `tick` 每刻给带标签的玩家累加进度，再按进度调用 `tree/` 下的索引函数；索引函数按分数区间调用 `notes/` 下的音符函数。
- 音符函数的内容是若干条 `playsound ... minecraft:block.note_block.<音色> record @s`，即用音符盒音色还原曲目。
- `uninstall` 移除标签、删除两个积分项并尝试用 `datapack disable` 停用自身。testify 包写的是 `file/testify.zip`，与实际文件名 `testify (1).zip` 不一致，该条是否能生效待确认。
- 播放需要玩家对自身执行 `function skadi_nbs:<曲名>/play`。主包 `datapacks/manosaba/` 中没有对 `skadi_nbs` 或 `nbs_` 的任何引用。
- 由此可以确认：这些包不参与游戏规则，只在有人播放时产生音效，并额外建立各自的积分项与标签。
- 四个包的 `pack.mcmeta` 仍写 `pack_format: 48`，低于本存档的 1.21.10（数据包格式 88）；存档已把它们列为启用，游戏内是否提示版本不兼容待确认。
- 四个包的 `pack.mcmeta` 描述为曲名加一行 `Made with Note Block Studio`。

## bukkit 目录

- `datapacks/bukkit/` 只有一个 `pack.mcmeta`，没有 `data/` 目录，共 1 个文件。
- `pack.mcmeta` 的描述是 `Data pack for resources provided by Bukkit plugins`，格式范围为 `[88, 0]` 至 `[88, 0]`。
- 这是服务端 Paper 为插件提供的资源预留的空数据包。依据是 `level.dat` 的 `ServerBrands` 含 `fabric` 与 `Paper`，世界目录里有 Paper 的 `paper-world.yml` 与 `serverconfig/readme.txt`。
- 本存档把它列为启用（`DataPacks.Enabled` 中的 `file/bukkit`），但其中没有任何实际内容。

## 对原版内容的覆盖

主包用同名空文件覆盖原版注册内容，并改写若干原版标签。

| 目录 | 文件数 | 内容 | 作用 |
|---|---|---|---|
| `data/minecraft/advancement/` | 1481 | 全部为 `{}` | 关闭原版全部进度 |
| `data/minecraft/recipe/` | 1370 | 全部为 `{}` | 关闭原版全部合成配方 |

标签文件（`data/minecraft/tags/`）：

| 文件 | 内容 | 作用 |
|---|---|---|
| `function/load.json` | 4 项 | 加载时执行 `manosaba:framework/load_report`、`lobby:trigger_items/inv_test_progress`、`manosaba:always_run_5t`、`lobby:tutorials/offline_exit_test` |
| `function/tick.json` | 空列表 | 主包不保留每刻运行的常驻函数 |
| `block/climbable.json` | 11 项 | 重写可攀爬方块列表：梯子、藤蔓、脚手架、垂泪藤、缠怨藤、洞穴藤、铁链、绯红活板门等 |
| `items/food.json` | 2 个子标签与 39 项食物 | 重写食物列表，供“吃东西”类判定使用 |
| `damage_type/bypasses_cooldown.json` | 4 项 | 让 `damage:extra_damage`、`props_tiroaw:soul_damage`、`minecraft:arrow`、`minecraft:out_of_world` 不触发攻击冷却 |
| `damage_type/bypasses_resistance.json` | 1 项 | 让 `props_tiroaw:soul_damage` 无视抗性提升 |
| `damage_type/bypasses_shield.json` | 13 项 | 让两个自定义伤害与若干原版伤害无视盾牌 |
| `damage_type/no_knockback.json` | 30 项 | 让两个自定义伤害与数十种原版伤害不产生击退 |

另有 `data/props/tags/damage_type/bypasses_foil.json`，内容为 `#minecraft:bypasses_shield` 与 `#minecraft:is_projectile` 的并集，供简易短矛的 `bypassed_by` 使用。

## 自定义伤害类型

| 类型 | 定义文件 | 参数 | 用途 |
|---|---|---|---|
| `damage:extra_damage` | `data/damage/damage_type/extra_damage.json` | `exhaustion` 0.0，`scaling` `when_caused_by_living_non_player` | 追加伤害：出血每跳 0.5 点，灼伤 I 至 III 级各 1、1.5、2 点，高压力惩罚 2 至 11 点，血族火焰 2 点 |
| `props_anan:damage` | `data/props_anan/damage_type/damage.json` | `message_id` `divine`，`effects` `hurt`，`scaling` `never`，`exhaustion` 0 | 道具「审 判」的锁定伤害：不潜行 10 点，潜行 5 点，随后 1 至 1.5 s 斩杀目标 |
| `props_tiroaw:soul_damage` | `data/props_tiroaw/damage_type/soul_damage.json` | `message_id` 空，`scaling` `always`，`exhaustion` 0 | 源码中没有调用它的 `damage` 命令，用途待确认 |

`damage:extra_damage` 与 `props_tiroaw:soul_damage` 同时被加入 `bypasses_cooldown`、`bypasses_shield`、`no_knockback` 三个原版标签，`soul_damage` 另在 `bypasses_resistance` 中。

## 自定义附魔

| 附魔 | 名称 | 适用物品 | 最高等级 | 效果 |
|---|---|---|---|---|
| `magics:magics_5_witch/bless` | 祝福 | `#minecraft:hoes` | 1 | 命中后消耗 100 点物品耐久，并调用 `magics:effection/5_witch/magic5a_bless` |
| `magics:magics_5_witch/curse` | 诅咒 | `#minecraft:hoes` | 1 | 命中后消耗 100 点物品耐久，并调用 `magics:effection/5_witch/magic5a_curse` |
| `enchantment_skadi:sharp` | 锐利 | `#minecraft:enchantable/sharp_weapon` | 10 | 每级加 0.25 攻击伤害；命中后调用 `enchantment_skadi:sharp_attacker`（主手等级不小于 2 时减 1 级）与 `enchantment_skadi:sharp_victim`（调用 `clues:advance/sharp`，走利器出血流程） |

说明：

- 三个附魔的 `weight` 均为 1，`anvil_cost` 均为 1，只作用于主手。
- 名称颜色：祝福 `green`，诅咒 `dark_red`，锐利 `red` 并加粗斜体。
- 源码中没有给物品自动附加这三个附魔的代码；祝福与诅咒所调用的 `magics:effection/5_witch/` 目录不存在，锐利也没有给予入口。三者的实际获取方式与生效状态待确认。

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
| Xaero's Minimap | 小地图，在世界目录生成 `xaeromap.txt` | 否 |
| MC WiFi PnP | 局域网开放，生成 `mcwifipnp.json` | 否 |

说明：

- `是否必需` 按“缺失后地图仍可运行”判断。地图逻辑只依赖原版与 `manosaba` 数据包，上述模组缺失时游戏会忽略同名的内置数据包。
- `mcwifipnp.json` 的设置为端口 25565、人数上限 20、冒险模式、开启作弊。
- 建造与导出用的工具（Note Block Studio、`skadi_nbs`）见[贡献者](../reference/credits.md)。

## 文件位置

- 音乐数据包：`datapacks/aegleseeker.zip`、`datapacks/amnehilesie.zip`、`datapacks/andorxor.zip`、`datapacks/testify (1).zip`
- bukkit 数据包：`datapacks/bukkit/pack.mcmeta`
- 原版覆盖：`datapacks/manosaba/data/minecraft/advancement/`、`datapacks/manosaba/data/minecraft/recipe/`、`datapacks/manosaba/data/minecraft/tags/`
- 自定义伤害类型：`datapacks/manosaba/data/damage/damage_type/extra_damage.json`、`datapacks/manosaba/data/props_anan/damage_type/damage.json`、`datapacks/manosaba/data/props_tiroaw/damage_type/soul_damage.json`、`datapacks/manosaba/data/props/tags/damage_type/bypasses_foil.json`
- 自定义附魔：`datapacks/manosaba/data/magics/enchantment/magics_5_witch/`、`datapacks/manosaba/data/enchantment_skadi/enchantment/sharp.json`
- 服务端与模组配置：`level.dat`、`paper-world.yml`、`serverconfig/`、`mcwifipnp.json`、`voxy/`、`syncmatica/`、`xaeromap.txt`
