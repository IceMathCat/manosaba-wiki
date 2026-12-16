# 伤害与异常状态

玩家受到的每一次伤害都会被记成一条记录，归入十三种类型之一。类型决定留下什么异常状态、尸检报告里怎么写、魔女化进度涨多少。

## 受伤与记录

- 受伤后约 2 至 4 刻（0.1 至 0.2 s）才结算，结算之后这次伤害才会被记下。
- 同一类型的伤害值会累加。单类型最多记 20 点，超出的部分按 20 点算。
- 累计值越高，该类型给出的异常状态等级越高。
- 每次结算会按类型给魔女化进度加分，见下文「魔女化进度」。
- 被格挡的攻击不计入任何类型。
- 玩家在结算前就已经死亡、且该类型此前没有任何记录时，这一整段伤害会直接记到该类型上。所以被一击秒杀时，尸检里看到的是该类型的高数值，而不是一份空报告。

```dev
- 受击时对应的进度条目先给受击者打临时标签（`temp_player`、`temp_fall`、`temp_sharp` 等），2 至 4 刻后调用 `*_save` 函数。
- 结算先执行 `damage:stat_reset`，再用 `HPsave`（上次记录的生命值）减去当前生命值得到本次伤害，累加进该类型的 `*_damage`，上限 20 点。
- 结算末尾把 `HPsave` 同步为当前生命值，并按类型给 `dwitchProg` 加分。
- 死亡瞬间该类型尚无记录时，`*_save` 直接把整段 `HPsave` 记入该类型，避免整段血量被计入单一类型。
- 分数定义：`datapacks/manosaba/data/damage/function/scoreboard/scoreboard_init.mcfunction`
- 各类型结算：`datapacks/manosaba/data/damage/function/damages/`
```

## 伤害类型

| 类型 | 触发条件 | 异常状态 | 怎么恢复 |
|---|---|---|---|
| 锐器 | 被锐利类近战武器命中 | 出血（浅表出血 I、浅表出血 II、静脉出血、大出血）；出血积累到一定程度进入休克 I 至 III 级 | 止血计时耗尽后自动止血 |
| 钝器 | 被钝拙类近战武器命中 | 钝伤 I、II、III 级（眩晕、意识恍惚、短暂失去意识） | 钝伤计时归零后清除负面效果 |
| 坠落 | 摔落伤害 | 坠伤 I、II、III 级 | 伤害值归零后痊愈 |
| 玩家伤害 | 被其他玩家近身攻击 | 无独立状态，按本次伤害决定是出血还是钝伤 | 同坠落 |
| 弹射物 | 箭、子弹等远程攻击 | 无独立状态 | 每秒回血时递减 |
| 爆炸 | 爆炸伤害 | 无独立状态，只影响尸检描述 | 每秒回血时递减 |
| 烧烫 | 火焰、岩浆等烧烫伤害（不含弹射物） | 灼伤 I、II、III 级；受伤时额外受 1、1.5、2 点伤害 | 伤害值归零后痊愈 |
| 冻伤 | 冰冻伤害 | 冻伤 I、II、III 级；攻击速度基础值降为 3、2、1 | 攻击速度恢复为 4 |
| 溺水 | 溺水 | 溺水 I、II、III 级（缓慢、挖掘疲劳、失明、黑暗、反胃） | 溺水计数归零后伤害值才开始递减 |
| 窒息 | 被方块挤压等窒息类伤害 | 窒息 I、II、III 级（效果与溺水同级相同） | 同溺水 |
| 挤压 | 被坠落吊灯等重物砸中 | 挤压 I、II、III 级；等级按本次伤害单独判定，效果到时自行解除 | 回血时挤压累计伤害递减；回满血或全量重置时清空 |
| 触电 | 雷击，以及带电的魔法与附魔追加伤害 | 触电 I、II、III 级（击晕、虚弱、缓慢、挖掘疲劳、失明、黑暗、反胃） | 无专门恢复，只有满血时统一清空 |
| 其他 | 以上都不属于的伤害 | 无 | 每秒回血时递减 |

