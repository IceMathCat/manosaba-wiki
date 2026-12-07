"""检查玩家向页面的正文里是否残留源码标识符。

用法：python wiki/tools/player_lint.py [文件或目录 ...]
默认检查 overview、gameplay、systems、world 四个目录。dev 与 reference 目录不检查。
规则：先去掉 ```dev 代码块，再在正文里找命名空间 id、文件名、选择器、命令术语、
积分项名与行内代码。输出每页的命中数与样例，供人工判断。
"""
import os
import re
import sys

WIKI = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PAGES = os.path.join(WIKI, 'pages')
PLAYER_DIRS = ('overview', 'gameplay', 'systems', 'world')
DEV_BLOCK = re.compile(r'^```dev\s*$.*?^```\s*$', re.S | re.M)
PATTERNS = [
    ('命名空间 id', re.compile(r'\b[a-z][a-z0-9_]*:[a-z0-9_/.]+')),
    ('源码文件名', re.compile(r'[\w\-./]+\.(?:mcfunction|json|mcmeta|dat|zip|py)\b')),
    ('选择器', re.compile(r'@[saepn]\b')),
    ('命令或组件', re.compile(r'\b(?:scoreboard|execute|tellraw|advancement|item_model|custom_data|macro|storage|namespace|function|playsound|particle|effect|clear|tag)\b', re.I)),
    ('开发术语', re.compile(r'积分项|计分板|函数标签|谓词|命名空间|宏参数|NBT|命令存储|虚拟玩家|调用点|调用了|进度文件')),
    ('行内代码', re.compile(r'`[^`\n]+`')),
]
WHITELIST = {'HP', 'MP'}


def scoreboard_names():
    path = os.path.join(PAGES, 'dev', 'scoreboards.md')
    names = set()
    if os.path.exists(path):
        with open(path, encoding='utf-8') as f:
            for line in f:
                m = re.match(r'\|\s*`([^`]+)`\s*\|', line)
                if m and len(m.group(1)) >= 2:
                    names.add(m.group(1))
    return names - WHITELIST


def check(path, names):
    with open(path, encoding='utf-8') as f:
        text = f.read()
    text = DEV_BLOCK.sub('', text)
    hits = []
    for no, line in enumerate(text.split('\n'), 1):
        line = re.sub(r'https?://\S+', '', line)
        for label, pat in PATTERNS:
            for m in pat.finditer(line):
                hits.append((no, label, m.group(0)[:60]))
        for n in names:
            if re.search(r'(?<![\w`])' + re.escape(n) + r'(?![\w`])', line):
                hits.append((no, '积分项名', n))
    return hits


def main(argv):
    names = scoreboard_names()
    targets = []
    roots = argv or [os.path.join(PAGES, d) for d in PLAYER_DIRS]
    for a in roots:
        if os.path.isfile(a):
            targets.append(a)
        else:
            for dp, dn, fn in os.walk(a):
                for f in sorted(fn):
                    if f.endswith('.md'):
                        targets.append(os.path.join(dp, f))
    bad = 0
    total = 0
    for path in sorted(targets):
        hits = check(path, names)
        if not hits:
            continue
        bad += 1
        total += len(hits)
        by = {}
        for no, label, s in hits:
            by.setdefault(label, []).append(s)
        summary = '，'.join('%s %d' % (k, len(v)) for k, v in by.items())
        print('%s  共 %d 处：%s' % (os.path.relpath(path, WIKI).replace(os.sep, '/'), len(hits), summary))
        seen = set()
        for no, label, s in hits:
            key = (label, s)
            if key in seen or len(seen) >= 14:
                continue
            seen.add(key)
            print('   第 %d 行 %s：%s' % (no, label, s))
    print('检查 %d 个文件，%d 个有命中，共 %d 处' % (len(targets), bad, total))
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
