# 合成表

地图只保留了 19 个自定义合成配方，原版配方全部被移除。配方分布在五个道具包里，材料都是物资点、任务奖励或遗物里能拿到的道具。19 张配方里 17 张能凑齐材料，弩箭（13 药）和献祭匕首缺材料。合成本身没有次数、身份或位置限制。

下面每张配方用原版九宫格画出摆放位置。鼠标停在图标上能看到道具名，点图标可以跳到对应的道具页。除简易长矛外，其余配方把材料丢进合成格即可，摆放位置不影响结果。

## 配方

```recipes
{
  "recipes": [
    {"result": "简易长矛", "rarity": "红", "type": "shaped",
     "grid": [[null, ["发带"], ["弩箭"]],
              [["剑鞘"], ["配剑", "推一推"], null],
              [["扫帚棍", "木棍"], null, null]],
     "note": "唯一的图形配方，要按图摆放。"},
    {"result": "弩箭（13 药）", "rarity": "橙", "type": "transmute",
     "items": [["弩箭"], ["13 药"]],
     "note": "涂上 13 药的弩箭，命中魔女或杀意魔女时使其死亡。13 药没有发放途径，这张配方当前做不出来。"},
    {"result": "抗火药水", "rarity": "蓝", "type": "shapeless",
     "items": [["岩浆膏"], ["一瓶水", 1, "鲁米诺试剂"]],
    "note": "饮用后获得 3 分钟抗火。"},
    {"result": "「杰作」", "rarity": "紫", "type": "shapeless",
     "items": [["「贝多芬」"], ["「毕加索」"]],
     "note": "游戏内说明写的是蓝色染料与红色染料。"},
    {"result": "螺纹钢", "rarity": "紫", "type": "shapeless",
     "items": [["瓶封阳燧"], ["一捧黏土"], ["瓶封寒酥"], ["铁篱笆"]]},
    {"result": "简易炸药", "rarity": "紫", "type": "shapeless",
     "items": [["火柴盒", 3], ["红磷粉"]],
     "note": "布置后被火柴点燃即爆炸，对 3 格内玩家造成 6 点火焰伤害。"},
    {"result": "简易莫洛托夫", "rarity": "蓝", "type": "shapeless",
     "items": [["火柴"], ["无水乙醇"], ["针线包"]],
     "note": "副手有空火柴盒时丢出火焰区域，对上方目标每秒 1.5 点火焰伤害。"},
    {"result": "东方宗师(关)", "rarity": "紫", "type": "shapeless",
     "items": [["三略"], ["孙子兵法"], ["九字真言"]],
     "note": "关形态，开启后获得 15 s 速度 II、跳跃提升 III 与伤害吸收 II。"},
    {"result": "坏掉的雨伞", "rarity": "紫", "type": "transmute",
     "items": [["坏掉的雨伞"], ["扫帚棍", 1, "木棍"]],
     "note": "损坏的雨伞，可以继续修复。材料是物资点里发的那一把坏掉的雨伞。"},
    {"result": "雨伞（紫）", "rarity": "紫", "type": "transmute",
    "items": [["坏掉的雨伞"], ["针线包"]],
    "note": "手持时额外获得 4 点护甲，使用时获得缓降。只接受上一步加木棍合成出来的那一把。"},
    {"result": "雨伞（橙）", "rarity": "橙", "type": "transmute",
     "items": [["雨伞（紫）"], ["光秃秃的蒲公英", 1, "滨菊"]],
     "note": "伞尾系上蒲公英茎秆的橙色雨伞，材料用吹完蒲公英后留下的茎秆；滨菊只在屋外的物品池里，屋外没有物资点。合成出来的这一件沿用紫伞的外观。"},
    {"result": "扫帚", "rarity": "绿", "type": "shapeless",
     "items": [["扫帚棍", 1, "木棍"], ["扫帚头"]],
     "note": "30% 概率获得 8 s 速度 III。"},
    {"result": "焗雪梨", "rarity": "蓝", "type": "campfire",
     "items": [["橘雪梨"]],
     "note": "营火烹饪 10 s。"},
    {"result": "献祭匕首", "rarity": "橙", "type": "transmute",
     "items": [["匕首"], ["蒲公英溶液"]],
     "note": "涂上蒲公英溶液的匕首。材料是通用道具里的那把匕首，武器点位里的匕首不能用；两种材料当前都没有发放途径，这张配方做不出来。"},
    {"result": "医疗包", "rarity": "蓝", "type": "shapeless",
     "items": [["绷带", 3], ["针线包"], ["解毒剂"]],
     "note": "使用 3 s，获得短暂的生命恢复并清除中毒、凋零与瞬间伤害。"},
    {"result": "稻草人", "rarity": "紫", "type": "shapeless",
     "items": [["扫帚", 2]]},
    {"result": "假人", "rarity": "橙", "type": "shapeless",
     "items": [["稻草人"], ["针线包", 3]],
     "note": "游戏内说明为「原地生成一个4点血量的假人，可以骗过查寝的看守」。"},
    {"result": "加压止血带", "rarity": "紫", "type": "shapeless",
     "items": [["绷带", 3], ["绳索"]],
     "note": "使用 1 s，获得 30 s 抗性提升 II。"},
    {"result": "传送锚", "rarity": "橙", "type": "transmute",
     "items": [["空传送锚"], ["能量水晶"]],
     "note": "生成一个所有人可见的锚点，再次使用可以传送到其上方。"}
  ]
  ,"links": {"空传送锚": "pack-tiroaw.md#传送锚"}
}
```