```dev
- 类型由进度按伤害标签分流：`minecraft:is_fall`、`minecraft:is_player_attack`、`minecraft:is_projectile`、`minecraft:is_explosion`、`minecraft:is_fire`（且不含 `is_projectile`）、`minecraft:is_freezing`、`minecraft:is_drowning`、`minecraft:is_lightning`。
- 窒息类型要求伤害同时含 `bypasses_armor`、`bypasses_shield`、`bypasses_wolf_armor`、`no_knockback`，且不含 `no_impact`、`always_most_significant_fall`、`panic_causes`；其余伤害由 `damage:total_test` 兜底。
- 所有类型都要求伤害未被格挡（`blocked: false`）。进度条目见 `datapacks/manosaba/data/damage/advancement/`。
- 挤压不走上述标签分流，由 `damage:crush_test` 进度监听带 `minecraft:damages_helmet` 标签的未格挡伤害；它不占用「其他」，且只记录本次伤害（`crush_stat`）。

| 类型 | 记录积分项 |
|---|---|
| 锐器 | `sharpC`、`bleed_damage`、`bleed_degree`、`hemorrhagic_degree`，止血 `bleed_stat` |
| 钝器 | `bluntC`、`blunt_degree`、`blunt_minus` |
| 坠落 | `fall_damage`、`fall_degree` |
| 玩家伤害 | `player_damage`、`playerdmg_stat` |
| 弹射物 | `projectile_damage` |
| 爆炸 | `explode_damage` |
| 烧烫 | `burn_damage`、`burn_degree` |
| 冻伤 | `freeze_damage`、`freeze_degree`（`freeze_clear` 把攻击速度恢复为 4） |
| 溺水 | `drown_damage`、`isDrowning` |
| 窒息 | `inwall_damage`、`isInwalling` |
| 挤压 | `crush_stat`、`crush_damage`、`crush_degree` |
| 触电 | `shock_damage`、`shock_degree` |
| 其他 | `other_damage` |

- 恢复与递减：`datapacks/manosaba/data/damage/function/regens/`
- 伤害类型定义：`datapacks/manosaba/data/damage/damage_type/extra_damage.json` 及 `passcd_burn.json`、`passcd_freeze.json`、`passcd_shock.json`。
```

### 额外伤害类型

部分魔法与附魔会造成三种特殊的『额外伤害』：它们分别按烧烫、冻伤、触电记录并触发对应异常状态，但不会触发受击后的短暂无敌、不会击退、无视盾牌；其中冰属性的额外伤害还无视护甲。常见于持续伤害或高频追加伤害。

```dev
- 三种类型定义在 `data/damage/damage_type/passcd_*.json`；在 `data/minecraft/tags/damage_type/` 中分别打上 `is_fire`、`is_freezing`、`is_lightning` 标签，并共同加入 `bypasses_cooldown`、`no_knockback`、`bypasses_shield`；`passcd_freeze` 另有 `bypasses_armor`。
- 使用处：`enchantment_skadi:ablaze/ablaze_damage`、`magic:effection/4`（燃烧）、`magic:effection/7`（触电）、`magic:effection/13`（冻伤）等。
```

## 异常状态等级

异常状态的等级由该类型的累计伤害值决定。

| 类型 | I 级 | II 级 | III 级 |
|---|---|---|---|
| 坠伤 | 3 至 7 点 | 8 至 12 点 | 13 点以上 |
| 灼伤、冻伤 | 5 至 8 点 | 9 至 14 点 | 15 点以上 |
| 溺水、窒息 | 3 至 8 点 | 9 至 14 点 | 15 点以上 |
| 触电 | 2 至 5 点 | 6 至 11 点 | 12 点以上 |
| 挤压 | 1 至 3 点 | 4 至 11 点 | 12 点以上 |
| 爆炸 | 1 至 3 点 | 4 至 11 点 | 12 点以上 |

- 累积型异常的等级只会升不会降。受了更重的伤之后再挨一点小伤，状态仍停在原来的等级；但挤压与触电每次都按本次伤害重新定级。
- 等级靠伤害值维持，伤害值被清空后状态随之复原。挤压的短暂效果则由命中时的效果时长决定，到时自行解除。

```dev
- 表内数值是该类型的 `*_damage`（或 `*_stat`）累计值，判定写在 `damage/damages/` 下各函数的程度检查里。
- 触电与挤压的 `*_degree` 读取的是本次伤害 `shock_stat`、`crush_stat`，而不是累计值；累计值只用于尸检、回血递减与上限 20。
- `fall_clear`、`burn_clear` 等函数负责复原属性并播放痊愈提示；`crush_clear` 只在全量重置时把 `crush_degree` 置 0。
```

