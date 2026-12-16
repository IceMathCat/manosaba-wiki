#!/usr/bin/env python3
"""生成道具大全与单件道具页。

用法：python wiki/tools/gen_props_items.py
读取道具页（含新增的 pack-xlan / pack-wyy / food，若存在）的汇总表与详情段，生成：
  pages/systems/props/index.md
  pages/systems/props/items/<道具名>.md

物资点概率直接读取 by-source.md 的“房间 / 池（普通、稀有）/ 单次概率 / 格数”列，
按新存档的两池模型（同一来源分列同概率槽位）计算；任务奖励概率来自
tools/data/ref_tasks.json（从 1.12 参考 Wiki 提取，按任务名映射）。
"""
import base64
import json
import os
import re
import sys
import urllib.parse
from collections import defaultdict, OrderedDict

try:
    sys.stdout.reconfigure(encoding="utf-8")
except Exception:
    pass

WIKI = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PAGES = os.path.join(WIKI, "pages")
PROPS = os.path.join(PAGES, "systems", "props")
ITEMS = os.path.join(PROPS, "items")
INDEX = os.path.join(PROPS, "index.md")
BY_SOURCE = os.path.join(PROPS, "by-source.md")
REF_TASKS = os.path.join(WIKI, "tools", "data", "ref_tasks.json")
FENCE = chr(96) * 3

SOURCES = [
    ("common.md", "通用道具"),
    ("general.md", "物资池道具"),
    ("pack-tiroaw.md", "Tiroaw"),
    ("pack-skadi.md", "Skadi"),
    ("pack-myc.md", "Myc"),
    ("pack-mtiao.md", "Mtiao"),
    ("pack-songbing.md", "Songbing"),
    ("pack-rain.md", "Rain"),
    ("pack-anan.md", "Anan"),
]
for _fn, _label in (("pack-xlan.md", "Xlan"), ("pack-wyy.md", "Wyy"), ("food.md", "食物")):
    if os.path.isfile(os.path.join(PROPS, _fn)):
        SOURCES.append((_fn, _label))
RARITY = ["灰", "白", "绿", "蓝", "紫", "橙", "红"]
RARITY_NAME = {
    "灰": "厌恶之材", "白": "冗杂之物", "绿": "堪用之品", "蓝": "差可之具",
    "紫": "难遇之珍", "橙": "瑰稀之奇", "红": "传世之作",
}
RARITY_SLUG = {"灰": "gray", "白": "white", "绿": "green", "蓝": "blue",
               "紫": "purple", "橙": "orange", "红": "red"}
SOURCE_SLUG = {"通用道具": "common", "物资池道具": "general", "Tiroaw": "tiroaw",
               "Skadi": "skadi", "Myc": "myc", "Mtiao": "mtiao",
               "Songbing": "songbing", "Rain": "rain", "Anan": "anan",
               "Xlan": "xlan", "Wyy": "wyy", "食物": "food"}
HEADER = ["名称", "稀有度", "效果摘要"]
LINK = re.compile(r"^\[((?:[^\[\]]|\[[^\[\]]*\])+)\]\((.+)\)$")
HEAD = re.compile(r"^(#{1,3})\s+(.*?)\s*$")
ACQ = re.compile(r"^\s*[-*]\s*获取途径[：:]\s*(.*)$")
# 仅用于把行内代码先藏起来，避免改写代码里的链接。
INLINE_CODE = re.compile(chr(96) + "[^" + chr(96) + "]*" + chr(96))

# 木桶名与条目名不同时的对应；反向也会尝试。
ALIAS = {
    "空传送锚": "传送锚",
    "蒲公英": "稀疏的蒲公英",
    "弩箭": "弩箭（13 药）",
    "电棍": "电棍（关）",
    "仪礼剑": "仪礼剑（未激活）",
    "蕴含魔法的镜子碎片": "蕴含魔法的镜子碎片（抵消致命伤害）",
    "魔力电浆炸药": "魔力电浆炸药（未拔引线）",
}
REVERSE_ALIAS = {}
for _k, _v in ALIAS.items():
    REVERSE_ALIAS.setdefault(_v, _k)

# beta2.5.0 同名道具逐项核对后的合并表。
# 键是被合并的 (来源显示名, 条目名)，值是保留的 (来源显示名, 条目名)。
# 仅合并底物、模型、稀有度、耐久、效果与触发条件相同、差别只在说明文字或展示的项目；
# 数值/效果/组件确有区别的同名变体不在此表，仍各自成页。
MERGED_INTO = {
    ("物资池道具", "扫帚头"): ("通用道具", "扫帚头"),
    ("物资池道具", "扫帚棍"): ("通用道具", "扫帚棍"),
    ("物资池道具", "灯笼"): ("通用道具", "灯笼"),
    ("物资池道具", "橘雪梨"): ("Tiroaw", "橘雪梨"),
    ("物资池道具", "针线包"): ("Tiroaw", "针线包"),
    ("物资池道具", "地雷"): ("通用道具", "地雷"),
    ("物资池道具", "坏掉的雨伞"): ("Tiroaw", "坏掉的雨伞"),
    ("物资池道具", "巫毒娃娃"): ("通用道具", "巫毒娃娃"),
    ("物资池道具", "水晶吊坠"): ("通用道具", "水晶吊坠"),
    ("物资池道具", "稻草人"): ("Tiroaw", "稻草人"),
    ("物资池道具", "绳索"): ("通用道具", "绳索"),
    ("物资池道具", "镜子"): ("通用道具", "镜子"),
    ("物资池道具", "假人"): ("Tiroaw", "假人"),
    ("物资池道具", "塔罗牌"): ("通用道具", "塔罗牌"),
    ("物资池道具", "死亡警报指南针"): ("通用道具", "死亡警报指南针"),
    ("物资池道具", "水晶球"): ("通用道具", "水晶球"),
    ("物资池道具", "肖像玩偶"): ("通用道具", "肖像玩偶"),
    ("物资池道具", "死亡笔记"): ("通用道具", "死亡笔记"),
    ("物资池道具", "气泡水"): ("通用道具", "气泡水"),
    ("Mtiao", "螺纹钢"): ("Skadi", "螺纹钢"),
}

