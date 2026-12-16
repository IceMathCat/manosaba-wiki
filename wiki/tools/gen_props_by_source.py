"""生成“按获取途径查道具”页（systems/props/by-source.md）。

用法：MANOSABA_WORLD=<世界存档目录> python wiki/tools/gen_props_by_source.py

物资点表与任务奖励表直接读地图存档（region/ 里的方块实体），其余各节读现有页面，
不改它们：
  pages/systems/props/*.md   各条目的“获取途径”行、index.md 的汇总表、recipes.md 的配方
  pages/gameplay/tasks.md    探索、调查任务的编号与名字

新物资点模板在 x=1017：普通/稀有池的 master 行是 y=49/48（万圣惊魂夜为 y=61/60），
运行行由 supply_reset 从 master 克隆到 y=42/43（万圣节 54/55），替补行是 y=45/46、57/58。
这里读 master 行，避免运行时被 unique 替换过。读不到存档时直接报错，不再静默退回旧文本。

世界存档目录默认为 wiki 的上一级，可用环境变量 MANOSABA_WORLD 覆盖；换新快照时必须显式设置。
"""
import glob
import json
import os
import re
import sys

import mcworld

WIKI = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PAGES = os.path.join(WIKI, "pages")
PROPS = os.path.join(PAGES, "systems", "props")
WORLD = os.environ.get("MANOSABA_WORLD") or os.path.dirname(WIKI)

RARITY = ["红", "橙", "紫", "蓝", "绿", "白", "灰"]   # 排序用，稀有度高在前
ROLES = ["预备魔女", "共犯", "魔女", "杀意魔女"]
POOLS = ["普通", "稀有"]   # 新物资点两行：普通=旧低/中区段，稀有=高价值区段；无 低/中/高 档
# 按身份提示时随机数的上限：下标超过上限就取不到。
ROLE_MAX = {"预备魔女": 21, "共犯": 15, "魔女": 11, "杀意魔女": 20}
# 任务提示走到通用提示时随机数是 1 至 16（八成）或 1 至 7（两成），与身份无关。
GENERAL_MAX = 16

# beta2.5.0 的物资点模板木桶：x=1017。z=1000 是演示池，不算实际物资房。
SUPPLY_ROOMS = [(1001, "杂物间"), (1002, "中庭"), (1003, "浴室"),
                (1004, "图书馆"), (1005, "娱乐室"), (1006, "大厅桌面"),
                (1007, "焚烧室"), (1008, "画室"), (1009, "展览室"),
                (1010, "医务室"), (1011, "餐桌")]
POOL_X = 1017
# 池名 -> (master 行, 替补行)。普通池是运行行 y=43 / 万圣节 y=55，稀有池是 y=42 / y=54。
NORMAL_SUPPLY_LAYOUT = {"普通": (49, 46), "稀有": (48, 45)}
HALLOWEEN_SUPPLY_LAYOUT = {"普通": (61, 58), "稀有": (60, 57)}
# 房间名异写，写获取途径时可用“浴室”“浴室·普通”“浴室·普通池”等；旧“低/中/高档”不再接受。
ROOM_ALIASES = {"杂物": "杂物间", "展览厅": "展览室", "大厅": "大厅桌面"}
POOL_ALIASES = {"普通": "普通", "普通池": "普通", "普通行": "普通",
                "基础": "普通", "基础池": "普通", "基础行": "普通",
                "稀有": "稀有", "稀有池": "稀有", "稀有行": "稀有"}
LEGACY_MARKERS = ("旧版", "旧页", "已停用", "已移除")
NEGATIVE_MARKERS = ("没有查到", "没有发放", "没有正常获取", "无发放", "未查到",
                    "没有获得", "找不到", "都没有", "不在本快照", "当前拿不到",
                    "没有任何", "没有正常获取途径")