## 锐器与出血

- 出血分 4 级：浅表出血 I、浅表出血 II、静脉出血、大出血。
- 还没有出血时：本次伤害 1 至 4 点进入浅表出血 I，5 点以上进入浅表出血 II。
- 已有出血时，按当前等级看本次伤害：
  - 浅表出血 I：3 至 5 点升 1 级，6 点以上升 2 级；
  - 浅表出血 II：4 至 6 点升 1 级，7 点以上升 2 级；
  - 静脉出血：7 点以上升 1 级；
  - 大出血不再升级；最高为 4 级。
- 没有达到上表门槛的小额伤害不会改变出血等级。
- 流血每 5 刻检查一次，按出血等级间隔 80、50、20、5 刻（4 s、2.5 s、1 s、0.25 s）掉一次血。
- 每次流血：出血值加 1，对自己造成 0.5 点伤害，并在头顶落下一枚血迹。血迹会继承血型，同型血迹的堆叠见[玩家属性](../gameplay/attributes.md)。
- 止血计时上限 160：每次被锐器命中都会刷新回 160，每次流血按等级扣 16、8、1、1，扣到 0 时提示出血已经停止。
- 休克：出血值 16 至 24 为休克 I 级，25 至 32 为休克 II 级，33 点以上为休克 III 级；每 5 s 复查一次，出血值归零后解除。

```dev
- 判定：主手物品 `custom_data` 含 `sharp:1b`，攻击者为玩家且伤害标签含 `is_player_attack`。命中时 `clues:sharp` 进度触发 `clues:advance/sharp`，把受击者 `sharpC` 加 1、打上 `temp_sharp` 标签，并调用血迹粒子接口。
- 出血等级：受击者结算玩家伤害时若带 `temp_sharp`，执行 `damage:damages/bleed_damage/bleed_test`，读取本次伤害 `playerdmg_stat`。2.5.0 的分档为：

| 当前出血等级 | 本次伤害 | 变化 |
|---|---|---|
| 0（无出血） | 1 至 4 | +1 → 浅表出血 I |
| 0（无出血） | 5 以上 | +2 → 浅表出血 II |
| 1 浅表出血 I | 3 至 5 | +1 → 浅表出血 II |
| 1 浅表出血 I | 6 以上 | +2 → 静脉出血 |
| 2 浅表出血 II | 4 至 6 | +1 → 静脉出血 |
| 2 浅表出血 II | 7 以上 | +2 → 大出血 |
| 3 静脉出血 | 7 以上 | +1 → 大出血 |
| 4 大出血 | 任意 | 不变；超过 4 时统一压回 4 |

- 未命中任何一档时不改变等级；`bleed_degree` 不是 0 至 4 的非数值会先被设为 0。每次命中末尾把 `bleed_stat` 重新设为 160，并由 `bleed_degree_check` 提示当前等级。
- 流血节奏：`bleed_minus` 为 0 时触发一次流血，随后按等级重置为 16、10、4、1（对应 80、50、20、5 刻）。`bleed_main` 对武器栏持有 `minecraft:brick[item_model="manosaba:katana"]`（主动锐利近战的妖刀）的玩家跳过流血结算。
- 每次流血把 `bleed_damage` 加 1，对自身造成 0.5 点 `damage:extra_damage` 伤害，并生成带随机横向动量的血迹掉落物；血迹生成与血型写入见 `clues:blood/drop/` 与 `clues:blood/summon/`。
- `bleed_stat` 上限 160，每次流血按等级扣减 16、8、1、1，扣到 0 时调用 `bleed_clear`。
- 休克：`hemorrhagic_progress` 每 5 s 复查一次，按 `bleed_damage` 的 16 至 24、25 至 32、33 以上分三级，`bleed_damage` 归零后解除。
```

## 挤压伤

- 挤压是 2.5.0 新增的伤害类型，可由地图中坠落的吊灯等重物砸中造成。
- 每次受到挤压伤害都按本次伤害定级，不看之前累计的挤压值：

| 等级 | 本次伤害 | 效果 |
|---|---|---|
| 挤压 I | 1 至 3 点 | 缓慢 II 5 s、反胃 9 s，伴随耳鸣 |
| 挤压 II | 4 至 11 点 | 缓慢 IV 6 s、失明 I 8 s、黑暗 I 8 s、反胃 17 s，伴随耳鸣 |
| 挤压 III | 12 点以上 | 缓慢 X 15 s、失明 I 25 s、黑暗 I 25 s、反胃 38 s，并受到 15 s 的控制封锁，伴随耳鸣 |