# 合并页上给读者的说明；必须覆盖 MERGED_INTO 的每个目标。
MERGE_NOTES = {
    ("通用道具", "扫帚头"): (
        "beta2.5.0 中，物资点发放的同名简版与本页记录是同一件道具：底物、模型、稀有度、堆叠上限、耐久、消耗效果与触发条件相同，仅游戏内说明文字和获取提示不同。为避免同名条目被误认为两种道具，已合并至本页，下方获取途径统一列出全部来源。"
    ),
    ("通用道具", "扫帚棍"): (
        "beta2.5.0 中，物资点发放的同名简版与本页记录是同一件道具：底物、模型、击退 I、耐久 30 与武器伤害均相同，仅游戏内说明文字和获取提示不同。已合并至本页，下方获取途径统一列出全部来源。"
    ),
    ("通用道具", "灯笼"): (
        "beta2.5.0 中，物资点发放的同名简版与本页记录是同一件道具：底物、模型、耐久 90、使用耗时 0.2 s、冷却 1 s 及点亮后换成「点亮的灯笼」的效果相同，仅游戏内说明文字和获取提示不同。已合并至本页。"
    ),
    ("Tiroaw", "橘雪梨"): (
        "beta2.5.0 中，物资点发放的同名简版与本页记录是同一件道具：底物、模型、稀有度、堆叠上限、耐久、消耗效果与触发条件相同，仅游戏内说明文字和获取提示不同。为避免同名条目被误认为两种道具，已合并至本页，下方获取途径统一列出全部来源。"
    ),
    ("Tiroaw", "针线包"): (
        "beta2.5.0 中，物资点发放的同名简版与本页记录是同一件道具：都是线这同一底物与同一模型、最大堆叠 1，没有使用函数，并同样按线参与假人与雨伞的合成；仅游戏内说明文字不同。已合并至本页。"
    ),
    ("通用道具", "地雷"): (
        "beta2.5.0 中，物资点发放的同名简版与本页记录是同一件道具：底物、模型、稀有度、堆叠上限、耐久、消耗效果与触发条件相同，仅游戏内说明文字和获取提示不同。为避免同名条目被误认为两种道具，已合并至本页，下方获取途径统一列出全部来源。"
    ),
    ("Tiroaw", "坏掉的雨伞"): (
        "物资点发放的同名条目也与本页的初始损坏状态同属一条修伞链：两者都是损坏的蜡涂铜门，可直接用木棍按同一配方修成下一状态，再用线修复成雨伞。物资点掉落物不带额外的可调查线索标记，只影响它作为掉落物时的可选调查处理，不影响持有、修伞或合成，故合并在本页一并说明。"
    ),
    ("通用道具", "巫毒娃娃"): (
        "beta2.5.0 中，物资点发放的同名简版与本页记录是同一件道具：底物、模型、稀有度、堆叠上限、耐久、消耗效果与触发条件相同，仅游戏内说明文字和获取提示不同。为避免同名条目被误认为两种道具，已合并至本页，下方获取途径统一列出全部来源。"
    ),
    ("通用道具", "水晶吊坠"): (
        "beta2.5.0 中，物资点发放的同名简版与本页记录是同一件道具：底物、模型、稀有度、堆叠上限、耐久、消耗效果与触发条件相同，仅游戏内说明文字和获取提示不同。为避免同名条目被误认为两种道具，已合并至本页，下方获取途径统一列出全部来源。"
    ),
    ("Tiroaw", "稻草人"): (
        "beta2.5.0 中，物资点发放的同名简版与本页记录是同一件道具：底物、模型、稀有度、堆叠上限、耐久、消耗效果与触发条件相同，仅游戏内说明文字和获取提示不同。为避免同名条目被误认为两种道具，已合并至本页，下方获取途径统一列出全部来源。"
    ),
    ("通用道具", "绳索"): (
        "物资点发放的同名简版与本页记录使用同一底物、模型、耐久 8 与绞索效果；差别只在名称颜色（物资池初发为暗紫、常规为蓝）及说明文字，重给后也恢复常规蓝色。属于外观文字差异，已合并至本页，下方获取途径统一列出。"
    ),
    ("通用道具", "镜子"): (
        "beta2.5.0 中，物资点发放的同名简版与本页记录是同一件道具：底物、模型、稀有度、堆叠上限、耐久、消耗效果与触发条件相同，仅游戏内说明文字和获取提示不同。为避免同名条目被误认为两种道具，已合并至本页，下方获取途径统一列出全部来源。"
    ),
    ("Tiroaw", "假人"): (
        "beta2.5.0 中，物资点发放的同名简版与本页记录是同一件道具：底物、模型、稀有度、堆叠上限、耐久、消耗效果与触发条件相同，仅游戏内说明文字和获取提示不同。为避免同名条目被误认为两种道具，已合并至本页，下方获取途径统一列出全部来源。"
    ),
    ("通用道具", "塔罗牌"): (
        "beta2.5.0 中，物资点发放的同名简版与本页记录是同一件道具：底物、模型、稀有度、堆叠上限、耐久、消耗效果与触发条件相同，仅游戏内说明文字和获取提示不同。为避免同名条目被误认为两种道具，已合并至本页，下方获取途径统一列出全部来源。"
    ),
    ("通用道具", "死亡警报指南针"): (
        "物资点发放的同名简版名称颜色为金色、常规版为蓝色，说明文字也不同；两者都是同一底物、模型、耐久 1 的指南针，死亡检测按模型匹配、效果相同，重发还会转成常规蓝色。颜色只是外观文字，已合并至本页。"
    ),
    ("通用道具", "水晶球"): (
        "beta2.5.0 中，物资点发放的同名简版与本页记录是同一件道具：底物、模型、稀有度、堆叠上限、耐久、消耗效果与触发条件相同，仅游戏内说明文字和获取提示不同。为避免同名条目被误认为两种道具，已合并至本页，下方获取途径统一列出全部来源。"
    ),
    ("通用道具", "肖像玩偶"): (
        "beta2.5.0 中，物资点发放的同名简版与本页记录是同一件道具：底物、模型、稀有度、堆叠上限、耐久、消耗效果与触发条件相同，仅游戏内说明文字和获取提示不同。为避免同名条目被误认为两种道具，已合并至本页，下方获取途径统一列出全部来源。"
    ),
    ("通用道具", "死亡笔记"): (
        "物资点版没有通用版的独特物品名称标记，说明文字也不同；两者按同一名称、颜色与模型触发，处死效果和清理逻辑相同。该标记差异不改变道具用法，已合并至本页（通用版保留原标记定义）。"
    ),
    ("通用道具", "气泡水"): (
        "beta2.5.0 中，物资点发放的同名简版与本页记录是同一件道具：底物、模型、稀有度、堆叠上限、耐久、消耗效果与触发条件相同，仅游戏内说明文字和获取提示不同。为避免同名条目被误认为两种道具，已合并至本页，下方获取途径统一列出全部来源。"
    ),
    ("Skadi", "螺纹钢"): (
        "beta2.5.0 中，Mtiao 的螺纹钢配方产物与 Skadi 的橙色「螺纹钢」逐项相同：铜剑底物、相同模型、沉重 X、耐久 12 与全部属性一致。旧版高伤害的 Mtiao 紫色条目及旧给予函数已不存在，因此合并为这一件橙色道具；下方获取途径为四材料合成。"
    ),
}


