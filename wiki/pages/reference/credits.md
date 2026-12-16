# 贡献者

本页只收录数据包内文档、物品 lore 与工作表署名中可以确认的作者，以及运行与制作所用的第三方工具和设定来源。源码里没有署名的模块写“待确认”。

## 制作组

| 名称 | 依据 |
|---|---|
| 缘梦织绘制作组（YuanDreamWeave Studio） | 世界根目录 `LICENSE` 的版权声明（Copyright 2026）；玩家进入游戏时的 `title` 显示“缘梦织绘” |

## 作者表

数据包内没有统一的作者名单。下表来自 `datapacks/manosaba/data/talent/天赋列表.md` 的逐条署名与 `works_list.md` 的批注，覆盖 23 项天赋的全部编号。游戏内名称见[天赋](../systems/talent.md)；署名行与游戏内名称不一致时，本表只列编号。

| 名称 | 负责内容 |
|---|---|
| rainorder | 天赋 1 守护之意、2 杀意感知、10 色彩大师、19（染血的铃铛）、21 |
| m_tiao | 天赋 3、4、7、18、22、23 |
| chenlin | 天赋 5 知味雅士、8、12、15、17；外观装饰 `appearance:private/chenlin_hat` |
| Tiroaw | 天赋 6、9、16 |
| Annann_OVO | 天赋 13、20；道具「审 判」 |
| Deso1atSkadi | 天赋 14 |
| Lamiris | 天赋 11 墨隙遗痕 |
| WFC | 工作表批注：终审投票积分项、帧数骤降两项框架 bug |
| NSN | 工作表批注：洋馆地脚线展示架可错误存放道具 |

「审 判」的署名来自物品 lore 的“Annann_OVO的随身之物”（`datapacks/manosaba/data/props_anan/function/give/common/red/judge.mcfunction`）。

施术道具模块 `magic_book` 的介绍文档末尾写有 `made by Tiroaw`（`datapacks/manosaba/data/magic_book/介绍.md`）。

## 道具包

道具包按命名空间分目录。只有 `props_anan` 在物品 lore 中留下了作者署名，其余按命名空间与天赋表比对，确切归属待确认。

| 命名空间 | 内容 | 作者 |
|---|---|---|
| `props_tiroaw` | 道具主线包 | Tiroaw（据命名空间比对，待确认） |
| `props_mtiao` | 道具包 | m_tiao（据命名空间比对，待确认） |
| `props_skadi` | 道具包 | Deso1atSkadi（据命名空间比对，待确认） |
| `props_anan` | 道具包 | Annann_OVO（物品 lore 署名） |
| `props_myc` | 道具包 | 待确认 |
| `props_songbing` | 道具包 | 待确认 |
| `props_rain` | 道具包，含染血的铃铛 | 待确认 |
| `props_xlan` | 道具包 | 待确认 |
| `props_wyy` | 道具包 | 待确认 |

其余命名空间（`manosaba`、`magic`、`magic_book`、`food`、`props`、`general_props`、`talent`、`plugins`、`tasks`、`clues`、`damage`、`minigames`、`appearance`、`guide`、`lobby`、`supplies`、`destructible`、`wreckage`、`api`、`enchantment_skadi`、`enchantment_lamiris`、`enchantment_myc`）在源码与文档中没有署名，作者待确认（`magic_book` 的署名见上文）。旧版的 `magics` 命名空间已删除。

## 音乐数据包

| 包名 | 作者 | 说明 |
|---|---|---|
| `skadi_nbs_combined.zip` | 待确认 | 七首曲目 1f1e33、aegleseeker、amnehilesie、andorxor、desive、megalovania_camellia_remix、testify 的合并数据包；曲目由 Note Block Studio 导出，再由与命名空间同名的 `skadi_nbs` 脚本转换成音符函数，转换脚本的作者待确认 |

## 第三方模组与工具

| 名称 | 用途 |
|---|---|
| Paper | 服务端核心，提供 `bukkit` 数据包与 Paper 世界配置 |
| Fabric、Fabric API | 模组加载器与 API |
| Axiom | 建造与编辑 |
| Ok Zoomer | 视角缩放 |
| Voxy | 远景渲染 |
| Syncmatica | 结构投影同步 |
| MC WiFi PnP | 局域网开放 |
| Note Block Studio | 把 NBS 曲目导出为数据包 |
| `skadi_nbs` | 把 NBS 曲目转换成音符函数的数据包脚本 |

各模组在存档中留下的痕迹见[第三方内容](../dev/third-party.md)。
旧快照世界目录曾有 `xaeromap.txt`，据此列过 Xaero's Minimap；新快照中该文件不存在，是否仍在使用待确认。

## 设定来源

- 地图的角色名与设定取自《魔法少女的魔女审判》（日文《魔法少女ノ魔女裁判》）。角色对照见[地图简介](../overview/about.md)。
- `LICENSE` 的附加条款第 7 条声明：资源包中部分音频素材引用自 RE:AER 旗下品牌 Acacia 的作品《魔法少女ノ魔女裁判》，版权归原权利人所有，不在本地图许可范围内。
- 本地图是粉丝二创作品。`LICENSE` 要求二次发布的地图文件署名原作者，并标注为修改版。

## 文件位置

- 版权声明：`LICENSE`
- 天赋署名：`datapacks/manosaba/data/talent/天赋列表.md`、`datapacks/manosaba/data/talent/这里是天赋模块.md`
- 工作表批注：`datapacks/manosaba/data/works_list.md`
- 物品 lore 署名：`datapacks/manosaba/data/props_anan/function/give/common/red/judge.mcfunction`
- 模组与工具痕迹：`level.dat`、`datapacks/*/pack.mcmeta`
