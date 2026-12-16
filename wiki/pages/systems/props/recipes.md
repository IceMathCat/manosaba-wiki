# 合成表

地图只保留了 19 个自定义合成配方，原版配方全部被移除。配方分布在四个道具包里。弩箭（13 药）与献祭匕首缺材料，当前做不出来；东方宗师(关)的配方在本快照已移除。合成本身没有次数、身份或位置限制。

下面每张配方用原版九宫格画出摆放位置。鼠标停在图标上能看到道具名，点图标可以跳到对应的道具页。除简易长矛的图形摆放和焗雪梨的营火烹饪外，其余配方把材料丢进合成格即可，摆放位置不影响结果。

## 配方

```recipes
{
  "recipes": [
    {"result": "简易长矛", "rarity": "红", "type": "shaped",
     "grid": [[null, ["发带"], ["弩箭"]],
              [["剑鞘"], ["配剑", "推一推", "螺纹钢", "练习木剑"], null],
              [["扫帚棍", "拖把", "木棍"], null, null]],
     "note": "唯一的图形配方，要按图摆放。"},
    {"result": "弩箭（13 药）", "rarity": "橙", "type": "transmute",
     "items": [["弩箭"], ["13 药"]],
     "note": "涂上 13 药的弩箭，命中魔女或杀意魔女时使其死亡。13 药没有发放途径，这张配方当前做不出来。"},
    {"result": "抗火药水", "rarity": "蓝", "type": "shapeless",
     "items": [["岩浆块"], ["一瓶水", 1, "鲁米诺试剂"]],
    "note": "饮用后获得 3 分钟抗火。"},
    {"result": "「杰作」", "rarity": "紫", "type": "shapeless",
     "items": [["「贝多芬」"], ["「毕加索」"]],
     "note": "游戏内说明写的是蓝色染料与红色染料。使用后获得 10 s 力量 I、速度 I、伤害吸收 I，冷却 45 s。"},
    {"result": "螺纹钢", "rarity": "橙", "type": "shapeless",
     "items": [["瓶封阳燧", "脉冲型魔因干扰器"], ["一捧黏土"], ["瓶封寒酥"], ["铁篱笆"]],
     "note": "攻击伤害 4.0、攻击速度 1.2、攻击距离 3.3，耐久 12，附魔沉重 X。"},
    {"result": "简易炸药", "rarity": "紫", "type": "shapeless",
     "items": [["火柴盒", 3], ["红磷粉"]],
     "note": "布置后被火柴点燃即爆炸，对 3 格内玩家造成 6 点火焰伤害。"},
    {"result": "简易莫洛托夫", "rarity": "蓝", "type": "shapeless",
     "items": [["火柴"], ["无水乙醇"], ["针线包", 1, "一截绳子"]],
     "note": "副手有空火柴盒时丢出火焰区域，对上方目标每秒 1.5 点火焰伤害。"},
    {"result": "角磨机", "rarity": "橙", "type": "shapeless",
     "items": [["未充能的角磨机"], ["能量水晶", 3]],
     "note": "用未充能的角磨机与 3 颗能量水晶无序合成，得到满耐久的角磨机。磨刀工具：消耗 1 点耐久，一定概率为另一手已有锐利的物品附魔锐利 I、打磨 I；打磨等级越高概率越低，初始 20%，每级衰减 5%。耐久 50。"},
    {"result": "坏掉的雨伞", "rarity": "紫", "type": "transmute",
     "items": [["坏掉的雨伞"], ["扫帚棍", 1, "拖把", "木棍"]],
     "note": "损坏的雨伞，可以继续修复。这张配方把初始的损坏状态修成下一状态，输入是物资点里发的那一把坏掉的雨伞。"},
    {"result": "雨伞（紫）", "rarity": "紫", "type": "transmute",
     "items": [["坏掉的雨伞"], ["针线包", 1, "一截绳子"]],
     "note": "手持时额外获得 4 点护甲，使用时获得缓降。输入须是已修补一档的坏掉的雨伞（本体斑驳铜门）：Tiroaw 定义的这一版本，以及物资点初始坏伞加木棍修出的那一把都符合。"},
    {"result": "雨伞（橙）", "rarity": "橙", "type": "transmute",
     "items": [["雨伞（紫）"], ["光秃秃的蒲公英", 1, "稀疏的蒲公英", "蒲公英种子", "饱满的蒲公英", "滨菊"]],
     "note": "伞尾系上蒲公英茎秆的橙色雨伞。四种不同形态的地图蒲公英都保持滨菊本体，均可作为材料；滨菊只在屋外的物品池里，屋外没有物资点。合成出来的这一件沿用紫伞的外观。"},
    {"result": "扫帚", "rarity": "绿", "type": "shapeless",
     "items": [["扫帚棍", 1, "拖把", "木棍"], ["扫帚头"]],
     "note": "30% 概率获得 8 s 速度 III。"},
    {"result": "焗雪梨", "rarity": "蓝", "type": "campfire",
     "items": [["橘雪梨"]],
     "note": "营火烹饪 10 s。"},
    {"result": "献祭匕首", "rarity": "橙", "type": "transmute",
     "items": [["匕首", 1, "献祭匕首"], ["蒲公英溶液"]],
     "note": "涂上蒲公英溶液的匕首。转化只认物品本体：通用道具里的匕首符合；Tiroaw 包还定义了一件同名、同为木镐本体的献祭匕首，持有该版本也可作输入。武器点位里的匕首本体不同，而按这张配方合成出的献祭匕首本体是木斧，两者都不能反过来作为材料。匕首与蒲公英溶液当前都没有查到正常发放途径，这张配方仍做不出来。"},
    {"result": "医疗包", "rarity": "紫", "type": "shapeless",
     "items": [["绷带", 3], ["针线包", 1, "一截绳子"], ["解毒剂"]],
     "note": "使用 5.5 s，获得短暂的生命恢复并清除中毒、凋零与瞬间伤害，同时接入出血系统：可清除 1 至 3 级出血，大出血无效。"},
    {"result": "稻草人", "rarity": "紫", "type": "shapeless",
     "items": [["扫帚", 2]]},
    {"result": "假人", "rarity": "橙", "type": "shapeless",
     "items": [["稻草人", 1, "简易长矛"], ["针线包", 3, "一截绳子"]],
     "note": "游戏内说明为「原地生成一个4点血量的假人，可以骗过查寝的看守」。简易长矛只有已破损、本体为铜链的形态能代替稻草人；完整版本体是铁链，不匹配。三个线位可用针线包或一截绳子，也可混用。"},
    {"result": "加压止血带", "rarity": "紫", "type": "shapeless",
     "items": [["绷带", 3], ["绳索"]],
     "note": "使用 1 s，不再给予抗性提升；按出血等级清除出血，可用于大出血。"},
    {"result": "传送锚", "rarity": "橙", "type": "transmute",
     "items": [["空传送锚", 1, "实验性防御矩阵"], ["能量水晶"]],
     "note": "生成一个所有人可见的锚点，再次使用可以传送到其上方。"}
  ]
  ,"links": {"空传送锚": "pack-tiroaw.md#传送锚"}
}
```