LEGACY_TALENT = "旧版天赋（2.5.0 已移除）"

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
    if os.path.isfile(os.path.join(PROPS, "food.md")):
        pages.append("food.md")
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
    # 旧版口径（含旧页所列、旧天赋、停用配方）先归档，不能当作当前来源。
    if seg.startswith("由天赋「") or any(k in seg for k in LEGACY_MARKERS):
        return "旧版"
    if any(k in seg for k in NEGATIVE_MARKERS):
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


def supply_prob(pool, slot):
    """一次抽格命中该池该槽位的概率（百分数）。

    来自 supply_frame/summon_chest/random.mcfunction 的 1..5000 区间：
    普通池 0..14 号每格 4%、15..26 号每格 2%（共 84%）；
    稀有池 0..2 号每格 2%、3..20 号每格 0.5%、21..24 号每格 0.24%、25..26 号每格 0.02%（共 16%）。
    """
    if pool == "普通":
        return 4.0 if slot <= 14 else 2.0
    if slot <= 2:
        return 2.0
    if slot <= 20:
        return 0.5
    if slot <= 24:
        return 0.24
    return 0.02


def slots_of(be):
    out = {}
    for it in be.get("Items") or []:
        info = mcworld.stack_info(it)
        if info["slot"] is not None:
            out[info["slot"]] = info
    return out


def items_of(be):
    return [mcworld.stack_info(it) for it in be.get("Items") or []]


def read_supply_mode(blocks, layout):
    """从 x=1017 的 master/替补块读出 {z: {池名: (master 槽位, 替补槽位)}}。"""
    out = {}
    for z, _ in SUPPLY_ROOMS:
        pools = {}
        for pool in POOLS:
            master_y, back_y = layout[pool]
            master_be = blocks.get((z, master_y))
            back_be = blocks.get((z, back_y))
            master = slots_of(master_be) if master_be else {}
            if master:
                pools[pool] = (master, slots_of(back_be) if back_be else {})
        if pools:
            out[z] = pools
    return out


def read_world():
    """读新物资点 master 桶（普通+万圣节）与任务桶；读不到返回 None。"""
    if not os.path.isdir(os.path.join(WORLD, "region")):
        return None
    mcworld.set_root(WORLD)
    blocks = {}
    for _, _, be in mcworld.scan_blocks(POOL_X, 1000, POOL_X, 1011):
        if be.get("x") == POOL_X and be.get("id") == "minecraft:barrel":
            blocks[(be.get("z"), be.get("y"))] = be
    normal = read_supply_mode(blocks, NORMAL_SUPPLY_LAYOUT)
    if not normal:
        return None
    halloween = read_supply_mode(blocks, HALLOWEEN_SUPPLY_LAYOUT)
    task = {}
    x0, x1 = min(TASK_X.values()), max(TASK_X.values())
    for _, _, be in mcworld.scan_blocks(x0, 990, x1, 1030):
        if be.get("y") == TASK_Y and be.get("id") == "minecraft:barrel":
            task.setdefault(be.get("x"), {})[be.get("z")] = items_of(be)
    return normal, halloween, task


def supply_rows(pools):
    """物资点 master 池 -> [dict(room, pool, name, p, count, note, replacement)]。

    p 是该组槽位中每一格被一次抽取命中的概率（百分数）；count 是同概率槽位数。
    稀有池里 item_name="unique" 的格被抽中后，store_macro 会把它临时换成替补行同槽位，
    所以把两类行都列出：原格带“唯一…”备注，替补行标 replacement。概率按 master 原格计算。
    """
    rows = []
    for z, room in SUPPLY_ROOMS:
        by_pool = pools.get(z) or {}
        for pool in POOLS:
            if pool not in by_pool:
                continue
            master, backup = by_pool[pool]
            groups = {}
            for slot in sorted(master):
                info = master[slot]
                name = item_name(info)
                p = supply_prob(pool, slot)
                notes = []
                if info["unique"]:
                    other = backup.get(slot)
                    if other is not None:
                        other_name = item_name(other)
                        notes.append("唯一：被搜走后该格换成%s" % bracketed(other_name))
                        rows.append({
                            "room": room, "pool": pool, "name": other_name, "p": p,
                            "count": 1, "note": "%s被搜走后该格换成" % bracketed(name),
                            "replacement": True,
                        })
                    else:
                        notes.append("唯一")
                key = (name, p, "；".join(notes))
                groups[key] = groups.get(key, 0) + 1
            for (name, p, note), count in groups.items():
                rows.append({
                    "room": room, "pool": pool, "name": name, "p": p,
                    "count": count, "note": note, "replacement": False,
                })
    return rows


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


