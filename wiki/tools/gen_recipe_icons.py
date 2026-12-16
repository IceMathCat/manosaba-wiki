#!/usr/bin/env python3
# -*- coding: utf-8 -*-
'''生成合成表页面用的九宫格底图与道具图标。

图标取自两处：地图自带的资源包（自定义道具的外观）与游戏本体（原版物品）。
九宫格底图直接用原版工作台界面贴图，前端按坐标取合成格、箭头和产物格。
输出到 pages/systems/props/img/crafting/，并写出 icons.json 供页面按道具名找图标。

用法：
    python tools/gen_recipe_icons.py [--jar 路径] [--pack 路径] [--out 目录]
'''
import argparse
import io
import json
import os
import zipfile

from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DEFAULT_JAR = r'D:\game(en)\mc\.minecraft\versions\manosaba\manosaba.jar'
DEFAULT_PACK = r'D:\game(en)\mc\.minecraft\versions\manosaba\resourcepacks\魔悖资源包beta2.5.0 pre1.5.zip'
DEFAULT_OUT = os.path.join(ROOT, 'pages', 'systems', 'props', 'img', 'crafting')

# 各部分在原版工作台界面贴图里的位置（左上角为原点，单位：像素），前端样式表按这些坐标取图。
GUI_SPRITES = {'slot': (29, 16, 18, 18), 'result': (119, 30, 26, 26), 'arrow': (90, 35, 20, 15)}
WATER = 0x385DC6