## 合成规则

- 原版配方全部被移除，原版物品只能从物资点或任务奖励的物品池里取得；地图上的公用容器与私人储物箱开局时会被重置成空容器，里面没有预先存放的物品。
- 只有简易长矛需要按图形摆放；焗雪梨不用合成台，要在营火上烤。
- 带 ⇄ 标记的格子表示这里的材料可以替换，图标会轮流显示各个替代项。
- 转化类配方不看道具名称，只认道具本体：修雨伞只接受加木棍合成出来的那一把坏掉的雨伞，物资点里发的那一把要先加木棍再合成一次；献祭匕首只接受通用道具里的那把匕首，武器点位里的匕首不能用。
- 弩箭（13 药）与献祭匕首当前做不出来：13 药、匕首与蒲公英溶液都没有发放途径。
- 冈格尼尔(家用版)与简易短矛的配方文件因为扩展名不是 .json 而不会被加载，这两件道具不能合成。
- 产物图标按合成出来后在游戏里实际显示的样子画。

```dev
- 配方文件：`datapacks/manosaba/data/props/recipe/simple_spear/simple_spear.json`、`datapacks/manosaba/data/props/recipe/13/arrow.json`、`datapacks/manosaba/data/props_mtiao/recipe/fire.json`、`datapacks/manosaba/data/props_mtiao/recipe/master.json`、`datapacks/manosaba/data/props_mtiao/recipe/steel.json`、`datapacks/manosaba/data/props_skadi/recipe/simple_explosive.json`、`datapacks/manosaba/data/props_skadi/recipe/simple_molotov.json`、`datapacks/manosaba/data/props_songbing/recipe/eastern_master.json`、`datapacks/manosaba/data/props_tiroaw/recipe/broken_umbrella_1.json`、`datapacks/manosaba/data/props_tiroaw/recipe/broken_umbrella_2.json`、`datapacks/manosaba/data/props_tiroaw/recipe/decorated_umbrella.json`、`datapacks/manosaba/data/props_tiroaw/recipe/broom.json`、`datapacks/manosaba/data/props_tiroaw/recipe/grilled_orange.json`、`datapacks/manosaba/data/props_tiroaw/recipe/immolate_dagger.json`、`datapacks/manosaba/data/props_tiroaw/recipe/medical_kit.json`、`datapacks/manosaba/data/props_tiroaw/recipe/scarecrow.json`、`datapacks/manosaba/data/props_tiroaw/recipe/standing.json`、`datapacks/manosaba/data/props_tiroaw/recipe/tourniquet.json`、`datapacks/manosaba/data/props_tiroaw/recipe/tp_anchor.json`
- 配方类型：`crafting_shaped` 1 个（简易长矛），`crafting_shapeless` 11 个，`crafting_transmute` 6 个，`campfire_cooking` 1 个（焗雪梨，`cookingtime` 200）。
- 转化类配方的 `input` 只写物品 id，不检查组件：坏掉的雨伞的本体是 `exposed_copper_door`，雨伞的本体是 `waxed_exposed_copper_door`，匕首的本体是 `wooden_pickaxe`，弩箭的本体是 `spectral_arrow`，橘雪梨的本体是 `kelp`。
- 物资点里的坏掉的雨伞本体是 `waxed_copper_door`，不能用于 `broken_umbrella_2.json`；Tiroaw 的匕首本体是 `breeze_rod`，不能用于 `immolate_dagger.json`；装饰雨伞的材料是 `minecraft:oxeye_daisy`，蒲公英系列道具的本体也是它，屋外物资点低档里另有原版的 `oxeye_daisy`；`immolate_dagger.json` 的材料是 `minecraft:dandelion`，即蒲公英溶液的本体。
- 原版配方覆盖：`datapacks/manosaba/data/minecraft/recipe/` 下有 1370 个内容为空对象的配方文件。
- 未加载的配方：`datapacks/manosaba/data/props_songbing/recipe/gungnir`、`datapacks/manosaba/data/props_tiroaw/recipe/simple_short_spear.暂注`
- 数据包内检索 `item_crafted` 没有结果，没有监听合成的函数。
- 配方数据写在本页的 `recipes` 块里，由 `assets/app.js` 在浏览器里画成九宫格；`tools/gen_recipe_icons.py` 负责生成图标。
- 九宫格底图是游戏本体的 `assets/minecraft/textures/gui/container/crafting_table.png`（资源包里有一张改版的工作台界面，没有采用）；道具图标取自资源包 `魔悖资源包beta2.5.0 pre1.5.zip` 的 `assets/manosaba/items/*.json` 与对应贴图，原版物品取自游戏本体。
- 配方结果里没有 `item_model` 的三种：简易炸药、简易莫洛托夫（本体都是 `gunpowder`）、抗火药水与弩箭（13 药）。资源包里没有 `manosaba:standing` 与 `manosaba:eastern_master_off` 的物品定义，所以假人与东方宗师(关)显示为物品本体的外观。
```
