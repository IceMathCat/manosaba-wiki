# 幻视（魔法 3）

靠概率检定换取道具与往日记录的探索型魔法。

| 项目 | 内容 |
|---|---|
| 编号 | 3 |
| 通常技 | 幻视（快捷栏第 7 格） |
| 解放技 | 解放技（快捷栏第 8 格，物品名称即为「解放技」） |
| 解锁条件 | 压力值大于 80 后右键「未解锁」解锁 |

## 通常技：幻视

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 10 MP |
| 冷却 | 40 s |
| 效果 | 有概率（正比于压力值）获取一件稀有道具 |

- 右键使用，成功率 = 0.4 ×（压力值 + 50）%。压力值 0 时 20%，压力值 100 时 60%。
- 判定成功时提示「按照看到的画面找到了某样东西...」，并在离你最近的物资点掉落一件道具，取自该物资点道具栏的第 9 至 25 格（随机）。
- 判定成功后压力值轻微上涨。
- 判定失败时只提示「没有看到有用的信息...」，不生成道具。

```dev
- 使用判定 `magics:use/3_hallucinate/magic_3a_ask`：`MP ≥ 10`、`cd1 = 0`。
- `magics:effection/3_hallucinate/magic3a`：`MP -= 10`、`cd1 = 40`；`general_probability = 0.4 × (witchProg + 50)` 取整后存入 `storage magic:data probability`。
- `magic3a_check/random`：`random value 1..100`；命中则 `storage supplies:data posZ` 取 `@n[tag=supply]` 的物资点编号（`supply` 按房间标签返回 1000 至 1010），`storage supplies:data item_num` 取 `random value 9..25`，并 `dwitchProg = 1`。
- `item_num` 是物资点道具栏的格位编号，由 `supplies:supply_frame/supply_give` 读取后在物资点掉落该格的道具。
- 失败分支只 `tellraw` 提示，不写 `storage`。
```

## 解放技：解放技

| 项目 | 内容 |
|---|---|
| 魔力消耗 | 10 MP |
| 冷却 | 60 s |
| 效果 | 获取一条来自过去的记录；有概率（正比于压力值）来自当前对局 |

- 右键使用，得到一条记录，内容以原文显示在聊天栏。
- 来自本局的概率 = 0.4 ×（压力值 + 5）%。压力值 0 时 2%，压力值 100 时 42%。
- 命中该概率时取本局记录，未命中时取上一局的记录。
- 物品说明写有「检定成功时压力值轻微上涨」；实际是否上涨待确认。

```dev
- 使用判定 `magics:use/3_hallucinate/magic_3b_ask`：`MP ≥ 10`、`cd2 = 0`（不检查 `magic2`）。
- 解锁判定 `magics:use/3_hallucinate/magic3b_unlock`：`witchProg=81..` 时 `magic2` 置 1、`cd2` 置 60。
- `magics:effection/3_hallucinate/magic3b`：`MP -= 10`、`cd2 = 60`；`general_probability = 0.4 × (witchProg + 5)`。
- `magic3b_check/random`：命中则从 `storage game:logs logs` 取一条，未命中则从 `storage game:logs last_logs` 取一条，`log_Num` 由 `manosaba:data logNum` 决定。
- 记录以 `tellraw` 原文输出，没有登记 `dwitchProg` 变化。
- 给予：`datapacks/manosaba/data/magics/function/magic_give/3/`
- 使用判定：`datapacks/manosaba/data/magics/function/use/3_hallucinate/`
- 效果：`datapacks/manosaba/data/magics/function/effection/3_hallucinate/`
- 重新给予：`datapacks/manosaba/data/magics/function/magic_regive/3_hallucinate/`
```
