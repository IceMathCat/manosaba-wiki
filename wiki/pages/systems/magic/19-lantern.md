# 通灵（魔法 19）

探路与补给型魔法。通常技报出场上还剩几个人，解放技把附近的尸体换成不死图腾。

| 项目 | 内容 |
|---|---|
| 编号 | 19 |
| 通常技 | 通灵（快捷栏第 7 格） |
| 解放技 | 照亮（快捷栏第 8 格） |
| 解锁条件 | 压力值大于 50 后右键「未解锁」物品 |

## 通常技：通灵

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 20 MP |
| 冷却 | 15 s |
| 效果 | 查看当前存活玩家数量 |

- 聊天栏显示「存活玩家: 存活数/总数」，只统计本局已参与对局的玩家。
- 只给数字，不透露位置。

```dev
- 向自己 tellraw「存活玩家: `lantern_alive`/`lantern_total`」。
- 总数统计 `ready` 为 1 的玩家，存活数统计 `ready` 为 1 且 `dead` 为 0 的玩家。
- 效果函数：`datapacks/manosaba/data/magics/function/effection/19_lantern/magic19a.mcfunction`
```

## 解放技：照亮

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 80 MP |
| 冷却 | 150 s |
| 效果 | 召唤法阵，5 s 后摧毁 5 格内最近的尸体并获得不死图腾 |

- 脚下生成红色法阵，持续旋转。
- 5 s 后若 5 格内有尸体，得到 1 个不死图腾，其中最近的尸体被摧毁。
- 5 格内没有尸体就什么都拿不到，法阵直接消失。
- 解锁后第 8 格会换成「照亮」；解锁后是否会被其它流程重置，待确认。

```dev
- 脚下生成 4 × 0.1 × 4 格的红色混凝土粉末法阵，`magic19b_rotate` 每刻转 2 度。
- 5 s 后由 `magic19b_eat` 判定 5 格内尸体：有则给不死图腾并摧毁最近一具，无则只清法阵。
- 解锁 `magic19_unlock.mcfunction` 只对 `witchProg` 0..50 做 regive 拦回，未写 `magic2`，`magic_19b_ask` 也不检查 `magic2`。
- 使用判定：`datapacks/manosaba/data/magics/function/use/19_lantern/`
- 给予：`datapacks/manosaba/data/magics/function/magic_give/19/`
- 重新给予：`datapacks/manosaba/data/magics/function/magic_regive/19_lantern/`
```
