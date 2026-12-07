# 囚庭演定 Wiki

《囚庭演定》Minecraft 地图的 wiki。内容写在 `pages/` 下的 Markdown 里，`build.py` 把它们生成成静态网页。

## 面向谁

总览、玩法、系统、地图四个分区面向玩家，正文只写游戏里的规则、数值和操作。开发分区面向开发者，参考分区里的函数索引、物品索引、已知问题也面向开发者。

玩家向页面里的实现细节（函数名、积分项名、源码路径）收在默认折叠的“实现备注（开发者向）”里。页面顶栏和侧栏会标出“开发者向”。

## 浏览

用浏览器打开 `site/index.html` 即可，不需要服务器。页面有侧栏目录、页内目录和站内搜索。

## 目录

| 路径 | 内容 |
|---|---|
| `pages/` | 页面源文件，Markdown |
| `nav.md` | 侧栏目录的结构与顺序 |
| `STYLE.md` | 写作规范：术语、模板、稀有度对照 |
| `assets/` | 样式表 `style.css` 与前端脚本 `app.js` |
| `build.py` | 静态站点生成器，只用 Python 标准库 |
| `tools/` | 写作时用的脚本：`lint.py` 查格式，`grep.py` 搜数据包源码，`player_lint.py` 查玩家向正文里的源码标识符，`gen_props_items.py` 生成道具大全与每件道具的子页面，`gen_props_by_source.py` 生成按获取途径反查页（读地图存档时用到 `mcworld.py`），`gen_recipe_icons.py` 生成合成表的图标与九宫格底图 |
| `site/` | 生成结果，可以随时删除后重建 |

## 构建

需要 Python 3，不需要安装任何第三方包。

```
python wiki\build.py            # 生成 site/
python wiki\build.py --check    # 只检查链接与导航，不写文件
python wiki\build.py --single   # 另外生成单文件版 site/wiki-single.html
```

生成器会检查三类问题并在终端列出：页面里的站内链接指向不存在的页面、引用了不存在的资源、页面没有出现在 `nav.md` 里。有问题时仍然会生成站点，退出码为 1。

## 维护

1. 在 `pages/` 下新建或修改 `.md` 文件。写作规范见 `STYLE.md`。
2. 新页面要在 `nav.md` 里加一行，否则检查会报错，侧栏里也看不到。自动生成的 `pages/systems/props/items/` 子页面例外，它们由道具大全页链接，不进入侧栏。
3. 运行 `python wiki\build.py`，打开 `site/index.html` 确认。

格式检查：`python wiki\tools\lint.py`（可跟文件或目录）。搜索源码：`python wiki\tools\grep.py '<正则>' [目录] [--max=20]`。

玩家向页面的检查：`python wiki\tools\player_lint.py`（可跟文件或目录）。

`pages/systems/props/index.md`（道具大全）和 `pages/systems/props/items/` 下的单件道具页由 `gen_props_items.py` 从九个道具页的汇总表与详情段生成，不要手改。改完道具页后运行 `python wiki\tools\gen_props_items.py`。子页文件名直接用道具名：中文名保留中文（浏览器访问时会自动 percent-encode），纯 ASCII 名称转成小写短横线英文；重名追加来源后缀，例如 `扫帚头-通用道具.md`，不再使用哈希或 Base64。物资点概率按 `by-source.md` 里各房间/档次的槽位数计算；任务奖励概率读 `tools/data/ref_tasks.json`（从 1.12 参考 Wiki 提取，按任务名映射），地图版本变化后需要核对。

`pages/systems/props/by-source.md`（按获取途径查道具）同样由脚本生成，不要手改。物资点与任务奖励两节直接读地图存档（默认是 wiki 的上一级目录，可用环境变量 `MANOSABA_WORLD` 指定；找不到存档时退回读 `supplies.md` 的物品池表与道具页文字，并在页面顶部注明），其余各节读各道具页的“获取途径”行、汇总表和合成表。运行时会把道具页写的物资点、任务奖励与存档对不上的地方打印出来。改了地图里的物品池或任务木桶后重新运行它。

`pages/systems/props/recipes.md`（合成表）的配方数据写在该页的 `recipes` 块里，由前端按数据渲染九宫格。改了配方或换了资源包后运行 `python wiki\tools\gen_recipe_icons.py`：它读取游戏本体 jar 与地图资源包，需要 Pillow，输出在 `pages/systems/props/img/crafting/`。

页面之间用相对路径链接，写成 `[文字](../目录/页面.md)`。指向还没有写的页面时不要加链接，等页面写好后再补。

## 实现说明

- 每个页面是一个独立 HTML 文件，侧栏目录和搜索索引由脚本加载后生成。侧栏数据在 `assets/nav.js`，搜索索引在 `assets/search-index.js`。
- 搜索索引每页最多收录 16000 个字符的正文，标题和各级小节标题全部收录。函数索引、积分榜、物品索引这类大表格页只有开头部分能被搜到，在页面里用浏览器自带的查找更可靠。
- 生成器支持标题、段落、列表、表格、引用、代码块、行内格式和链接，不支持图片以外的媒体和自定义 HTML。
- 页面里的 ` ```dev ` 代码块渲染成默认折叠的“实现备注（开发者向）”，不进入搜索索引。
- 表格前一行写 `<!-- filter: 列名,列名 -->` 时，表格上方会生成按列筛选的下拉框；写 `<!-- search: 列名,列名 -->` 时还会生成一个按这些列做子串搜索的输入框，两者可以叠用。
- 表格单元格或小节标题只有一个稀有度汉字时，渲染器自动上色，标题会补上游戏内等级名。
- 页内锚点按标题文字生成，链接写成 `[名称](#名称)` 即可，写法与标题一致。
- 侧栏各分区的展开状态记在浏览器的 localStorage 里，下次打开保持不变。
- 单文件版把全部页面、样式和脚本写进一个 HTML 文件，方便单独拷走，体积约等于整个 `site/`。

## 内容来源

页面内容来自数据包源码（`datapacks/manosaba/`）、游戏内文本、既有开发文档和世界存档。无法从这些来源确认的内容在页面里标为“待确认”。

## 体积

当前共 278 个页面：源文件约 1.4 MB，生成的 `site/` 约 3.4 MB，其中搜索索引约 0.9 MB。`site/` 是生成结果，删除后重新构建即可恢复。
