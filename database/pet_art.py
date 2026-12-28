# -*- coding: utf-8 -*-
"""宠物商品矢量插图库（替换母婴 SVG）"""
from pathlib import Path
ROOT = Path(__file__).resolve().parent.parent
TARGET = ROOT / 'assets' / 'products.js'

CONTENT = r'''/**
 * 萌宠优选 · 宠物商品矢量插图库
 * ProductArt.svg(id) / ids() / forName(name)
 */
window.ProductArt = (function () {
  let uid = 0;
  const wrap = (a, body) => `
    <rect width="100" height="100" rx="16" fill="${a.c1}"/>
    <circle cx="50" cy="50" r="34" fill="${a.c2}" opacity=".75"/>
    <ellipse cx="50" cy="84" rx="26" ry="4" fill="rgba(0,0,0,.08)"/>
    ${body(a.a)}`;

  /* 粮袋 */
  function bag(a){ return `
    <path d="M33 32h34l4 46a6 6 0 0 1-6 6H35a6 6 0 0 1-6-6z" fill="#fff"/>
    <path d="M33 32h34l2 10H31z" fill="${a}" opacity=".85"/>
    <path d="M40 32c0-6 20-6 20 0" fill="none" stroke="${a}" stroke-width="2.4"/>
    <circle cx="50" cy="60" r="11" fill="${a}" opacity=".16"/>
    <path d="M44 58c2-6 10-6 12 0M45 64h10" stroke="${a}" stroke-width="2" fill="none" stroke-linecap="round"/>`; }
  /* 猫砂盆 */
  function litter(a){ return `
    <path d="M25 48h50l-5 30a6 6 0 0 1-6 5H36a6 6 0 0 1-6-5z" fill="#fff"/>
    <ellipse cx="50" cy="48" rx="25" ry="8" fill="${a}" opacity=".3"/>
    <path d="M30 48a20 6 0 0 1 40 0" fill="none" stroke="${a}" stroke-width="2.5"/>
    <path d="M42 62h16M45 68h10" stroke="${a}" stroke-width="2" opacity=".5" stroke-linecap="round"/>`; }
  /* 宠物衣服 */
  function cloth(a){ return `
    <path d="M36 33h28l10 9-7 9-5-4v30a4 4 0 0 1-4 4H42a4 4 0 0 1-4-4V47l-5 4-7-9z" fill="#fff"/>
    <path d="M44 33c0-5 12-5 12 0" fill="none" stroke="${a}" stroke-width="2.5"/>
    <path d="M42 60h16" stroke="${a}" stroke-width="2" opacity=".5"/>
    <circle cx="50" cy="49" r="4" fill="${a}" opacity=".35"/>`; }
  /* 玩具球/骨头 */
  function toy(a){ return `
    <circle cx="43" cy="57" r="17" fill="#fff"/>
    <path d="M30 57h26M43 44v26" stroke="${a}" stroke-width="2.4" opacity=".6"/>
    <path d="M58 42c6-6 14-4 14 2s-8 8-14 4" fill="#fff" stroke="${a}" stroke-width="2"/>
    <circle cx="70" cy="44" r="5" fill="#fff" stroke="${a}" stroke-width="2"/>
    <circle cx="68" cy="52" r="5" fill="#fff" stroke="${a}" stroke-width="2"/>`; }
  /* 洗护瓶 */
  function bottle(a){ return `
    <rect x="44" y="22" width="12" height="8" rx="2" fill="${a}"/>
    <path d="M38 30h24a6 6 0 0 1 6 6v36a6 6 0 0 1-6 6H38a6 6 0 0 1-6-6V36a6 6 0 0 1 6-6z" fill="#fff"/>
    <rect x="32" y="50" width="36" height="14" fill="${a}" opacity=".18"/>
    <circle cx="50" cy="57" r="6" fill="${a}" opacity=".45"/>
    <path d="M42 42h16" stroke="${a}" stroke-width="2" opacity=".6"/>`; }
  /* 推车/出行 */
  function stroller(a){ return `
    <path d="M30 38h30l-4 22H34z" fill="#fff"/>
    <path d="M30 38c0-10 30-10 30 0" fill="${a}" opacity=".3"/>
    <circle cx="38" cy="70" r="7" fill="#fff" stroke="${a}" stroke-width="2.5"/>
    <circle cx="62" cy="70" r="7" fill="#fff" stroke="${a}" stroke-width="2.5"/>
    <path d="M34 60l4 6M56 60l6 6" stroke="${a}" stroke-width="2.4"/>`; }
  /* 护理垫 */
  function pad(a){ return `
    <rect x="28" y="34" width="44" height="44" rx="8" fill="#fff"/>
    <rect x="28" y="34" width="44" height="10" rx="5" fill="${a}" opacity=".8"/>
    <path d="M33 55h34M33 63h34" stroke="${a}" stroke-width="2" opacity=".4"/>
    <circle cx="50" cy="59" r="8" fill="${a}" opacity=".18"/>`; }
  /* 碗 */
  function bowl(a){ return `
    <path d="M28 50h44c0 18-9 26-22 26S28 68 28 50z" fill="#fff"/>
    <ellipse cx="50" cy="50" rx="22" ry="7" fill="${a}" opacity=".25"/>
    <path d="M34 62c8 6 24 6 32 0" fill="none" stroke="${a}" stroke-width="2" opacity=".5"/>
    <circle cx="50" cy="82" r="5" fill="${a}" opacity=".3"/>`; }
  /* 爪印 */
  function paw(a){ return `
    <ellipse cx="50" cy="62" rx="14" ry="12" fill="${a}" opacity=".35"/>
    <circle cx="34" cy="47" r="6" fill="${a}" opacity=".5"/>
    <circle cx="45" cy="39" r="6" fill="${a}" opacity=".5"/>
    <circle cx="57" cy="39" r="6" fill="${a}" opacity=".5"/>
    <circle cx="68" cy="47" r="6" fill="${a}" opacity=".5"/>`; }

  const ART = {
    food:  {c1:'#fff3e8',c2:'#ffe3c9',a:'#ef8b3c',d:bag},
    pad:   {c1:'#eef6ff',c2:'#dceafd',a:'#5b9bd5',d:litter},
    clothes:{c1:'#fff0f6',c2:'#ffe1ec',a:'#e86a9b',d:cloth},
    toys:  {c1:'#f3efff',c2:'#e6dcff',a:'#8a6cd6',d:toy},
    grooming:{c1:'#eefaf5',c2:'#d8f2e7',a:'#39a983',d:bottle},
    travel:{c1:'#fff8e8',c2:'#ffedc9',a:'#d99b34',d:stroller},
    care:  {c1:'#f0f6ff',c2:'#e0ecff',a:'#5f86d6',d:pad},
    bowl:  {c1:'#fdf0e8',c2:'#f8dfd0',a:'#c97a52',d:bowl},
    default:{c1:'#fff0f6',c2:'#ffe4ee',a:'#d96a96',d:paw}
  };
  const NAME_MAP = [
    ['粮','food'],['米糊','food'],['零食泥','food'],['牛肉条','food'],['营养膏','food'],['酸奶','food'],['礼盒','food'],
    ['尿垫','pad'],['纸尿裤','pad'],['隔尿垫','pad'],['湿巾','pad'],['棉柔巾','pad'],['抽纸','pad'],['成长裤','pad'],
    ['衣','clothes'],['四脚','clothes'],['爬服','clothes'],['睡袋','clothes'],['鞋','clothes'],['帽','clothes'],['围兜','clothes'],['内衣','clothes'],['护理服','clothes'],
    ['玩具','toys'],['积木','toys'],['拼图','toys'],['绘本','toys'],['咬胶','toys'],['健身架','toys'],['手拍鼓','toys'],['训练球','toys'],['磁力片','toys'],['互动','toys'],
    ['润肤','grooming'],['护爪','grooming'],['沐浴','grooming'],['洗发','grooming'],['爽身','grooming'],['防晒','grooming'],['指甲剪','grooming'],['护脐','grooming'],['舒缓膏','grooming'],['面霜','grooming'],['清洁液','grooming'],['浴巾','grooming'],
    ['推车','travel'],['安全座椅','travel'],['床','travel'],['围栏','travel'],['伞车','travel'],['背带','travel'],['蚊帐','travel'],['摇摇椅','travel'],['学步车','travel'],['床垫','travel'],
    ['护理垫','care'],['储奶袋','care'],['吸乳器','care'],['托腹带','care'],['护理带','care'],['护理巾','care'],
    ['碗','bowl'],['吸管杯','bowl'],['消毒锅','bowl'],['温奶器','bowl'],['研磨','bowl'],['调奶器','bowl'],['料理机','bowl'],['餐具','bowl'],['饮水机','bowl']
  ];
  return {
    svg(id){
      const art = ART[id] || ART.default;
      const g = 'pg' + (++uid);
      return '<svg viewBox="0 0 100 100" preserveAspectRatio="xMidYMid slice" style="display:block;width:100%;height:100%" ' +
        'xmlns="http://www.w3.org/2000/svg"><defs><linearGradient id="' + g + '" x1="0" y1="0" x2="1" y2="1">' +
        '<stop offset="0" stop-color="' + art.c1 + '"/><stop offset="1" stop-color="' + art.c2 + '"/>' +
        '</linearGradient></defs><rect width="100" height="100" fill="url(#' + g + ')"/>' + art.d(art.a) + '</svg>';
    },
    ids(){ return Object.keys(ART).filter(k => k !== 'default'); },
    forName(name){
      const s = String(name || '');
      for (const [kw, id] of NAME_MAP) if (s.includes(kw)) return id;
      return 'default';
    }
  };
})();
'''

def main():
    TARGET.write_text(CONTENT, encoding='utf-8')
    print('宠物 SVG 插图库已生成')

if __name__ == '__main__':
    main()