def normalize_room(room):
    room = room.strip()
    return ROOM_ALIASES.get(room, room)


def delegates_to_by_source(segs):
    """获取途径写成“见[来源与概率](by-source.md)”的条目，不再逐房间/任务抄写。"""
    return any("来源与概率" in seg and "by-source.md" in seg for seg in segs)


def supply_places(seg):
    """物资点（…）片段 -> [(房间, 池 或 None)]。

    beta2.5.0 起没有低/中/高档；写成“物资点（浴室·普通、浴室·稀有）”，也可“物资点（浴室·普通池）”。
    只写“物资点（浴室）”表示该房间的普通+稀有池都算；兼容“浴室·基础池”→普通。
    """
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
        # 页面常带说明：“图书馆·普通（100 级时全池）”“医务室·普通2%×6格”
        # “图书馆（100 级时全池）”。括号内是概率/等级注释，不属于房间或池名。
        part = re.sub(r"[（(][^（）()]*[）)]", "", part).strip()
        if not part:
            continue
        room, pool = part, None
        for sep in ("·", "•", "/"):
            if sep in part:
                room, _, tail = part.partition(sep)
                tail = tail.strip().replace(" ", "")
                for base in ("普通", "稀有"):
                    if tail.startswith(base):
                        tail = base
                        break
                if tail.endswith("池") or tail.endswith("行"):
                    pool = tail[:-1]
                else:
                    pool = tail
                break
        room = normalize_room(room)
        if pool is not None:
            pool = POOL_ALIASES.get(pool, pool)
        out.append((room, pool))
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
        return LEGACY_TALENT, seg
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


def pct_text(p):
    """概率百分数 -> 不带多余 0 的字符串。"""
    s = ("%.4f" % p).rstrip("0").rstrip(".")
    return s + "%"


def supply_table_lines(rows):
    room_order = [name for _, name in SUPPLY_ROOMS]
    ordered = sorted(rows, key=lambda r: (room_order.index(r["room"]), POOLS.index(r["pool"]),
                                          -r["p"], -r["count"], rarity_key(r["name"]),
                                          r["name"], r["replacement"]))
    out = ["<!-- filter: 房间, 池, 稀有度 -->",
           "| 房间 | 池 | 道具 | 稀有度 | 单次概率 | 格数 | 备注 |",
           "|---|---|---|---|---|---|---|"]
    for r in ordered:
        cell, rar = resolve_item(r["name"], "物资点")
        prob = "—" if r["replacement"] else pct_text(r["p"])
        count = "×%d" % r["count"] if r["count"] > 1 else "1"
        out.append("| %s | %s | %s | %s | %s | %s | %s |" % (
            r["room"], r["pool"], cell, rar, prob, count, r["note"]))
    return out