- 这些效果在命中时一次性给予，持续到各自时长结束；再次被挤压会按新等级重新给予。
- 本次挤压伤害还会累加进挤压累计伤害（单类型上限 20），并让魔女化进度按伤害量的 2 倍增加。
- 尸检与死亡播报按挤压累计伤害值显示挤压等级：1 至 3 点为 I 级，4 至 11 点为 II 级，12 点以上为 III 级。

```dev
- 触发：`data/damage/advancement/crush_test.json` 监听 `entity_hurt_player`，要求 `blocked: false` 且伤害类型带 `minecraft:damages_helmet` 标签；奖励函数为 `damage:damages/crush_damage/crush_test`。后者给受击者打 `temp_crush` 并 `schedule .../crush_start 2t replace`。
- 结算：`crush_start` 对 `@a[tag=temp_crush]` 调用 `crushdmg_save` 并移除标签。`stat_reset` 清空 `crush_stat` 后，`crush_stat = HPsave - HP`（负数归 0）；`crush_damage += crush_stat`，超过 20 时设为 20。
- 死亡分支：若受击者已死亡且此前 `crush_damage=0`，则 `crush_stat` 与 `crush_damage` 都取 `HPsave`；若已死亡且 `crush_damage` 大于 0，则 `crush_stat` 设为 1。
- 定级：`crush_degree` 按 `crush_stat` 的 1..3、4..11、12.. 调用 `crush_mild`、`crush_moderate`、`crush_severe`，分别设置 `crush_degree` 1、2、3。
- 效果函数：`crush_mild` 给 `slowness 5 1`、`nausea 9 255`；`crush_moderate` 给 `slowness 6 3`、`blindness 8 0`、`darkness 8 0`、`nausea 17 255`；`crush_severe` 给 `slowness 15 9`、`darkness 25 0`、`blindness 25 0`、`nausea 38 255`，并调用 `api:control_effect/stun_block/stun_blockchant_api {tick:300}`。三者都播放 `manosaba:ear_ringing`。
- 魔女化：`dwitchProg += crush_stat` 连续执行两次，即每点挤压伤害加 2 点。
- 清除：`damage_reset`、`damage_reset_general` 把 `crush_stat`、`crush_degree`、`crush_damage` 清零并调用 `crush_clear`（`crush_degree` 置 0）；`regen_test` 在回血时每次递减 1 点 `crush_damage`（排在最后，需前面的类型都无需递减才轮到它）。
- 尸检阈值：`corpse_check_macro` 中 `crush_damage` 1..3、4..8、9..12、13.. 分别输出微小损伤、轻度、中度、重度；`dead_statuscast` 按 1..3、4..11、12.. 输出『挤压 I/II/III』。
- 源码：`data/damage/function/damages/crush_damage/`、`data/damage/advancement/crush_test.json`。
```

## 钝器伤

- 等级：本次伤害 3 至 7 点为 1 级，8 至 10 点为 2 级，11 点以上为 3 级。
- 触发概率：本次伤害分别乘以 5、8、10 得到百分数（1 级 5%、2 级 8%、3 级 10%），随机取 1 至 100，落在区间内才真正触发对应等级的钝伤。
- 3 级钝伤额外让移动速度与跳跃强度各减 10，并把钝伤计时置为 7；每 1 s 减 1，减到 0 时清除。这 7 s 内视角会一直被拉向脚下。

```dev
- 判定：主手物品 `custom_data` 含 `blunt:1b`，命中时 `damage:blunt` 进度把受击者 `bluntC` 加 1 并打上 `temp_blunt`。
- 3 级钝伤给自身附加 `manosaba:blunt` 修饰符（移动速度与跳跃强度各 `add_value -10`），`blunt_minus` 置 7，每 1 s 减 1，减到 0 时清除修饰符；期间 `blunt_seeground` 每刻把视角拉向脚下。
```

## 尸检报告

