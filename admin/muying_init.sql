-- 宠物电商 · 商品管理测试数据入库脚本
-- 目标库：pet   表：spxx（商品信息）
-- 字段命名：拼音首字母
--   spid=商品ID  spmc=商品名称  spimg=商品图片  gg=规格  fl=分类
--   jg=价格      kc=库存        scl=收藏量      zfl=转发量  pll=评论量

DROP DATABASE IF EXISTS pet;
CREATE DATABASE pet DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE pet;

CREATE TABLE spxx (
  spid  INT           NOT NULL COMMENT '商品ID',
  spmc  VARCHAR(100)  NOT NULL COMMENT '商品名称',
  spimg VARCHAR(30)   DEFAULT NULL COMMENT '商品图片（插图标识）',
  gg    VARCHAR(50)   DEFAULT NULL COMMENT '规格',
  fl    VARCHAR(30)   DEFAULT NULL COMMENT '分类',
  jg    DECIMAL(10,2) NOT NULL DEFAULT 0 COMMENT '价格',
  kc    INT           NOT NULL DEFAULT 0 COMMENT '库存',
  scl   INT           NOT NULL DEFAULT 0 COMMENT '收藏量',
  zfl   INT           NOT NULL DEFAULT 0 COMMENT '转发量',
  pll   INT           NOT NULL DEFAULT 0 COMMENT '评论量',
  PRIMARY KEY (spid)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品信息表';

INSERT INTO spxx (spid, spmc, spimg, gg, fl, jg, kc, scl, zfl, pll) VALUES
(1001, '金装幼犬全价粮 3kg 鸡肉配方',      'milkCan',      '幼犬阶段 / 800g',    '主粮零食', 189.00,  326, 12840, 2360, 842),
(1002, '有机低敏猫粮 2.5kg 鱼肉配方',          'milkCan2',     '幼犬阶段 / 2.5kg',    '主粮零食', 268.00,  128,  6420, 1180, 396),
(1003, '宠物营养米糊 400g 高铁配方', 'riceCereal',   '400g / 盒',     '主粮零食',  68.00,  540,  9310,  860, 512),
(1004, '混合果蔬宠物零食泥 90g×6 无添加糖',      'puree',        '90g×6 / 袋',    '主粮零食',  45.00,  780,  4260,  640, 233),
(1005, '超薄透气宠物尿垫 L码 68片',      'diaper',       'L码 / 68片',    '宠物尿垫',    99.00, 1260, 28700, 5120, 1860),
(1006, '云柔亲肤宠物纸尿裤 XL码 56片',         'pants',        'XL码 / 56片',   '宠物尿垫',   118.00,   86,  9640, 1420, 508),
(1007, '宠物清洁湿巾 80抽×3包',            'wipes',        '80抽×3 / 提',   '宠物尿垫',    29.00, 2100, 15600, 2340, 720),
(1008, '宠物纯棉四脚衣 M码',         'onesie',       '80码 / 纯棉',   '宠物服饰',  79.00,  420,  5380,  690, 214),
(1009, '宠物四季薄款衣 幼宠款',      'romper',       '73码 / 薄款',   '宠物服饰',  59.00,  310,  3720,  410, 156),
(1010, '宠物纯棉睡袋 防踢被四季款',      'sleepBag',     '均码 / 纯棉',   '宠物服饰', 129.00,   64,  4410,  720, 268),
(1011, '宠物安抚毛绒玩具兔 30cm',          'bunny',        '30cm / 米白',   '玩具益智',  45.00,  890,  7120, 1080, 476),
(1012, '宠物益智积木 60粒桶装',          'blocks',       '60粒 / 桶装',   '玩具益智', 129.00,  180,  6240,  830, 302),
(1013, '宠物智能互动玩具 蓝牙版',          'storyMachine', '标配 / 蓝牙',   '玩具益智', 199.00,   42,  5180,  960, 388),
(1014, '宠物山茶油润肤乳 120ml',           'lotion',       '120ml / 瓶',    '洗护用品',  32.00, 1520, 18700, 1640, 604),
(1015, '宠物护爪膏 50g 肉垫修护',      'cream',        '50g / 支',      '洗护用品',  45.00,  760,  8240,  920, 348),
(1016, '宠物洗发沐浴二合一 300ml',         'bodywash',     '300ml / 瓶',    '洗护用品',  56.00,  640,  6910,  700, 265),
(1017, '轻便可折叠宠物推车',         'stroller',     '标准版 / 灰粉', '出行装备', 599.00,   23,  3180, 1240, 512),
(1018, '实木多功能宠物床 可拼接大床',      'crib',         '120×60cm',      '出行装备', 899.00,   12,  1960,  480, 176),
(1019, '宠物自动饮水机 静音便携',          'pump',         '双边 / 静音',   '繁育护理', 399.00,   56,  4280,  860, 336),
(1020, '宠物宽口玻璃碗 240ml 防胀气',      'bottle',       '240ml / 玻璃',  '喂养用品',  89.00,  380,  7640,  980, 412);

-- 校验
SELECT COUNT(*) AS zsl FROM spxx;
SELECT spid, spmc, fl, jg, kc FROM spxx ORDER BY spid LIMIT 5;
