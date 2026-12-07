#!/usr/bin/env python3
# -*- coding: utf-8 -*-
'''囚庭演定 Wiki 静态站点生成器。

只依赖 Python 标准库。读取 pages/ 下的 Markdown 与 nav.md，生成 site/ 下的静态网页。

用法：
    python build.py            生成 site/
    python build.py --check    只检查链接与导航，不写文件
    python build.py --single   另外生成单文件版 site/wiki-single.html
'''
import argparse
import base64
import datetime
import html
import json
import os
import re
import shutil
import sys
import urllib.parse

ROOT = os.path.dirname(os.path.abspath(__file__))
PAGES = os.path.join(ROOT, 'pages')
SITE = os.path.join(ROOT, 'site')
ASSETS = os.path.join(ROOT, 'assets')
SITE_NAME = '囚庭演定 Wiki'
# 搜索索引每页最多收录的正文长度（字符）。超过的页面只索引开头部分。
INDEX_CAP = 16000
# 稀有度汉字与游戏内等级名（来自 guide 图鉴）。
RARITY = {'灰': '厌恶之材', '白': '冗杂之物', '绿': '堪用之品', '蓝': '差可之具',
          '紫': '难遇之珍', '橙': '瑰稀之奇', '红': '传世之作'}
_ICONS = {}

CJK = '\u2e80-\u9fff\u3000-\u303f\uff00-\uffef'


def is_cjk(ch):
    return bool(ch) and bool(re.match('[' + CJK + ']', ch))


def join_lines(parts):
    out = ''
    for p in parts:
        if not out:
            out = p
            continue
        if out.endswith('  ') or out.endswith('\\'):
            out = out.rstrip('\\').rstrip() + '\n' + p
        elif is_cjk(out[-1]) and is_cjk(p[0]):
            out += p
        else:
            out += ' ' + p
    return out


