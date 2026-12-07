"""检查 wiki/pages 下的 Markdown：首行标题、表格列数、代码块闭合、换行与空白。

用法：python wiki/tools/lint.py [文件或目录 ...]，不带参数时检查全部页面。
只报告错误，不报告风格问题。
"""
import os
import re
import sys

WIKI = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PAGES = os.path.join(WIKI, 'pages')
FENCE = re.compile(r'^\s*(```+|~~~+)\s*([\w+-]*)\s*$')
SEP = re.compile(r'^\s*\|?\s*:?-{1,}:?\s*(?:\|\s*:?-{1,}:?\s*)*\|?\s*$')


def cols(line):
    s = line.strip()
    if s.startswith('|'):
        s = s[1:]
    if s.endswith('|'):
        s = s[:-1]
    return len(re.split(r'(?<!\\)\|', s))


def check(path):
    errs = []
    with open(path, 'rb') as f:
        raw = f.read()
    if raw.startswith(b'\xef\xbb\xbf'):
        errs.append('文件带 BOM')
    if b'\r' in raw:
        errs.append('含 CR 换行')
    try:
        text = raw.decode('utf-8')
    except UnicodeDecodeError:
        return ['不是 UTF-8 编码']
    lines = text.split('\n')
    if not lines or not lines[0].startswith('# '):
        errs.append('首行不是 # 标题')
    if lines and lines[-1] != '':
        errs.append('文件末尾缺少换行')
    fence = None
    for i, line in enumerate(lines):
        no = i + 1
        if line.rstrip() != line:
            errs.append('第 %d 行行尾有空白' % no)
        if '\t' in line:
            errs.append('第 %d 行含制表符' % no)
        m = FENCE.match(line)
        if m:
            mark = m.group(1)[0] * 3
            if fence is None:
                fence = mark
            elif line.strip().startswith(fence):
                fence = None
            continue
        if fence:
            continue
        if '|' in line and i + 1 < len(lines) and SEP.match(lines[i + 1]):
            want = cols(line)
            j = i + 2
            while j < len(lines) and lines[j].strip() and '|' in lines[j]:
                if cols(lines[j]) != want:
                    errs.append('第 %d 行表格列数不一致' % (j + 1))
                j += 1
    if fence:
        errs.append('代码块未闭合')
    return errs


def main(argv):
    targets = []
    for a in argv:
        if os.path.isfile(a):
            targets.append(a)
        else:
            for dp, dn, fn in os.walk(a):
                for f in sorted(fn):
                    if f.endswith('.md'):
                        targets.append(os.path.join(dp, f))
    if not targets:
        for dp, dn, fn in os.walk(PAGES):
            for f in sorted(fn):
                if f.endswith('.md'):
                    targets.append(os.path.join(dp, f))
    bad = 0
    for path in sorted(targets):
        errs = check(path)
        if errs:
            bad += 1
            print(os.path.relpath(path, WIKI).replace(os.sep, '/'))
            for e in errs[:20]:
                print('   ' + e)
    print('检查 %d 个文件，%d 个有问题' % (len(targets), bad))
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
