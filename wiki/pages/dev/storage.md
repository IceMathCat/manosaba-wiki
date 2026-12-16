# 数据存储

本页列出世界存档中的全部 44 个命令存储（`data/command_storage_*.dat`），共 201 个顶层键，其中 3 个存储为空。所有文件的 NBT 根节点均为 `contents`。

键名后的数字是该键在存档中的 JSON 长度，单位是字符。长度按当前快照用 Python `json.dumps(值, ensure_ascii=False)` 计算（保留默认逗号与冒号后的空格）；粒子缓存、日志与临时编号会随对局运行变化，数字只代表快照时的状态。

| 存储 | 说明 | 键 |
|---|---|---|
| affinity | 好感度模块数据 | data（19） |
| api | api 命名空间状态：粒子环（psw、psw_pos、pr、pr_pos、pge）、飞行（fly）、副手缓存（offhand_data）与出界处理（oob） | fly（16）、psw_pos（124）、psw（152）、offhand_data（83）、pge（192）、pr（97）、oob（477）、pr_pos（129） |
| attack | 攻击相关临时数据（damage、UUID） | data（76） |
| book | 书的内容缓存 | contents（110281） |
| chair | 椅子交互的座位编号 | num（10） |
| clue | 通用线索数据 | common（1253） |
| cook | 烹饪相关数据 | 空 |
| corpse | 尸检解析结果与遗体数据 | parse（21）、data（60） |
| damage | 伤害模块数据 | 空 |
| debug | 调试信息（info 下保存死亡调试记录） | info（83） |
| destructible | 可破坏物（吊灯等）的位置与状态；light4、windpipe 是新记录 | light_top（31）、light2（56）、clear_pos（63）、light_fall（77）、light3（56）、light4（56）、light（29）、windpipe（121）、light1（56） |
| enchantment_lamiris | 血宴运行数据（blood_feast：damage、level） | blood_feast（29） |
| enchantment_skadi | Skadi 附魔运行数据（各附魔的等级、伤害、速度、属性参数与双持物品缓存） | heavy（45）、backstabbing（43）、ablaze（27）、dual_wield（1793）、vulnerable（31）、lunge（14）、crystallise（43）、nihil（14） |
| game | 对局数据：玩家记录 player.0 至 player.20、全局复盘日志 logs 与 last_logs、身份与离线记录等 | kick（68）、player.13（48）、player.4（57）、player.14（46）、player.17（48）、player.1（56）、player.0（58379）、mode1（41）、player.18（47）、player.10（57）、player.12（41）、player.3（52）、player.8（57）、player.7（53）、player.5（56）、player.11（50）、player.6（52）、rolesave（33）、logs_role（305）、player.9（57）、player.15（41）、player.2（57）、player.16（45）、player.20（12）、player.19（46）、logs（1963）、offline（20）、role_trans（68）、role_repo（28） |
| head | 头颅数据 | data（71） |
| health | 生命值操作数据 | data（13） |
| inspect | 调查系统的玩家编号参数：tick（传送到调查点）、reset（重置调查点） | tick（10）、reset（10） |
| magic | 魔法分配与技能数据 | data（6620） |
| magic_paper | 魔法书纸张效果数据（data：治疗时间 heal_time） | data（16） |
| manoasba | 笔记本书写数量与交互数据（文件名沿用的拼写） | bookcount（11）、interaction（72） |
| manosaba | 全局数据：身份、投票、任务、传送锚点、道具展示与武器相关缓存等 | wreckage（127）、tarot（13）、props_random（14）、votecycle（9）、survey（24）、rebrith（10）、task_player_num（11）、tp_anchor（12）、show_item（561）、doll（58）、bookrandom（313）、deathbook（10）、eastern_master（13）、gungnir（13）、monitor（40）、sculpture（13）、data（128）、lantern（13）、katana（27） |
| minecraft | 原版命名空间下的临时数据：粒子缓存与测试、附魔运行状态、各类伤害与物品调试缓存 | m9b_particle（11221）、rapier（108）、test（55212）、player.4（11）、magic_5（53236）、m12_data（452）、player.1（29）、m8b_particle（63910）、backstabbing（15）、heavy_counter（20）、defensive_matrix（65334）、player.3（29）、magic_3_c1（244616）、magic_3_c2（59994）、temp（59）、apocalypse_victim（5805）、magic5（52138）、nnk_bullet_headshot_check（103）、nnk_bullet_parameter（31）、player.2（29）、magic_5_c（13643）、nnk_rifle（71）、incorporeity_pulse（5805）、nihil_victim（13078）、m9a_particle（12766）、break_test（2533）、nnk_bullet_damage（14）、api_attack_correction（13）、api_explosion_parameter（233）、debug（746）、tag1（792）、test111（1916）、chaos（65）、magic_3_c（206222）、knockdown_victim（19227） |
| minigame | 小游戏数据 | g2m2_random_props_coord（21）、g2_random_mode（10）、g4_random_props_coord（20）、data（10） |
| nightmare | 梦魇数据 | data（19） |
| player | 玩家名字、编号与死亡记录 | name（309）、data（78）、dead（7313） |
| plugin | 插件／联动效果数据：饰品与角色效果（noa、yuki、koko、extra_recover 等） | hanna_sherii（10）、yuki（35）、noa（39）、meruru_recover（9）、witch_killer（13）、noa_anan（10）、koko（22）、extra_recover（33） |
| props | 通用道具的伤害与运动数据 | echo（2226）、test（21）、ropedamage（13）、bookmotion（30）、suckerdamage（13）、tempdamage（13）、undead（10）、motion（30）、candledamage（13）、gundamage（13） |
| props_myc | Myc 道具包数据 | data（150） |
| props_rain | Rain 道具包数据 | killer_tracker（32）、compass（70） |
| props_skadi | Skadi 道具包数据：砂纸耐久 sandpaper_damage、无限书特效 infinite_book_special_effect | sandpaper_damage（14）、infinite_book_special_effect（15） |
| props_tiroaw | Tiroaw 道具包数据 | data（431） |
| props_tirow | Tiroaw 道具包的锚点数据 | anchor（12） |
| relic | 遗体遗物编辑状态 | edit（19） |
| role | 身份数据 | data（22） |
| spec | 观战传送数据 | tele（84） |
| spectator | 观战限制数据 | limit（12045） |
| supplies | 物资点位置、校验与恢复数据 | location_data（165）、location_check（123）、restore_location_data（4613361）、data（111） |
| talent | 天赋数据 | goat（60）、random（12）、data（3239） |
| task | 任务数据：各任务状态、提示、奖励 | explore1（10）、tip（10）、survey3（10）、explore2（10）、explore（10）、survey5（10）、explore12（10）、punish（25）、explore13（10）、explore14（10）、explore15（11）、bossbar（92）、explore9（10）、explore8（11）、explore6（10）、survey4（10）、survey2（10）、explore5（10）、explore4（10）、explore3（10）、survey1（10）、reward（30）、explore10（10）、data（496）、explore7（11）、explore11（11） |
| tele | 传送用的临时编号 | 空 |
| test | 测试数据 | data（98） |
| tribunal | 审判庭处刑数据 | execution（46） |
| weapon | 武器定义与展示数据 | data（6177） |
| xlan | xlan 道具包数据：区域名 area_names、罗盘 compass 与偏移 data | area_names（1016）、compass（636）、data（34） |

## 文件位置

- `data/command_storage_*.dat`（44 个文件）