def main():
    global INDEX, PAGE_MAP, TASK_NAMES
    INDEX = read_index()
    sources = read_sources()
    PAGE_MAP = {(page, name): segs for page, name, segs in sources}
    TASK_NAMES = read_task_names()
    world = read_world()
    if world is None:
        raise SystemExit("找不到 beta2.5.0 物资点模板（%s 下 x=1017）；请用 MANOSABA_WORLD 指向参考世界，"
                         "例如 MANOSABA_WORLD=D:\\work\\AI\\manosaba-beta2.5.0-ref\\world" % WORLD)
    normal_pools, halloween_pools, task = world
    rows = supply_rows(normal_pools)
    halloween_rows = supply_rows(halloween_pools)
    task_list = task_rows(task, TASK_NAMES)
    preset = preset_items(task)
    recipes = read_recipes()

    # 名字 -> 物资点位置，供“另有物资点来源”与核对使用。
    places = {}
    for r in rows:
        pair = (r["room"], r["pool"])
        if pair not in places.setdefault(canon(r["name"]), []):
            places[canon(r["name"])].append(pair)
    real_supply = set()
    for r in rows:
        real_supply.add(canon(r["name"]))

    weapons, others, legacy_rows = [], [], []
    for page, name, segs in sources:
        for seg in segs:
            cat = frag_category(seg)
            if cat == "武器点位":
                weapons.append((name, seg))
            elif cat == "旧版":
                legacy_rows.append((name, seg))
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

    out = ["# 按获取途径查道具", "",
           "本页由脚本生成，不要手改。物资点与任务奖励两节直接读自地图存档，"
           "其余各节取自道具页与合成表。想知道某个物资点、某个任务或某个武器点位能拿到什么，"
           "从这里查；每件道具链接到对应的道具页。", ""]

    # 普通物资点
    out += ["## 物资点", "",
            "每行是一个房间、一个池里同概率的一组槽位；同种道具落在不同概率的格位时会分列。"
            "每次搜索从房间的普通池（84%）或稀有池（16%）抽一格，共抽 2–4 件（万圣惊魂夜 6–8 件），"
            "每件独立重抽。“单次概率”是一抽命中该组任一格的概率，“格数”是同概率的槽位数；"
            "两者相乘是一次搜索的期望件数。物资点的规则见[物资点](../supplies.md)。", ""]
    out += supply_table_lines(rows)
    n_pool = len(rows)
    out += ["", "普通池前 15 格每格 4%、后 12 格每格 2%；稀有池的 2%、0.5%、0.24%、0.02% "
                "四组分别有 3、18、4、2 格。", ""]

    # 万圣惊魂夜物资点
    out += ["## 万圣惊魂夜物资点", "",
            "仅“万圣惊魂夜”模式启用；普通对局的物资点不会抽这一组池子。"
            "池名、概率与格位的读法同上面的普通物资点；每次搜索抽 6–8 件。", ""]
    out += supply_table_lines(halloween_rows)
    n_event = len(halloween_rows)
    out.append("")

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

    # 旧版来源：2.5.0 已移除的天赋、旧配方等只在这里留档，不算当前获取途径
    legacy_seen, legacy_unique = set(), []
    for name, seg in legacy_rows:
        if (name, seg) in legacy_seen:
            continue
        legacy_seen.add((name, seg))
        legacy_unique.append((name, seg))
    legacy_unique.sort(key=lambda x: (rarity_key(x[0]), x[0], x[1]))
    out += ["## 旧版来源（2.5.0 已移除）", "",
            "这里仅保留旧页面提到的历史来源。2.5.0 已移除天赋系统并停用了这些旧配方／发放方式，"
            "它们不计入当前获取途径。", "",
            "| 道具 | 稀有度 | 旧版说明（当前不适用） |", "|---|---|---|"]
    for name, seg in legacy_unique:
        cell, rar = resolve_item(name, "其他")
        out.append("| %s | %s | %s |" % (cell, rar, seg))
    n_legacy = len(legacy_unique)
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
            why.append("另有物资点来源：%s" % "、".join("%s·%s" % p for p in where))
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
        if "已删除" in name:
            continue   # 仅保留在来源包迁移说明里，不进当前拿不到表
        if key in preset_forms:
            continue
        if key in real_supply or key in task_source:
            continue
        unfixable = [s for s in segs if "实际拿不到" in s]
        no_path = all(frag_category(s) in ("无", "旧版") for s in segs)
        if unfixable:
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

    print("已生成 by-source.md（读自地图存档 %s）：" % WORLD)
    print("  物资点 %d 行（普通池）" % n_pool)
    print("  万圣惊魂夜物资点 %d 行" % n_event)
    print("  任务奖励 %d 行" % n_task)
    print("  武器点位 %d 行" % len(weapon_rows))
    print("  合成 %d 行" % len(recipe_cells))
    print("  其他途径 %d 行" % len(other_rows))
    print("  旧版来源 %d 行（2.5.0 已移除，不计入当前来源）" % n_legacy)
    print("  预置但抽不到 %d 行" % n_preset)
    print("  当前拿不到 %d 行" % len(lost))
    check_supply(sources, rows)
    delegated = {canon(name) for page, name, segs in sources if delegates_to_by_source(segs)}
    check_tasks(task_claims(sources, TASK_NAMES), task_list, delegated)
    check_pages(rows + halloween_rows, task)
    return 0


