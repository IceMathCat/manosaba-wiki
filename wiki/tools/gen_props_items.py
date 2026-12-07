#!/usr/bin/env python3
"""生成道具大全与单件道具页。

用法：python wiki/tools/gen_props_items.py
读取九个道具页的汇总表与详情段，生成：
  pages/systems/props/index.md
  pages/systems/props/items/<道具名>.md

物资点概率按 by-source.md 的房间/档次槽位数计算；任务奖励概率来自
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
RARITY = ["灰", "白", "绿", "蓝", "紫", "橙", "红"]
RARITY_NAME = {
    "灰": "厌恶之材", "白": "冗杂之物", "绿": "堪用之品", "蓝": "差可之具",
    "紫": "难遇之珍", "橙": "瑰稀之奇", "红": "传世之作",
}
RARITY_SLUG = {"灰": "gray", "白": "white", "绿": "green", "蓝": "blue",
               "紫": "purple", "橙": "orange", "红": "red"}
SOURCE_SLUG = {"通用道具": "common", "物资池道具": "general", "Tiroaw": "tiroaw",
               "Skadi": "skadi", "Myc": "myc", "Mtiao": "mtiao",
               "Songbing": "songbing", "Rain": "rain", "Anan": "anan"}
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
        if len(cells) != 6 or cells[0] in ("房间", "---"):
            continue
        room, tier, item, rarity, slot, note = cells
        name = strip_link(item)
        cnt = 1
        m = re.match(r"^[×x](\d+)$", slot)
        if m:
            cnt = int(m.group(1))
        elif slot.isdigit():
            cnt = int(slot)
        repl = ("被搜走后该格换成" in note and "唯一" not in note)
        rows.append({"room": room, "tier": tier, "name": name, "count": cnt,
                     "note": note, "replacement": repl})
    totals = defaultdict(int)
    for r in rows:
        if not r["replacement"]:
            totals[(r["room"], r["tier"])] += r["count"]
    by_name = defaultdict(list)
    for r in rows:
        if r["replacement"]:
            r["p"] = None
        else:
            total = totals.get((r["room"], r["tier"]), 0)
            # 单格概率；同一道具占多个槽位时，合计概率 = 单格概率 × 槽位数。
            r["p"] = 100.0 / total if total else None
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


def build_rows(item, supply_by_name, task_by_item, labels, ref):
    text = item["acq"]
    name = item["name"]
    variant_none = (name + "没有查到" in text) or ("「" + name + "」没有查到" in text)
    flags = {
        "supply": (not variant_none) and ("物资点" in text or "物资池" in text),
        "task": (not variant_none) and ("任务奖励" in text),
        "craft": "合成" in text or "配方" in text,
        "talent": "天赋" in text,
        "weapon": "武器点" in text or "武器点数" in text,
        "minigame": "小游戏" in text or "画中世界" in text,
        "unlock": "任务系统解锁" in text,
        "replacement": "替补" in text,
        "none": "没有查到" in text or "无发放" in text or "没有发放" in text,
        "variant_none": variant_none,
    }
    rows = []
    if flags["supply"]:
        srows = find_supply(item, supply_by_name)
        for r in srows:
            detail = r["room"] + "·" + r["tier"] + "档"
            if r["replacement"]:
                rows.append({"source": "替补", "detail": detail, "p": None,
                             "count": 1, "total": None, "note": r["note"]})
            else:
                rows.append({"source": "物资点", "detail": detail, "p": r["p"],
                             "count": r["count"],
                             "total": (r["p"] * r["count"]) if r["p"] is not None else None,
                             "note": r["note"] or "—"})
        if not srows:
            rows.append({"source": "物资点", "detail": "当前页面记录", "p": None,
                         "count": 1, "total": None, "note": text})
    if flags["task"]:
        rts = find_ref_tasks(item, ref)
        mentioned = []
        for l in labels:
            q = task_name(l)
            if l in text or (q and q in text):
                if l not in mentioned:
                    mentioned.append(l)
        trs = []
        for r in rts:
            for l in map_task_parts(r.get("task", ""), labels):
                if mentioned and l not in mentioned:
                    continue
                trs.append((l, r))
        for l, r in trs:
            note = "身份：" + r.get("role", "")
            if r.get("where"):
                note += "；奖励桶：" + r["where"]
            rows.append({"source": "任务奖励", "detail": l, "p": r.get("p"),
                         "count": r.get("count"), "total": (r.get("p") or 0) * (r.get("count") or 1),
                         "note": note})
        if not trs:
            fallback = find_task_table(item, task_by_item)
            for t in fallback:
                marks = "；".join("%s %s" % (k, v) for k, v in t["marks"].items())
                rows.append({"source": "任务奖励", "detail": t["task"], "p": None,
                             "count": None, "total": None,
                             "note": ("身份：" + marks) if marks else (t["note"] or "—")})
        if not trs and not find_task_table(item, task_by_item):
            rows.append({"source": "任务奖励", "detail": "当前页面记录", "p": None,
                         "count": 1, "total": None, "note": text})
    for key, label, detail in (
        ("craft", "合成", "[合成表](../recipes.md)"),
        ("talent", "天赋", "天赋发放"),
        ("weapon", "武器点位", "[武器点位](../../weapons.md)"),
        ("minigame", "小游戏", "—"),
        ("unlock", "任务系统", "任务系统解锁"),
        ("replacement", "替补", "替补物"),
    ):
        if flags[key]:
            rows.append({"source": label, "detail": detail, "p": None,
                         "count": 1, "total": None, "note": text})
    if not rows:
        if flags["variant_none"] or (flags["none"] and len(text) < 30):
            rows.append({"source": "无", "detail": "当前地图没有查到发放途径",
                         "p": None, "count": None, "total": None, "note": text or "—"})
        elif text:
            rows.append({"source": "其他", "detail": "—", "p": None,
                         "count": 1, "total": None, "note": text})
        else:
            rows.append({"source": "无", "detail": "未记录发放途径",
                         "p": None, "count": None, "total": None, "note": "—"})
    return rows, flags


def summary_of_rows(rows):
    order = ["物资点", "任务奖励", "合成", "天赋", "武器点位", "小游戏", "任务系统", "替补", "其他", "无"]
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


def replace_links(s, fn):
    out = []
    i = 0
    n = len(s)
    while i < n:
        if s[i] != "[":
            out.append(s[i])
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
            out.append(s[i])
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
            out.append(s[i])
            i += 1
            continue
        out.append(fn(s[i + 1:j], s[k + 1:m]))
        i = m + 1
    return "".join(out)


def rewrite_href(href, src_rel, anchor_slug):
    if re.match(r"^[a-zA-Z][a-zA-Z0-9+.-]*:", href) or href.startswith("//"):
        return href
    if href.startswith("#"):
        anchor = urllib.parse.unquote(href[1:])
        slug = anchor_slug.get((src_rel, anchor))
        if slug:
            return "./" + slug + ".md"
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
            return "./" + slug + ".md"
    rel = os.path.relpath(target, "systems/props/items").replace(os.sep, "/")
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


def main():
    items = []
    sections = {}
    for order, (fn, label) in enumerate(SOURCES):
        path = os.path.join(PROPS, fn)
        rel = "systems/props/" + fn
        items.extend(read_summary(path, rel, label, order))
        sections[rel] = read_sections(path)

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

    for it in items:
        rows, flags = build_rows(it, supply_by_name, task_by_item, task_labels, ref)
        for row in rows:
            row["note"] = "\n".join(rewrite_links(row["note"].split("\n"), it["src"], anchor_slug))
            if row["source"] == "其他":
                row["detail"] = "\n".join(rewrite_links(row["detail"].split("\n"), it["src"], anchor_slug))
        it["rows"] = rows
        it["acq_summary"] = summary_of_rows(rows)

    os.makedirs(ITEMS, exist_ok=True)

    missing = 0
    no_acq = 0
    for it in items:
        main_lines = rewrite_links(it["body_main"], it["src"], anchor_slug)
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
        acq = "\n".join(rewrite_links(it["acq"].split("\n"), it["src"], anchor_slug))
        out = ["# " + it["name"], ""]
        out.append("**稀有度：** %s · %s　**来源：** [%s](../%s#%s)" % (
            it["rarity"], RARITY_NAME.get(it["rarity"], it["rarity"]), it["label"],
            it["file"], urllib.parse.quote(it["anchor"], safe="")))
        out += ["", "[← 返回道具大全](../index.md)", ""]
        out += main_lines
        out += ["", "## 获取途径", ""]
        if acq:
            out += ["当前页面记录：" + acq, ""]
        out += render_table(it["rows"])
        out += ["", "单次概率指一次搜索或一次任务奖励中抽到该格的几率；数量指同一来源里可能出现该道具的格数或奖励槽数；合计概率 = 单次概率 × 数量。物资点概率按房间物品池的槽位数计算，任务奖励概率来自 1.12 参考数据。", ""]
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
           "本页汇总全部道具，可按名称、稀有度、获取方式筛选。点击道具名进入单件页面，查看完整说明、获取概率与实现备注。",
           "",
           "共 %d 条记录，覆盖 %d 个名称。" % (len(items), len(set(it["name"] for it in items))),
           "",
           "<!-- search: 名称,效果摘要 -->",
           "<!-- filter: 稀有度,获取方式,来源包 -->",
           "| 名称 | 稀有度 | 获取方式 | 来源包 | 效果摘要 |",
           "|---|---|---|---|---|"]
    for it in items:
        out.append("| [%s](items/%s.md) | %s | %s | %s | %s |" % (
            md_cell(it["name"]), it["slug"], it["rarity"],
            md_cell(it["acq_summary"]), md_cell(it["label"]), md_cell(it["summary"])))
    out += ["", "需要按房间或任务反查时，见[按获取途径查道具](by-source.md)；合成配方见[合成表](recipes.md)。", ""]
    with open(INDEX, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(out))

    total_supply = sum(1 for it in items if any(r["source"] == "物资点" for r in it["rows"]))
    total_task = sum(1 for it in items if any(r["source"] == "任务奖励" for r in it["rows"]))
    print("汇总表 %d 行，唯一名称 %d 个" % (len(items), len(set(it["name"] for it in items))))
    print("生成道具页 %d 个；缺详情段 %d 个；无获取记录 %d 个" % (len(items), missing, no_acq))
    print("有物资点来源 %d 个，有任务奖励来源 %d 个" % (total_supply, total_task))
    return 0


if __name__ == "__main__":
    sys.exit(main())