class Renderer:
    FENCE = re.compile(r'^(\s*)(```+|~~~+)\s*([\w+-]*)\s*$')
    HEAD = re.compile(r'^(#{1,6})\s+(.*?)\s*#*\s*$')
    HR = re.compile(r'^\s*([-*_])(?:\s*\1){2,}\s*$')
    LIST = re.compile(r'^(\s*)([-*+]|\d+[.)])\s+(.*)$')
    SEP = re.compile(r'^\s*\|?\s*:?-{1,}:?\s*(?:\|\s*:?-{1,}:?\s*)*\|?\s*$')
    FILTER = re.compile(r'^<!--\s*filter:\s*(.+?)\s*-->\s*$')
    SEARCH = re.compile(r'^<!--\s*search:\s*(.+?)\s*-->\s*$')
    COLOR = re.compile(r'\{\{(#[0-9a-fA-F]{6}):([^{}\n]+)\}\}')
    NAME_HEADS = ('名称', '道具', '产物', '武器')
    RARITY_HEADS = ('稀有度', '品质')

    def __init__(self, src_rel):
        self.src_rel = src_rel.replace(os.sep, '/')
        self.links = []
        self.problems = []
        self.inline_assets = False
        self._links = None
        self.headings = []
        self.ids = {}
        self.plain = []
        self.current_rarity = None
        self.item_rarity = {}

    def slug_base(self, text):
        '''把标题文字转成锚点的基础形式，不登记重名。链接里的 #锚点 也按这个规则计算。'''
        s = re.sub(r'[^\w-]+', '-', text.strip().lower()).strip('-')
        return s or 'section'

    def slug(self, text):
        s = self.slug_base(text)
        n = self.ids.get(s, 0) + 1
        self.ids[s] = n
        return s if n == 1 else '%s-%d' % (s, n)

    def resolve(self, href):
        if re.match(r'^[a-zA-Z][a-zA-Z0-9+.-]*:', href) or href.startswith('//'):
            return href, True
        if href.startswith('#'):
            return '#' + urllib.parse.quote(self.slug_base(urllib.parse.unquote(href[1:])), safe='-_'), False
        path, _, frag = href.partition('#')
        path = urllib.parse.unquote(path)
        base = os.path.dirname(self.src_rel)
        target = os.path.normpath(os.path.join(base, path)).replace(os.sep, '/')
        if target.endswith('.md'):
            self.links.append(target)
            out = target[:-3] + '.html'
        else:
            self.links.append('asset:' + target)
            out = target
        rel = os.path.relpath(out, base or '.').replace(os.sep, '/')
        if frag:
            rel += '#' + urllib.parse.quote(self.slug_base(urllib.parse.unquote(frag)), safe='-_')
        return rel, False

    def text(self, s):
        '''写进搜索索引的纯文本：去掉颜色标记与链接语法。'''
        s = self.COLOR.sub(r'\2', s)
        return re.sub(r'\[([^\]]*)\]\([^)]*\)', r'\1', s)

    def collect_item_rarity(self, lines):
        '''从带稀有度列的表格收集 名称 -> 稀有度，供同页无稀有度列的武器表使用。'''
        mapping = {}
        i = 0
        n = len(lines)
        while i + 1 < n:
            line = lines[i]
            if '|' in line and '|' in lines[i + 1] and self.SEP.match(lines[i + 1]):
                head = self.split_row(line)
                name_col = next((k for k, h in enumerate(head) if h in self.NAME_HEADS), None)
                rarity_col = next((k for k, h in enumerate(head) if h in self.RARITY_HEADS), None)
                if name_col is not None and rarity_col is not None:
                    j = i + 2
                    while j < n and lines[j].strip() and '|' in lines[j]:
                        cells = self.split_row(lines[j])
                        if len(cells) > max(name_col, rarity_col):
                            name = self.text(cells[name_col]).strip()
                            rarity = cells[rarity_col].strip()
                            if name and rarity in RARITY:
                                if name not in mapping:
                                    mapping[name] = rarity
                                base = re.sub(r'[（(][^（）()]*[）)]$', '', name).strip()
                                if base and base != name and base not in mapping:
                                    mapping[base] = rarity
                        j += 1
                    i = j
                    continue
            i += 1
        return mapping

    # 合成表：页面里用 recipes 块写死配方数据，前端按数据画出九宫格。
    CRAFT_TYPES = {'shaped': '图形', 'shapeless': '无序', 'transmute': '转化', 'campfire': '营火'}

    def asset(self, rel):
        '''页面所在目录下的图片：登记到链接检查；单文件版里转成 data URI。'''
        target = os.path.normpath(os.path.join(os.path.dirname(self.src_rel), rel)).replace(os.sep, '/')
        self.links.append('asset:' + target)
        if self.inline_assets:
            with open(os.path.join(PAGES, target), 'rb') as f:
                return 'data:image/png;base64,' + base64.b64encode(f.read()).decode('ascii')
        return urllib.parse.quote(rel)

    def load_icons(self):
        path = os.path.join(PAGES, os.path.dirname(self.src_rel), 'img', 'crafting', 'icons.json')
        if path not in _ICONS:
            try:
                with open(path, encoding='utf-8') as f:
                    _ICONS[path] = json.load(f)
            except (OSError, ValueError):
                _ICONS[path] = {}
        return _ICONS[path]

    def item_links(self):
        '''道具名 -> 道具页链接，取自同目录 index.md 的汇总表。'''
        if self._links is None:
            out = {}
            try:
                with open(os.path.join(PAGES, os.path.dirname(self.src_rel), 'index.md'), encoding='utf-8') as f:
                    text = f.read()
            except OSError:
                text = ''
            for m in re.finditer(r'^\|\s*\[([^\]]+)\]\(([^)]+)\)\s*\|', text, re.M):
                if m.group(1) not in out:
                    out[m.group(1)] = self.resolve(m.group(2))[0]
            self._links = out
        return self._links

    def recipes(self, code):
        '''recipes 块：一份 JSON 写死全部配方，前端按它渲染九宫格。'''
        try:
            data = json.loads(code)
        except ValueError as e:
            self.problems.append('recipes 块的 JSON 有误：%s' % e)
            return '<p class="recipes-error">配方数据解析失败。</p>'
        icons = self.load_icons()
        all_links = self.item_links()
        plain = []
        rows = []
        used = set()

        def check(name):
            if name not in icons:
                self.problems.append('recipes 块缺少图标：%s' % name)
            used.add(name)
            plain.append(name)

        def alt_text(names):
            s = names[0]
            if len(names) > 1:
                s += '（可换成 %s）' % '、'.join(names[1:])
            return s

        for r in data.get('recipes', []):
            kind = r.get('type', 'shapeless')
            if kind not in self.CRAFT_TYPES:
                self.problems.append('recipes 块的 type 无效：%s' % kind)
            check(r.get('result', ''))
            mats = []
            for row in (r.get('grid') or []):
                for cell in row:
                    if cell:
                        for n in cell:
                            check(n)
                        mats.append(alt_text(cell))
            for it in (r.get('items') or []):
                names = [x for x in it if isinstance(x, str)]
                cnt = it[1] if len(it) > 1 and isinstance(it[1], int) else 1
                for n in names:
                    check(n)
                mats.append(alt_text(names) + (' ×%d' % cnt if cnt > 1 else ''))
            note = r.get('note', '')
            plain.extend([self.CRAFT_TYPES.get(kind, ''), ' '.join(mats), note])
            rows.append((r.get('rarity', ''), r.get('result', ''), self.CRAFT_TYPES.get(kind, ''), '、'.join(mats), note))
        payload = {
            'recipes': data.get('recipes', []),
            'icons': {n: self.asset('img/crafting/' + fn) for n, fn in icons.items() if n in used},
            'links': {n: u for n, u in all_links.items() if n in used},
            'gui': self.asset('img/crafting/crafting_table.png'),
            'types': self.CRAFT_TYPES,
            'rarity': RARITY,
        }
        for n, target in (data.get('links') or {}).items():
            payload['links'][n] = self.resolve(target)[0]
        self.plain.extend(plain)
        script = json.dumps(payload, ensure_ascii=False).replace('</', '<\\/')
        table = ['<noscript><table><thead><tr><th>产物</th><th>摆放</th><th>材料</th><th>说明</th></tr></thead><tbody>']
        for rar, name, kind, mats, note in rows:
            name_html = html.escape(name)
            if rar in RARITY:
                name_html = '<span class="quality-name rar-%s">%s</span>' % (rar, name_html)
            table.append('<tr><td>%s%s</td><td>%s</td><td>%s</td><td>%s</td></tr>' % (
                ('<span class="rar rar-%s">%s</span> ' % (rar, rar)) if rar in RARITY else '',
                name_html, html.escape(kind), html.escape(mats), html.escape(note)))
        table.append('</tbody></table></noscript>')
        return '<div class="recipes" id="recipes"></div><script type="application/json" id="recipes-data">%s</script>%s' % (
            script, ''.join(table))

    def cell(self, c):
        '''表格单元格：内容只有一个稀有度汉字时渲染成带颜色的标记。'''
        s = c.strip()
        if s in RARITY:
            return '<span class="rar rar-%s">%s</span>' % (s, s)
        return self.inline(c)

    def quality_cell(self, c, rarity):
        '''名称单元格：按稀有度上色，保留链接与其他行内格式。'''
        if rarity in RARITY and c.strip():
            return '<span class="quality-name rar-%s">%s</span>' % (rarity, self.cell(c))
        return self.cell(c)

    def inline(self, s):
        codes = []

        def stash(m):
            codes.append(m.group(1))
            return '\x00%d\x00' % (len(codes) - 1)

        s = re.sub(r'`([^`]+)`', stash, s)

        colors = []

        def stash_color(m):
            colors.append((m.group(1), m.group(2)))
            return '\x02%d\x02' % (len(colors) - 1)

        s = self.COLOR.sub(stash_color, s)
        s = html.escape(s, quote=False)

        def img(m):
            alt, src = m.group(1), m.group(2)
            url, ext = self.resolve(html.unescape(src))
            return '<img src="%s" alt="%s" loading="lazy">' % (html.escape(url, quote=True), alt)

        s = re.sub(r'!\[([^\]]*)\]\(([^)\s]+)\)', img, s)

        def link(m):
            text, href = m.group(1), m.group(2)
            url, ext = self.resolve(html.unescape(href))
            attrs = ' target="_blank" rel="noopener"' if ext else ''
            return '<a href="%s"%s>%s</a>' % (html.escape(url, quote=True), attrs, text)

        # 链接文字允许一层方括号，链接目标允许一层圆括号，例如 [[AR]-TiCl₄(l)](#[AR]-TiCl₄(l))。
        s = re.sub(r'\[((?:[^\[\]]|\[[^\[\]]*\])+)\]\(((?:[^()\s]|\([^()\s]*\))+)\)', link, s)
        s = re.sub(r'\*\*(.+?)\*\*', r'<strong>\1</strong>', s)
        s = re.sub(r'(?<!\*)\*([^*\n]+)\*(?!\*)', r'<em>\1</em>', s)
        s = re.sub(r'~~(.+?)~~', r'<del>\1</del>', s)
        s = re.sub(r'&lt;(https?://[^\s&]+)&gt;', r'<a href="\1" target="_blank" rel="noopener">\1</a>', s)
        s = s.replace('\n', '<br>\n')

        def unstash(m):
            return '<code>' + html.escape(codes[int(m.group(1))], quote=False) + '</code>'

        def unstash_color(m):
            color, label = colors[int(m.group(1))]
            return '<span class="plugin-name" style="color:%s">%s</span>' % (
                color, html.escape(label, quote=False))

        s = re.sub(r'\x02(\d+)\x02', unstash_color, s)
        return re.sub(r'\x00(\d+)\x00', unstash, s)

    def split_row(self, line):
        line = line.strip()
        if line.startswith('|'):
            line = line[1:]
        if line.endswith('|') and not line.endswith('\\|'):
            line = line[:-1]
        cells, buf, i = [], '', 0
        while i < len(line):
            c = line[i]
            if c == '\\' and i + 1 < len(line) and line[i + 1] == '|':
                buf += '|'; i += 2; continue
            if c == '|':
                cells.append(buf.strip()); buf = ''; i += 1; continue
            buf += c; i += 1
        cells.append(buf.strip())
        return cells

    def blocks(self, lines):
        out = []
        i = 0
        n = len(lines)
        pending = None
        pending_search = None
        while i < n:
            line = lines[i]
            if not line.strip():
                i += 1; continue
            m = self.FILTER.match(line)
            if m:
                pending = [c.strip() for c in m.group(1).split(',') if c.strip()]
                i += 1; continue
            m = self.SEARCH.match(line)
            if m:
                pending_search = [c.strip() for c in m.group(1).split(',') if c.strip()]
                i += 1; continue
            m = self.FENCE.match(line)
            if m:
                mark, lang = m.group(2)[0] * 3, m.group(3)
                body = []
                i += 1
                while i < n and not lines[i].strip().startswith(mark):
                    body.append(lines[i]); i += 1
                i += 1
                code = '\n'.join(body)
                if lang == 'dev':
                    # 开发者备注：默认折叠，不进搜索索引。
                    saved = self.plain
                    self.plain = []
                    inner = ''.join(self.blocks(body))
                    self.plain = saved
                    out.append('<details class="devnote"><summary>实现备注（开发者向）</summary>'
                               '<div class="devbody">%s</div></details>' % inner)
                    continue
                if lang == 'recipes':
                    out.append(self.recipes(code))
                    continue
                self.plain.append(code)
                cls = ' class="lang-%s"' % html.escape(lang, quote=True) if lang else ''
                out.append('<pre><code%s>%s</code></pre>' % (cls, html.escape(code, quote=False)))
                continue
            m = self.HEAD.match(line)
            if m:
                level, text = len(m.group(1)), m.group(2)
                plain = self.COLOR.sub(r'\2', text)
                plain = re.sub(r'[`*]', '', plain).strip()
                sid = self.slug(plain)
                if plain in RARITY:
                    self.current_rarity = plain
                    disp = '%s %s' % (plain, RARITY[plain])
                    self.headings.append((level, disp, sid))
                    self.plain.append(disp)
                    inner = '<span class="rar rar-%s">%s</span>%s' % (plain, plain, RARITY[plain])
                    out.append('<h%d id="%s" class="rar-h">%s</h%d>' % (level, html.escape(sid, quote=True), inner, level))
                else:
                    if level <= 2:
                        self.current_rarity = None
                    inner = self.inline(text)
                    if level == 3 and self.current_rarity in RARITY:
                        inner = '<span class="quality-name rar-%s">%s</span>' % (self.current_rarity, inner)
                    self.headings.append((level, plain, sid))
                    self.plain.append(plain)
                    out.append('<h%d id="%s">%s</h%d>' % (level, html.escape(sid, quote=True), inner, level))
                i += 1; continue
            if self.HR.match(line):
                out.append('<hr>'); i += 1; continue
            if '|' in line and i + 1 < n and '|' in lines[i + 1] and self.SEP.match(lines[i + 1]):
                head = self.split_row(line)
                aligns = []
                for c in self.split_row(lines[i + 1]):
                    aligns.append('center' if c.startswith(':') and c.endswith(':') else 'right' if c.endswith(':') else '')
                i += 2
                rows = []
                while i < n and lines[i].strip() and '|' in lines[i]:
                    rows.append(self.split_row(lines[i])); i += 1
                t = ['<table>', '<thead><tr>']
                for k, c in enumerate(head):
                    a = aligns[k] if k < len(aligns) else ''
                    t.append('<th%s>%s</th>' % (' style="text-align:%s"' % a if a else '', self.cell(c)))
                    self.plain.append(self.text(c))
                t.append('</tr></thead><tbody>')
                name_col = next((k for k, h in enumerate(head) if h in self.NAME_HEADS), None)
                rarity_col = next((k for k, h in enumerate(head) if h in self.RARITY_HEADS), None)
                for r in rows:
                    row_rarity = None
                    if rarity_col is not None and rarity_col < len(r):
                        rv = r[rarity_col].strip()
                        if rv in RARITY:
                            row_rarity = rv
                    t.append('<tr>')
                    for k in range(len(head)):
                        c = r[k] if k < len(r) else ''
                        a = aligns[k] if k < len(aligns) else ''
                        if name_col is not None and k == name_col:
                            qr = row_rarity
                            if qr is None and head[k] in ('武器', '道具', '产物'):
                                qr = self.item_rarity.get(self.text(c).strip())
                            cell_html = self.quality_cell(c, qr)
                        else:
                            cell_html = self.cell(c)
                        t.append('<td%s>%s</td>' % (' style="text-align:%s"' % a if a else '', cell_html))
                        self.plain.append(self.text(c))
                    t.append('</tr>')
                t.append('</tbody></table>')
                table_html = ''.join(t)
                if pending or pending_search:
                    attrs = ''
                    if pending:
                        attrs += ' data-filter="%s"' % html.escape(','.join(pending), quote=True)
                    if pending_search:
                        cols = []
                        for name in pending_search:
                            for k, h in enumerate(head):
                                if h == name:
                                    cols.append(str(k)); break
                        if cols:
                            attrs += ' data-search="%s"' % ','.join(cols)
                    table_html = '<div class="ftable"%s>%s</div>' % (attrs, table_html)
                    pending = None
                    pending_search = None
                out.append(table_html); continue
            if line.lstrip().startswith('>'):
                body = []
                while i < n and lines[i].lstrip().startswith('>'):
                    body.append(re.sub(r'^\s*>\s?', '', lines[i])); i += 1
                out.append('<blockquote>%s</blockquote>' % ''.join(self.blocks(body)))
                continue
            if self.LIST.match(line):
                h, i = self.list_block(lines, i)
                out.append(h); continue
            para = []
            while i < n and lines[i].strip():
                l = lines[i]
                if para and (self.HEAD.match(l) or self.FENCE.match(l) or self.HR.match(l) or self.LIST.match(l) or l.lstrip().startswith('>')):
                    break
                if para and '|' in l and i + 1 < n and self.SEP.match(lines[i + 1]):
                    break
                raw = l.rstrip()
                s = l.strip()
                if raw.endswith('  '):
                    s += '  '
                para.append(s); i += 1
            text = join_lines(para)
            self.plain.append(self.text(text))
            out.append('<p>%s</p>' % self.inline(text))
        return out

    def list_block(self, lines, i):
        n = len(lines)
        items = []
        while i < n:
            line = lines[i]
            m = self.LIST.match(line)
            if m:
                items.append({'indent': len(m.group(1).expandtabs(4)),
                              'kind': 'ol' if m.group(2)[0].isdigit() else 'ul',
                              'lines': [m.group(3)]})
                i += 1; continue
            if not line.strip():
                j = i + 1
                while j < n and not lines[j].strip():
                    j += 1
                if j < n and self.LIST.match(lines[j]):
                    i = j; continue
                break
            if items:
                cur = items[-1]
                ind = len(line) - len(line.lstrip())
                if ind > cur['indent']:
                    cur['lines'].append(line[min(ind, cur['indent'] + 2):]); i += 1; continue
            break
        if not items:
            return '', i
        base = min(it['indent'] for it in items)
        rendered = []
        for it in items:
            inner = self.blocks(it['lines'])
            if len(inner) == 1 and inner[0].startswith('<p>') and inner[0].endswith('</p>'):
                inner_html = inner[0][3:-4]
            else:
                inner_html = ''.join(inner)
            rendered.append((it['indent'] - base, it['kind'], inner_html))
        out = []
        stack = []
        for ind, kind, inner_html in rendered:
            while stack and stack[-1][0] > ind:
                out.append('</li></%s>' % stack.pop()[1])
            if stack and stack[-1][0] == ind:
                out.append('</li>')
                if stack[-1][1] != kind:
                    out.append('</%s><%s>' % (stack[-1][1], kind))
                    stack[-1] = (ind, kind)
            else:
                out.append('<%s>' % kind)
                stack.append((ind, kind))
            out.append('<li>%s' % inner_html)
        while stack:
            out.append('</li></%s>' % stack.pop()[1])
        return ''.join(out), i

    def render(self, text):
        lines = text.replace('\r\n', '\n').replace('\r', '\n').split('\n')
        self.item_rarity = self.collect_item_rarity(lines)
        body = ''.join(self.blocks(lines))
        title = next((t for lv, t, _ in self.headings if lv == 1), self.src_rel)
        return body, title


