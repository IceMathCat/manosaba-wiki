# 世界信息

本页记录这张地图所在存档的设置，数据读取自存档，读取日期为 2026-12-16。

## 基本信息

| 项目 | 内容 |
|---|---|
| 地图名称 | 囚庭演定 |
| 游戏版本 | Minecraft 1.21.10（数据版本 4556） |
| 游戏模式 | 冒险模式 |
| 难度 | 普通 |
| 允许作弊 | 是 |
| 极限模式 | 否 |
| 世界类型 | 虚空中的超平坦草地，地表在 y=3；洋馆所在草地约 x 204–727、z 130–675 |
| 世界边界 | 中心 (0, 0)，边长 59999968，实际不构成限制 |
| 出生点 | (-7, 0, -198)，主世界，即大厅 |

```dev
- 存档名称 `world`，数据包格式 88，种子 7118741564908176749。
- 服务器标识为 fabric、Paper。
```

## 维度

- 全部内容都在主世界。
- 下界与末地没有区块数据。

```dev
| 维度 | 目录 | 区块数据 |
|---|---|---|
| 主世界 | 存档根目录 | 324 个区域文件，169739 个非空区块 |
| 下界 | DIM-1 | 没有区域文件 |
| 末地 | DIM1 | 没有区域文件 |
```

## 区域分布

- 洋馆、大厅、审判庭、间憩大厅、设置区和大部分小游戏场地都在主地图区域内。
- 小游戏 5 与小游戏 6 的场地在这片区域之外的远端坐标上。
- 其余远端区块在数据包里没有对应的坐标引用，用途待确认。
- 洋馆建在一块草地上，草地四周是虚空。草地南侧（x 327 至 340、z 644）有一排储物箱，放的是制作者留下的测试物品，不在洋馆围墙内。

```dev
- 主地图区域为 x、z 方向各 -2 到 2 号区域（每个区域 512×512 方块），即 x -1024 至 1535、z -1024 至 1535。

| 区域 | 区域文件数 | 非空区块 | 大小 |
|---|---|---|---|
| 主地图区域 | 25 | 25474 | 106.8 MB |
| 其他区域 | 299 | 144265 | 572.0 MB |

- 其他区域分布在区域坐标 x -21 至 23928、z -59 至 23928 之间，即方块坐标 x -10752 至 12251647、z -30208 至 12251647，其中包括小游戏 5、6 的场地（z 约 3977）。其中四个区域在 x、z 约 1225 万处的远端（区域坐标 23927 至 23928），其余区域仍分布在 x -21 至 224、z -59 至 224。
- 生成设置是只有一层空气的虚空超平坦，草地是后来铺的。按方块连通性做静态检查（关闭的门按墙算），从洋馆内部走不到草地南侧那排储物箱。
```

## 数据包与模组

- 主数据包提供全部玩法逻辑。
- 另有一个合并的音乐数据包。
- 三个实验性开关（矿车改进、红石实验、交易调整）都处于关闭状态。
- 存档曾在装有若干客户端与服务端模组的版本上使用过。

```dev
`level.dat` 记录的已启用内容：

| 类型 | 名称 |
|---|---|
| 原版 | vanilla |
| 服务端插件 | file/bukkit |
| 主数据包 | file/manosaba |
| 音乐数据包 | file/skadi_nbs_combined.zip |
| 模组内置 | fabric、axiom、fabric-convention-tags-v2、ok_zoomer |
| 已禁用 | minecart_improvements、redstone_experiments、trade_rebalance |

世界目录里还有 voxy、syncmatica、modernfix 缓存和 Paper 的配置文件，说明存档曾在装有这些模组的客户端或服务端上使用过。
```

## 联机配置

存档里的联机设置如下，供局域网联机与开服时参照：

| 项目 | 值 |
|---|---|
| 端口 | 25565 |
| 最大玩家数 | 20 |
| 游戏模式 | adventure |
| 允许所有人作弊 | true |
| PvP | true |
| 在线模式 | true |
| 服务器标语 | manosaba - producing... |

```dev
`mcwifipnp.json` 的原始键值与上表一致；`paper-world.yml` 没有覆盖任何默认设置，`serverconfig/` 目录只有 `readme.txt`。
```

## 世界目录

存档由区块、实体、兴趣点、数据包与世界数据等组成，另有模组数据与 1 名玩家的存档数据。

```dev
| 目录或文件 | 内容 |
|---|---|
| region | 主世界区块，324 个区域文件 |
| entities | 实体数据，87 个区域文件 |
| poi | 兴趣点数据，90 个区域文件 |
| datapacks | 数据包：manosaba、bukkit 与合并音乐包 skadi_nbs_combined.zip |
| data | 世界数据：积分榜、命令存储、地图、边界等 |
| playerdata、stats、advancements | 1 名玩家的数据、238 份统计与 63 份进度 |
| generated | 启动时生成的文件 |
| voxy、syncmatica | 模组数据 |
| scripts | 空目录 |
```

## 游戏规则

存档里共记录了 60 余项游戏规则。下面只列玩家能感知到的部分，其余设置不影响玩法。

