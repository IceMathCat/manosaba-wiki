"""在数据包源码里按正则搜索。

用法：python wiki/tools/grep.py '<正则>' [目录或文件] [--max=20]
默认搜索 datapacks/manosaba/data，输出 file:line: 内容（每行截断到 200 字符）。
"""
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DEFAULT = os.path.join(ROOT, 'datapacks', 'manosaba', 'data')


def main(argv):
    args = [a for a in argv if not a.startswith('--')]
    limit = 20
    for a in argv:
        if a.startswith('--max='):
            limit = int(a.split('=', 1)[1])
    if not args:
        print(__doc__)
        return 2
    pat = re.compile(args[0])
    target = args[1] if len(args) > 1 else DEFAULT
    files = []
    if os.path.isfile(target):
        files.append(target)
    else:
        for dp, dn, fn in os.walk(target):
            for f in sorted(fn):
                files.append(os.path.join(dp, f))
    shown = 0
    seen = set()
    total = 0
    for path in files:
        try:
            with open(path, encoding='utf-8') as f:
                for no, line in enumerate(f, 1):
                    if not pat.search(line):
                        continue
                    total += 1
                    text = line.rstrip()[:200]
                    if text in seen:
                        continue
                    seen.add(text)
                    if shown < limit:
                        print('%s:%d: %s' % (os.path.relpath(path, ROOT).replace(os.sep, '/'), no, text))
                        shown += 1
        except (UnicodeDecodeError, OSError):
            continue
    print('--- 匹配 %d 行，显示 %d 行' % (total, shown))
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
