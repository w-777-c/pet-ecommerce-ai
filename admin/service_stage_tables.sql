-- 已废弃：pet.sqfw / szfw / shfw 三表已按用户要求从数据库删除。
-- 下方为历史建表语句，仅作存档参考；整段已注释，执行本文件不会重建表。
/*
-- 宠物电商客户服务阶段三表：售前 / 售中 / 售后
-- 目标库：pet
-- 重复执行安全：CREATE TABLE IF NOT EXISTS + 编号唯一键 + INSERT IGNORE

USE pet;

-- 1. 售前咨询记录
CREATE TABLE IF NOT EXISTS pet.sqfw (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  bh VARCHAR(24) NOT NULL COMMENT '售前咨询编号',
  kh VARCHAR(50) NOT NULL COMMENT '客户昵称 / 买家',
  lxfs VARCHAR(50) DEFAULT NULL COMMENT '联系方式',
  qd VARCHAR(30) DEFAULT 'App客服' COMMENT '咨询渠道',
  yxsp VARCHAR(100) DEFAULT NULL COMMENT '意向商品',
  wt VARCHAR(255) NOT NULL COMMENT '咨询问题',
  hf TEXT COMMENT 'AI / 客服回复',
  zt VARCHAR(20) DEFAULT '跟进中' COMMENT '状态：跟进中 / 已转化 / 已关闭',
  kf VARCHAR(30) DEFAULT NULL COMMENT '接待客服或 AI',
  cjsj DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  gxsj DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  bz VARCHAR(255) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (id),
  UNIQUE KEY uk_sqfw_bh (bh),
  KEY idx_sqfw_kh (kh),
  KEY idx_sqfw_zt (zt)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='售前咨询记录';

INSERT IGNORE INTO pet.sqfw
  (bh, kh, lxfs, qd, yxsp, wt, hf, zt, kf, cjsj, gxsj, bz)
VALUES
  ('SQ202611270001','甜甜的宠物主人','150****6688','AI导购','金装幼犬全价粮 3kg 鸡肉配方','1岁毛孩子适合喝幼犬阶段宠物奶粉吗？','1岁以上毛孩子可以选择幼犬阶段全价粮，建议结合毛孩子体质和营养餐情况，按说明冲调。','已转化','AI导购','2026-11-27 09:12:00','2026-11-27 09:15:00','已引导进入商品详情'),
  ('SQ202611270002','乐乐妈妈','139****2210','App客服','超薄透气宠物尿垫 L码 68片','L码适合多少斤的毛孩子？','L码一般适合9-14kg毛孩子，具体可结合毛孩子腰围和腿围选择。','跟进中','客服-王敏','2026-11-27 09:38:00','2026-11-27 09:42:00','待客户确认体重'),
  ('SQ202611270003','安安爸爸','137****8891','AI导购','宽口径玻璃宠物碗 240ml','玻璃宠物碗会不会容易摔碎？','玻璃宠物碗耐高温、易清洗，建议搭配硅胶保护套使用，降低跌落风险。','已转化','AI导购','2026-11-27 10:05:00','2026-11-27 10:09:00','推荐搭配保护套'),
  ('SQ202611270004','星辰宠物主人','186****3345','App客服','宠物营养膏 原味 218g','营养米糊第一次怎么吃比较合适？','建议由少量开始，观察毛孩子接受度和消化情况，再逐步增加用量。','跟进中','客服-李娜','2026-11-27 10:26:00','2026-11-27 10:30:00','客户表示晚上再决定'),
  ('SQ202611270005','果果妈妈','158****7762','AI导购','氧化锌护爪膏 50g','肉垫干裂可以天天用吗？','护爪膏可在每次换尿垫后薄涂，若皮肤破损或持续不退建议咨询兽医。','已关闭','AI导购','2026-11-27 10:48:00','2026-11-27 10:52:00','已发送护理说明'),
  ('SQ202611270006','一一妈妈','135****4490','App客服','宠物智能互动玩具 蓝牙版','互动玩具支持离线播放吗？','支持本地存储播放，联网后可下载更多内容，具体以商品说明为准。','已转化','客服-王敏','2026-11-27 11:02:00','2026-11-27 11:06:00','已下单 MB20261121002');

-- 2. 售中跟进记录
CREATE TABLE IF NOT EXISTS pet.szfw (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  bh VARCHAR(24) NOT NULL COMMENT '售中跟进编号',
  ddh VARCHAR(32) NOT NULL COMMENT '订单号',
  kh VARCHAR(50) NOT NULL COMMENT '客户昵称 / 买家',
  spmc VARCHAR(120) DEFAULT NULL COMMENT '商品名称',
  gg VARCHAR(50) DEFAULT NULL COMMENT '规格',
  ddzt VARCHAR(20) DEFAULT NULL COMMENT '订单阶段：待付款 / 待发货 / 待收货',
  sx VARCHAR(100) DEFAULT NULL COMMENT '跟进事项：催付 / 发货提醒 / 物流跟踪 / 收货提醒',
  nr TEXT COMMENT '跟进内容',
  kf VARCHAR(30) DEFAULT NULL COMMENT '跟进客服或 AI',
  zt VARCHAR(20) DEFAULT '跟进中' COMMENT '状态：跟进中 / 已完成 / 异常',
  cjsj DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  gxsj DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  bz VARCHAR(255) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (id),
  UNIQUE KEY uk_szfw_bh (bh),
  KEY idx_szfw_ddh (ddh),
  KEY idx_szfw_zt (zt)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='售中跟进记录';

INSERT IGNORE INTO pet.szfw
  (bh, ddh, kh, spmc, gg, ddzt, sx, nr, kf, zt, cjsj, gxsj, bz)
VALUES
  ('SZ202611270001','MB20261121001','甜甜的宠物主人','金装幼犬全价粮 3kg 鸡肉配方','幼犬阶段 / 800g','待付款','催付提醒','订单创建30分钟内未支付，发送友好催付提醒并说明优惠保留时间。','AI客服','已完成','2026-11-27 09:15:00','2026-11-27 09:16:00','客户已支付'),
  ('SZ202611270002','MB20261120003','甜甜的宠物主人','超薄透气宠物尿垫 L码 68片','L码 / 68片','待发货','发货提醒','客户备注「请尽快发货」，已同步仓库优先处理。','客服-王敏','跟进中','2026-11-27 09:40:00','2026-11-27 09:45:00','仓库备货中'),
  ('SZ202611270003','MB20261120004','甜甜的宠物主人','宠物宽口玻璃碗 240ml 防胀气','240ml / 玻璃','待发货','规格复核','复核客户选购规格，确认与订单一致，避免错发。','客服-李娜','已完成','2026-11-27 10:02:00','2026-11-27 10:04:00','规格无误'),
  ('SZ202611270004','MB20261119005','甜甜的宠物主人','云柔亲肤宠物纸尿裤 XL码 56片','XL码 / 56片','待收货','物流跟踪','包裹已到郑州转运中心，预计明日送达。','AI客服','跟进中','2026-11-27 10:20:00','2026-11-27 10:22:00','物流正常'),
  ('SZ202611270005','MB20261119006','甜甜的宠物主人','babycare宠物棉柔巾 100抽×3包','100抽×3 / 组','待收货','配送偏好','客户要求放快递柜，已备注并同步快递员。','客服-王敏','已完成','2026-11-27 10:35:00','2026-11-27 10:38:00','已按偏好配送'),
  ('SZ202611270006','MB20261121002','甜甜的宠物主人','宠物智能互动玩具 蓝牙版','标配 / 蓝牙','待付款','支付咨询','客户咨询凑单优惠，已说明满199减20活动规则。','AI客服','已完成','2026-11-27 11:08:00','2026-11-27 11:10:00','已引导完成支付');

-- 3. 售后服务记录
CREATE TABLE IF NOT EXISTS pet.shfw (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  bh VARCHAR(24) NOT NULL COMMENT '售后编号',
  ddh VARCHAR(32) NOT NULL COMMENT '订单号',
  kh VARCHAR(50) NOT NULL COMMENT '客户昵称 / 买家',
  spmc VARCHAR(120) DEFAULT NULL COMMENT '商品名称',
  shlx VARCHAR(30) DEFAULT NULL COMMENT '售后类型：退款 / 退货 / 换货 / 补发 / 投诉',
  yy VARCHAR(255) DEFAULT NULL COMMENT '申请原因',
  shje DECIMAL(10,2) NOT NULL DEFAULT 0.00 COMMENT '涉及金额',
  cljg TEXT COMMENT '处理结果',
  zt VARCHAR(20) DEFAULT '待审核' COMMENT '状态：待审核 / 处理中 / 已完成 / 已驳回',
  kf VARCHAR(30) DEFAULT NULL COMMENT '处理客服',
  cjsj DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '申请时间',
  wcsj DATETIME DEFAULT NULL COMMENT '完成时间',
  gxsj DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  bz VARCHAR(255) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (id),
  UNIQUE KEY uk_shfw_bh (bh),
  KEY idx_shfw_ddh (ddh),
  KEY idx_shfw_zt (zt)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='售后服务记录';

INSERT IGNORE INTO pet.shfw
  (bh, ddh, kh, spmc, shlx, yy, shje, cljg, zt, kf, cjsj, wcsj, gxsj, bz)
VALUES
  ('SH202611270001','MB20261118009','甜甜的宠物主人','花王宠物尿垫 L码 54片','退款','尺码买大了，申请退款',105.00,'审核通过，已发起原路退款，预计1-3个工作日到账。','已完成','客服-王敏','2026-11-27 08:30:00','2026-11-27 09:10:00','2026-11-27 09:10:00','退款中订单转售后'),
  ('SH202611270002','MB20261117008','甜甜的宠物主人','金装幼犬全价粮 3kg 鸡肉配方','投诉','物流外包装轻微破损',0.00,'已补发防撞包装并赠送湿巾一提，客户表示接受。','已完成','客服-李娜','2026-11-27 08:55:00','2026-11-27 09:35:00','2026-11-27 09:35:00','已安抚客户'),
  ('SH202611270003','MB20261118007','甜甜的宠物主人','氧化锌护爪膏 50g','退货','开封后发现不适合毛孩子',90.00,'开封后不支持无理由退货，已说明政策并提供护理建议。','已驳回','客服-王敏','2026-11-27 09:20:00',NULL,'2026-11-27 09:32:00','特殊品类已拆封'),
  ('SH202611270004','MB20261119005','甜甜的宠物主人','云柔亲肤宠物纸尿裤 XL码 56片','换货','尺码偏小，想换大一码',188.00,'已同意换货，仓库收到退回商品后寄出 XL 码。','处理中','客服-李娜','2026-11-27 09:48:00',NULL,'2026-11-27 10:05:00','待客户寄回'),
  ('SH202611270005','MB20261120004','甜甜的宠物主人','宠物宽口玻璃碗 240ml 防胀气','补发','收到配件缺少硅胶套',0.00,'已安排补发硅胶保护套，单号待仓储回传。','处理中','客服-王敏','2026-11-27 10:12:00',NULL,'2026-11-27 10:28:00','配件补发'),
  ('SH202611270006','MB20261121002','甜甜的宠物主人','宠物智能互动玩具 蓝牙版','退款','重复下单，申请取消退款',257.00,'订单尚未发货，已同意取消并原路退款。','待审核','客服-李娜','2026-11-27 10:50:00',NULL,'2026-11-27 10:50:00','待财务确认');
*/
