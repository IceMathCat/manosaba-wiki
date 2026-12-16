# 外观装饰

外观装饰是替换头部外观的装饰物。戴上后头部显示装饰的模型，头盔的防护仍然照原物品计算。专属装饰在大厅里按按钮领取，帽子没有发放途径。

## 现在能不能拿到

- 专属装饰在大厅里领取。大厅 x -11、z -175 至 -185 的墙上有 8 个按钮，按钮上方的告示牌写着名字，按下按钮后最近的玩家得到对应编号的装饰。
- 告示牌上的名字依次是 Sprake325、Lum1nousion、Tiroaw、MuYuanCHU_、JinGuaEmm、ChenLin_TAT、Pupgpu33、Deso1atSkadi。
- 帽子没有发放途径，游戏里拿不到。
- 猫耳这一类只有空壳，实际不会生效。

```dev
- 发放函数为 `appearance_frame/appearance_give`，参数 `type` 与 `num`；调用它的只有大厅里的 8 个命令方块，内容为 `execute as @p run function appearance:appearance_frame/appearance_give {"type":1,"num":N}`，N 为 1 至 8。
- 命令方块坐标：x -11、y -9、z -175、-177、-179、-181、-183、-185（编号 1 至 6），x -11、y -7、z -175、-177（编号 7、8）。每个命令方块朝东，东侧贴着一个橡木按钮，上方是写着名字的橡木告示牌。
- 发放时给玩家打上 `appearance` 标签，并写入 `appearance_type` 与 `appearance_num`。
- `cat_ear/` 下有三个函数 `gold_cat_ear`、`purple_cat_ear`、`white_cat_ear`，后两个为空，`gold_cat_ear` 调用的仍是 `appearance:private/sprake_hat` 的修饰器。
```

## 装饰种类

| 装饰类 | 数量 | 状态 |
|---|---|---|
| 专属装饰 | 8 种 | 已实现 |
| 帽子 | 1 种 | 已实现 |
| 猫耳 | 3 种（金、紫、白） | 未实装 |

专属装饰按编号 1 至 8 排列，每种对应一个不同的头部模型。帽子只有 1 种。

```dev
- 装饰类由 `appearance_type` 区分（1 专属装饰、2 帽子），装饰种由 `appearance_num` 区分。
- 专属装饰的物品模型：

| `appearance_num` | 告示牌 | 物品模型 |
|---|---|---|
| 1 | Sprake325 | `manosaba:sprakehat` |
| 2 | Lum1nousion | `manosaba:lyza_hat` |
| 3 | Tiroaw | `manosaba:tiroawhat` |
| 4 | MuYuanCHU_ | `manosaba:mu_cat_ear` |
| 5 | JinGuaEmm | `manosaba:jingua_hat` |
| 6 | ChenLin_TAT | `manosaba:chenlin_hat` |
| 7 | Pupgpu33 | `manosaba:pupgpu33hat` |
| 8 | Deso1atSkadi | `manosaba:skadi_hat` |

- 帽子编号 1 为 `manosaba:television`。
- 分类说明见 `datapacks/manosaba/data/appearance/frame.md`。
```

## 穿戴表现

- 装饰戴在头部时，头部物品的外观会替换成装饰模型，防护数值不变。
- 没戴装饰模型、也没有隐身时，会用一个名为「装饰物」的屏障物品占住头部槽位，用来挡住原头盔的外观。
- 处于隐身状态时不显示这块占位物。
- 评判是否戴着装饰，看的是头部物品的外观模型。

```dev
- 背包变化时（带 `appearance` 标签）由 `appearance:appearance` 进度触发 `appearance_detect`，按 `appearance_type` 分派到 `appearance_data/private_assign` 或 `appearance_data/hat_assign`。
- 穿戴动作由 `appearance_wear` 完成：对头部物品执行 `set_components`，把 `item_model` 换成装饰模型、补上 `equippable: {slot: head}`，并写入 `custom_data: {appearance: 1}`。实际参与判定的是 `item_model`。
- 占位物是可装备在头部的屏障物品（`barrier`），名为「装饰物」；`appearance_detect` 与各装饰函数都按这个物品清除或写入占位物，隐身时同样会清理多余的占位物品。
```

## 拾取与复位

- 装饰物不会跟着物品跑到光标、主手或副手：一出现在这些槽位就恢复成物品原本的样子。
- 摘掉装饰后，头部恢复原物品外观，占位的「装饰物」会被清掉。

```dev
- `appearance_frame/appearance_reset/head`、`mainhand`、`offhand`、`cursor` 各自把对应槽位的物品暂存到固定容器，把 `item_model` 改回物品原本的 `id`，再放回槽位并执行 `appearance:cursor_reset` 修饰器。
- `appearance_remove` 移除装饰：去掉 `appearance` 标签、把 `appearance_type` 归 0、复位头部并清除所有「装饰物」。
```

## 尚未确认

- 告示牌上的名字与角色的对应关系，地图里没有说明。
- 另有一套只做了 6 种的旧实现，与现行的 8 种编号对不上，游戏里不会用到。

```dev
- `appearance_frame/appearance_data/private_assign`（用 `item_model` 宏，8 种）与 `private/private_assign`（用 `item_modifier`，6 种）是两套并行实现，`appearance_detect` 只引用前者，后者是遗留实现。

文件位置：

- 说明：`datapacks/manosaba/data/appearance/frame.md`
- 框架：`datapacks/manosaba/data/appearance/function/appearance_frame/`
- 各大类：`datapacks/manosaba/data/appearance/function/private/`、`datapacks/manosaba/data/appearance/function/hat/`、`datapacks/manosaba/data/appearance/function/cat_ear/`
- 模型替换：`datapacks/manosaba/data/appearance/item_modifier/`
- 判定：`datapacks/manosaba/data/appearance/predicate/`
- 触发：`datapacks/manosaba/data/appearance/advancement/appearance.json`
```