# (页面上的道具名, 外观 id, 需要染色的图层与颜色, 找不到外观时退回的物品 id)
ICONS = [
    ('发带', 'manosaba:hairband', None, 'minecraft:glass_pane'),
    ('弩箭', 'minecraft:arrow', None, 'minecraft:spectral_arrow'),
    ('弩箭（13 药）', 'minecraft:spectral_arrow', None, None),
    ('剑鞘', 'manosaba:scabbard', None, 'minecraft:rabbit_hide'),
    ('配剑', 'manosaba:foil', None, 'minecraft:copper_sword'),
    ('推一推', 'manosaba:twitch', None, 'minecraft:copper_sword'),
    ('练习木剑', 'manosaba:wooden_sword', None, 'minecraft:copper_sword'),
    ('简易长矛', 'manosaba:spear', None, 'minecraft:iron_chain'),
    ('扫帚棍', 'minecraft:stick', None, None),
    ('拖把', 'minecraft:stick', None, None),
    ('木棍', 'minecraft:stick', None, None),
    ('13 药', 'manosaba:drug_13', None, 'minecraft:sunflower'),
    ('岩浆块', 'minecraft:magma_block', None, None),
    ('一瓶水', 'minecraft:potion', (1, WATER), None),
    ('鲁米诺试剂', 'manosaba:luminol', None, 'minecraft:potion'),
    ('抗火药水', 'minecraft:potion', (1, 16750848), None),
    ('「贝多芬」', 'manosaba:beethoven', None, 'minecraft:blue_dye'),
    ('「毕加索」', 'manosaba:picasso', None, 'minecraft:red_dye'),
    ('「杰作」', 'manosaba:master', None, 'minecraft:purple_dye'),
    ('瓶封阳燧', 'minecraft:splash_potion', (1, 16750848), None),
    ('脉冲型魔因干扰器', 'minecraft:splash_potion', None, 'minecraft:magma_cream'),
    ('一捧黏土', 'minecraft:clay_ball', None, None),
    ('瓶封寒酥', 'minecraft:splash_potion', (1, 13101055), None),
    ('铁篱笆', 'minecraft:iron_bars', None, None),
    ('螺纹钢', 'manosaba:steel', None, 'minecraft:copper_sword'),
    ('火柴盒', 'manosaba:matchbox', None, 'minecraft:yellow_glazed_terracotta'),
    ('红磷粉', 'manosaba:red_phosphorus', None, 'minecraft:green_glazed_terracotta'),
    ('简易炸药', 'minecraft:gunpowder', None, None),
    ('火柴', 'manosaba:match', None, 'minecraft:red_glazed_terracotta'),
    ('无水乙醇', 'minecraft:potion', (1, 8647167), None),
    ('针线包', 'manosaba:sewing_kit', None, 'minecraft:string'),
    ('一截绳子', 'manosaba:twine', None, 'minecraft:string'),
    ('简易莫洛托夫', 'minecraft:gunpowder', None, None),
    ('三略', 'manosaba:three', None, 'minecraft:feather'),
    ('孙子兵法', 'manosaba:art', None, 'minecraft:book'),
    ('九字真言', 'manosaba:nine', None, 'minecraft:paper'),
    # 角磨机与未充能的角磨机本体都是自定义玩家头颅（item_model=minecraft:player_head，profile 贴图已失效/不在包里），
    # 统一用研磨石图标表示它的磨刀用途；东方宗师(关)配方已停用，不再出图标。
    ('角磨机', 'minecraft:grindstone', None, None),
    ('未充能的角磨机', 'minecraft:grindstone', None, None),
    ('坏掉的雨伞', 'manosaba:broken_umbrella', None, 'minecraft:exposed_copper_door'),
    ('雨伞（紫）', 'manosaba:umbrella', None, 'minecraft:waxed_exposed_copper_door'),
    ('雨伞（橙）', 'manosaba:umbrella', None, 'minecraft:oxidized_copper_door'),
    ('滨菊', 'minecraft:oxeye_daisy', None, None),
    ('光秃秃的蒲公英', 'manosaba:bare_dandelion', None, 'minecraft:oxeye_daisy'),
    ('稀疏的蒲公英', 'manosaba:sparse_dandelion', None, 'minecraft:oxeye_daisy'),
    ('蒲公英种子', 'manosaba:dandelion_seed', None, 'minecraft:oxeye_daisy'),
    ('饱满的蒲公英', 'manosaba:full_dandelion', None, 'minecraft:oxeye_daisy'),
    ('扫帚头', 'minecraft:wheat', None, None),
    ('扫帚', 'manosaba:broom', None, 'minecraft:bone'),
    ('橘雪梨', 'manosaba:pear', None, 'minecraft:kelp'),
    ('焗雪梨', 'manosaba:grilled_pear', None, 'minecraft:dried_kelp'),
    ('匕首', 'manosaba:dagger', None, 'minecraft:wooden_pickaxe'),
    ('蒲公英溶液', 'manosaba:dandelion_water', None, 'minecraft:dandelion'),
    ('献祭匕首', 'manosaba:dagger', None, 'minecraft:wooden_axe'),
    ('绷带', 'manosaba:bandage', None, 'minecraft:white_shulker_box'),
    ('解毒剂', 'minecraft:honey_bottle', None, None),
    ('医疗包', 'manosaba:medical_kit', None, 'minecraft:gray_shulker_box'),
    ('稻草人', 'manosaba:scarecrow', None, 'minecraft:copper_chain'),
    ('假人', 'manosaba:standing', None, 'minecraft:exposed_copper_chain'),
    ('绳索', 'minecraft:lead', None, None),
    ('加压止血带', 'manosaba:tourniquet', None, 'minecraft:black_shulker_box'),
    ('空传送锚', 'manosaba:empty_anchor', None, 'minecraft:crying_obsidian'),
    ('实验性防御矩阵', 'manosaba:defensive_matrix', None, 'minecraft:crying_obsidian'),
    ('能量水晶', 'minecraft:glowstone', None, None),
    ('传送锚', 'manosaba:anchor', None, 'minecraft:respawn_anchor'),
    ('营火', 'minecraft:campfire', None, None),
]


class Assets:
    '''资源包优先、其次游戏本体。'''

    def __init__(self, jar_path, pack_path):
        self.jar = zipfile.ZipFile(jar_path)
        self.pack = zipfile.ZipFile(pack_path)
        self.pack_names = set(self.pack.namelist())
        self.jar_names = set(self.jar.namelist())

    def source(self, path):
        if path in self.pack_names:
            return self.pack, '资源包'
        if path in self.jar_names:
            return self.jar, '游戏本体'
        return None, None

    def json(self, ns, path):
        z, _ = self.source('assets/%s/%s' % (ns, path))
        if z is None:
            return None
        return json.loads(z.read('assets/%s/%s' % (ns, path)).decode('utf-8'))

    def texture(self, ref):
        '''ref 形如 manosaba:item/bandage；返回 RGBA 图与来源。'''
        ns, path = ref.split(':', 1) if ':' in ref else ('minecraft', ref)
        p = 'assets/%s/textures/%s.png' % (ns, path)
        z, src = self.source(p)
        if z is None:
            return None, None
        im = Image.open(io.BytesIO(z.read(p))).convert('RGBA')
        return im, src