def split_row(line):
    s = line.strip()
    if s.startswith("|"):
        s = s[1:]
    if s.endswith("|"):
        s = s[:-1]
    return [c.strip() for c in re.split(r"(?<!\\)\|", s)]


def trim(lines):
    while lines and not lines[0].strip():
        lines.pop(0)
    while lines and not lines[-1].strip():
        lines.pop()
    return lines


def strip_link(cell):
    cell = cell.strip()
    m = LINK.match(cell)
    return m.group(1).strip() if m else cell


def base_name(name):
    name = name.strip()
    while True:
        new = re.sub(r"[（(][^（）()]*[）)]\s*$", "", name).strip()
        if not new or new == name:
            break
        name = new
    return name


def norm_text(s):
    for ch in ("\u200c", "\u200b", "\ufeff"):
        s = s.replace(ch, "")
    return s.strip()


def task_name(label):
    m = re.search(r"「([^」]+)」", label)
    return m.group(1) if m else label


def clean_heading(s):
    s = re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", s)
    return s.replace(chr(96), "").replace("*", "").strip()


def read_summary(path, rel_source, label, order):
    lines = open(path, encoding="utf-8").read().split("\n")
    start = None
    for i, line in enumerate(lines):
        if line.startswith("|") and split_row(line) == HEADER:
            start = i
            break
    if start is None:
        raise SystemExit("找不到汇总表：" + path)
    rows = []
    j = start + 2
    while j < len(lines) and lines[j].strip() and "|" in lines[j]:
        cells = split_row(lines[j])
        if len(cells) != 3:
            raise SystemExit("%s 第 %d 行列数不是 3" % (path, j + 1))
        title, rarity, summary = cells
        m = LINK.match(title)
        if m:
            name, href = m.group(1).strip(), m.group(2).strip()
        else:
            name, href = title.strip(), "#" + title.strip()
        if href.startswith("#"):
            anchor = urllib.parse.unquote(href[1:])
        else:
            anchor = urllib.parse.unquote(href)
        rows.append({
            "order": order, "name": name, "anchor": anchor, "rarity": rarity,
            "summary": summary, "src": rel_source, "file": os.path.basename(path),
            "label": label,
        })
        j += 1
    return rows


def read_sections(path):
    lines = open(path, encoding="utf-8").read().split("\n")
    out = OrderedDict()
    cur = None
    buf = []
    for line in lines:
        m = HEAD.match(line)
        if m:
            level = len(m.group(1))
            if level <= 3:
                if cur is not None:
                    out[cur] = trim(buf)
                if level == 3:
                    cur = clean_heading(m.group(2))
                    buf = []
                else:
                    cur = None
                    buf = []
                continue
        if cur is not None:
            buf.append(line.rstrip())
    if cur is not None:
        out[cur] = trim(buf)
    return out


