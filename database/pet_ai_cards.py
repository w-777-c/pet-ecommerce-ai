# -*- coding: utf-8 -*-
"""把 AI 导购规则式回复的商品推荐改成卡片输出（真实商品数据）。"""
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parent.parent
TARGET = ROOT / 'pink-ecommerce-app' / 'index.html'

NEW_FUNC = r'''  /* 按关键词从真实商品数据取 Top N，用于规则式推荐卡片 */
  function pickGoodsByKeys(keys, n){
    const pool = Object.values(detailCache || {});
    if(!pool.length) return [];
    const kk = (keys || []).map(k=>String(k).toLowerCase()).filter(Boolean);
    const scored = pool.map(r=>{
      const blob = String(r.spmc||'')+' '+String(r.fl||'')+' '+String(r.gg||'')+' '+String(r.ppmc||'');
      const low = blob.toLowerCase();
      let s = 0;
      kk.forEach(k=>{ if(low.includes(k)) s += 10; });
      s += Number(r.scl||0) / 20000;
      return {r, s};
    }).filter(x=>x.s > 0).sort((a,b)=>b.s-a.s).slice(0, n || 3);
    return scored.map(x=>x.r);
  }
  function recCards(keys, n){
    const hits = pickGoodsByKeys(keys, n || 3);
    if(!hits.length) return '';
    return productCardsHtml(hits) + '<div class="ai-note">以上为平台真实在售商品 · 点击卡片查看详情</div>';
  }

  /* 简易规则式回复：商品推荐一律用卡片输出 */
  function aiReply(q){
    const s = String(q || '').toLowerCase();
    if(/宠物奶粉|奶|段/.test(s)){
      return {html:`根据毛孩子 <b>1 岁 2 个月</b>，建议选 <b>幼犬阶段</b> 全价粮，重点看 <b>DHA + 蛋白质</b> 含量。预算 300 元内，这几款比较合适：<br>${recCards(['粮','主粮','猫粮','犬粮'],3)}`,
        actions:`<span class="msg-btn primary" onclick="toast('已为你生成选购清单')">生成清单</span>
                 <span class="msg-btn" onclick="toast('已为你对比同阶段主粮')">对比同类</span>`};
    }
    if(/宠物尿垫|尿不湿|l码|尺码/.test(s)){
      return {html:`L 码适合 <b>9-14kg</b> 的毛孩子。挑宠物尿垫主要看 <b>吸水量、透气性、防漏边</b>，这几款口碑不错：<br>${recCards(['尿垫','纸尿裤','湿巾'],3)}`,
        actions:`<span class="msg-btn primary" onclick="toast('已按每片单价排序')">按单片价排序</span>`};
    }
    if(/肉垫干裂|肉垫|洗护|皮肤敏感|干裂/.test(s)){
      return {html:`肉垫干裂护理「三步法」🩹<br>① <b>勤换勤洗</b>：温水轻拍不用力擦<br>② <b>隔离保护</b>：护爪膏厚涂形成保护膜<br>③ <b>晾干透气</b>：每天露出肉垫趴 10-15 分钟<br><br>搭配这些用品更省心：<br>${recCards(['护爪','润肤','湿巾','洗护'],3)}`,
        actions:`<span class="msg-btn primary" onclick="toast('已生成护理套装组合')">一键买套装</span>`};
    }
    if(/玩具|益智|互动训练|积木/.test(s)){
      return {html:`1 岁毛孩子正处于 <b>手眼协调 + 因果认知</b> 关键期，玩具选「大颗粒、可抓握、有声光反馈」的更合适。这几款可以看看：<br>${recCards(['玩具','积木','互动'],3)}`,
        actions:`<span class="msg-btn primary" onclick="toast('已生成 3 套玩具方案')">换一套方案</span>`};
    }
    if(/营养餐|营养米糊|果泥|吃/.test(s)){
      return {html:`1 岁后营养餐要过渡到 <b>「三餐两点」</b>，重点补铁和锻炼咀嚼 🥣。推荐搭配：<br>${recCards(['米糊','营养','零食泥','果泥'],3)}`,
        actions:`<span class="msg-btn primary" onclick="toast('已生成一周营养餐计划')">生成食谱</span>`};
    }
    if(/宠物推车|车载安全座椅|宠物床|车/.test(s)){
      return {html:`选宠物推车看 4 个硬指标：<b>折叠体积、车重、避震、可躺角度</b>。下面这些是平台在售款：<br>${recCards(['推车','座椅','宠物床','出行'],3)}`,
        actions:`<span class="msg-btn primary" onclick="toast('已按车重排序对比')">看轻便款</span>`};
    }
    return {html:`收到～你问的是「<b>${escapeHtml(q)}</b>」。<br>
      我可以按 <b>年龄 + 预算</b> 给你更精准的建议。方便补充一下毛孩子多大了？<br><br>
      或者你也可以直接 <b>拍照上传</b> 想找的商品，我帮你识别找同款 📷`,
      actions:`<span class="msg-btn" onclick="openSheet()">上传图片</span>
               <span class="msg-btn" onclick="toast('已为你推荐热销榜')">看热销榜</span>`};
  }'''

def main():
    text = TARGET.read_text(encoding='utf-8')
    if 'function pickGoodsByKeys' in text:
        print('已卡片化，跳过')
        return
    # 匹配从 "  /* 简易规则式回复 */" 到函数结束（到下一个顶层函数/注释）
    pattern = r'  /\* 简易规则式回复 \*/\n  function aiReply\(q\)\{.*?\n  \}\n'
    m = re.search(pattern, text, re.S)
    if not m:
        print('ERROR: 找不到 aiReply 函数范围')
        return
    text = text[:m.start()] + NEW_FUNC + '\n' + text[m.end():]
    TARGET.write_text(text, encoding='utf-8')
    print('AI 导购推荐已改为卡片输出')

if __name__ == '__main__':
    main()
