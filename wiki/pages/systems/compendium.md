# 图鉴

游戏内图鉴借用原版进度界面。beta 2.5.0 的图鉴只保留了「附魔」与「遗物」两个分页；旧的食物、魔法、道具、天赋图鉴在本版本都不显示。

## 分页

| 分页 | 标题图标 | 说明 | 条目 |
|---|---|---|---|
| 附魔 | 附魔书 | 这里是附魔图鉴 | 只有分页本身，没有子条目 |
| 遗物 | 恶魂之泪 | 这里是遗物图鉴 | 只有分页本身，没有子条目 |

- 两个分页都已没有食物、魔法、道具、天赋等旧内容。
- 道具、天赋的条目文件仍留在数据包中，但根条目被移除或改名，游戏里无法进入；不要把它们当作当前可查的图鉴内容。
- 当前界面里没有可查看的武器、道具或食物资料，相关内容只能参考本 Wiki 的其他页面。

```dev
- 图鉴以进度界面实现，命名空间为 `guide`。
- 当前有效的根条目只有 `guide:enchantment/start` 与 `guide:remains/start`；二者都使用 `minecraft:inventory_changed` 触发器，没有子节点。
- `guide:prop/start` 已删除，`prop/` 下的 75 个条目文件（含等级与分类节点）失去父节点，不会出现在界面中。
- `guide:food/start.json`、`guide:magic/start.json`、`guide:formula/start.json`、`guide:talent/start.json` 均被改名为 `.json111`，游戏不会加载。`guide:talent/1.json` 至 `21.json` 仍在，但没有可用根条目。
```

```dev
文件位置：

- `datapacks/manosaba/data/guide/advancement/`
```