def parse_nav(path):
    root = []
    stack = [(-1, root)]
    with open(path, encoding='utf-8') as f:
        for raw in f:
            line = raw.rstrip('\n')
            m = re.match(r'^(\s*)-\s+(.*)$', line)
            if not m:
                continue
            indent = len(m.group(1).expandtabs(4))
            body = m.group(2).strip()
            hidden = '<!-- hidden -->' in body
            if hidden:
                body = body.replace('<!-- hidden -->', '').strip()
            lm = re.match(r'\[([^\]]*)\]\(([^)]+)\)', body)
            label = lm.group(1) if lm else body
            node = {'label': label if label else '*', 'href': lm.group(2) if lm else None,
                    'children': [], 'hidden': hidden}
            while stack and stack[-1][0] >= indent:
                stack.pop()
            stack[-1][1].append(node)
            stack.append((indent, node['children']))
    return root


DEV_GROUP = '开发'
DEV_PAGES = ('reference/function-index.md', 'reference/item-index.md', 'reference/known-issues.md')
GENERAL_PAGES = ('reference/credits.md',)


def audience_map(nav):
    '''每个页面面向谁：玩家向、开发者向、通用；首页没有标记。'''
    out = {}

    def walk(nodes, group):
        for node in nodes:
            g = node['label'] if group is None else group
            if node['href']:
                t = os.path.normpath(node['href']).replace(os.sep, '/')
                if t == 'index.md':
                    out[t] = ''
                elif g == DEV_GROUP or t in DEV_PAGES:
                    out[t] = '开发者向'
                elif t in GENERAL_PAGES:
                    out[t] = '通用'
                else:
                    out[t] = '玩家向'
            walk(node['children'], g)
    walk(nav, None)
    return out


