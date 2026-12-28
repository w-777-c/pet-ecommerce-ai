# -*- coding: utf-8 -*-
"""给用户端与运营后台注入云数据库网关脚本（纳入 convert_pet 流程，保证幂等）"""
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MARKER = '<!-- cloud-db-gw -->'
SDK = '<script src="https://cdn.jsdelivr.net/npm/@tencent-ai/workbuddy-cloud-sdk@dev/lib/index.global.js"></script>'
# 改网关脚本时递增版本号，强制浏览器/微信重新下载，避免旧 JS 缓存导致修复不生效
GW_VERSION = '8'
GW_SRC = '../assets/cloud-db.js?v=' + GW_VERSION
TARGETS = [
    (ROOT / 'pink-ecommerce-app' / 'index.html'),
    (ROOT / 'admin' / 'admin.html'),
]
# 首页残留的母婴文案（每次生成都纠正，保证幂等）
COPY_FIXES = [
    ('618 宝贝狂欢节', '618 萌宠狂欢节'),
    ('data-art="milkCan"></div>宠物奶粉', 'data-art="milkCan"></div>主粮零食'),
    ('data-art="riceCereal"></div>营养餐', 'data-art="riceCereal"></div>零食肉干'),
    ('data-art="stroller"></div>童车床', 'data-art="stroller"></div>出行装备'),
    ('quickAsk(\'1岁2个月毛孩子，宠物奶粉怎么选？预算300以内\')', 'quickAsk(\'1岁2个月毛孩子，宠物主粮怎么选？预算300以内\')'),
    ('1岁2个月毛孩子，宠物奶粉怎么选？', '1岁2个月毛孩子，宠物主粮怎么选？'),
    ('搜索宠物奶粉、宠物尿垫、玩具…', '搜索主粮零食、宠物尿垫、玩具…'),
    ('比如「宠物奶粉」「宠物尿垫」', '比如「主粮零食」「宠物尿垫」'),
    ('经本地网关真实转发（无跨域限制）', '经云端网关转发（免密钥）'),
]


def main():
    count = 0
    for target in TARGETS:
        text = target.read_text(encoding='utf-8')
        for old, new in COPY_FIXES:
            text = text.replace(old, new)
        # 已注入过的页面也校正脚本版本，保证重跑 convert_pet 不会把版本号冲掉
        text = re.sub(
            r'<script src="\.\./assets/cloud-db\.js(?:\?v=\d+)?"></script>',
            '<script src="' + GW_SRC + '"></script>', text)
        if MARKER not in text:
            tags = MARKER + '\n' + SDK + '\n<script src="' + GW_SRC + '"></script>'
            if '</head>' in text:
                text = text.replace('</head>', tags + '\n</head>', 1)
            else:
                text = text.replace('<html', '<html>' + tags, 1)
            count += 1
        target.write_text(text, encoding='utf-8')
    print(f'云数据库网关已注入 {count} 个页面，脚本版本 v{GW_VERSION}')


if __name__ == '__main__':
    main()
