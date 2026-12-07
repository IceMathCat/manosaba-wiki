"""生成“按获取途径查道具”页（systems/props/by-source.md）。

用法：python wiki/tools/gen_props_by_source.py

物资点表与任务奖励表直接读地图存档（region/ 里的方块实体），其余各节读现有页面，
不改它们：
  pages/systems/props/*.md   各条目的“获取途径”行、index.md 的汇总表、recipes.md 的配方
  pages/gameplay/tasks.md    探索、调查任务的编号与名字
  pages/systems/supplies.md  找不到存档时退回的旧物品池表

世界存档目录默认为 wiki 的上一级，可用环境变量 MANOSABA_WORLD 覆盖。
找不到存档时退回旧逻辑（读 supplies.md 的物品池表与道具页文字），并在页面顶部写一行说明。
"""
import glob
import json
import os
import sys

import mcworld

WIKI = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PAGES = os.path.join(WIKI, "pages")
PROPS = os.path.join(PAGES, "systems", "props")
WORLD = os.environ.get("MANOSABA_WORLD") or os.path.dirname(WIKI)

RARITY = ["红", "橙", "紫", "蓝", "绿", "白", "灰"]   # 排序用，稀有度高在前
ROLES = ["预备魔女", "共犯", "魔女", "杀意魔女"]
TIERS = ["低", "中", "高"]
# 按身份提示时随机数的上限：下标超过上限就取不到。
ROLE_MAX = {"预备魔女": 21, "共犯": 15, "魔女": 11, "杀意魔女": 20}
# 任务提示走到通用提示时随机数是 1 至 16（八成）或 1 至 7（两成），与身份无关。
GENERAL_MAX = 16

# 物资点模板木桶：x 1029，y 45；同一 z 的 y 44 是备用行。
SUPPLY_ROOMS = [(1000, "餐厅"), (1001, "杂物间"), (1002, "屋外"), (1003, "中庭"),
                (1004, "淋浴间"), (1005, "图书馆"), (1006, "娱乐室"), (1007, "会客厅"),
                (1008, "焚烧室"), (1009, "画室"), (1010, "医务室"), (1011, "博物馆")]
POOL_X, POOL_MAIN_Y, POOL_BACK_Y = 1029, 45, 44
# 图书馆与焚烧室抽到 100 级时改为在 1 至 26 号槽位里随机，26 号槽单独成行。
TOP_ROOMS = ("图书馆", "焚烧室")

# 任务木桶：y 41；探索 1 至 15 用 z 999+序号，调查任务与对应的探索任务共用一行。
TASK_Y = 41
TASK_X = {"预备魔女": 1027, "共犯": 1025, "魔女": 1025, "杀意魔女": 1023}
SURVEY_Z = {1: 1013, 2: 1013, 3: 1003, 4: 1002, 5: 1003}
SURVEY_SHARE = {1: 14, 2: 14, 3: 4, 4: 3, 5: 4}

# 读不到 tasks.md 时用的任务名。
FALLBACK_TASK_NAMES = {
    "探索": {1: "庭中漫步", 2: "午间小憩-1", 3: "沐雨流光", 4: "烈火熊熊", 5: "艺术鉴赏-1",
             6: "阅读时光", 7: "阴森之地", 8: "艺术鉴赏-2", 9: "午间小憩-2", 10: "欢隅逸趣",
             11: "午间小憩-3", 12: "午间小憩-4", 13: "午间小憩-5", 14: "临床规培(彩蛋)",
             15: "午间小憩-6"},
    "调查": {1: "书海循迹", 2: "药物收集", 3: "安全保障", 4: "濯尘凝露", 5: "焚烬鉴明"},
}

# 没有名字的原版物品。
VANILLA = {
    "cookie": "曲奇", "fishing_rod": "钓鱼竿", "egg": "鸡蛋", "painting": "画",
    "goat_horn": "山羊角", "music_disc_13": "音乐唱片 13", "music_disc_cat": "音乐唱片 cat",
    "music_disc_wait": "音乐唱片 wait", "leather_boots": "皮革靴子",
    "leather_helmet": "皮革头盔", "leather_leggings": "皮革护腿",
    "leather_chestplate": "皮革胸甲", "allium": "绒球葱", "oxeye_daisy": "滨菊",
    "poppy": "虞美人", "red_tulip": "红色郁金香", "stick": "木棍",
    "sweet_berries": "甜浆果", "oak_log": "橡木原木",
}