- 死亡后保留背包，并且立即重生；死亡消息不在聊天栏显示。
- 自然生命恢复关闭，回血靠药物与道具。
- 允许玩家互相攻击；生物不会因为被攻击而群体愤怒。
- 生物不会自然生成，不掉落战利品；方块被破坏时不掉落物品。
- 火焰不会蔓延，藤蔓不会蔓延，生物不能破坏方块，投掷物不能破坏方块。
- 关闭袭击；昼夜循环开启，天气不会变化。
- 允许通过传送门进入下界。
- 溺水、摔落、火焰、冰冻伤害都开启。
- TNT 可以爆炸。
- 定位栏关闭，界面上不显示其他玩家的方位。
- 幻翼、巡逻队、流浪商人、监守者仍允许生成。
- 破坏进度时会提示。

```dev
| 规则 | 值 | 说明 |
|---|---|---|
| allowEnteringNetherUsingPortals | true | 允许通过传送门进入下界 |
| allowFireTicksAwayFromPlayer | false | 远离玩家的区域不进行火焰刻 |
| announceAdvancements | true | 进度达成时在聊天栏提示 |
| axiomDoBlockDrops | true | Axiom 模组：方块掉落 |
| axiomDoBlockGravity | true | Axiom 模组：方块受重力 |
| axiomDoTrampleFarmland | true | Axiom 模组：踩踏耕地 |
| axiomPlayerInvulnerability | false | Axiom 模组：玩家无敌 |
| blockExplosionDropDecay | true | 方块爆炸掉落衰减 |
| commandBlockOutput | false | 命令方块不输出日志 |
| commandBlocksEnabled | true | 命令方块启用 |
| commandModificationBlockLimit | 2147483647 | 单条命令可修改的方块数上限 |
| disableElytraMovementCheck | false | 鞘翅移动检查 |
| disablePlayerMovementCheck | false | 玩家移动检查 |
| disableRaids | true | 关闭袭击 |
| doDaylightCycle | true | 昼夜循环开启 |
| doEntityDrops | false | 实体被破坏时不掉落 |
| doFireTick | false | 火焰不蔓延 |
| doImmediateRespawn | true | 死亡后立即重生 |
| doInsomnia | true | 允许幻翼生成 |
| doLimitedCrafting | false | 不限制合成 |
| doMobLoot | false | 生物不掉落战利品 |
| doMobSpawning | false | 关闭生物自然生成 |
| doPatrolSpawning | true | 允许巡逻队生成 |
| doTileDrops | false | 方块被破坏时不掉落 |
| doTraderSpawning | true | 允许流浪商人生成 |
| doVinesSpread | false | 藤蔓不蔓延 |
| doWardenSpawning | true | 允许监守者生成 |
| doWeatherCycle | false | 天气不变化 |
| drowningDamage | true | 溺水伤害开启 |
| enderPearlsVanishOnDeath | true | 末影珍珠在死亡时消失 |
| fallDamage | true | 摔落伤害开启 |
| fireDamage | true | 火焰伤害开启 |
| forgiveDeadPlayers | true | 宽恕死亡玩家 |
| freezeDamage | true | 冰冻伤害开启 |
| globalSoundEvents | true | 启用全局声音事件 |
| keepInventory | true | 死亡后保留背包 |
| lavaSourceConversion | false | 岩浆源转化 |
| locatorBar | false | 关闭定位栏 |
| logAdminCommands | true | 记录管理员命令 |
| maxCommandChainLength | 65536 | 命令链长度上限 |
| maxCommandForkCount | 65536 | 命令分支数上限 |
| maxEntityCramming | 24 | 实体挤压上限 |
| mobExplosionDropDecay | false | 生物爆炸掉落衰减 |
| mobGriefing | false | 生物不能破坏方块 |
| naturalRegeneration | false | 关闭自然生命恢复 |
| playersNetherPortalCreativeDelay | 0 | 创造模式下界传送门延迟 |
| playersNetherPortalDefaultDelay | 80 | 下界传送门默认延迟 |
| playersSleepingPercentage | 100 | 跳过夜晚所需睡眠比例 |
| projectilesCanBreakBlocks | false | 投射物不能破坏方块 |
| pvp | true | 允许玩家互相攻击 |
| randomTickSpeed | 3 | 随机刻速度 |
| reducedDebugInfo | false | 不减少调试信息 |
| sendCommandFeedback | true | 向执行者反馈命令结果 |
| showDeathMessages | false | 不显示死亡消息 |
| snowAccumulationHeight | 1 | 积雪层数上限 |
| spawnMonsters | true | 允许怪物生成 |
| spawnRadius | 1 | 出生点随机范围 |
| spawnerBlocksEnabled | true | 刷怪笼可用 |
| spectatorsGenerateChunks | true | 旁观者会生成区块 |
| tntExplodes | true | TNT 可爆炸 |
| tntExplosionDropDecay | false | TNT 爆炸掉落衰减 |
| universalAnger | false | 全体生物愤怒 |
| waterSourceConversion | true | 水源转化 |

文件位置：

- `level.dat`
- `mcwifipnp.json`
- `paper-world.yml`
- `data/world_border.dat`
- `data/scoreboard.dat`
```