def extract_acq(body):
    out = []
    acq = ""
    i = 0
    while i < len(body):
        m = ACQ.match(body[i])
        if m and not acq:
            acq = m.group(1).strip()
            i += 1
            while i < len(body) and body[i].startswith((" ", "\t")) and not body[i].lstrip().startswith(("-", "*")):
                acq += body[i].strip()
                i += 1
            continue
        out.append(body[i])
        i += 1
    return trim(out), acq


def parse_supply():
    rows = []
    in_supply = False
    for line in open(BY_SOURCE, encoding="utf-8"):
        line = line.rstrip("\n")
        if line.startswith("## 物资点"):
            in_supply = True
            continue
        if in_supply and line.startswith("## "):
            break
        if not in_supply or not line.startswith("|"):
            continue
        cells = split_row(line)
        if len(cells) != 7 or cells[0] in ("房间", "---"):
            continue
        room, pool, item, rarity, p_text, count_text, note = cells
        name = strip_link(item)
        repl = ("被搜走后该格换成" in note and "唯一" not in note)
        cnt = 1
        m = re.match(r"^[×x](\d+)$", count_text)
        if m:
            cnt = int(m.group(1))
        elif count_text.isdigit():
            cnt = int(count_text)
        if repl:
            p = None
        else:
            m = re.match(r"^(\d+(?:\.\d+)?)%$", p_text)
            if not m:
                raise SystemExit("by-source.md 物资点概率列无法解析：%s" % p_text)
            p = float(m.group(1))
        rows.append({"room": room, "pool": pool, "name": name, "p": p, "count": cnt,
                     "note": note, "replacement": repl})
    if not rows:
        raise SystemExit("by-source.md 里没有读到新格式的物资点表（应为 7 列：房间、池、道具、"
                         "稀有度、单次概率、格数、备注）；请先用新版 gen_props_by_source.py 生成。")
    by_name = defaultdict(list)
    for r in rows:
        by_name[r["name"]].append(r)
    return by_name


def parse_task_table():
    labels = []
    by_item = defaultdict(list)
    in_task = False
    for line in open(BY_SOURCE, encoding="utf-8"):
        line = line.rstrip("\n")
        if line.startswith("## 任务奖励"):
            in_task = True
            continue
        if in_task and line.startswith("## "):
            break
        if not in_task or not line.startswith("|"):
            continue
        cells = split_row(line)
        if len(cells) != 8 or cells[0] in ("任务", "---"):
            continue
        task, item, rarity, prep, accom, witch, killer, note = cells
        if task not in labels:
            labels.append(task)
        name = strip_link(item)
        if name.startswith("（"):
            continue
        marks = {}
        for role, mark in (("预备魔女", prep), ("共犯", accom), ("魔女", witch), ("杀意魔女", killer)):
            if mark:
                marks[role] = mark
        by_item[name].append({"task": task, "marks": marks, "note": note})
    return labels, by_item


def load_ref():
    with open(REF_TASKS, encoding="utf-8") as f:
        return json.load(f)


def candidates(name, anchor):
    out = []
    for s in (name, anchor, base_name(name), base_name(anchor)):
        if s and s not in out:
            out.append(s)
    for s in list(out):
        if s in ALIAS and ALIAS[s] not in out:
            out.append(ALIAS[s])
        if s in REVERSE_ALIAS and REVERSE_ALIAS[s] not in out:
            out.append(REVERSE_ALIAS[s])
    if "蒲公英" in name and "蒲公英" not in out:
        out.append("蒲公英")
    return out


def find_supply(item, supply_by_name):
    for c in candidates(item["name"], item["anchor"]):
        if c in supply_by_name:
            return supply_by_name[c]
    return []


def find_ref_tasks(item, ref):
    for c in candidates(item["name"], item["anchor"]):
        if c in ref:
            return ref[c]
    return []


def find_task_table(item, task_by_item):
    for c in candidates(item["name"], item["anchor"]):
        if c in task_by_item:
            return task_by_item[c]
    return []


def map_task_parts(s, labels):
    s = norm_text(s)
    parts = [p.strip() for p in re.split(r"[、；;]", s) if p.strip()]
    out = []
    for p in parts:
        exact = [l for l in labels if task_name(l) == p or l == p]
        if exact:
            out.append(exact[0])
            continue
        hits = [l for l in labels if p in l]
        if hits:
            out.append(max(hits, key=len))
        else:
            out.append(p)
    return out


LEGACY_MARKERS = ("旧版", "旧页", "已停用", "已移除")
NEGATIVE_MARKERS = ("没有查到", "没有发放", "没有正常获取", "无发放", "未查到",
                    "没有获得", "找不到", "都没有", "不在本快照", "当前拿不到",
                    "没有任何", "没有正常获取途径")
TALENT_LEGACY = "旧版天赋（2.5.0 已移除）"


def active_acquisition_text(text):
    """去掉“旧版/已移除…”的说明句，避免旧配方、旧天赋把当前来源染成有效。"""
    return "".join(p for p in re.split(r"(?<=。)", text) if not any(k in p for k in LEGACY_MARKERS))