def check_supply(sources, rows):
    """道具页写的物资点与存档对不上的地方。"""
    pool, original, room_names = {}, {}, {}
    delegated = set()
    for page, name, segs in sources:
        if delegates_to_by_source(segs):
            delegated.add(canon(name))
    for r in rows:
        room, label, nm = r["room"], r["pool"], canon(r["name"])
        pool.setdefault((room, label), set()).add(nm)
        room_names.setdefault(room, set()).add(nm)
        if not r["replacement"]:
            original.setdefault((room, label), set()).add(nm)
    total = 0
    print("道具页写的物资点与存档对不上：")
    said = {}
    for page, name, segs in sources:
        for seg in segs:
            if not seg.startswith("物资点（"):
                continue
            for place in supply_places(seg):
                said.setdefault((canon(name), place), set()).add(page)
    for (name, (room, label)), pages in sorted(
            said.items(), key=lambda kv: (kv[0][1][0], kv[0][1][1] or "", kv[0][0])):
        who = "、".join(sorted(pages))
        if room == "屋外":
            print("  写了屋外：%s（%s）" % (name, who))
            total += 1
        elif room not in room_names:
            print("  写了不存在的房间：%s 在 %s（%s）" % (name, room, who))
            total += 1
        elif label is None:
            if name not in room_names[room]:
                print("  %s 里没有 %s（%s）" % (room, name, who))
                total += 1
        elif (room, label) not in pool:
            print("  写了不存在的池：%s 在 %s·%s（%s）" % (name, room, label, who))
            total += 1
        elif name not in pool[(room, label)]:
            print("  %s·%s 里没有 %s（%s）" % (room, label, name, who))
            total += 1
    claimed = {}
    for (name, (room, label)) in said:
        for lab in (POOLS if label is None else [label]):
            claimed.setdefault((room, lab), set()).add(name)
    for (room, label), names in sorted(pool.items()):
        for form in sorted(original.get((room, label), set())):
            if form not in INDEX:
                continue
            if form in delegated:
                continue   # 该页获取途径整体指向 by-source，不要求逐条抄房间
            if form in claimed.get((room, label), set()):
                continue
            print("  存档里 %s·%s 有 %s，道具页没写" % (room, label, form))
            total += 1
    print("  共 %d 条" % total)


def check_tasks(claims, task_list, delegated=None):
    """道具页写的任务奖励与存档对不上的地方，按身份提示的常规上限比较。"""
    delegated = delegated or set()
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
                if canon(name) in delegated:
                    continue   # 获取途径指向 by-source 的条目视为已委托
                print("  存档里 %s 的 %s 能拿到 %s，道具页没写" % (label, role, name))
                total += 1
    print("  共 %d 条" % total)


def check_pages(rows, task):
    """物品池或任务木桶里有、但道具页没有条目的物品。"""
    names = set()
    for r in rows:
        names.add(r["name"])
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
