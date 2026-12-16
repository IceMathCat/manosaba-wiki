# 物资点

Beta 2.5.0 的物资点改成了会沿固定点位出现的**随机物资车**：玩家在洋馆各处的隐形刷新标记上生成一辆头顶「⍰ 随机物资点 ⍰」的矿车，再靠近并消耗时间逐件「搜索」车内物资。旧版的固定家具、放大镜即点即取、每日物品档位和 225 点上限都已被替换。

> 本节只描述新版物资系统。物品池已从存档的主桶读取并与房间门牌核对：普通池共 11 个房间池、2 行×27 格＝594 个槽位，去重后 165 种显示名称；按同概率归并的完整“房间／物品／单件概率”表见[逐房间物品与概率表](props/by-source.md)。

## 什么时候有物资车

- 开局后要等**首个任务日结束**才开启物资点监测；从那一刻起，只要对局仍在进行，系统每 **30 秒**尝试补充一次。
- 每次补充时，系统从全图的隐形刷新点中随机抽点，最多抽「补充数量」个点。已经停着物资车的刷新点不会被重复占用，一个刷新点最多停一辆车。
- 补充数量按当天开始时在线且仍存活的玩家数计算：

| 在线且未死亡的人数 | 每次尝试补充的上限 |
|---|---|
| 0～4 人 | 3 辆 |
| 5～12 人 | 4 辆 |
| 13～20 人 | 5 辆 |
| 21～28 人 | 6 辆 |

  公式是「（28 ＋ 人数）除以 8，向下取整」。这是**每次刷新尝试的抽点上限**，不是保底新增数；而且人数只在每个任务日开始、更新每日任务时重算一次，不随中途退场即时变化。
- 模拟模式下除数改为 4，同样人数会给出更多抽点名额（例如 10 人时 9 个）。
- 全图刷新点数量充足：当前存档共解析到 332 个刷新标记，其中 1 个是模板区演示点，实际是 331 个地图点位。

