# -*- coding: utf-8 -*-
"""把商品图片渲染器改为真实照片优先（纳入 convert_pet 流程，保证幂等）"""
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TARGET = ROOT / 'assets' / 'product-photo.js'
SQL = ROOT / 'database' / 'pet-shop.sql'

CONTENT = r'''/**
 * 宠物商品图片渲染器
 * 优先使用 assets/product-photos/real/<spid>.jpg（100 张不重复真实猫狗照片）
 * 加载失败回退 assets/product-photos/pet-generated/<品类>.png，再回退矢量插图。
 */
window.ProductPhoto = (function () {
  const BASE = '../assets/product-photos/pet-generated/';
  const REAL_BASE = '../assets/product-photos/real/';
  const NAME_SPID = __NAME_MAP__;
  function safeId(x){ return String(x || '').replace(/[^a-zA-Z0-9_-]/g, ''); }
  function spidOfName(name){
    const k = String(name || '').trim();
    if(!k) return '';
    if(NAME_SPID[k]) return NAME_SPID[k];
    if(k.length < 4) return '';
    for(const n in NAME_SPID){ if(k.indexOf(n) >= 0 || n.indexOf(k) >= 0) return NAME_SPID[n]; }
    return '';
  }
  const PET_KEYS = ['food','pad','clothes','toys','grooming','travel','care','bowl'];
  const PET_MAP = {
    milkCan:'food', milkCan2:'food', riceCereal:'food', puree:'food',
    diaper:'pad', pants:'pad', wipes:'pad',
    onesie:'clothes', romper:'clothes', sleepBag:'clothes',
    bunny:'toys', blocks:'toys', storyMachine:'toys',
    lotion:'grooming', cream:'grooming', bodywash:'grooming',
    stroller:'travel', crib:'travel', pump:'care', bottle:'care',
    gift:'bowl', box:'bowl'
  };
  function petKey(k){
    const s = String(k || '').trim();
    return PET_MAP[s] || (PET_KEYS.indexOf(s) >= 0 ? s : 'food');
  }
  function url(category){ return BASE + petKey(category) + '.png'; }
  /* 专属真实照片优先（1001.jpg ... 1100.jpg），失败回退品类图 */
  function urlFor(spid, category){
    const id = safeId(spid);
    if(id && /^\d+$/.test(id)) return REAL_BASE + id + '.jpg';
    return url(category);
  }
  function htmlFor(spid, category, name, cls){
    const label = String(name || '商品').replace(/"/g,'&quot;').replace(/'/g,'');
    const style = 'display:block;width:100%;height:100%;object-fit:cover;background:#fff';
    const primary = urlFor(spid, category), fallback = url(category);
    return '<img src="' + primary + '" alt="' + label + '" class="' + (cls||'') + '" style="' + style + '" data-fb="' + fallback + '" ' +
      "onerror=\"if(this.src.indexOf('real/')>=0&&this.src!==this.dataset.fb){this.src=this.dataset.fb}else{this.style.display='none';this.parentNode.setAttribute('data-photo-fallback',this.alt)}\">";
  }
  function html(category, name, cls){ return htmlFor(spidOfName(name), category, name, cls); }
  const LOCAL_STORE_KEY = 'mb_product_images';
  const LOCAL_PREFIX = 'local:';
  const LOCAL_MAX = 48;
  const LOCAL_STYLE = 'display:block;width:100%;height:100%;object-fit:cover;background:#fff';
  function readLocalStore(){
    try{ const v = JSON.parse(window.localStorage.getItem(LOCAL_STORE_KEY)||'{}');
      return v && typeof v === 'object' && !Array.isArray(v) ? v : {}; }catch(e){ return {}; }
  }
  function saveLocalImage(dataUrl){
    const store = readLocalStore(), keys = Object.keys(store);
    if(keys.length >= LOCAL_MAX) keys.slice(0, keys.length - LOCAL_MAX + 1).forEach(k=>delete store[k]);
    const key = LOCAL_PREFIX + Date.now().toString(36) + Math.random().toString(36).slice(2,6);
    store[key.slice(LOCAL_PREFIX.length)] = String(dataUrl||'');
    try{ window.localStorage.setItem(LOCAL_STORE_KEY, JSON.stringify(store)); return key; }catch(e){ return ''; }
  }
  function isLocal(v){ return typeof v === 'string' && v.indexOf(LOCAL_PREFIX) === 0; }
  function localDataUrl(v){ return isLocal(v) ? (readLocalStore()[String(v).slice(LOCAL_PREFIX.length)]||'') : ''; }
  function localHtml(v, name, cls){
    const src = localDataUrl(v);
    const label = String(name||'商品').replace(/"/g,'&quot;').replace(/'/g,'');
    if(src) return '<img src="' + src + '" alt="' + label + '" class="' + (cls||'') + '" style="' + LOCAL_STYLE + '">';
    return htmlFor(spidOfName(name), 'food', name, cls);
  }
  function smartHtml(spid, spimg, name, cls){
    const v = String(spimg||'').trim();
    return isLocal(v) ? localHtml(v, name, cls)
      : htmlFor(spid || spidOfName(name), v || 'food', name, cls);
  }
  return { url, urlFor, html, htmlFor, smartHtml, saveLocalImage, isLocal, localDataUrl,
           base: BASE, localStoreKey: LOCAL_STORE_KEY, localPrefix: LOCAL_PREFIX, petKey, spidOfName };
})();
'''


def name_map():
    text = SQL.read_text(encoding='utf-8')
    rows = re.findall(r"INSERT INTO `spxx` VALUES \(([^;]*?)\);", text)
    out = {}
    for row in rows:
        spid = re.match(r"\s*(\d+)", row)
        names = re.findall(r"'([^']*)'", row)
        if spid and names:
            out[names[0]] = int(spid.group(1))
    return out


def main():
    mapping = name_map()
    content = CONTENT.replace('__NAME_MAP__', json.dumps(mapping, ensure_ascii=False))
    TARGET.write_text(content, encoding='utf-8')
    print(f'商品图片渲染器已切换为真实照片优先（商品名映射 {len(mapping)} 条）')


if __name__ == '__main__':
    main()