# 木桶里的名字与道具页条目名不同的时候，用这里对应到条目。
ALIAS = {k: "钥匙（8 把）" for k in ("楼梯隔间钥匙", "杂物间钥匙", "娱乐室钥匙-1",
                                   "娱乐室钥匙-2", "焚烧室钥匙-1", "焚烧室钥匙-2",
                                   "诺亚画室钥匙", "医务室钥匙")}
ALIAS["钥匙"] = "钥匙（8 把）"
ALIAS["空传送锚"] = "传送锚"
ALIAS.update({"电棍": "电棍（关）", "蒲公英": "稀疏的蒲公英",
              "仪礼剑": "仪礼剑（未激活）",
              "蕴含魔法的镜子碎片": "蕴含魔法的镜子碎片（抵消致命伤害）",
              "魔力电浆炸药": "魔力电浆炸药（未拔引线）"})
# 同名不同稀有度时按名字颜色加后缀。
MEDICINE_SUFFIX = {"blue": "（蓝）", "dark_purple": "（紫）", "gold": "（橙）"}

REPL_PLACES = set()  # 备用行换上去的 (房间, 档次, 名称)，核对时不当作道具页该写的来源
INDEX = {}      # 道具名 -> [(链接, 稀有度), …]
PAGE_MAP = {}   # (道具页, 条目名) -> [片段…]
RARITY_CACHE = {}


def split_top(text, sep):
    """按分隔符切分，括号里的不切。"""
    out, depth, buf = [], 0, ""
    for ch in text:
        if ch in "（(":
            depth += 1
        elif ch in "）)":
            depth -= 1
        if ch == sep and depth == 0:
            out.append(buf)
            buf = ""
        else:
            buf += ch
    out.append(buf)
    return [s.strip() for s in out if s.strip()]


def cell_link(cell):
    """表格单元格里的 [名称](链接) -> (名称, 链接)；不是链接时返回 ("", "")。"""
    s = cell.strip()
    if not s.startswith("[") or not s.endswith(")"):
        return "", ""
    at = s.rfind("](")
    if at < 1:
        return "", ""
    return s[1:at], s[at + 2:-1]