def by_source_task_rows(item, task_by_item, ref, labels):
    """按 by-source 的实抽任务表列任务；旧 1.12 概率只按任务名匹配附加。"""
    out = []
    trows = find_task_table(item, task_by_item)
    if not trows:
        return out
    ref_map = defaultdict(list)
    for r in find_ref_tasks(item, ref):
        for l in map_task_parts(r.get("task", ""), labels):
            ref_map[l].append(r)
    for t in trows:
        label = t["task"]
        marks = t.get("marks") or {}
        note = "；".join("%s %s" % (k, v) for k, v in marks.items())
        if note:
            note = "身份：" + note
        if t.get("note") and t["note"] != "—":
            note = (note + "；" + t["note"]) if note else t["note"]
        rr = ref_map.get(label) or []
        if rr:
            for r in rr:
                rnote = "身份：" + r.get("role", "")
                if r.get("where"):
                    rnote += "；奖励桶：" + r["where"]
                if t.get("note") and t["note"] != "—":
                    rnote += "；" + t["note"]
                out.append({"source": "任务奖励", "detail": label,
                            "p": r.get("p"), "count": r.get("count"),
                            "total": (r.get("p") or 0) * (r.get("count") or 1),
                            "note": rnote})
        else:
            out.append({"source": "任务奖励", "detail": label, "p": None,
                        "count": None, "total": None, "note": note or "—"})
    return out


def build_rows(item, supply_by_name, task_by_item, labels, ref):
    text = item["acq"]
    name = item["name"]
    # pack-myc/mtiao/tiroaw 的部分条目正文不再逐项抄录获取途径，只指向
    # by-source；新条目的获取途径也可能暂未写进正文。这两种情况都以
    # 本次从存档实抽来的物资点/任务表为准，旧 1.12 任务表只补概率。
    generic = (not text.strip()) or ("来源与概率" in text and "by-source.md" in text)
    if generic:
        rows = []
        for r in find_supply(item, supply_by_name):
            detail = r["room"] + "·" + r["pool"]
            if r["replacement"]:
                rows.append({"source": "替补", "detail": detail, "p": None,
                             "count": 1, "total": None, "note": r["note"]})
            else:
                rows.append({"source": "物资点", "detail": detail, "p": r["p"],
                             "count": r["count"],
                             "total": (r["p"] * r["count"]) if r["p"] is not None else None,
                             "note": r["note"] or "—"})
        rows.extend(by_source_task_rows(item, task_by_item, ref, labels))
        flags = {"supply": any(r["source"] == "物资点" for r in rows),
                 "task": any(r["source"] == "任务奖励" for r in rows),
                 "craft": False, "talent": False, "weapon": False, "minigame": False,
                 "unlock": False, "replacement": False, "none": not rows,
                 "variant_none": False}
        if not rows:
            rows.append({"source": "无", "detail": "未记录发放途径", "p": None,
                         "count": None, "total": None, "note": "—"})
        return rows, flags
    active = active_acquisition_text(text)
    variant_none = (name + "没有查到" in active) or ("「" + name + "」没有查到" in active)
    flags = {
        "supply": (not variant_none) and ("物资点" in active or "物资池" in active),
        "task": (not variant_none) and ("任务奖励" in active),
        "craft": "合成" in active or "配方" in active,
        "talent": "天赋" in active,
        "weapon": "武器点" in active or "武器点数" in active,
        "minigame": "小游戏" in active or "画中世界" in active,
        "unlock": "任务系统解锁" in active,
        "replacement": "替补" in active,
        "none": any(k in active for k in NEGATIVE_MARKERS),
        "variant_none": variant_none,
    }
    rows = []
    # 物资点/任务奖励以本次存档的 by-source 实表为准，不依赖正文是否点了“物资点/任务奖励”。
    # 这样正文只写了任务（但实表同时有物资点）的条目也能补全；同名变体（variant_none）除外。
    if not variant_none:
        srows = find_supply(item, supply_by_name)
        for r in srows:
            detail = r["room"] + "·" + r["pool"]
            if r["replacement"]:
                rows.append({"source": "替补", "detail": detail, "p": None,
                             "count": 1, "total": None, "note": r["note"]})
            else:
                rows.append({"source": "物资点", "detail": detail, "p": r["p"],
                             "count": r["count"],
                             "total": (r["p"] * r["count"]) if r["p"] is not None else None,
                             "note": r["note"] or "—"})
    if not variant_none:
        # 任务成员以本次存档实抽的 by-source 任务表为准；1.12 的旧概率只按
        # 相同任务名附加，旧表里多出来的任务不再写进新道具页。
        rows.extend(by_source_task_rows(item, task_by_item, ref, labels))
    for key, label, detail in (
        ("craft", "合成", "[合成表](../recipes.md)"),
        ("talent", TALENT_LEGACY, "旧版天赋发放（2.5.0 已移除）"),
        ("weapon", "武器点位", "[武器点位](../../weapons.md)"),
        ("minigame", "小游戏", "—"),
        ("unlock", "任务系统", "任务系统解锁"),
        ("replacement", "替补", "替补物"),
    ):
        if flags[key]:
            rows.append({"source": label, "detail": detail, "p": None,
                         "count": 1, "total": None, "note": text})
    if not rows:
        if (flags["variant_none"] or flags["none"] or flags["supply"] or flags["task"]
                or not active.strip()):
            rows.append({"source": "无", "detail": "当前地图没有查到发放途径",
                         "p": None, "count": None, "total": None, "note": text or "—"})
        elif active:
            rows.append({"source": "其他", "detail": "—", "p": None,
                         "count": 1, "total": None, "note": active})
        else:
            rows.append({"source": "无", "detail": "未记录发放途径",
                         "p": None, "count": None, "total": None, "note": "—"})
    return rows, flags


