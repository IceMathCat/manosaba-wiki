# 数据存储

本页列出世界存档中的全部命令存储（`data/command_storage_*.dat`）。键名后的数字是该键在存档中的 JSON 长度，单位是字符。

| 存储 | 说明 | 键 |
|---|---|---|
| affinity | 好感度模块数据 | data（19） |
| api | api 命名空间的状态数据（oob：出界处理） | oob（477） |
| attack | 攻击相关临时数据 | data（74） |
| book | 书的内容缓存 | contents（88156） |
| chair | 椅子交互的座位编号 | num（10） |
| clue | 通用线索数据 | common（1198） |
| cook | 烹饪相关数据 | 空 |
| corpse | 尸检解析结果与遗体数据 | parse（21）、data（23） |
| damage | 伤害模块数据 | 空 |
| destructible | 可破坏物（吊灯）的位置与状态 | light2（51）、light_fall（76）、light3（58）、light1（58）、light_top（31）、clear_pos（68）、light（31） |
| game | 对局数据：各号数玩家的记录、全局复盘日志 logs、身份记录 | player.19（46）、player.15（41）、player.14（46）、player.4（57）、player.13（48）、player.17（48）、player.16（45）、player.2（57）、player.1（51）、player.20（12）、player.0（10038）、player.18（47）、logs（21969）、role_trans（65）、player.5（54）、player.6（41）、player.7（44）、player.3（57）、player.8（40）、player.12（41）、player.10（48）、player.11（50）、rolesave（33）、role_repo（28）、logs_role（110）、player.9（43） |
| head | 头颅数据 | data（69） |
| health | 生命值操作数据 | data（15） |
| magic | 魔法分配与技能数据 | data（1095） |
| manoasba | 笔记本书写数量与交互数据 | bookcount（12）、interaction（75） |
| manosaba | 全局数据：身份、投票、任务、传送锚点、武器展示等 | wreckage（127）、tarot（13）、props_random（14）、votecycle（9）、survey（24）、rebrith（10）、task_player_num（11）、tp_anchor（12）、show_item（561）、doll（58）、bookrandom（138）、deathbook（10）、eastern_master（13）、gungnir（13）、monitor（40）、sculpture（13）、data（130）、lantern（13）、katana（27） |
| minecraft | 命令方块与测试用数据 | test（146）、nnk_bullet_damage（14）、player.3（29）、player.4（11）、nnk_bullet_parameter（33）、player.2（29）、temp（59）、api_explosion_parameter（212）、player.1（29）、tag1（792）、nnk_bullet_headshot_check（103） |
| minigame | 小游戏数据 | g2m2_random_props_coord（21）、g2_random_mode（10）、g4_random_props_coord（21）、data（10） |
| nightmare | 梦魇数据 | data（19） |
| player | 玩家名字、编号与死亡记录 | name（309）、data（77）、dead（5980） |
| plugin | 饰品联动数据 | hanna_sherii（10）、noa_anan（10）、koko（22） |
| props | 通用道具的伤害与运动数据 | echo（1089）、test（21）、ropedamage（13）、bookmotion（30）、suckerdamage（13）、tempdamage（13）、undead（10）、motion（30）、candledamage（13）、gundamage（13） |
| props_myc | Myc 道具包数据 | data（151） |
| props_rain | Rain 道具包数据 | killer_tracker（32）、compass（70） |
| props_skadi | Skadi 道具包数据 | infinite_book_special_effect（15） |
| props_tiroaw | Tiroaw 道具包数据 | data（243） |
| props_tirow | Tiroaw 道具包的锚点数据 | anchor（12） |
| relic | 遗体遗物编辑状态 | edit（19） |
| role | 身份数据 | data（22） |
| spec | 观战传送数据 | tele（82） |
| spectator | 观战限制数据 | limit（12045） |
| supplies | 物资点位置、校验与恢复数据 | location_data（165）、location_check（174）、restore_location_data（506493）、data（111） |
| talent | 天赋数据 | goat（60）、random（12）、data（3240） |
| task | 任务数据：各任务状态、提示、奖励 | explore1（10）、tip（10）、survey3（10）、explore2（10）、explore（10）、survey5（10）、explore12（10）、punish（25）、explore13（10）、explore14（10）、explore15（11）、explore9（10）、explore8（11）、explore6（10）、survey2（10）、survey4（10）、bossbar（92）、explore5（10）、explore4（10）、explore3（10）、survey1（11）、reward（30）、explore10（10）、data（490）、explore11（11）、explore7（11） |
| tele | 传送用的临时编号 | 空 |
| test | 测试数据 | data（98） |
| tribunal | 审判庭处刑数据 | execution（47） |
| weapon | 武器定义与展示数据 | data（6091） |

## 文件位置

- `data/command_storage_*.dat`
