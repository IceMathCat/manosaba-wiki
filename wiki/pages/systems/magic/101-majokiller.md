# 魔女杀手（魔法 101）

编号 101 的魔法。当前版本里玩家拿不到它，也没有任何效果，属于没有接入游戏的预留编号。

| 项目 | 内容 |
|---|---|
| 编号 | 101 |
| 通常技 | 待确认 |
| 解放技 | 待确认 |
| 解锁条件 | 待确认 |

## 现在能否拿到

- 开局抽魔法时只在编号 1 至 24 之间随机，抽不到 101，所以普通对局不会分到这组魔法。
- 这组魔法还没有做完：编号占着位置，但里面没有任何实现，就算分到也不会有任何效果。
- 这个编号是留给未启用内容的预留位，还是由其它数据包补上，待确认。

```dev
- 魔法分配：`datapacks/manosaba/data/manosaba/function/game/operation/magic/sort_random.mcfunction`，抽签用 `random value 1..24`，随机池不含 101。
- 技能给予：`datapacks/manosaba/data/manosaba/function/framework/players/magic/`
- 101 相关目录 `datapacks/manosaba/data/magics/function/magic_give/101/`、`use/101_majokiller/`、`effection/101_majokiller/`、`magic_regive/101_majokiller/` 均为空目录，没有任何函数文件。
```