def summary_of_rows(rows):
    order = ["物资点", "任务奖励", "合成", "天赋", TALENT_LEGACY, "武器点位", "小游戏", "任务系统", "替补", "其他", "无"]
    seen = []
    for r in rows:
        if r["source"] not in seen:
            seen.append(r["source"])
    seen.sort(key=lambda s: order.index(s) if s in order else 99)
    return "、".join(seen) if seen else "—"


def fmt_p(p):
    if p is None:
        return "—"
    s = ("%.2f" % p).rstrip("0").rstrip(".")
    return s + "%"


def md_cell(s):
    return str(s).replace("|", "\\|").replace("\n", " ")


def render_table(rows):
    out = ["| 来源 | 详情 | 单次概率 | 数量 | 合计概率 | 备注 |",
           "|---|---|---|---|---|---|"]
    for r in rows:
        count = "—" if r["count"] in (None, "") else ("1" if r["count"] == 1 else "×%s" % r["count"])
        out.append("| %s | %s | %s | %s | %s | %s |" % (
            md_cell(r["source"]), md_cell(r["detail"]), fmt_p(r["p"]),
            count, fmt_p(r["total"]), md_cell(r["note"] or "—")))
    return out


def iter_links(s):
    """逐个给出字符串里的 Markdown 链接：起止位置、label、href。"""
    i = 0
    n = len(s)
    while i < n:
        if s[i] != "[":
            i += 1
            continue
        depth = 0
        j = i
        while j < n:
            if s[j] == "[":
                depth += 1
            elif s[j] == "]":
                depth -= 1
                if depth == 0:
                    break
            j += 1
        if j >= n or j + 1 >= n or s[j + 1] != "(":
            i += 1
            continue
        k = j + 1
        depth = 0
        m = k
        while m < n:
            if s[m] == "(":
                depth += 1
            elif s[m] == ")":
                depth -= 1
                if depth == 0:
                    break
            m += 1
        if m >= n:
            i += 1
            continue
        yield i, m + 1, s[i + 1:j], s[k + 1:m]
        i = m + 1


def replace_links(s, fn):
    out = []
    last = 0
    for start, end, label, href in iter_links(s):
        out.append(s[last:start])
        out.append(fn(label, href))
        last = end
    out.append(s[last:])
    return "".join(out)


def rewrite_href(href, src_rel, anchor_slug):
    if re.match(r"^[a-zA-Z][a-zA-Z0-9+.-]*:", href) or href.startswith("//"):
        return href
    if href.startswith("#"):
        anchor = urllib.parse.unquote(href[1:])
        slug = anchor_slug.get((src_rel, anchor))
        if slug:
            return "./" + md_dest(slug + ".md")
        return "../" + os.path.basename(src_rel) + "#" + urllib.parse.quote(anchor, safe="")
    path, sep, frag = href.partition("#")
    path = urllib.parse.unquote(path)
    if not path:
        return href
    target = os.path.normpath(os.path.join(os.path.dirname(src_rel), path)).replace(os.sep, "/")
    if sep:
        anchor = urllib.parse.unquote(frag)
        slug = anchor_slug.get((target, anchor))
        if slug:
            return "./" + md_dest(slug + ".md")
    rel = os.path.relpath(target, "systems/props/items").replace(os.sep, "/")
    rel = md_dest(rel)
    if sep:
        rel += "#" + urllib.parse.quote(urllib.parse.unquote(frag), safe="")
    return rel


def rewrite_links(lines, src_rel, anchor_slug):
    out = []
    fence = False
    for line in lines:
        if line.lstrip().startswith(FENCE):
            fence = not fence
            out.append(line)
            continue
        if fence:
            out.append(line)
            continue
        codes = []

        def stash(m):
            codes.append(m.group(0))
            return "\x00%d\x00" % (len(codes) - 1)

        s = INLINE_CODE.sub(stash, line)

        def repl(label, href):
            return "[%s](%s)" % (label, rewrite_href(href, src_rel, anchor_slug))

        s = replace_links(s, repl)
        for i, c in enumerate(codes):
            s = s.replace("\x00%d\x00" % i, c)
        out.append(s)
    return out


# 自动链接：单件道具页正文里提到的其他道具名，变成指向该道具页的链接。
# 同名变体的目标优先级：同来源包、通用道具、各道具包（SOURCES 顺序）、物资池道具。
LINK_PRIORITY = (["通用道具"]
                 + [label for _, label in SOURCES if label not in ("通用道具", "物资池道具")]
                 + ["物资池道具"])


def link_index(items):
    """道具名 -> 候选条目列表。"""
    idx = defaultdict(list)
    for it in items:
        idx[it["name"]].append(it)
    return idx


def name_pattern(index):
    """长名优先的道具名正则，避免「绘卷」抢走「展开的绘卷」。"""
    names = sorted(index, key=lambda s: (-len(s), s))
    return re.compile("|".join(re.escape(n) for n in names))


def pick_target(name, item, index):
    cands = index[name]
    for c in cands:
        if c["label"] == item["label"]:
            return c["slug"]
    for label in LINK_PRIORITY:
        for c in cands:
            if c["label"] == label:
                return c["slug"]
    return cands[0]["slug"]