def nav_data(nodes, titles, top=False):
    '''把 nav.md 解析出的树转成前端用的精简结构：l 标签，p 页面 id，c 子节点。'''
    out = []
    for node in nodes:
        if node.get('hidden'):
            continue
        target = os.path.normpath(node['href']).replace(os.sep, '/') if node['href'] else None
        label = titles.get(target, node['label']) if node['label'] == '*' else node['label']
        item = {'l': label, 'p': target[:-3] if target else None, 'c': nav_data(node['children'], titles)}
        if top and label == DEV_GROUP and node['children']:
            item['d'] = 1
        out.append(item)
    return out


TEMPLATE = '''<!DOCTYPE html>
<html lang="zh-CN">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>%(title)s - %(site)s</title>
<link rel="stylesheet" href="%(prefix)sassets/style.css">
</head>
<body>
<header class="top">
<a class="brand" href="%(prefix)sindex.html">%(site)s</a>%(aud)s
<div class="search">
<input id="q" type="search" placeholder="搜索" autocomplete="off" aria-label="搜索">
<div id="results" class="results" hidden></div>
</div>
<button id="menu" class="menu" type="button" aria-label="显示目录">目录</button>
</header>
<div class="layout">
<nav class="side" id="side"></nav>
<main class="content">
<article>%(body)s</article>
<footer class="foot">最后修改：%(mtime)s　源文件：pages/%(src)s</footer>
</main>
%(toc)s
</div>
<script>window.WIKI_PAGE="%(id)s";</script>
<script src="%(prefix)sassets/nav.js"></script>
<script src="%(prefix)sassets/search-index.js"></script>
<script src="%(prefix)sassets/app.js"></script>
</body>
</html>
'''