def tint(im, color):
    r, g, b = (color >> 16) & 255, (color >> 8) & 255, color & 255
    out = im.copy()
    px = out.load()
    for y in range(out.height):
        for x in range(out.width):
            a = px[x, y][3]
            if a:
                px[x, y] = (px[x, y][0] * r // 255, px[x, y][1] * g // 255, px[x, y][2] * b // 255, a)
    return out


def first_frame(im):
    '''动画贴图取第一帧；其余尺寸原样保留。'''
    if im.height > im.width and im.height % im.width == 0:
        return im.crop((0, 0, im.width, im.width))
    return im


def fit_icon(im):
    '''游戏把贴图铺进 16×16 的格子里，高分辨率贴图按同样方式压到 32×32。'''
    if im.width > 16 or im.height > 16:
        return im.resize((32, 32), Image.LANCZOS)
    return im


def cube(top, side):
    '''把 16×16 的方块贴图画成物品栏里的立体方块图标（32×32）。'''
    S = 32
    top = first_frame(top).resize((16, 16), Image.NEAREST).convert('RGBA')
    side = first_frame(side).resize((16, 16), Image.NEAREST).convert('RGBA')
    out = Image.new('RGBA', (S, S), (0, 0, 0, 0))
    opx, tpx, spx = out.load(), top.load(), side.load()
    shade = (1.0, 0.8, 0.6)
    for y in range(S):
        for x in range(S):
            fx, fy = x + 0.5, y + 0.5
            u = fx / 2 - (fy - 8); v = (fy - 8) + fx / 2
            if 0 <= u < 16 and 0 <= v < 16:
                c = tpx[int(u), int(v)]; k = shade[0]
            else:
                u = fx; v = fy - 8 - fx / 2
                if 0 <= u < 16 and 0 <= v < 16:
                    c = spx[int(u), int(v)]; k = shade[1]
                else:
                    u = fx - 16; v = fy - 16 + u / 2
                    if not (0 <= u < 16 and 0 <= v < 16):
                        continue
                    c = spx[int(u), int(v)]; k = shade[2]
            if c[3]:
                opx[x, y] = (int(c[0] * k), int(c[1] * k), int(c[2] * k), c[3])
    return out


def pick_model(defn):
    '''从物品定义里取出界面里显示的模型。'''
    m = defn.get('model', defn)
    for _ in range(8):
        if not isinstance(m, dict):
            return None
        t = m.get('type', '').split(':')[-1]
        if t == 'model' or t == 'special':
            if t == 'special':
                base = m.get('base', '')
                return base if base else None
            return m.get('model')
        if t == 'select':
            for case in m.get('cases') or []:
                if 'gui' in (case.get('when') or []):
                    m = case.get('model'); break
            else:
                m = m.get('fallback')
            continue
        if t == 'composite':
            models = m.get('models') or []
            m = models[0] if models else None
            continue
        if t == 'condition':
            m = m.get('on_true') or m.get('on_false')
            continue
        if t == 'range_dispatch':
            m = m.get('fallback')
            continue
        return None
    return None


def render_icon(assets, model_id, tint_spec, fallback):
    '''返回 (图标, 备注)。'''
    notes = []
    defn = None
    for mid in (model_id, fallback):
        if not mid:
            continue
        ns, name = mid.split(':', 1)
        defn = assets.json(ns, 'items/%s.json' % name)
        if defn is not None:
            if mid != model_id:
                notes.append('外观 %s 不存在，按物品本体 %s 画' % (model_id, mid))
            break
        notes.append('没有 %s 的物品定义' % mid)
    if defn is None:
        return None, notes
    ref = pick_model(defn)
    if not ref:
        return None, notes + ['物品定义里没有可用的模型']
    if ':' not in ref:
        ref = 'minecraft:' + ref
    ns, path = ref.split(':', 1)
    model = assets.json(ns, 'models/%s.json' % path)
    if model is None:
        return None, notes + ['模型文件不存在：' + ref]
    textures = {}
    parents = []
    m = model
    for _ in range(12):
        if not isinstance(m, dict):
            break
        textures.update(m.get('textures') or {})
        parent = m.get('parent')
        if not parent:
            break
        if ':' not in parent:
            parent = 'minecraft:' + parent
        pns, ppath = parent.split(':', 1)
        parents.append(ppath)
        m = assets.json(pns, 'models/%s.json' % ppath)
    layers = [k for k in ('layer0', 'layer1', 'layer2') if k in textures]
    if layers:
        base = None
        for idx, key in enumerate(layers):
            im, src = assets.texture(textures[key])
            if im is None:
                notes.append('贴图缺失：' + textures[key]); continue
            im = first_frame(im)
            if tint_spec and tint_spec[0] == idx:
                im = tint(im, tint_spec[1])
            if base is None:
                base = im
            else:
                canvas = Image.new('RGBA', base.size, (0, 0, 0, 0))
                canvas.alpha_composite(im.resize(base.size, Image.NEAREST))
                base = Image.alpha_composite(base, canvas)
        if base is not None:
            return fit_icon(base), notes
    # 方块模型：整方块画成立体图标，其余取一张贴图平铺。
    def tex(key):
        ref2 = textures.get(key)
        return assets.texture(ref2)[0] if ref2 else None
    if any(p in ('block/cube', 'block/cube_all', 'block/cube_column', 'block/cube_bottom_top', 'block/cube_directional') for p in parents):
        top = tex('top') or tex('end') or tex('all') or tex('up') or tex('north')
        side = tex('side') or tex('all') or tex('north')
        if top is not None and side is not None:
            return cube(top, side), notes
    for key in ('all', 'side', 'north', 'particle', 'layer0', 'top'):
        im = tex(key)
        if im is not None:
            notes.append('立体模型 %s，按贴图 %s 平铺' % (ref, textures[key]))
            return fit_icon(first_frame(im)), notes
    for key, ref2 in textures.items():
        im, _ = assets.texture(ref2)
        if im is not None:
            notes.append('立体模型 %s，按贴图 %s 平铺' % (ref, ref2))
            return fit_icon(first_frame(im)), notes
    return None, notes + ['模型 %s 没有可用贴图' % ref]


def save_gui(assets, out_dir):
    '''保存原版工作台界面贴图；固定取游戏本体，不用资源包里的改版。'''
    gui_path = 'assets/minecraft/textures/gui/container/crafting_table.png'
    with open(os.path.join(out_dir, 'crafting_table.png'), 'wb') as f:
        f.write(assets.jar.read(gui_path))


def main():
    ap = argparse.ArgumentParser(description='生成合成表页面的九宫格底图与道具图标')
    ap.add_argument('--jar', default=DEFAULT_JAR, help='游戏本体 jar')
    ap.add_argument('--pack', default=DEFAULT_PACK, help='地图资源包 zip')
    ap.add_argument('--out', default=DEFAULT_OUT, help='输出目录')
    args = ap.parse_args()
    assets = Assets(args.jar, args.pack)
    os.makedirs(os.path.join(args.out, 'items'), exist_ok=True)
    for f in os.listdir(os.path.join(args.out, 'items')):
        if f.endswith('.png'):
            os.remove(os.path.join(args.out, 'items', f))
    for f in ('grid.png', 'campfire.png'):
        if os.path.exists(os.path.join(args.out, f)):
            os.remove(os.path.join(args.out, f))
    save_gui(assets, args.out)
    icons = {}
    report = []
    used = {}
    for name, model_id, tint_spec, fallback in ICONS:
        im, notes = render_icon(assets, model_id, tint_spec, fallback)
        if im is None:
            report.append('缺少图标：%s（%s）%s' % (name, model_id, '；'.join(notes)))
            continue
        key = '%s|%s|%s' % (model_id, tint_spec, fallback)
        if key in used:
            fn = used[key]
        else:
            base = model_id.split(':')[-1]
            if tint_spec:
                base += '_%06x' % tint_spec[1]
            fn = 'items/%s.png' % base
            if os.path.exists(os.path.join(args.out, fn)):
                n = 2
                while os.path.exists(os.path.join(args.out, 'items/%s_%d.png' % (base, n))):
                    n += 1
                fn = 'items/%s_%d.png' % (base, n)
            im.save(os.path.join(args.out, fn))
            used[key] = fn
        icons[name] = fn
        if notes:
            report.append('%s：%s' % (name, '；'.join(notes)))
        report.append('  %s -> %s  %dx%d  %s' % (name, fn, im.width, im.height, model_id))
    with open(os.path.join(args.out, 'icons.json'), 'w', encoding='utf-8', newline='\n') as f:
        json.dump(icons, f, ensure_ascii=False, indent=1, sort_keys=True)
        f.write('\n')
    print('已生成 %d 个图标与九宫格底图 -> %s' % (len(icons), args.out))
    for line in report:
        if not line.startswith('  '):
            print(line)
    sizes = {}
    for name, fn in icons.items():
        im = Image.open(os.path.join(args.out, fn))
        sizes.setdefault('%dx%d' % (im.width, im.height), []).append(name)
    for k, v in sizes.items():
        print('尺寸 %s：%d 个' % (k, len(v)))


if __name__ == '__main__':
    main()