def ascii_word(ch):
    return ch.isascii() and (ch.isalnum() or ch == "_")


def autolink_line(s, item, index, pattern):
    """把一行里的其他道具名换成链接，跳过行内代码、已有链接与本页自身名称。"""
    spans = [m.span() for m in INLINE_CODE.finditer(s)]
    spans += [(start, end) for start, end, _, _ in iter_links(s)]
    out = []
    last = 0
    added = 0
    for m in pattern.finditer(s):
        start, end = m.span()
        name = m.group(0)
        if name == item["name"]:
            continue
        # 单字道具名（书、草、蛋）会命中「图书馆」「草莓」等普通词，宁可不链。
        if len(name) < 2:
            continue
        if any(a <= start < b for a, b in spans):
            continue
        if start > 0 and ascii_word(s[start - 1]) and ascii_word(name[0]):
            continue
        if end < len(s) and ascii_word(s[end]) and ascii_word(name[-1]):
            continue
        out.append(s[last:start])
        out.append("[%s](./%s)" % (name, md_dest(pick_target(name, item, index) + ".md")))
        last = end
        added += 1
    out.append(s[last:])
    return "".join(out), added


def autolink_lines(lines, item, index, pattern):
    """逐行自动链接，围栏块（含 dev 备注）原样跳过。"""
    out = []
    added = 0
    fence = False
    for line in lines:
        if line.lstrip().startswith(FENCE):
            fence = not fence
            out.append(line)
            continue
        if fence:
            out.append(line)
            continue
        line, n = autolink_line(line, item, index, pattern)
        added += n
        out.append(line)
    return out, added


def source_slug(label):
    slug = SOURCE_SLUG.get(label)
    if slug:
        return slug
    slug = re.sub(r"[^a-z0-9]+", "-", label.lower()).strip("-")
    return slug or "source"


def name_slug(name):
    if name.isascii():
        slug = re.sub(r"[^a-z0-9]+", "-", name.lower()).strip("-")
        if slug:
            return slug
    slug = re.sub(r'[<>:"/\\|?*\x00-\x1f]', "-", name)
    slug = slug.replace(" ", "-")
    slug = re.sub(r"-{2,}", "-", slug).strip(" .-")
    return slug or "item"


def md_dest(path):
    """Markdown 链接目的地编码：文件名里的 ASCII 括号会让解析器提前截断。"""
    return urllib.parse.quote(path, safe="/")