```dev
- 入口：`tasks:function/.../frist_task_finish.mcfunction` 调用 `schedule function supplies:supply_frame/supply_detect 1t`。
- `supplies:supply_frame/supply_detect` 先执行 `supply_activatied`（传入 `supplies:data`），再在 `manosaba:data Gaming` 为 1 时自调度 30s。`supplies_tick` 为空，不是主循环。
- `supply_count/count_update`：`#supplies:frame alive = 28 + @a[scores={dead=0}] 的人数`；`general_compute = 8`，模拟模式改 4；`storage supplies:data count = alive / general_compute`（整数除法）。由 `tasks:.../daily_task_start` 每天开始调用。
- `supply_activatied` 对 `@e[type=armor_stand,tag=chest_spawner,sort=random,limit=$(count)]` 且 `Passengers` 中没有 chest_minecart 的点调用 `summon_chest/init`。limit 是随机抽样的点数，不是成功新生成数。
- `remove_chest/detect`：只对既有且无 `unfinish`、无 `Corpse` 标签的车 `supply_timer += 1`，`2..` 时清理。新生成车带 `unfinish`，所以未完成搜索的车不进入回收计时，会长期占点，直到完成或重置。
- `supply_reset`：清除自调度、恢复工作行、重置刷新计数、清空并清除所有 chest_minecart。`scoreboard_init` 与旧道具重置流程会调用。
```

## 一辆车里有多少件

- 每生成一辆车时先独立掷一次基数：普通模式为 1～3；随后从第 0 格开始装车并多装一件，因此实际车上物品数为 **普通 2～4 件**；模拟／万圣活动模式基数加 4 后同样多装一件，即 **6～8 件**。
- 件数确定后，车里的每个位置**各自**独立抽一次品质与候选槽位，不是先定整车档次。因此同一辆车可以混到不同档位的物品，也可能重复抽到同一个普通物品。模拟／万圣活动模式使用独立的一套池内容，并不只是把普通池多装几件。
- 每件物品被抽中后都先进入车上的实际内容列表；带「唯一」标记的槽位被取走后，本次轮次中该格会换成备用行同格的物品，不会无限重复出同一个唯一物。对局重置时整张表恢复。

```dev
- `summon_chest/init`：`general_random = random 1..3`；若 `manosaba:data simulate_mode=1` 则 `general_random += 4`。`slot` 初始 0，`general_compute` 初始也为 0，`posZ` 取自刷新点实体的 `data.type`，`posY` 基准为 42（模拟模式 54）。
- `store_macro` 递归写车：每件先从 `1017 $(posY) $(posZ)` 的 `container.$(item_num)` 复制到暂存容器 `1029 42 999` 的第 `$(slot)` 格。写完第 0 格后才检查 `general_random <= general_compute`：初始 `general_compute=0`，任何 1..7 的 `general_random` 都不满足 ≤0，于是 `general_compute +=1`、`slot` 存为新值并再写一格；此后每轮先写再检，直到写完 `general_random` 那一格后，`general_compute` 已等于它才返回。故实际写入的槽位是 0 至 `general_random`，共 **general_random+1** 件：普通 2～4、模拟 6～8；`transmit` 的 `data.total=$(slot)` 最终值等于 `general_random+1`，也就是最后槽位索引与总件数一致。props-auditor 已独立确认该递归口径。
- 每个候选格抽取前都再次调用 `random` 重掷 `@s supply_level = random 1..5000`；同一辆车的各槽位独立。
- 唯一物判断：`execute if block 1017 $(posY) $(posZ) barrel{Items:[{Slot:$(item_num)b,components:{"minecraft:item_name":"unique"}}]} run data modify block ... Items[$(item_num)] set from block 1017 $(posY_reserve) $(posZ) Items[$(item_num)]`。备用行 `posY_reserve = posY + 3`。
```

## 物品池与概率

物品池不是旧版的三档家具池，而是每个池编号下两张各 27 格（槽位 0～26）的加权表：一张普通行、一张稀有行。每次抽取先掷 1～5000：

| 掷出点数 | 区间概率 | 使用行 | 落入槽位 | 该槽位单次权重 | 每件命中概率 |
|---|---|---|---|---|---|
| 1～3000 | 60% | 普通行 | 0～14（15 格等概率） | 200／5000 | 每格 4% |
| 3001～4200 | 24% | 普通行 | 15～26（12 格等概率） | 100／5000 | 每格 2% |
| 4201～4202 | 0.04% | 稀有行 | 25～26（2 格等概率） | 1／5000 | 每格 0.02% |
| 4203～4250 | 0.96% | 稀有行 | 21～24（4 格等概率） | 12／5000 | 每格 0.24% |
| 4251～4700 | 9% | 稀有行 | 3～20（18 格等概率） | 25／5000 | 每格 0.5% |
| 4701～5000 | 6% | 稀有行 | 0～2（3 格等概率） | 100／5000 | 每格 2% |

- 普通行占全部抽取的 84%；稀有行占 16%。注意「稀有行」不等于每格都稀有：它的 0～2 号格反而各有 2% 的单件概率，最高的稀有度集中在 25～26 号格（各 0.02%）。
- 表中的概率是**每件**物品命中该槽位的概率，不是整车概率。车辆先定件数再逐件抽取，所以多件车的总收获按件数叠加。
- 概率分组只决定从哪一行、哪一格取；真正给什么物品由存档里 27 格的内容决定。因此不能再用旧页的低档、中档、高档或每日偏移来推算奖励，应当以实机物品池为准。

```dev
概率由 `supply_frame/summon_chest/random.mcfunction` 的六段 `random value` 推得，单位权重为 1/5000：

| 掷值 | 调用 | item_num 范围 | 选取行 |
|---|---|---|---|
| 1..3000 | `random value 0..14` | 0..14 | posY 加 1（普通行） |
| 3001..4200 | `random value 15..26` | 15..26 | 普通行 |
| 4201..4202 | `random value 25..26` | 25..26 | posY 不加（稀有行） |
| 4203..4250 | `random value 21..24` | 21..24 | 稀有行 |
| 4251..4700 | `random value 3..20` | 3..20 | 稀有行 |
| 4701..5000 | `random value 0..2` | 0..2 | 稀有行 |

