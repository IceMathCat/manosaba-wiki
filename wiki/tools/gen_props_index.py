"""由各道具页的汇总表合并生成 systems/props/index.md。

用法：python wiki/tools/gen_props_index.py
只读取各道具页里第一张以“名称 | 稀有度 | 效果摘要”为表头的表。
"""
import os
import re
import sys

WIKI = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PROPS = os.path.join(WIKI, 'pages', 'systems', 'props')
SOURCES = [
    ('common.md', '通用道具'),
    ('general.md', '物资池道具'),
    ('pack-tiroaw.md', 'Tiroaw'),
    ('pack-skadi.md', 'Skadi'),
    ('pack-myc.md', 'Myc'),
    ('pack-mtiao.md', 'Mtiao'),
    ('pack-songbing.md', 'Songbing'),
    ('pack-rain.md', 'Rain'),
    ('pack-anan.md', 'Anan'),
]
RARITY = ['灰', '白', '绿', '蓝', '紫', '橙', '红']
HEADER = ['名称', '稀有度', '效果摘要']
LINK = re.compile(r'^\[((?:[^\[\]]|\[[^\[\]]*\])+)\]\(((?:[^()\s]|\([^()\s]*\))+)\)$')


def split_row(line):
    s = line.strip()
    if s.startswith('|'):
        s = s[1:]
    if s.endswith('|'):
        s = s[:-1]
    return [c.strip() for c in re.split(r'(?<!\\)\|', s)]


def read_table(path):
    with open(path, encoding='utf-8') as f:
        lines = f.read().split('\n')
    for i, line in enumerate(lines):
        if line.startswith('|') and split_row(line) == HEADER:
            rows = []
            j = i + 2
            while j < len(lines) and lines[j].strip() and '|' in lines[j]:
                cells = split_row(lines[j])
                if len(cells) != 3:
                    raise SystemExit('%s 第 %d 行列数不是 3：%s' % (path, j + 1, lines[j]))
                rows.append(cells)
                j += 1
            return rows
    raise SystemExit('%s 里没有找到新版式的汇总表' % path)


def main():
    items = []
    counts = []
    for order, (name, label) in enumerate(SOURCES):
        path = os.path.join(PROPS, name)
        if not os.path.exists(path):
            raise SystemExit('缺少 ' + path)
        rows = read_table(path)
        counts.append((name, label, len(rows)))
        for cells in rows:
            title, rarity, summary = cells
            m = LINK.match(title)
            if m:
                text, anchor = m.group(1), m.group(2)
            else:
                text, anchor = title, '#' + title
            if not anchor.startswith('#'):
                raise SystemExit('%s 的名称链接不是页内锚点：%s' % (name, title))
            href = '%s%s' % (name, anchor)
            items.append({'order': order, 'name': text, 'href': href, 'rarity': rarity,
                          'summary': summary, 'src': name, 'label': label})
    items.sort(key=lambda it: (RARITY.index(it['rarity']) if it['rarity'] in RARITY else 99, it['order'], it['name']))
    out = ['# 道具总览', '',
           '本页由各道具页的汇总表合并生成，不要手改。共 %d 行，分布在 %d 个页面。' % (len(items), len(SOURCES)),
           '道具的完整规则见各自的来源页面。', '',
           '## 来源页面', '',
           '| 页面 | 行数 |', '|---|---|']
    for name, label, n in counts:
        out.append('| [%s](%s) | %d |' % (label, name, n))
    out += ['', '## 道具列表', '', '<!-- filter: 来源,稀有度 -->',
            '| 名称 | 稀有度 | 效果摘要 | 来源 |', '|---|---|---|---|']
    for it in items:
        out.append('| [%s](%s) | %s | %s | [%s](%s) |' % (
            it['name'], it['href'], it['rarity'], it['summary'], it['label'], it['src']))
    text = '\n'.join(out) + '\n'
    with open(os.path.join(PROPS, 'index.md'), 'w', encoding='utf-8', newline='\n') as f:
        f.write(text)
    print('已生成 index.md：%d 行' % len(items))
    return 0


if __name__ == '__main__':
    sys.exit(main())