def main():
    items = []
    sections = {}
    for order, (fn, label) in enumerate(SOURCES):
        path = os.path.join(PROPS, fn)
        rel = "systems/props/" + fn
        items.extend(read_summary(path, rel, label, order))
        sections[rel] = read_sections(path)

    # 同名合并：仅移除经过逐项核对、确属同一道具的重复记录；吸收行的获取信息由
    # 同名 canonical 条目继续从 by-source 与页面正文读取，不丢失来源。
    by_key = {(it["label"], it["name"]): it for it in items}
    for (src_label, src_name), target in MERGED_INTO.items():
        dst = by_key.get(target)
        if dst is None:
            raise SystemExit("合并目标不存在：%r -> %r" % ((src_label, src_name), target))
        dst.setdefault("merged_from", []).append((src_label, src_name))
    # 源页面里已删除的重复行不会再读入；若日后源页面残留同名副本，这里也一并吸收。
    for it in list(items):
        if (it["label"], it["name"]) not in MERGED_INTO:
            continue
        items.remove(it)

    supply_by_name = parse_supply()
    task_labels, task_by_item = parse_task_table()
    ref = load_ref()

    counts = defaultdict(int)
    for it in items:
        counts[it["name"]] += 1
    used = {}
    for it in items:
        body = sections.get(it["src"], {}).get(it["anchor"])
        if body is None:
            body = [it["summary"]]
        body_main, acq = extract_acq(body)
        it["acq"] = acq
        it["body_main"] = body_main
        base = name_slug(it["name"])
        if counts[it["name"]] > 1:
            if it["name"].isascii():
                base += "-" + source_slug(it["label"])
            else:
                base += "-" + it["label"]
        slug = base
        if slug.casefold() in used:
            slug += "-" + RARITY_SLUG.get(it["rarity"], "x")
        serial = 2
        candidate = slug
        while slug.casefold() in used:
            slug = candidate + "-" + str(serial)
            serial += 1
        used[slug.casefold()] = True
        it["slug"] = slug

    anchor_slug = {}
    for it in items:
        anchor_slug.setdefault((it["src"], it["anchor"]), it["slug"])

    index = link_index(items)
    pattern = name_pattern(index)
    linked = 0

    for it in items:
        rows, flags = build_rows(it, supply_by_name, task_by_item, task_labels, ref)
        for row in rows:
            row["note"] = "\n".join(rewrite_links(row["note"].split("\n"), it["src"], anchor_slug))
            if row["source"] == "其他":
                row["detail"] = "\n".join(rewrite_links(row["detail"].split("\n"), it["src"], anchor_slug))
            note, n = autolink_lines(row["note"].split("\n"), it, index, pattern)
            row["note"] = "\n".join(note)
            linked += n
            if row["source"] == "其他":
                detail, n = autolink_lines(row["detail"].split("\n"), it, index, pattern)
                row["detail"] = "\n".join(detail)
                linked += n
        it["rows"] = rows
        it["acq_summary"] = summary_of_rows(rows)

    os.makedirs(ITEMS, exist_ok=True)

    missing = 0
    no_acq = 0
    for it in items:
        main_lines = rewrite_links(it["body_main"], it["src"], anchor_slug)
        main_lines, n = autolink_lines(main_lines, it, index, pattern)
        linked += n
        dev = []
        cut = None
        for i, line in enumerate(main_lines):
            if line.strip().startswith(FENCE + "dev"):
                cut = i
                break
        if cut is not None:
            dev = main_lines[cut:]
            main_lines = main_lines[:cut]
        main_lines = trim(main_lines)
        acq_lines, n = autolink_lines(rewrite_links(it["acq"].split("\n"), it["src"], anchor_slug),
                                      it, index, pattern)
        linked += n
        acq = "\n".join(acq_lines)
        out = ["# " + it["name"], ""]
        out.append("**稀有度：** %s · %s　**来源：** [%s](../%s#%s)" % (
            it["rarity"], RARITY_NAME.get(it["rarity"], it["rarity"]), it["label"],
            it["file"], urllib.parse.quote(it["anchor"], safe="")))
        out += ["", "[← 返回道具大全](../index.md)", ""]
        out += main_lines
        if it.get("merged_from"):
            note = MERGE_NOTES.get((it["label"], it["name"]))
            if not note:
                raise SystemExit("缺少合并说明：%s / %s" % (it["label"], it["name"]))
            out += ["", "## 同名道具合并说明", "", note]
        out += ["", "## 获取途径", ""]
        if acq:
            out += ["当前页面记录：" + acq, ""]
        out += render_table(it["rows"])
        out += ["", "单次概率：物资点指一次抽取命中该组一个槽位的概率；每次搜索抽 2–4 件（万圣惊魂夜 6–8 件），每件独立选择普通池（84%）或稀有池（16%）。任务奖励指该任务奖励桶的一次槽位抽取。数量指同一来源里同概率的槽位数或奖励槽数；合计概率 = 单次概率 × 数量，物资点即一次搜索的期望件数。任务奖励概率来自 1.12 参考数据；物品页只列普通对局的物资点，万圣惊魂夜池见[按获取途径查道具](../by-source.md#万圣惊魂夜物资点)。", ""]
        out += ["按房间/任务反查见[按获取途径查道具](../by-source.md)；任务规则见[任务系统](../../../gameplay/tasks.md)。", ""]
        if dev:
            out += dev + [""]
        out += ["[← 返回道具大全](../index.md)", ""]
        with open(os.path.join(ITEMS, it["slug"] + ".md"), "w", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(out))
        if body is None:
            missing += 1
        if not it["acq"]:
            no_acq += 1

    valid = set(it["slug"] + ".md" for it in items)
    for fn in os.listdir(ITEMS):
        if fn.endswith(".md") and fn not in valid:
            os.remove(os.path.join(ITEMS, fn))

    items.sort(key=lambda it: (RARITY.index(it["rarity"]) if it["rarity"] in RARITY else 99,
                               it["name"], it["order"]))
    out = ["# 道具大全", "",
           "本页可按名称、效果摘要、获取方式或来源包搜索，也可点选下方条件筛选。**同一栏可多选：命中任一选中值即可（或）；不同栏之间需同时满足（且）**。例如在「获取方式」同时选中「物资点」和「任务奖励」，会列出至少能从其中一种途径得到的道具；再选「稀有度」则只保留同时满足该稀有度的结果。搜索框还支持用英文 OR 或竖线符号连接多个可选条件，例如输入「物资点 OR 任务奖励」。点击道具名进入单件页面，查看完整说明、获取概率与实现备注。",
           "",
           "共 %d 条记录，覆盖 %d 个名称。同名条目已按 beta2.5.0 的实际定义逐项核对：%d 条经核对属于同一道具的重复记录（差别仅为说明文字、名称颜色或非功能性标记）已并入对应的正式道具页；仍保留的同名条目是数值、效果或部件确实不同的独立道具。" % (len(items), len(set(it["name"] for it in items)), len(MERGED_INTO)),
           "",
           "<!-- search: 名称,效果摘要,获取方式,来源包 -->",
           "<!-- filter: 稀有度,获取方式,来源包 -->",
           "| 名称 | 稀有度 | 获取方式 | 来源包 | 效果摘要 |",
           "|---|---|---|---|---|"]
    for it in items:
        out.append("| [%s](%s) | %s | %s | %s | %s |" % (
            md_cell(it["name"]), md_dest("items/" + it["slug"] + ".md"), it["rarity"],
            md_cell(it["acq_summary"]), md_cell(it["label"]), md_cell(it["summary"])))
    out += ["", "需要按房间或任务反查时，见[按获取途径查道具](by-source.md)；合成配方见[合成表](recipes.md)。", ""]
    with open(INDEX, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(out))

    total_supply = sum(1 for it in items if any(r["source"] == "物资点" for r in it["rows"]))
    total_task = sum(1 for it in items if any(r["source"] == "任务奖励" for r in it["rows"]))
    print("汇总表 %d 行，唯一名称 %d 个" % (len(items), len(set(it["name"] for it in items))))
    print("生成道具页 %d 个；缺详情段 %d 个；无获取记录 %d 个" % (len(items), missing, no_acq))
    print("有物资点来源 %d 个，有任务奖励来源 %d 个" % (total_supply, total_task))
    print("道具页内链 %d 处" % linked)
    return 0


if __name__ == "__main__":
    sys.exit(main())