逐格权重（分母 5000）：普通行 0～14 各 3000/15=200、15～26 各 1200/12=100；稀有行 25～26 各 2/2=1、21～24 各 48/4=12、3～20 各 450/18=25、0～2 各 300/3=100。合计普通 15×200+12×100=4200；稀有 2×1+4×12+18×25+3×100=800，总 5000。
```

### 两张表、备用行与备份行

```dev
| 模式 | 基准行 | 普通工作行 | 稀有工作行 | 普通备用行 | 稀有备用行 | 重置还原来源行 |
|---|---|---|---|---|---|---|
| 普通 | 42 | 43 | 42 | 46 | 45 | 48～49 |
| 模拟 | 54 | 55 | 54 | 58 | 57 | 60～61 |

- `summon_chest/random` 最后四行：先按刷新点原 `posY` 设 `base_posY`，≤4200 时 posY=base+1；≥4201 时 posY=base；然后 `posY_reserve=posY+3`。
- `supply_reset`：`clone 1017 48 1000 1017 49 1020 1017 42 1000` 与 `clone 1017 60 1000 1017 61 1020 1017 54 1000`。所以普通/模拟各两行工作区分别由备份行恢复；备用行保持独立。
- 行号常数以 `supply_frame/summon_chest/init` 的 `base_posY`（42／模拟模式 +12=54）与 `supply_reset` 对照。
```

### 各池对应哪个房间（已核对门牌）

每个刷新点带一个池编号，它就是模板的 Z 列；主桶在 X=1017。下表由模板区 x1018、y50／y62 的门牌与同 Z 比对得到：

| 池编号 | 房间 |
|---:|---|
| 1000 | 演示点（不是正式房间，不参与正式抽取） |
| 1001 | 杂物间 |
| 1002 | 中庭 |
| 1003 | 浴室 |
| 1004 | 图书馆 |
| 1005 | 娱乐室 |
| 1006 | 大厅桌面 |
| 1007 | 焚烧室 |
| 1008 | 画室 |
| 1009 | 展览室 |
| 1010 | 医务室 |
| 1011 | 餐桌 |

- 旧页把 1001 当杂物处、1007 当大厅、1009 当画室等，是旧编号；新版请以这张门牌核对表为准（例如新版 1003 是浴室、1009 是展览室、1011 是餐桌）。
- 普通池共 594 个原始主桶槽位（11 个正式房间 ×2 行×27 格），去重后 165 种显示名称。按「同房间、同物品、同概率」合并并额外列出唯一物被拿走后的替换行，就是[逐房间物品与概率表](props/by-source.md)里的 **368 条普通池分组行**；368 是分组后的行数，不是 368 种物品，也不是每格都不同的 368 个奖励。
- 万圣／模拟活动池是另一套内容：377 条分组行、164 种显示名称、594 个槽位，含 21 条唯一替身行。它比普通池多出 21 个仅在活动池出现的名称：丝菲洗发露、刷子、嘎吱团、固体酒精、大憨批望远镜、大铁锅、小树枝、投资金条、木质的典狱长雕像、机密文件、棉絮、灌木枝、炭块、焦炭、狱皮阿胶、碎布、翡翠宝石、针织袋、铜矿地质标本、铸铁件、锚忆结晶。
- 由于每件都独立重掷行与格，表中每条「某物品单件概率」可以直接用于同车多件的期望计算；不要把它误当整车概率。各池具体物品的概率以 by-source 表为准，本页不再复制上百行清单。

### 普通池里的唯一物与替身

普通池只有稀有主行（y48）中带唯一标记的槽位是「本轮唯一」；从主桶发出一次后，工作行同格会换成备用行（y45）里的替身。下表按房间列出唯一物及其替身：

| 房间 | 唯一物 → 取走后的替身 |
|---|---|
| 杂物间 | 杂物间钥匙 → 探测仪；紫藤亚里沙的遗物 → 占位符 |
| 中庭 | 远野汉娜的遗物 → .357 Magnum (125gr) FMJ |
| 浴室 | 莲见蕾雅的遗物 → 医疗包 |
| 图书馆 | 宝生玛格的遗物 → 瓶封寒酥；夏目安安的遗物 → 逃脱按键；死亡笔记 → 逃脱按键 |
| 娱乐室 | 娱乐室钥匙-1 → 探测仪；泽渡可可的遗物 → 加压止血带；佐伯米莉亚的遗物 → 加压止血带 |
| 大厅桌面 | 二阶堂希罗的遗物 → .357 Magnum (125gr) FMJ；月代雪的遗物 → .357 Magnum (125gr) FMJ |
| 焚烧室 | 焚烧室钥匙-1 → 火柴盒；焚烧室钥匙-2 → 火柴盒；黑部奈叶香的遗物 → 瓶封阳燧；看守的遗落物 → 占位符 |
| 画室 | 城崎诺亚的遗物 → 逃脱按键 |
| 展览室 | 典狱长的残骸 → 占位符 |
| 医务室 | 冰上梅露露的遗物 → 肌利壮注射剂；药学百科 → 筋骨缩注射剂 |
| 餐桌 | 樱羽艾玛的遗物 → 占位符；橘雪莉的遗物 → 附魔金苹果 |

- 这些唯一物都在普通池的稀有主行；普通行（y49→43）的普通槽位不会触发替身。工作行只替换本房间的普通槽，备用行保持原样，因此一轮里取走唯一物后，本房间该格会暂时变成替身，下一轮重置才恢复唯一物原样。
- 逐房间精确到每件物品的单件命中率请直接查[逐房间物品与概率表](props/by-source.md)；表内也标注了原版原料键与占位项，页面不把它们改写成不存在的自定义名称。

```dev
- 存档读取：实际区域文件是 `world/region/r.1.1.mca`（5,599,232 字节）；区块坐标 `(63,62)`，`x>>5=1,z>>5=1`。`wiki/tools/mcworld.py` 的 `load_chunk(63,62)` 可读，`wiki/tools/gen_props_by_source.py` 的 `read_world()/supply_rows()` 生成 `wiki/pages/systems/props/by-source.md`。
- 房间映射依据：模板区 x1018 y50／y62 门牌文字，与同 Z 的列匹配；映射为 1000 演示、1001 杂物间、1002 中庭、1003 浴室、1004 图书馆、1005 娱乐室、1006 大厅桌面、1007 焚烧室、1008 画室、1009 展览室、1010 医务室、1011 餐桌。
- 主桶行：普通池主桶 y49=普通、y48=稀有；备用备份 y46／y45。运行时 `supply_reset` 将 48/49 clone 到42/43，所以工作行42=稀有（来自48）、43=普通（来自49）；`posY_reserve=posY+3` 对普通43得46、稀有42得45。模拟／万圣池主桶 y61=普通、y60=稀有，备份 y58／y57；工作行55=普通、54=稀有。运行时可能改写工作行唯一槽，故审计读主桶 y48/49 与 y60/61，不读被运行时替换的工作行。
- 统计口径：普通 11 正式房×2行×27槽=594 原始槽位，165 个不同显示名称；`supply_rows()` 按（房间、显示名、概率）归并并追加唯一替身行，普通368行、万圣377行。万圣164个名称、594槽、21条唯一替身行；活动专属名称21个（正文已列）。props-auditor 提供以上统计并负责 `props/by-source.md` 授权内容。
- 世界刷新点仍为 `world/entities/*.mca` 解析的332个 `chest_spawner`：type1000×1、1001×44、1002×38、1003×25、1004×37、1005×41、1006×25、1007×27、1008×15、1010×29、1011×29、9×21。type9不在正式门牌表，旧测试/异常列待确认；正式池编号以主桶门牌为准。快照中未解析到 type1009（展览室）的正式刷新标记，但展览室主桶与唯一物仍在，究竟是该房间不刷新物资车还是快照点位缺失，待实机确认。
```

## 怎样搜索

- 找到头顶橙黄色「⍰ 随机物资点 ⍰」的玩家头颅外观矿车，**右键它**开始搜索。
- 右键后，玩家必须位于目标附近并保持准星朝向：系统在玩家视线前方由近到远取若干采样点，找到最近且未完成的物资车后把该玩家记入观察链。
- 搜索开始后，车内会依次处理每一件物品：
  1. 先显示旋转的「搜索中...」占位图标，并按该件物品名称的颜色决定搜索时长；
  2. 倒计时只剩最后一步时，占位图标会变成白、绿、蓝、紫、金或红的提示图标，提示这一件即将揭晓；
  3. 倒计时归零，把该件真实物品解锁进车内，再接着搜索下一件；
  4. 最后一件解锁完毕后，这辆车标记为已完成，可以打开领取。
- 搜索按**每件物品的实际名称颜色**耗时，不是按普通／稀有行耗时。白色、灰色、深灰、绿色、蓝色、深紫、金色、红色分别对应下表的倒计时步数；未识别颜色按红色档。

| 物品名称颜色 | 倒计时步数 | 实际耗时（每步 3 刻） | 揭晓图标颜色 | 提示音组 |
|---|---|---|---|---|
| 白色 | 6 步 | 18 刻（0.9 秒） | 白色 | 低 |
| 灰色、深灰色 | 4 步 | 12 刻（0.6 秒） | 白色 | 低 |
| 绿色 | 9 步 | 27 刻（1.35 秒） | 绿色 | 低 |
| 蓝色 | 13 步 | 39 刻（1.95 秒） | 蓝色 | 中 |
| 深紫色 | 21 步 | 63 刻（3.15 秒） | 紫色 | 中 |
| 金色 | 32 步 | 96 刻（4.8 秒） | 金色 | 高 |
| 红色（及未识别） | 48 步 | 144 刻（7.2 秒） | 红色 | 高 |

- 所以一件最快约 0.6 秒、最慢约 7.2 秒；一辆多件车耗时逐件累加。
- 搜索时需要保持视线。系统每 3 刻复核一次记录：玩家 UUID 与记录时的 Rotation 都要仍匹配；转动视角会让该名玩家的记录失效。所有记录都失效时搜索暂停（进度仍留在车上）；重新右键可再次加入并继续。
- 多名玩家可以先后或同时右键同一辆车，观察链最多记录多名参与者；但推进的是**车上唯一的一份倒计时**，源码没有按人数加速或多人分摊进度的算式。
- 搜索中与完成后都有音效反馈：
  - 每次一轮倒计时走完、结算一件时，会根据该件的颜色档奏响短促的音符盒组合音；低档是军鼓边缘声与木琴，中档加入踩镲，高档再加入钟声（音量、音高各不相同）。
  - 搜索中周期性有矿车与图标音效，按内部节拍计分触发；物品揭晓时提示音由同一颜色档决定。
- 搜索全部完成后，车顶标签从「未完成」变为可领取状态，不再触发搜索进度。之后它会在后续刷新轮次中被回收；通常是完成后第 2 次 30 秒补充检查，约 30～60 秒。

```dev
交互与计时的源码路径均在 `supplies:function/supply_frame/searching_chest/`：