def page_template(title, body, toc, prefix, src_rel, mtime, audience=''):
    aud_cls = {'开发者向': 'aud-dev', '通用': 'aud-gen'}.get(audience, 'aud-player')
    aud_html = '<span class="aud %s">%s</span>' % (aud_cls, audience) if audience else ''
    toc_html = ''
    if toc:
        items = []
        for lv, text, sid in toc:
            cls = ' class="sub"' if lv > 2 else ''
            items.append('<li%s><a href="#%s">%s</a></li>' % (cls, urllib.parse.quote(sid, safe='-_'), html.escape(re.sub(r'[`*]', '', text))))
        toc_html = '<aside class="toc"><div class="toc-title">本页目录</div><ul>%s</ul></aside>' % ''.join(items)
    return TEMPLATE % {
        'title': html.escape(title) if title != SITE_NAME else SITE_NAME,
        'site': SITE_NAME,
        'aud': aud_html,
        'prefix': prefix,
        'id': src_rel[:-3],
        'body': body,
        'toc': toc_html,
        'src': html.escape(src_rel),
        'mtime': mtime,
    }


def build(check_only=False, single=False):
    nav = parse_nav(os.path.join(ROOT, 'nav.md'))
    pages = []
    for dp, dn, fn in os.walk(PAGES):
        for f in sorted(fn):
            if f.endswith('.md'):
                pages.append(os.path.relpath(os.path.join(dp, f), PAGES).replace(os.sep, '/'))
    pages.sort()
    rendered = {}
    index = []
    problems = []
    for rel in pages:
        path = os.path.join(PAGES, rel)
        with open(path, encoding='utf-8') as f:
            text = f.read()
        r = Renderer(rel)
        body, title = r.render(text)
        rendered[rel] = (r, body, title, datetime.date.fromtimestamp(os.path.getmtime(path)).isoformat())
        plain = re.sub(r'\s+', ' ', ' '.join(r.plain)).strip()
        index.append({'t': title, 'u': rel[:-3] + '.html', 'h': [t for lv, t, _ in r.headings if lv > 1], 'x': plain[:INDEX_CAP]})
    known = set(pages)
    titles = {rel: v[2] for rel, v in rendered.items()}
    aud = audience_map(nav)
    for rel, (r, body, title, mtime) in rendered.items():
        for target in r.links:
            if target.startswith('asset:'):
                if not os.path.exists(os.path.join(PAGES, target[6:])):
                    problems.append('%s -> 资源不存在 %s' % (rel, target[6:]))
            elif target not in known:
                problems.append('%s -> 页面不存在 %s' % (rel, target))
        for msg in r.problems:
            problems.append('%s -> %s' % (rel, msg))
    nav_targets = set()

    def walk(nodes):
        for node in nodes:
            if node['href']:
                nav_targets.add(os.path.normpath(node['href']).replace(os.sep, '/'))
            walk(node['children'])
    walk(nav)
    for rel in pages:
        if rel.startswith('systems/props/items/') and rel.endswith('.md'):
            continue
        if rel not in nav_targets:
            problems.append('%s 未出现在 nav.md' % rel)
    for t in sorted(nav_targets):
        if t not in known:
            problems.append('nav.md 指向不存在的页面 %s' % t)
    if problems:
        print('发现 %d 个问题：' % len(problems))
        for p in problems:
            print('  - ' + p)
    else:
        print('链接与导航检查通过（%d 个页面）。' % len(pages))
    if check_only:
        return 1 if problems else 0
    if os.path.isdir(SITE):
        shutil.rmtree(SITE)
    os.makedirs(os.path.join(SITE, 'assets'))
    total = 0
    for rel, (r, body, title, mtime) in rendered.items():
        depth = rel.count('/')
        prefix = '../' * depth
        toc = [(lv, t, sid) for lv, t, sid in r.headings if lv in (2, 3)]
        if len(toc) < 2:
            toc = []
        html_text = page_template(title, body, toc, prefix, rel, mtime, aud.get(rel, '玩家向'))
        dest = os.path.join(SITE, rel[:-3] + '.html')
        os.makedirs(os.path.dirname(dest), exist_ok=True)
        with open(dest, 'w', encoding='utf-8', newline='\n') as f:
            f.write(html_text)
        total += len(html_text.encode('utf-8'))
    for dp, dn, fn in os.walk(PAGES):
        for f in fn:
            if not f.endswith('.md'):
                src = os.path.join(dp, f)
                dest = os.path.join(SITE, os.path.relpath(src, PAGES))
                os.makedirs(os.path.dirname(dest), exist_ok=True)
                shutil.copyfile(src, dest)
                total += os.path.getsize(dest)
    for name in ('style.css', 'app.js'):
        shutil.copyfile(os.path.join(ASSETS, name), os.path.join(SITE, 'assets', name))
        total += os.path.getsize(os.path.join(ASSETS, name))
    with open(os.path.join(SITE, 'assets', 'nav.js'), 'w', encoding='utf-8', newline='\n') as f:
        f.write('window.WIKI_NAV=' + json.dumps(nav_data(nav, titles, top=True), ensure_ascii=False, separators=(',', ':')) + ';')
    total += os.path.getsize(os.path.join(SITE, 'assets', 'nav.js'))
    with open(os.path.join(SITE, 'assets', 'search-index.js'), 'w', encoding='utf-8', newline='\n') as f:
        f.write('window.WIKI_INDEX=' + json.dumps(index, ensure_ascii=False, separators=(',', ':')) + ';')
    total += os.path.getsize(os.path.join(SITE, 'assets', 'search-index.js'))
    if single:
        total += write_single(nav, rendered)
    print('已生成 site/：%d 个页面，合计 %.1f KB。' % (len(pages), total / 1024))
    return 1 if problems else 0


