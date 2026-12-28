# -*- coding: utf-8 -*-
"""主题换色：粉色系 -> 暖黄色系（用户端 / 后台 / 控制台），纳入幂等生成流程。"""
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

# CSS 变量映射
VARS = [
  # 保留变量名，只换色值，避免 var(--pink-*) 引用失效
  ('--pink-50:#fff5f8',  '--pink-50:#fffcf0'),
  ('--pink-100:#ffe4ee', '--pink-100:#fff3c4'),
  ('--pink-200:#ffc9dd', '--pink-200:#ffe79a'),
  ('--pink-300:#ffa6c5', '--pink-300:#ffd966'),
  ('--pink-400:#ff7fae', '--pink-400:#ffc93c'),
  ('--pink-500:#ff5c96', '--pink-500:#f5b301'),
  ('--pink-600:#f0417d', '--pink-600:#e09b00'),
  ('--pink-700:#d12d64', '--pink-700:#b87b00'),
  ('--brand:#f0417d',    '--brand:#e09b00'),
  ('--brand-2:#ff7fae',  '--brand-2:#ffc93c'),
  ('--brand-soft:#fff0f6','--brand-soft:#fff8e1'),
  ('--brand-line:#ffe4ee','--brand-line:#ffe7a8'),
  ('--line:#f0e6eb',     '--line:#f0e9d8'),
  ('--text-1:#3d2530',   '--text-1:#3d3320'),
  ('--text-1:#2f2730',   '--text-1:#3d3320'),
  ('--text-2:#8a6b78',   '--text-2:#8a7a55'),
  ('--text-2:#7b6b74',   '--text-2:#8a7a55'),
  ('--text-3:#b9a0ab',   '--text-3:#b9a97c'),
  ('--text-3:#a99aa2',   '--text-3:#b9a97c'),
]

# 硬编码 hex 映射（长词优先）
HEX = [
  # 主色/强调色
  ('#ff5e9c','#f5b301'), ('#e5507f','#e09b00'), ('#ff7fae','#ffc93c'),
  ('#e0115f','#c88700'), ('#f0417d','#e09b00'), ('#ff5c96','#f5b301'),
  ('#d12d64','#b87b00'), ('#e2506b','#d19000'), ('#c9416b','#c88700'),
  ('#a34a72','#9c6b00'), ('#c07f1f','#c88700'),
  # 柔和背景
  ('#fffafc','#fffdf5'), ('#fff8fb','#fffcf0'), ('#fdf7fa','#fffcf2'),
  ('#fff0f6','#fff8e1'), ('#fff5f8','#fffcf0'), ('#ffe4ee','#fff3c4'),
  ('#ffd9e6','#ffe79a'), ('#ff9dc0','#ffd966'), ('#f6c9d9','#ffe3a3'),
  ('#ffe3ef','#fff3c4'), ('#fdf3f7','#fffcf2'), ('#fbeef4','#fff8e1'),
  ('#f8e6ee','#fff3d6'), ('#eed5e1','#f2e3b8'), ('#f3e7ee','#f7efd9'),
  ('#f5eef2','#faf4e3'), ('#f6f0f3','#faf6e8'), ('#f6f2f4','#faf7ea'),
  ('#f0e6eb','#f0e9d8'), ('#fff7e6','#fffaf0'), ('#ffe3ad','#ffe3a3'),
  ('#ffeef5','#fffaf0'), ('#fde3ec','#fff3c4'), ('#ffe0ec','#fff3c4'),
  ('#fff2f7','#fffcf2'), ('#f4efff','#fff8e1'), ('#e9f1ff','#fff8e1'),
  ('#ffecf3','#fff8e1'), ('#fdeaf2','#fff6d9'), ('#fff0f6','#fff8e1'),
  # 文字色
  ('#2f2730','#3d3320'), ('#3d2530','#3d3320'), ('#7b6b74','#8a7a55'),
  ('#a99aa2','#b9a97c'), ('#b797a5','#b9a97c'), ('#b9a0ab','#b9a97c'),
  # 阴影/边框 rgba 粉色
  ('rgba(208,45,100,','rgba(224,155,0,'), ('rgba(240,65,125,','rgba(224,155,0,'),
  ('rgba(255,92,150,','rgba(245,179,1,'), ('rgba(229,80,127,','rgba(224,155,0,'),
]

TARGETS = ['pink-ecommerce-app/index.html','admin/admin.html','console.html']

def process(path):
    text = path.read_text(encoding='utf-8')
    for a,b in VARS:
        text = text.replace(a,b)
    for a,b in HEX:
        text = text.replace(a,b)
    path.write_text(text, encoding='utf-8')
    return text

def main():
    for rel in TARGETS:
        p = ROOT/rel
        if p.exists():
            process(p)
            print('主题已切换:', rel)

if __name__ == '__main__':
    main()
