#!/usr/bin/env python3
"""已退役的旧版道具总览生成器（请勿运行）。

旧脚本只合并 9 个旧道具页，并写出旧版四列 index.md；在 beta2.5.0 下运行会覆盖 gen_props_items.py
生成的新 index（丢掉新道具页、新来源包与获取方式列）。

现在统一使用：
  MANOSABA_WORLD=<世界目录> python wiki/tools/gen_props_items.py  # 生成 items/ 与 index.md
  MANOSABA_WORLD=<世界目录> python wiki/tools/gen_props_by_source.py # 生成 by-source.md
完整顺序见 wiki/README.md 的“生成器”说明。
"""
import sys


def main():
    print("gen_props_index.py 已退役：它会写入旧格式的 index.md。请改用 gen_props_items.py（配合 gen_props_by_source.py）。", file=sys.stderr)
    return 1


if __name__ == "__main__":
    sys.exit(main())
