"""读取本地图存档（Anvil 区域文件）的小工具，供生成与核对脚本共用。

用法：
    import mcworld
    root = mcworld.load_chunk(64, 62)            # 区块 (cx, cz)，方块坐标 x>>4, z>>4
    for be in mcworld.block_entities(64, 62):     # 区块里的方块实体（箱子、木桶等）
        if be["id"] == "minecraft:barrel":
            for it in be.get("Items") or []:
                print(be["x"], be["y"], be["z"], it.get("Slot"), mcworld.stack_info(it))
直接运行本文件会做一次自检：打印物资点模板木桶与任务木桶的位置和物品数。

世界存档目录默认为本文件的上三级目录（即 wiki 的上一级），可用环境变量
MANOSABA_WORLD 覆盖，也可以在导入后调用 set_root() 指定。
"""
import gzip
import io
import json
import os
import struct
import zlib

DEFAULT_ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
ROOT = os.environ.get("MANOSABA_WORLD") or DEFAULT_ROOT
REGION = os.path.join(ROOT, "region")        # 方块与方块实体
ENTITIES = os.path.join(ROOT, "entities")    # 实体（盔甲架、掉落物等）
DATAPACKS = os.path.join(ROOT, "datapacks")


def set_root(path):
    """换一个世界存档目录，重新计算 REGION、ENTITIES、DATAPACKS。"""
    global ROOT, REGION, ENTITIES, DATAPACKS
    ROOT = os.path.abspath(path)
    REGION = os.path.join(ROOT, "region")
    ENTITIES = os.path.join(ROOT, "entities")
    DATAPACKS = os.path.join(ROOT, "datapacks")


def _payload(f, t):
    if t == 1:
        return struct.unpack(">b", f.read(1))[0]
    if t == 2:
        return struct.unpack(">h", f.read(2))[0]
    if t == 3:
        return struct.unpack(">i", f.read(4))[0]
    if t == 4:
        return struct.unpack(">q", f.read(8))[0]
    if t == 5:
        return struct.unpack(">f", f.read(4))[0]
    if t == 6:
        return struct.unpack(">d", f.read(8))[0]
    if t == 7:
        return f.read(struct.unpack(">i", f.read(4))[0])
    if t == 8:
        return f.read(struct.unpack(">H", f.read(2))[0]).decode("utf-8", "replace")
    if t == 9:
        et = f.read(1)[0]
        return [_payload(f, et) for _ in range(struct.unpack(">i", f.read(4))[0])]
    if t == 10:
        out = {}
        while True:
            head = f.read(1)
            if not head or head[0] == 0:
                return out
            name = f.read(struct.unpack(">H", f.read(2))[0]).decode("utf-8", "replace")
            out[name] = _payload(f, head[0])
    if t == 11:
        return [struct.unpack(">i", f.read(4))[0] for _ in range(struct.unpack(">i", f.read(4))[0])]
    if t == 12:
        return [struct.unpack(">q", f.read(8))[0] for _ in range(struct.unpack(">i", f.read(4))[0])]
    raise ValueError("未知的 NBT 标签类型 %d" % t)


def read_nbt(data):
    """解析一段 NBT，返回根节点（dict）。"""
    f = io.BytesIO(data)
    head = f.read(1)
    if not head or head[0] != 10:
        raise ValueError("根节点不是 compound")
    f.read(struct.unpack(">H", f.read(2))[0])
    return _payload(f, 10)


def load_chunk(cx, cz, folder=None):
    """读区块 (cx, cz)。区块不存在时返回 None。"""
    path = os.path.join(folder or REGION, "r.%d.%d.mca" % (cx >> 5, cz >> 5))
    if not os.path.exists(path):
        return None
    with open(path, "rb") as f:
        f.seek(((cx & 31) + (cz & 31) * 32) * 4)
        entry = struct.unpack(">I", f.read(4))[0]
        off = entry >> 8
        if off == 0:
            return None
        f.seek(off * 4096)
        n = struct.unpack(">I", f.read(4))[0]
        f.read(1)
        data = f.read(n - 1)
    try:
        data = zlib.decompress(data)
    except zlib.error:
        data = gzip.decompress(data)
    return read_nbt(data)


def block_entities(cx, cz):
    """区块里的方块实体列表。"""
    root = load_chunk(cx, cz)
    return (root or {}).get("block_entities") or []


def entities(cx, cz):
    """区块里的实体列表（读 entities 目录）。"""
    root = load_chunk(cx, cz, ENTITIES)
    return (root or {}).get("Entities") or []


def _text(v):
    """把 custom_name / item_name 组件（可能是 JSON 字符串或已解析的 dict）转成 (文字, 颜色)。"""
    if isinstance(v, str):
        try:
            v = json.loads(v)
        except ValueError:
            return v, ""
    if isinstance(v, dict):
        parts = [v.get("text", "")] + [x.get("text", "") for x in v.get("extra", []) if isinstance(x, dict)]
        return "".join(parts), str(v.get("color", ""))
    return "", ""


def stack_info(stack):
    """物品堆 -> dict：id、count、slot、name（游戏内名字，没有则为空）、color、item_model、rarity、unique。"""
    c = stack.get("components") or {}
    name, color = "", ""
    for key in ("minecraft:custom_name", "minecraft:item_name"):
        if key in c:
            name, color = _text(c[key])
            break
    return {
        "id": stack.get("id", ""),
        "count": stack.get("count", 1),
        "slot": stack.get("Slot"),
        "name": name,
        "color": color,
        "item_model": c.get("minecraft:item_model", ""),
        "rarity": c.get("minecraft:rarity", ""),
        "unique": c.get("minecraft:item_name") == "unique",
    }


def scan_blocks(x0, z0, x1, z1):
    """按方块坐标范围遍历区块，逐个给出 (cx, cz, 方块实体)。"""
    for cx in range(x0 >> 4, (x1 >> 4) + 1):
        for cz in range(z0 >> 4, (z1 >> 4) + 1):
            for be in block_entities(cx, cz):
                if x0 <= be.get("x", 0) <= x1 and z0 <= be.get("z", 0) <= z1:
                    yield cx, cz, be


def scan_entities(x0, z0, x1, z1):
    """按方块坐标范围遍历区块，逐个给出 (cx, cz, 实体)。实体坐标可能是 Pos 里的浮点数。"""
    for cx in range(x0 >> 4, (x1 >> 4) + 1):
        for cz in range(z0 >> 4, (z1 >> 4) + 1):
            for e in entities(cx, cz):
                pos = e.get("Pos") or [0, 0, 0]
                if x0 <= pos[0] <= x1 and z0 <= pos[2] <= z1:
                    yield cx, cz, e


if __name__ == "__main__":
    print("世界存档目录：", ROOT)
    print("物资点模板 master 木桶（x=1017；普通 y=48/49，万圣节 y=60/61）：")
    for cx, cz, be in scan_blocks(1017, 1001, 1017, 1011):
        if be.get("id") == "minecraft:barrel" and be.get("y") in (48, 49, 60, 61):
            print("  z=%s y=%s %s 物品 %d 件" % (be["z"], be["y"], be["id"], len(be.get("Items") or [])))
    print("任务木桶（y=41）：")
    for cx, cz, be in scan_blocks(1020, 990, 1030, 1030):
        if be.get("y") == 41:
            print("  x=%s z=%s %s 物品 %d 件" % (be["x"], be["z"], be["id"], len(be.get("Items") or [])))
    e = next(iter(scan_entities(1000, 1000, 1100, 1060)), None)
    print("实体读取自检：", "ok" if e else "该范围内没有实体")