## 合成规则

- 原版配方全部被移除，原版物品只能从物资点或任务奖励的物品池里取得；地图上的公用容器与私人储物箱开局时会被重置成空容器，里面没有预先存放的物品。
- 只有简易长矛需要按图形摆放；焗雪梨不用合成台，要在营火上烤。
- 带 ⇄ 标记的格子表示这里的材料可以替换，图标会轮流显示各个替代项。
- **转化类配方不看道具名称，只认道具本体：** 所有能由玩家持有且本体匹配的地图道具都列在替代项里；同名的不同本体状态会在下方分别说明。
- **坏掉的雨伞 → 下一修伞阶段（木棍）：** 输入本体是蜡涂铜门，目前只有物资点发放的初始坏伞符合；合成产物本体是斑驳铜门，不能再拿木棍重复处理。木棍可用扫帚棍、拖把或普通木棍。
- **坏掉的雨伞 → 雨伞（紫）（线）：** 输入本体是斑驳铜门，Tiroaw 包定义的已修补一档坏伞和物资点初始坏伞经木棍修出的那一把都符合；线可用针线包或一截绳子。不要把物资点的初始坏伞直接拿来加线。
- **雨伞（紫）→ 雨伞（橙）：** 需要本体为蜡涂斑驳铜门的紫伞；滨菊本体对应光秃秃、稀疏、饱满的蒲公英与蒲公英种子四种可持有形态，也可用屋外物品池里的普通滨菊。
- **空传送锚 → 传送锚：** 输入本体为哭泣的黑曜石，按配方做出的空传送锚和实验性防御矩阵都符合；材料荧石在地图里发的是能量水晶，这里写地图道具名。
- **匕首 → 献祭匕首：** 输入本体为木镐，通用道具里的匕首符合；武器点位里的匕首本体不同，不能使用。Tiroaw 包另有同名、本体也为木镐的献祭匕首版本，持有它时可作输入；按这张配方合成出的献祭匕首本体是木斧，不能反过来再作输入。
- **稻草人 → 假人（铜链）：** 铜链本体可以是稻草人，也可以是已破损的简易长矛；完整版简易长矛本体是铁链，不能作为材料。三个线位均可用针线包或一截绳子，也可混用。
- **弩箭（13 药）与献祭匕首当前做不出来：** 13 药、匕首与蒲公英溶液都没有找到正常发放途径。
- 东方宗师(关)的旧配方已停用，不再作为配方产物；配方数量由新增的角磨机补足，仍为 19 个；东方宗师系列道具本身仍在 Songbing 的道具包中。
- 冈格尼尔(家用版)与简易短矛的配方文件因为扩展名不是 .json 而不会被加载，这两件道具不能合成。
- 产物图标按合成出来后在游戏里实际显示的样子画。