- 尸检按伤害类型分段列出伤势。每个类型先给出 1 至 2 点（部分类型为 1 至 3 点或 1 至 4 点）的「难以辨认的微小损伤」，之后是轻度、中度、重度三段描述，颜色依次为灰、红、深红。
- 玩家伤害与弹射物伤害的分段为 1 至 4 点、5 至 10 点、11 点以上。
- 挤压的分段为 1 至 3 点、4 至 8 点、9 至 12 点、13 点以上四段。
- 锐器与钝器的命中次数单独写一行「一处明显」（1 次）、「三两处」（2 至 3 次）、「多处」（4 次以上）。
- 还有无法归类的伤害时，报告里会多一句「貌似存在无法直接确认的受伤因素」。

```dev
- 尸检文本由 `datapacks/manosaba/data/manosaba/function/framework/corpse/corpse_check_macro.mcfunction` 按各类型 `*_damage` 分段追加到 `clue:common` 的 lore。
- `sharpC` 与 `bluntC` 单独追加一行痕迹描述，`other_damage` 大于 0 时追加无法确认的那一句。
- 挤压的四段描述在 `corpse_check_macro` 中按 `crush_damage` 的 1..3、4..8、9..12、13.. 输出；与其他类型的 1 至 2 点微小损伤门槛不同。
```

## 魔女化进度

- 每次伤害结算都会累加待结算的魔女化：坠落、溺水、其他每次 +1 点，玩家伤害、弹射物、爆炸、冻伤、触电、挤压每次 +2 点，烧烫、窒息每次 +3 点。
- 同等伤害下，烧烫与窒息让魔女化最快。

```dev
- 各类型结算末尾按上述数值累加 `dwitchProg`（乘以该类型 `*_stat` 的系数），再由 `wcp_operate` 逐点转成魔女化（`witchProg`）。挤压在 `crushdmg_save` 末尾把 `crush_stat` 累加两次。
```

## 恢复与重置

- 异常状态等级靠累计伤害维持，伤害值被清空后状态随之复原，不会出现没受伤却挂着状态的情况。
- 生命值回满时，所有类型的伤害值与状态一起清空，移动速度、安全坠落高度、攻击速度等属性还原。
- 游戏开始、玩家重置、转为亡灵形态时同样会全量清空。
- 2.4.4 曾加入『恢复综合征』：短时间恢复过多生命值时触发虚损。2.5.0 数据包中相关判定被整段注释，当前不会触发。
- 优化清单里记有一条「虚假异常状态不计入总伤害」，但游戏里没有单独的这一步判定，实际表现以上面的清空规则为准，具体做法待确认。

```dev
- 恢复综合征残留：`game_progress_5s` 每 5 s 把 `HPRsave` 减 1，并在 `HPRsave` 达到 20 时调用 `damage:regens/regen_debuff_test`；但 `HPRsave` 的累加、`regen_debuff_test` 全部内容、`manosaba:cue/tips/regen_debuff` 的提示线以及 `damage:regens/debuffs/regen_mild/moderate/severe` 的调用均被注释（`regen_test` 中 `# HPRsave +2`）。因此当前无任何实际效果。
```

```dev
- 生命值回满时 `regen_test` 调用 `damage:damage_reset_general`，清空所有类型的伤害值与状态分数，并复原速度、安全坠落高度、攻击速度等属性。
- 游戏开始、玩家重置、亡灵状态转换时调用 `damage:damage_reset`，做同样的全量清空。
- 优化表 `datapacks/manosaba/data/works_list_2nd.md` 第 22 条记为「虚假异常状态不计入总 damage 值（触发后归零）」并标记完成，但源码中没有名为「虚假」的独立判定函数，实现方式待确认。

源码位置：

- 入口与公共结算：`datapacks/manosaba/data/damage/function/damage_reset.mcfunction`、`datapacks/manosaba/data/damage/function/stat_reset.mcfunction`、`datapacks/manosaba/data/damage/function/dmg_every5t.mcfunction`
- 分数定义：`datapacks/manosaba/data/damage/function/scoreboard/scoreboard_init.mcfunction`
- 各类型结算：`datapacks/manosaba/data/damage/function/damages/`
- 恢复与递减：`datapacks/manosaba/data/damage/function/regens/`
- 进度与伤害类型：`datapacks/manosaba/data/damage/advancement/`、`datapacks/manosaba/data/damage/damage_type/extra_damage.json`
- 尸检映射：`datapacks/manosaba/data/manosaba/function/framework/corpse/corpse_check_macro.mcfunction`
```