def write_single(nav, rendered):
    with open(os.path.join(ASSETS, 'style.css'), encoding='utf-8') as f:
        css = f.read()
    with open(os.path.join(ASSETS, 'app.js'), encoding='utf-8') as f:
        js = f.read()
    out = ['<!DOCTYPE html><html lang="zh-CN"><head><meta charset="utf-8">',
           '<meta name="viewport" content="width=device-width, initial-scale=1">',
           '<title>%s（单文件版）</title><style>%s</style></head><body>' % (SITE_NAME, css),
           '<header class="top"><a class="brand" href="#p-index">%s</a>' % SITE_NAME,
           '<div class="search"><input id="q" type="search" placeholder="搜索" autocomplete="off" aria-label="搜索"><div id="results" class="results" hidden></div></div>',
           '<button id="menu" class="menu" type="button" aria-label="显示目录">目录</button></header>',
           '<div class="layout"><nav class="side" id="side"></nav><main class="content">']
    index = []
    for rel, (r, body, title, mtime) in rendered.items():
        pid = 'p-' + rel[:-3].replace('/', '-')
        r2 = Renderer(rel)
        r2.inline_assets = True
        with open(os.path.join(PAGES, rel), encoding='utf-8') as f:
            body2, _ = r2.render(f.read())
        out.append('<article id="%s" class="single">%s<p class="back"><a href="#p-index">返回顶部</a></p></article>' % (pid, body2))
        index.append({'t': title, 'u': '#' + pid, 'h': [t for lv, t, _ in r.headings if lv > 1], 'x': re.sub(r'\s+', ' ', ' '.join(r.plain)).strip()[:INDEX_CAP]})
    out.append('</main></div>')
    out.append('<script>window.WIKI_PAGE="";window.WIKI_NAV=%s;window.WIKI_INDEX=%s;%s</script>' % (
        json.dumps(nav_data(nav, {k: v[2] for k, v in rendered.items()}, top=True), ensure_ascii=False, separators=(',', ':')),
        json.dumps(index, ensure_ascii=False, separators=(',', ':')), js))
    out.append('</body></html>')
    text = '\n'.join(out)
    path = os.path.join(SITE, 'wiki-single.html')
    with open(path, 'w', encoding='utf-8', newline='\n') as f:
        f.write(text)
    print('已生成单文件版 site/wiki-single.html：%.1f KB。' % (len(text.encode('utf-8')) / 1024))
    return len(text.encode('utf-8'))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description='生成囚庭演定 Wiki 静态站点')
    ap.add_argument('--check', action='store_true', help='只检查链接与导航')
    ap.add_argument('--single', action='store_true', help='另外生成单文件版')
    args = ap.parse_args()
    sys.exit(build(args.check, args.single))