```dev
- 配方文件：`datapacks/manosaba/data/props/recipe/simple_spear/simple_spear.json`、`datapacks/manosaba/data/props/recipe/13/arrow.json`、`datapacks/manosaba/data/props_mtiao/recipe/fire.json`、`datapacks/manosaba/data/props_mtiao/recipe/master.json`、`datapacks/manosaba/data/props_mtiao/recipe/steel.json`、`datapacks/manosaba/data/props_skadi/recipe/angle_grinder.json`、`datapacks/manosaba/data/props_skadi/recipe/simple_explosive.json`、`datapacks/manosaba/data/props_skadi/recipe/simple_molotov.json`、`datapacks/manosaba/data/props_tiroaw/recipe/broken_umbrella_1.json`、`datapacks/manosaba/data/props_tiroaw/recipe/broken_umbrella_2.json`、`datapacks/manosaba/data/props_tiroaw/recipe/decorated_umbrella.json`、`datapacks/manosaba/data/props_tiroaw/recipe/broom.json`、`datapacks/manosaba/data/props_tiroaw/recipe/grilled_orange.json`、`datapacks/manosaba/data/props_tiroaw/recipe/immolate_dagger.json`、`datapacks/manosaba/data/props_tiroaw/recipe/medical_kit.json`、`datapacks/manosaba/data/props_tiroaw/recipe/scarecrow.json`、`datapacks/manosaba/data/props_tiroaw/recipe/standing.json`、`datapacks/manosaba/data/props_tiroaw/recipe/tourniquet.json`、`datapacks/manosaba/data/props_tiroaw/recipe/tp_anchor.json`
- 配方类型：`crafting_shaped` 1 个（简易长矛），`crafting_shapeless` 11 个，`crafting_transmute` 6 个，`campfire_cooking` 1 个（焗雪梨，`cookingtime` 200）。
- 配方 JSON 的 `ingredients`、`key`、`input`、`material`、`ingredient` 都只写按组件剥离后的基础物品 id；页面必须写该本体对应地图道具的玩家可见名称，不能直接照抄基础 id 的翻译。本项目逐项核对图标与名称，`purple_glazed_terracotta`/`glowstone`→`未充能的角磨机`/`能量水晶`，`magma_cream`→`瓶封阳燧`或`脉冲型魔因干扰器`，`magma_block`→`岩浆块`。
- 替代项按「玩家可持有且本体 id 相同」枚举全部候选：`stick`→扫帚棍、拖把、木棍；`copper_sword`→配剑、推一推、螺纹钢、练习木剑；`string`→针线包、一截绳子；`copper_chain`→稻草人、破损版简易长矛（`props:asks/unique/simple_spear` 给出的 `copper_chain`；完整版是 `iron_chain`，不匹配）；`crying_obsidian`→空传送锚、实验性防御矩阵；`magma_cream`→瓶封阳燧、脉冲型魔因干扰器；`oxeye_daisy`→光秃秃的蒲公英、稀疏的蒲公英、蒲公英种子、饱满的蒲公英、滨菊；`wooden_pickaxe`→通用匕首、`props_tiroaw:give/unique/dandelion/immolate_dagger` 定义的木镐版献祭匕首。只存在于魔法箭槽的「霜镝」不列入普通配方材料。
- 转化态本体：物资点初始坏伞 `waxed_copper_door` 经 `broken_umbrella_1.json` 变成 `exposed_copper_door`；Tiroaw 给与函数 `props_tiroaw:give/common/purple/umbrella/broken_umbrella_2` 定义的另一件同名坏伞也是 `exposed_copper_door`，两者按本体 id 都可由 `broken_umbrella_2.json` 变成紫伞 `waxed_exposed_copper_door`。紫伞再由 `decorated_umbrella.json` 变成橙伞 `oxidized_copper_door`。未见这两个给与函数的直接调用，实际投放方式以游戏内为准。
- 匕首相关物品有多种基础本体：通用匕首为 `wooden_pickaxe`（可作 `immolate_dagger.json` 输入），武器点位的 Skadi 匕首为 `breeze_rod`；`props_tiroaw:give/unique/dandelion/immolate_dagger.mcfunction` 定义的木镐版献祭匕首也是 `wooden_pickaxe`（若实例存在可作输入，未检索到调用），按本配方合成出的 `wooden_axe` 献祭匕首则不能反馈作输入。`immolate_dagger.json` 的材料 `minecraft:dandelion` 是蒲公英溶液本体。
- 原版配方覆盖：`datapacks/manosaba/data/minecraft/recipe/` 下有 1370 个内容为空对象的配方文件。
- 未加载的配方：`datapacks/manosaba/data/props_songbing/recipe/gungnir`、`datapacks/manosaba/data/props_songbing/recipe/eastern_master.json.q`、`datapacks/manosaba/data/props_tiroaw/recipe/simple_short_spear.暂注`
- 数据包内检索 `item_crafted` 没有结果，没有监听合成的函数。
- 配方数据写在本页的 `recipes` 块里，由 `assets/app.js` 在浏览器里画成九宫格；`tools/gen_recipe_icons.py` 负责生成图标。
- 九宫格底图是游戏本体的 `assets/minecraft/textures/gui/container/crafting_table.png`（资源包里有一张改版的工作台界面，没有采用）；道具图标取自资源包 `魔悖资源包beta2.5.0 pre1.5.zip` 的 `assets/manosaba/items/*.json` 与对应贴图，原版物品取自游戏本体。
- 配方结果里没有 `item_model` 的包括简易炸药、简易莫洛托夫（本体都是 `gunpowder`）等；资源包里没有 `manosaba:standing` 的物品定义，所以假人显示为物品本体的外观。东方宗师(关)已不由配方产出。
```