- 触发：`supplies:advancement/interaction_with_minecart.json` 的 `player_interacted_with_entity`，条件 `type:chest_minecart` 且 `Tags` 含 `unfinish`；奖励函数 `monitor/click/start`。
- `monitor/click/start`：撤销进度、`tag @s add just_open_chest`、将 `@s UUID` 写入 `supplies:location_data`，再以玩家身份运行 `click/search`，并设 `searching_sfx=5`。
- `click/search`：`execute anchored eyes positioned ^ ^ ^d`，d 从 0.5 到 7.0 每 0.5 一步；每点再 `positioned ~ ~-0.3 ~`，执行 `as @n[type=chest_minecart,distance=..1.00,sort=nearest]` 调 `click/append`；第一个命中的采样点后 `return run`。所以有效范围约为视线方向前 7 格、每个采样点半径 1 格、高度略下偏，不要求准星极精确命中。
- `click/append`、`click/activate`、`monitor/check/check_start`、`monitor/check/check_macro`、`monitor/check/restore` 维护 `data.player_chain`、`restore_player_chain`、`player_num`、`pre_player_chain`。每次检查核验 `UUID` 和 `Rotation`；有效者追加到 `restore_player_chain` 并让 `general_sum +=1`（从 -1 起），随后替换 `player_chain`、写 `player_num`。`detect_content` 在 `general_sum=-1` 时移除 `active`。
- 离线或重载时 `monitor/delay_load/init`、`load`、`load_macro` 用 `data.pre_player_chain`、`data.pre_player_num` 和 `storage supplies:location_check` 保存／恢复玩家链；玩家重新出现后找回原观察记录。
- 主循环：`manosaba:function/game/game_progress_3t.mcfunction` 每 3 刻对 `@e[type=chest_minecart,tag=active,tag=unfinish]` 运行 `update/detect_content`；`game_start` 安排首轮，`Gaming=1` 时自调度。
- `update/detect_content`：重置 `general_sum`，对 `player_num` 不为 -1 的车运行 `check_start`；`general_sum=-1` 时移除 `active` 并返回。`searching_time >=1` 时运行 `refill`，再跑 `delay_load` 和 `countdown`。
- `update/countdown`：`unless score @s searching_time matches 0..` 时调用 `time_init`；`scoreboard players remove @s searching_time 1`；等于 0 调 `unlock`，等于 1 调 `reveal`。
- `update/time_init`：`item replace entity @s container.$(unlocking) with coal[item_model="manosaba:rotating_scope", custom_name={text:"搜索中...",color:gray}, custom_data={"noDrop":1b}]`，读取 `data.Items[$(unlocking)b].components."minecraft:custom_name"` 调 `color/color_get`；若结果仍 ≤-2 则按白色兜底。
- `update/color/color_get` 以宏参数 `$(color)` 执行 `color/$(color)`，命中则 `return 0`，否则默认运行 `color/red`。各文件设置 `searching_time` 并设 `supply_level`：white→6/1；gray、dark_gray→4/1；green→9/2；blue→13/3；dark_purple→21/4；gold→32/5；red→48/6。
- `update/reveal`：score=1 时把 `rotating_scope` 占位换成 `manosaba:search_white`（supply_level1）／`search_green`（2）／`search_blue`（3）／`search_purple`（4）／`search_gold`（5）／默认 `search_red`（其余，含6）。仍是名称灰色「搜索中...」、custom_data noDrop 的 coal。因此彩色提示只在倒计时归零前的那一次检查出现约 3 刻。
- `update/unlock`：`data modify entity @s Items append from entity @s data.Items[$(unlocking)]`；若 `data.total == $(unlocking)` 则 `return run function finish`。否则把 unlock 索引写到 `storage supplies:data.num` 再存回 `data.unlocking`。注意奖励追加到的是实体容器 `Items`，不是玩家背包或掉落物；车辆初始的真实奖励暂存在 `data.Items`。
- `update/finish`：移除 `active`、`unfinish`，再调 `check_start` 做收尾检查。
- `supply_frame/summon_chest/transmit`：设置 `data.unlocking=0`、`data.total=$(slot)`、`data.Items` 从暂存复制，`Invulnerable:true`、`Silent:true`、`DisplayState:{Name:"player_head"}`、`DisplayOffset:0`，加入 `noclib` 队，自定义名由橙色到黄色渐变的「⍰ 随机物资点 ⍰」，最后 `ride @s mount @n[sort=nearest,type=armor_stand,tag=chest_spawner]`。
- `create/item/...` 与 `searching_sfx` 计分负责搜索音效；`update/sound/core` 根据 `supply_level` 分支到 low（≤2）／normal（3～4）／high（≥5）。low/normal/high 设置 `searching_sfx` 7／8／7，并用 `block.note_block.snare`、`xylophone`、`hat`、`chime` 等播放。观察到的触发点是 `monitor/check/check_macro` 在 `searching_time=0` 时调 `sound/core`；`start` 给玩家 `searching_sfx=5`，其余按计分节拍的文件未在本节展开。
- **源码隐患（待实测）**：`update/refill` 第一条为 `execute if entity @s[nbt={Items:[{Slot:$(unlocking)b,components:{"minecraft:custom_name":{text:"搜索中...",color:gray}}}]}] run return fail`。`time_init` 与 `reveal` 都保留这个灰色名称，故按字面匹配会在 score≥1 时提前返回，后续清除图标／补回占位逻辑可能永远走不到；最终奖励仍由 `unlock` 正常追加。实际界面是否残留彩色搜索占位、领取到的容器内容是否混入占位图标，需要进游戏确认，不能仅凭这段意图代码下结论。另 `refill` 的 `data remove entity @s Items[...]` 没有 Slot 限定，若真被执行会删掉所有名为「搜索中...」的条目。
- 领取与回收：`unlock` 只把真实奖励追加到车内 `Items`；成品车失去 `unfinish` 后才进入 `supply_activatied` 的 `supply_timer` 清理。`remove_chest/detect` 无 `unfinish` 且计时≥2 时清理（若含 `surveyable:1b` 自定义数据或 `Corpse` 标签则直接 `kill @s`，否则先把车内 `Items=[]` 再 `kill @s`）。未完成车辆永远不会走这段清理。
```

## 对局重置与已知边界

- 对局重置会取消旧的 30 秒调度、恢复两套工作行、清零刷新计数并清除场上所有物资车；新一局重新计算。
- 物资车属于可被攻击的矿车实体，但生成时设为无敌，不会被破坏；它们也不是旧版盔甲架物资点。新版没有旧页的「每日等级偏移」「草药／凝血／火药三档点数」「每点限取一次后变空」等函数。
- 已确认的源码边界：
  - 已经完成但玩家还没领取的车会按刷新轮次回收；想保留奖励须在回收前拿走。
  - 未完成搜索的车会一直停在刷新点，既不自动消失也不再生成第二辆，直到搜索完成或对局重置。
  - 搜索时长取自**奖励物品的名称颜色**；若物品池中存在没有颜色字段的名称，会走默认红色 48 步，而不是按普通行给短时长。
  - 上一件解锁后的一帧倒计时为 0，系统还要等到下一次检查变成负数才重新初始化下一件；即每件之间多约 3 刻过渡。
  - 搜索完成时容器仍可能留有搜索占位（见开头所述的回收隐患）；奖励真实追加是无条件的，但整洁领取需实机复核。

```dev
- 数据来源：`world/datapacks/manosaba/data/supplies/function/` 与 `supplies/advancement/interaction_with_minecart.json`；模板区块缺失情况、刷新点数量来自对 `world/entities/*.mca` 的解析（332 个 chest_spawner、0 个 chest_minecart；type 计数见上）。
- 旧页保留的 `supply_reward`、旧房间标签映射、旧家具名称、三日等级表均不在新 `supplies` 函数中被调用，故整页重写。
- `supply_frame/frame.md` 只写明「检测场上补给箱数量→若低于阈值→补充；补给点标签 supply 激活 surveyenable=1」，与当前 `supply_detect/supply_activatied` 实际代码（每 30 秒按 count 抽点、实体已是 chest_minecart）不一致；页面以函数为准。
- `search.mcfunction` 中 `tag @a remove just_open_chest` 位于结尾；`append` 还读取更早的 `activate`／重复打开分支，未在正文展开节拍细节。
```