def read_index():
    """道具名 -> [(链接, 稀有度), …]。同一个名字可能对应多个道具页，全部记下来。"""
    out = {}
    with open(os.path.join(PROPS, "index.md"), encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line.startswith("|"):
                continue
            cells = line.strip("|").split("|")
            if len(cells) < 2:
                continue
            name, link = cell_link(cells[0])
            rar = cells[1].strip()
            if name and link and rar in RARITY:
                out.setdefault(name, []).append((link, rar))
    return out


def read_sources():
    """[(道具页, 条目名, [片段…])]"""
    rows = []
    pages = ["common.md", "general.md"]
    pages += [os.path.basename(p) for p in sorted(glob.glob(os.path.join(PROPS, "pack-*.md")))]
    for page in pages:
        cur = None
        with open(os.path.join(PROPS, page), encoding="utf-8") as f:
            for line in f:
                if line.startswith("### "):
                    cur = line[4:].strip()
                elif line.startswith("- 获取途径：") and cur:
                    body = line[len("- 获取途径："):].strip()
                    if body.endswith("。"):
                        body = body[:-1]
                    rows.append((page, cur, split_top(body, "；")))
    return rows


def frag_category(seg):
    """一段获取途径属于哪一类来源。"""
    if seg.startswith("物资点（"):
        return "物资点"
    if seg.startswith("任务奖励（"):
        return "任务奖励"
    if seg.startswith("场景里的武器点位"):
        return "武器点位"
    if seg.startswith("任务奖励的木桶里预置"):
        return "预置"
    if seg.startswith("当前地图里没有查到发放途径"):
        return "无"
    return "其他"


def relic_link(name):
    """遗物不在道具页里，饰品页按角色分条目。"""
    if name.endswith("的遗物"):
        return "../accessories.md#" + name[:-3]
    for tail in ("看守的遗落物", "典狱长的残骸"):
        if name == tail:
            return "../accessories.md#" + name[:name.index("的")]
    return ""


def choose_entry(cands, name, cat):
    """同名多个道具页时，优先选获取途径行含这一类来源的那一页，都不符合就选第一条。"""
    for link, rar in cands:
        segs = PAGE_MAP.get((link.split("#")[0], name)) or []
        if cat in [frag_category(s) for s in segs]:
            return link, rar
    return cands[0]


def resolve_item(name, cat):
    """道具名 -> (表格里的写法, 稀有度)。"""
    key = name
    entry = key if key in INDEX else ALIAS.get(key, "")
    cands = INDEX.get(entry) or []
    if cands:
        link, rar = choose_entry(cands, entry, cat)
        return "[%s](%s)" % (name, link), rar
    link = relic_link(name)
    if link:
        return "[%s](%s)" % (name, link), "—"
    return name, "—"


def rarity_of(name):
    if name not in RARITY_CACHE:
        RARITY_CACHE[name] = resolve_item(name, "其他")[1]
    return RARITY_CACHE[name]


def rarity_key(name):
    rar = rarity_of(name)
    return RARITY.index(rar) if rar in RARITY else 99


def item_name(info):
    """物品堆 -> 表格里的名字。"""
    name = info.get("name") or ""
    if not name:
        key = info.get("id", "").split(":")[-1]
        name = VANILLA.get(key) or key
    if name in ("疗康清注射剂", "疗康宁注射剂"):
        name += MEDICINE_SUFFIX.get((info.get("color") or "").strip(), "")
    return name


def canon(name):
    """名字 -> 道具页条目名（别名目标），用于集合比较。"""
    return ALIAS.get(name, name)


def bracketed(name):
    """已经带「」的名字不再套一层。"""
    if name.startswith("「") and name.endswith("」"):
        return name
    return "「%s」" % name


def place_tier(slot):
    if slot <= 8:
        return "低"
    if slot <= 17:
        return "中"
    return "高"


def slots_of(be):
    out = {}
    for it in be.get("Items") or []:
        info = mcworld.stack_info(it)
        if info["slot"] is not None:
            out[info["slot"]] = info
    return out


def items_of(be):
    return [mcworld.stack_info(it) for it in be.get("Items") or []]


def read_world():
    """读物资点模板木桶与任务木桶；读不到时返回 None。"""
    if not os.path.isdir(os.path.join(WORLD, "region")):
        return None
    mcworld.set_root(WORLD)
    main, back = {}, {}
    for _, _, be in mcworld.scan_blocks(POOL_X, 990, POOL_X, 1030):
        if be.get("x") != POOL_X:
            continue
        if be.get("y") == POOL_MAIN_Y:
            main[be.get("z")] = slots_of(be)
        elif be.get("y") == POOL_BACK_Y:
            back[be.get("z")] = slots_of(be)
    if not main:
        return None
    task = {}
    x0, x1 = min(TASK_X.values()), max(TASK_X.values())
    for _, _, be in mcworld.scan_blocks(x0, 990, x1, 1030):
        if be.get("y") == TASK_Y:
            task.setdefault(be.get("x"), {})[be.get("z")] = items_of(be)
    return main, back, task


def supply_rows(main, back):
    """物资点木桶 -> ([(房间, 档次, 名称, 槽位数, 备注)], 屋外物品名)。"""
    rows, outdoor = [], []
    for z, room in SUPPLY_ROOMS:
        items = main.get(z) or {}
        backup = back.get(z) or {}
        if not items:
            continue
        if room == "屋外":
            for slot in sorted(items):
                name = item_name(items[slot])
                if name not in outdoor:
                    outdoor.append(name)
            continue
        groups = {}
        repl = []
        for slot in sorted(items):
            info = items[slot]
            name = item_name(info)
            tier = place_tier(slot)
            notes = []
            if room in TOP_ROOMS and slot == 26:
                notes.append("仅 100 级档（1 至 26 号槽位）")
            if info["unique"] and slot in backup:
                other = item_name(backup[slot])
                notes.append("唯一：被搜走后该格换成%s" % bracketed(other))
                repl.append((room, tier, other, 1, "%s被搜走后该格换成" % bracketed(name)))
                REPL_PLACES.add((room, tier, canon(other)))
            if notes:
                rows.append((room, tier, name, 1, "；".join(notes)))
                continue
            groups[(tier, name)] = groups.get((tier, name), 0) + 1
        for (tier, name), count in groups.items():
            rows.append((room, tier, name, count, ""))
        rows.extend(repl)
    return rows, outdoor


def task_label(kind, num, names):
    base = "%s %d" % (kind, num)
    name = (names.get(kind) or {}).get(num)
    return "%s「%s」" % (base, name) if name else base


def task_key(label):
    """任务名 -> 排序键：探索在前、调查在后，各自按序号。"""
    for kind in ("探索", "调查"):
        if label.startswith(kind):
            num = ""
            for ch in label[len(kind):]:
                if ch.isdigit():
                    num += ch
                elif num:
                    break
            return (0 if kind == "探索" else 1, int(num) if num else 99)
    return (2, 99)


def explore_z(num):
    return 999 + num


def reach(role, idx):
    """该身份的随机数能不能抽到这一格。"""
    if idx <= 0:
        return ""
    if idx <= ROLE_MAX[role]:
        return "✓"
    if idx <= GENERAL_MAX:
        return "△"
    return ""


def task_rows(task, names):
    """任务木桶 -> [(任务名, [(道具名, {身份: 标记}, 备注)])]。"""
    out = []
    for kind, count in (("探索", 15), ("调查", 5)):
        for num in range(1, count + 1):
            label = task_label(kind, num, names)
            z = explore_z(num) if kind == "探索" else SURVEY_Z.get(num)
            note = ""
            if kind == "调查":
                note = "与探索 %d 共用同一行木桶" % SURVEY_SHARE[num]
            marks, seen = {}, 0
            for role in ROLES:
                items = (task.get(TASK_X[role]) or {}).get(z) or []
                for idx, info in enumerate(items):
                    name = item_name(info)
                    state = reach(role, idx)
                    if not state:
                        continue
                    seen += 1
                    best = marks.setdefault(name, {})
                    if state == "✓" or best.get(role) != "✓":
                        best[role] = state
            if not marks:
                if kind == "调查":
                    out.append((label, [(None, {}, note)]))
                else:
                    out.append((label, [(None, {}, empty_note(task, num))]))
                continue
            cells = []
            for name in marks:
                cells.append((name, marks[name], note))
            cells.sort(key=lambda c: (rarity_key(c[0]), c[0]))
            out.append((label, cells))
    return out


def empty_note(task, num):
    """木桶里一件也抽不到的任务的解释。"""
    items = (task.get(TASK_X["预备魔女"]) or {}).get(explore_z(num)) or []
    if not items:
        return "木桶为空"
    return "木桶里只有一件%s，在抽不到的第 1 位" % item_name(items[0])


def preset_items(task):
    """任务木桶里只出现在下标 0 或 22 至 26 的物品 -> {名称: (下标, [任务名…])}。"""
    seen = {}
    for num in range(1, 16):
        z = explore_z(num)
        label = task_label("探索", num, TASK_NAMES)
        for x in sorted(set(TASK_X.values())):
            for idx, info in enumerate((task.get(x) or {}).get(z) or []):
                name = item_name(info)
                entry = seen.setdefault(name, (set(), []))
                entry[0].add(idx)
                if label not in entry[1]:
                    entry[1].append(label)
    out = {}
    for name, (idxs, labels) in seen.items():
        if all(i == 0 or 22 <= i <= 26 for i in idxs):
            out[name] = (idxs, labels)
    return out


def task_claims(sources, names):
    """道具页写的任务奖励 -> {任务名: {道具名: {身份…}}}。"""
    out = {}
    for page, name, segs in sources:
        for seg in segs:
            if not seg.startswith("任务奖励（"):
                continue
            inner = seg[len("任务奖励（"):]
            if inner.endswith("）"):
                inner = inner[:-1]
            for part in split_top(inner, "；"):
                tasks, _, who = part.partition("，仅")
                roles = [r for r in who.split("、") if r in ROLES] if who else list(ROLES)
                for raw in split_top(tasks, "、"):
                    key = task_key(raw)
                    label = task_label("探索" if key[0] == 0 else "调查", key[1], names)
                    bucket = out.setdefault(label, {})
                    bucket.setdefault(name, set()).update(roles)
    return out


def supply_places(seg):
    """物资点（…）片段 -> [(房间, 档次)]。片段后面还可能跟着一句说明，只取括号里的部分。"""
    rest = seg[len("物资点（"):]
    depth, inner = 1, ""
    for ch in rest:
        if ch in "（(":
            depth += 1
        elif ch in "）)":
            depth -= 1
            if depth == 0:
                break
        inner += ch
    out = []
    for part in split_top(inner, "、"):
        room = part
        for ch in ("（", "·"):
            room = room.split(ch)[0]
        tiers = [t for t in TIERS if t + "档" in part]
        for t in tiers or ["高"]:
            out.append((room.strip(), t))
    return out


def parse_weapon(seg):
    """武器点位片段 -> (消耗点数, 备注)。"""
    rest = seg[len("场景里的武器点位"):]
    cost = 0
    if "消耗 " in rest:
        num = rest.split("消耗 ", 1)[1].split(" ", 1)[0].rstrip("点")
        if num.isdigit():
            cost = int(num)
            rest = rest.replace("，消耗 %s 点武器点数" % num, "")
    note = rest.replace("，见[武器](../weapons.md)", "").strip("，")
    return cost, note


def parse_other(seg):
    """其余片段 -> (类型, 来源)。"""
    for junk in ("，见[合成表](recipes.md)", "见[合成表](recipes.md)"):
        seg = seg.replace(junk, "")
    if seg.startswith("由天赋「") and seg.endswith("」发放"):
        return "天赋", seg
    if "任务系统" in seg:
        return "任务系统", seg
    if seg.startswith("存活玩家只剩"):
        return "对局事件", seg
    return "道具效果", seg


def read_recipes():
    with open(os.path.join(PROPS, "recipes.md"), encoding="utf-8") as f:
        text = f.read()
    if "```recipes" not in text:
        raise SystemExit("recipes.md 里没有 recipes 块")
    body = text.split("```recipes", 1)[1].split("\n", 1)[1].split("```", 1)[0]
    return json.loads(body)["recipes"]


def names_text(names, cat):
    s = resolve_item(names[0], cat)[0]
    if len(names) > 1:
        s += "（可换成 %s）" % "、".join(resolve_item(n, cat)[0] for n in names[1:])
    return s


def recipe_mats(recipe, cat):
    out = []
    for row in (recipe.get("grid") or []):
        for cell in row:
            if cell:
                out.append(names_text(cell, cat))
    for it in (recipe.get("items") or []):
        names = [x for x in it if isinstance(x, str)]
        cnt = it[1] if len(it) > 1 and isinstance(it[1], int) else 1
        out.append(names_text(names, cat) + (" ×%d" % cnt if cnt > 1 else ""))
    return "、".join(out)


def read_task_names():
    """从 tasks.md 的两张表读探索、调查任务的编号与名字。"""
    out = {"探索": {}, "调查": {}}
    path = os.path.join(PAGES, "gameplay", "tasks.md")
    try:
        with open(path, encoding="utf-8") as f:
            text = f.read()
    except OSError:
        return {k: dict(v) for k, v in FALLBACK_TASK_NAMES.items()}
    for kind, head in (("探索", "## 探索任务"), ("调查", "## 调查任务")):
        got = {}
        if head in text:
            sec = text.split(head, 1)[1].split("## ", 1)[0]
            for line in sec.split("\n"):
                line = line.strip()
                if not line.startswith("|"):
                    continue
                cells = [c.strip() for c in line.strip("|").split("|")]
                if len(cells) >= 2 and cells[0].isdigit() and cells[1]:
                    got[int(cells[0])] = cells[1]
        out[kind] = got or dict(FALLBACK_TASK_NAMES[kind])
    return out


def legacy_supply_rows():
    """找不到存档时退回：读 supplies.md 的“可搜出的内容”表。"""
    path = os.path.join(PAGES, "systems", "supplies.md")
    try:
        with open(path, encoding="utf-8") as f:
            text = f.read()
    except OSError:
        return [], []
    if "## 可搜出的内容" not in text:
        return [], []
    sec = text.split("## 可搜出的内容", 1)[1].split("```", 1)[0]
    rows, outdoor = [], []
    for line in sec.split("\n"):
        line = line.strip()
        if not line.startswith("|") or set(line) <= set("|- "):
            continue
        cells = [c.strip() for c in line.strip("|").split("|")]
        if len(cells) < 4 or cells[0] == "房间":
            continue
        for tier, cell in zip(TIERS, cells[1:4]):
            if cell in ("—", ""):
                continue
            for part in cell.split("；")[0].split("、"):
                part = part.strip()
                if not part:
                    continue
                name, cnt = part, 1
                if "×" in part:
                    head, _, tail = part.rpartition("×")
                    if head.strip() and tail.strip().isdigit():
                        name, cnt = head.strip(), int(tail)
                if cells[0] == "屋外":
                    if name not in outdoor:
                        outdoor.append(name)
                    continue
                rows.append((cells[0], tier, name, cnt, ""))
    return rows, outdoor


def legacy_task_rows(sources, names):
    """找不到存档时退回：按道具页写的任务奖励出表。"""
    claims = task_claims(sources, names)
    out = []
    for label in sorted(claims, key=task_key):
        note = ""
        key = task_key(label)
        if key[0] == 1:
            note = "与探索 %d 共用同一行木桶" % SURVEY_SHARE[key[1]]
        cells = [(name, {r: "✓" for r in claims[label][name]}, note) for name in claims[label]]
        cells.sort(key=lambda c: (rarity_key(c[0]), c[0]))
        out.append((label, cells))
    return out


def main():
    global INDEX, PAGE_MAP, TASK_NAMES
    INDEX = read_index()
    sources = read_sources()
    PAGE_MAP = {(page, name): segs for page, name, segs in sources}
    TASK_NAMES = read_task_names()
    world = read_world()
    fallback = world is None
    if fallback:
        rows, outdoor = legacy_supply_rows()
        task_list = legacy_task_rows(sources, TASK_NAMES)
        preset = {}
        task = {}
    else:
        main_barrels, back_barrels, task = world
        rows, outdoor = supply_rows(main_barrels, back_barrels)
        task_list = task_rows(task, TASK_NAMES)
        preset = preset_items(task)
    recipes = read_recipes()

    # 名字 -> 物资点位置，供“另有物资点来源”与核对使用。
    places = {}
    for room, tier, name, count, note in rows:
        pair = (room, tier)
        if pair not in places.setdefault(canon(name), []):
            places[canon(name)].append(pair)
    real_supply = set()
    for room, tier, name, count, note in rows:
        if room != "屋外":
            real_supply.add(canon(name))

    weapons, others = [], []
    for page, name, segs in sources:
        for seg in segs:
            cat = frag_category(seg)
            if cat == "武器点位":
                weapons.append((name, seg))
            elif cat == "其他" and "合成" not in seg:
                others.append((name, seg))
    real_other = set()
    for name, seg in weapons + others:
        real_other.add(canon(name))

    task_source = set()
    for label, cells in task_list:
        for name, marks, note in cells:
            if name and marks:
                task_source.add(canon(name))

    out = ["# 按获取途径查道具", ""]
    if fallback:
        out += ["未找到地图存档，物资点与任务奖励两节取自道具页文字", ""]
    out += ["本页由脚本生成，不要手改。物资点与任务奖励两节直接读自地图存档，"
            "其余各节取自道具页与合成表。想知道某个物资点、某个任务或某个武器点位能拿到什么，"
            "从这里查；每件道具链接到对应的道具页。", ""]

    # 物资点
    out += ["## 物资点", "",
            "每行是一件道具。槽位是它在房间物品池里占的格数，占得越多越容易搜到。"
            "物资点的规则见[物资点](../supplies.md)。", "",
            "<!-- filter: 房间, 档次, 稀有度 -->",
            "| 房间 | 档次 | 道具 | 稀有度 | 槽位 | 备注 |", "|---|---|---|---|---|---|"]
    room_order = [r for z, r in SUPPLY_ROOMS if r != "屋外"]
    rows_sorted = sorted(rows, key=lambda r: (room_order.index(r[0]), TIERS.index(r[1]),
                                             -r[3], rarity_key(r[2]), r[2]))
    for room, tier, name, count, note in rows_sorted:
        cell, rar = resolve_item(name, "物资点")
        out.append("| %s | %s | %s | %s | %s | %s |" % (
            room, tier, cell, rar, "×%d" % count if count > 1 else "1", note))
    n_pool = len(rows_sorted)
    out += ["", "图书馆与焚烧室抽到 100 级时改为在 1 至 26 号槽位里随机（0 号槽取不到）。", ""]
    if outdoor:
        out += ["屋外的物品池里还有 %s，但屋外没有放置物资点，实际搜不到。" % "、".join(outdoor), ""]

    # 任务奖励
    out += ["## 任务奖励", "",
            "✓：按身份提示的随机数能抽到。△：只有任务提示走到通用提示时才可能抽到（一半概率）。"
            "下标 0 与 22 至 26 任何身份都抽不到，见[任务系统](../../gameplay/tasks.md)。", "",
            "<!-- filter: 任务, 稀有度 -->",
            "| 任务 | 道具 | 稀有度 | 预备魔女 | 共犯 | 魔女 | 杀意魔女 | 备注 |",
            "|---|---|---|---|---|---|---|---|"]
    n_task = 0
    for label, cells in task_list:
        if not cells:
            continue
        for name, marks, note in cells:
            if name is None:
                out.append("| %s | （拿不到任何东西） | — |  |  |  |  | %s |" % (label, note))
            else:
                cell, rar = resolve_item(name, "任务奖励")
                marks_txt = " | ".join(marks.get(r, "") for r in ROLES)
                out.append("| %s | %s | %s | %s | %s |" % (label, cell, rar, marks_txt, note))
            n_task += 1
    out.append("")

    # 武器点位
    out += ["## 武器点位", "",
            "用武器点数在场景里的点位换取，规则见[武器](../weapons.md)。", "",
            "<!-- filter: 稀有度 -->",
            "| 消耗点数 | 道具 | 稀有度 | 备注 |", "|---|---|---|---|"]
    weapon_rows, seen_weapons = [], set()
    for name, seg in weapons:
        if name in seen_weapons:
            continue
        seen_weapons.add(name)
        cost, note = parse_weapon(seg)
        cell, rar = resolve_item(name, "武器点位")
        weapon_rows.append((cost, cell, rar, note, name))
    weapon_rows.sort(key=lambda w: (w[0], rarity_key(w[4]), w[4]))
    for cost, cell, rar, note, name in weapon_rows:
        out.append("| %d | %s | %s | %s |" % (cost, cell, rar, note))
    out.append("")

    # 合成
    out += ["## 合成", "",
            "材料、摆放与可替换项见[合成表](recipes.md)。", "",
            "<!-- filter: 稀有度 -->",
            "| 产物 | 稀有度 | 材料 | 摆放 | 备注 |", "|---|---|---|---|---|"]
    kinds = {"shaped": "图形", "shapeless": "无序", "transmute": "转化", "campfire": "营火"}
    recipe_cells = []
    for recipe in recipes:
        result = recipe["result"]
        recipe_cells.append((result, resolve_item(result, "其他")[0], rarity_of(result),
                             recipe_mats(recipe, "其他"), kinds.get(recipe.get("type"), ""),
                             recipe.get("note", "")))
    recipe_cells.sort(key=lambda c: (rarity_key(c[0]), c[0]))
    for result, cell, rar, mats, kind, note in recipe_cells:
        out.append("| %s | %s | %s | %s | %s |" % (cell, rar, mats, kind, note))
    out.append("")

    # 其他途径
    out += ["## 其他途径", "",
            "| 类型 | 来源 | 道具 | 稀有度 |", "|---|---|---|---|"]
    other_rows, seen_other = [], set()
    for name, seg in others:
        kind, src = parse_other(seg)
        if (kind, src, name) in seen_other:
            continue
        seen_other.add((kind, src, name))
        cell, rar = resolve_item(name, "其他")
        other_rows.append((kind, src, cell, rar, name))
    order = ["天赋", "任务系统", "对局事件", "道具效果"]
    other_rows.sort(key=lambda o: (order.index(o[0]) if o[0] in order else 99, o[1],
                                   rarity_key(o[4]), o[4]))
    for kind, src, cell, rar, name in other_rows:
        out.append("| %s | %s | %s | %s |" % (kind, src, cell, rar))
    out.append("")

    # 任务木桶里预置但正常流程抽不到
    out += ["## 任务木桶里预置但正常流程抽不到", "",
            "这些道具在任务木桶里，但只排在第 1 格或第 24 至 27 格，正常流程抽不到。", "",
            "<!-- filter: 稀有度 -->",
            "| 道具 | 稀有度 | 位置 | 说明 |", "|---|---|---|---|"]
    preset_rows = []
    for name, (idxs, labels) in preset.items():
        why = []
        if 0 in idxs:
            why.append("排在物品列表第 1 位，任何情况下都抽不到")
        if any(22 <= i <= 26 for i in idxs):
            why.append("第 24 至 27 格，只有随机数被惩罚或魔法改写时才可能取到")
        where = [p for p in places.get(canon(name), []) if p[0] != "屋外"]
        if where:
            why.append("另有物资点来源：%s" % "、".join("%s·%s档" % p for p in where))
        preset_rows.append((name, idxs, labels, why))
    preset_rows.sort(key=lambda p: (rarity_key(p[0]), p[0]))
    for name, idxs, labels, why in preset_rows:
        cell, rar = resolve_item(name, "任务奖励")
        out.append("| %s | %s | %s | %s |" % (cell, rar, "、".join(labels), "；".join(why)))
    n_preset = len(preset_rows)
    out.append("")

    # 当前拿不到
    out += ["## 当前拿不到", "",
            "这些道具在正常流程里没有来源。", "",
            "| 道具 | 稀有度 | 原因 |", "|---|---|---|"]
    preset_forms = {canon(name) for name in preset}
    outdoor_forms = {canon(name) for name in outdoor}
    # 同一个名字可能出现在两个道具页，片段合起来判断。
    merged = {}
    for page, name, segs in sources:
        bucket = merged.setdefault(name, [])
        for seg in segs:
            if seg not in bucket:
                bucket.append(seg)
    lost = []
    for name, segs in merged.items():
        key = canon(name)
        if key in preset_forms:
            continue
        if key in real_supply or key in task_source:
            continue
        unfixable = [s for s in segs if "实际拿不到" in s]
        no_path = all(s.startswith("当前地图里没有查到发放途径") for s in segs)
        claimed_outdoor = any(s.startswith("物资点（") and "屋外" in s for s in segs)
        only_outdoor = key in outdoor_forms and key not in real_other
        if only_outdoor and (unfixable or no_path or claimed_outdoor):
            lost.append((name, "只在屋外的物品池里，屋外没有放置物资点"))
        elif unfixable:
            lost.append((name, unfixable[0]))
        elif no_path:
            lost.append((name, "当前地图里没有查到发放途径"))
    lost.sort(key=lambda x: (rarity_key(x[0]), x[0]))
    for name, why in lost:
        cell, rar = resolve_item(name, "其他")
        out.append("| %s | %s | %s |" % (cell, rar, why))
    out.append("")

    text = "\n".join(out) + "\n"
    with open(os.path.join(PROPS, "by-source.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write(text)

    print("已生成 by-source.md（%s）：" % ("读自地图存档 " + WORLD if not fallback else "未找到存档，退回旧逻辑"))
    print("  物资点 %d 行" % n_pool)
    print("  任务奖励 %d 行" % n_task)
    print("  武器点位 %d 行" % len(weapon_rows))
    print("  合成 %d 行" % len(recipe_cells))
    print("  其他途径 %d 行" % len(other_rows))
    print("  预置但抽不到 %d 行" % n_preset)
    print("  当前拿不到 %d 行" % len(lost))
    check_supply(sources, rows, outdoor)
    check_tasks(task_claims(sources, TASK_NAMES), task_list)
    check_pages(rows, task)
    return 0


def check_supply(sources, rows, outdoor):
    """道具页写的物资点与存档对不上的地方。"""
    pool = {}
    for room, tier, name, count, note in rows:
        pool.setdefault((room, tier), set()).add(canon(name))
    total = 0
    print("道具页写的物资点与存档对不上：")
    said = {}
    for page, name, segs in sources:
        for seg in segs:
            if not seg.startswith("物资点（"):
                continue
            for place in supply_places(seg):
                said.setdefault((canon(name), place), set()).add(page)
    for (name, (room, tier)), pages in sorted(said.items()):
        who = "、".join(sorted(pages))
        if room == "屋外":
            print("  写了屋外：%s（%s）" % (name, who))
            total += 1
        elif (room, tier) not in pool:
            print("  写了物品池里没有的房间或档次：%s 在 %s·%s档（%s）" % (name, room, tier, who))
            total += 1
        elif name not in pool[(room, tier)]:
            print("  %s·%s档 里没有 %s（%s）" % (room, tier, name, who))
            total += 1
    claimed = {}
    for (name, place) in said:
        claimed.setdefault(place, set()).add(name)
    for (room, tier), names in sorted(pool.items()):
        for form in sorted(names):
            if form not in INDEX or room == "屋外":
                continue
            if form in claimed.get((room, tier), set()):
                continue
            if (room, tier, form) in REPL_PLACES:
                continue
            print("  存档里 %s·%s档 有 %s，道具页没写" % (room, tier, form))
            total += 1
    print("  共 %d 条" % total)


def check_tasks(claims, task_list):
    """道具页写的任务奖励与存档对不上的地方，按身份提示的常规上限比较。"""
    saved = {}
    for label, cells in task_list:
        for name, marks, note in cells:
            if not name:
                continue
            for role in ROLES:
                if marks.get(role) == "✓":
                    saved.setdefault((label, role), set()).add(canon(name))
    total = 0
    print("道具页写的任务奖励与存档对不上：")
    for label in sorted(set(list(claims) + [k[0] for k in saved]), key=task_key):
        for role in ROLES:
            page_set = set()
            for name, roles in claims.get(label, {}).items():
                if role in roles:
                    page_set.add(canon(name))
            save_set = saved.get((label, role), set())
            for name in sorted(page_set - save_set):
                print("  页面写了 %s 的 %s 能拿到 %s，存档取不到" % (label, role, name))
                total += 1
            for name in sorted(save_set - page_set):
                print("  存档里 %s 的 %s 能拿到 %s，道具页没写" % (label, role, name))
                total += 1
    print("  共 %d 条" % total)


def check_pages(rows, task):
    """物品池或任务木桶里有、但道具页没有条目的物品。"""
    names = set()
    for room, tier, name, count, note in rows:
        names.add(name)
    for x, by_z in (task or {}).items():
        for z, items in by_z.items():
            for info in items:
                names.add(item_name(info))
    missing = []
    for name in sorted(names):
        if relic_link(name):
            continue    # 遗物没有道具页，链接到饰品页
        if canon(name) not in INDEX:
            missing.append(name)
    print("物品池与任务木桶里有、道具页没有条目的物品：%d 件" % len(missing))
    if missing:
        print("  " + "、".join(missing))


if __name__ == "__main__":
    sys.exit(main())
