-- 宠物电商 · 角色表 + 员工表 入库脚本
-- 目标库：pet   表：jsb（角色表）、ygb（员工表）
-- 数据来源：运营端「角色权限管理」「员工管理」现有演示数据（admin/admin.html BUILTIN_ROLES / STAFF_SEED）
-- 字段命名：拼音首字母（沿用 spxx/ddb 等既有表风格）
--   jsb: jsbm=角色编码 jsmc=角色名称 tb=图标 ms=描述 qx=权限标识 qxsl=权限数量 cj=自定义 sd=锁定 px=排序
--   ygb: ygbh=员工编号 xm=姓名 tx=头像 xb=性别 yhm=用户名 mm=密码 jsbm=角色编码 jsmc=角色名称
--        bm=部门 sj=手机 yx=邮箱 rzrq=入职日期 zt=状态 zhdl=最后登录
-- 说明：幂等脚本（CREATE IF NOT EXISTS + ON DUPLICATE KEY UPDATE），可重复执行；
--       演示环境密码为明文 admin，生产环境应改为加密存储。

USE pet;

/* ==================== 1. 角色表 ==================== */
CREATE TABLE IF NOT EXISTS `jsb` (
  `jsbm`  VARCHAR(20)   NOT NULL                COMMENT '角色编码（super/ops/service/viewer/自定义key）',
  `jsmc`  VARCHAR(30)   NOT NULL                COMMENT '角色名称',
  `tb`    VARCHAR(10)   DEFAULT NULL            COMMENT '角色图标（emoji）',
  `ms`    VARCHAR(120)  DEFAULT NULL            COMMENT '角色描述',
  `qx`    TEXT                                  COMMENT '权限标识列表（逗号分隔，对应前端权限 key）',
  `qxsl`  INT           NOT NULL DEFAULT 0      COMMENT '权限数量',
  `cj`    TINYINT       NOT NULL DEFAULT 0      COMMENT '是否自定义角色(1是/0内置)',
  `sd`    TINYINT       NOT NULL DEFAULT 0      COMMENT '是否锁定不可改权限(1是/0否)',
  `px`    INT           NOT NULL DEFAULT 0      COMMENT '排序',
  `cjsj`  DATETIME      DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gxsj`  DATETIME      DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`jsbm`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='角色表';

INSERT INTO `jsb` (`jsbm`,`jsmc`,`tb`,`ms`,`qx`,`qxsl`,`cj`,`sd`,`px`) VALUES
('super','超级管理员','👑','拥有平台全部功能权限，默认全选且不可修改',
 'goods.view,goods.edit,goods.stock,goods.ingr,order.view,order.ship,order.refund,order.export,user.view,user.edit,staff.view,staff.edit,content.article,content.seeding,content.circle,content.post,kefu.receive,kefu.kb,ai.config,ai.stats,sys.llm,sys.db,sys.role,sys.staff,activity.view',
 25,0,1,1),
('ops','运营管理员','🛍️','负责商品、订单、活动与内容运营，可查看系统配置',
 'goods.view,goods.edit,goods.stock,goods.ingr,order.view,order.ship,order.export,user.view,content.article,content.seeding,content.circle,content.post,ai.stats,sys.llm,activity.view',
 15,0,0,2),
('service','客服专员','🎧','负责客服接待与售后处理，可查看订单与会员信息',
 'goods.view,order.view,order.refund,user.view,kefu.receive,kefu.kb,ai.stats',
 7,0,0,3),
('viewer','数据查看员','📊','仅可查看各模块数据与统计报表，不能修改',
 'goods.view,order.view,user.view,staff.view,content.article,ai.stats',
 6,0,0,4)
ON DUPLICATE KEY UPDATE
 `jsmc`=VALUES(`jsmc`),`tb`=VALUES(`tb`),`ms`=VALUES(`ms`),
 `qx`=VALUES(`qx`),`qxsl`=VALUES(`qxsl`),`cj`=VALUES(`cj`),`sd`=VALUES(`sd`),`px`=VALUES(`px`);

/* ==================== 2. 员工表 ==================== */
CREATE TABLE IF NOT EXISTS `ygb` (
  `ygbh` VARCHAR(10)  NOT NULL                COMMENT '员工编号（YG001…）',
  `xm`   VARCHAR(30)  NOT NULL                COMMENT '姓名',
  `tx`   VARCHAR(20)  DEFAULT NULL            COMMENT '头像（emoji）',
  `xb`   VARCHAR(2)   DEFAULT NULL            COMMENT '性别',
  `yhm`  VARCHAR(30)  NOT NULL                COMMENT '登录用户名（或手机号）',
  `mm`   VARCHAR(64)  NOT NULL                COMMENT '登录密码（演示环境明文，生产需加密）',
  `jsbm` VARCHAR(20)  NOT NULL                COMMENT '角色编码（外键 → jsb.jsbm）',
  `jsmc` VARCHAR(30)  NOT NULL                COMMENT '角色名称（冗余，便于查询展示）',
  `bm`   VARCHAR(30)  DEFAULT NULL            COMMENT '部门',
  `sj`   VARCHAR(20)  DEFAULT NULL            COMMENT '手机号',
  `yx`   VARCHAR(60)  DEFAULT NULL            COMMENT '邮箱',
  `rzrq` DATE         DEFAULT NULL            COMMENT '入职日期',
  `zt`   VARCHAR(4)   NOT NULL DEFAULT '在职' COMMENT '状态（在职/停用）',
  `zhdl` DATETIME     DEFAULT NULL            COMMENT '最后登录时间',
  `cjsj` DATETIME     DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gxsj` DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`ygbh`),
  KEY `idx_jsbm` (`jsbm`),
  KEY `idx_zt` (`zt`),
  CONSTRAINT `fk_ygb_jsb` FOREIGN KEY (`jsbm`) REFERENCES `jsb` (`jsbm`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='员工表';

INSERT INTO `ygb` (`ygbh`,`xm`,`tx`,`xb`,`yhm`,`mm`,`jsbm`,`jsmc`,`bm`,`sj`,`yx`,`rzrq`,`zt`,`zhdl`) VALUES
('YG001','王旭洋','👨‍💼','男','admin','admin','super','超级管理员','总经办','13800138001','wangxy@mengbao.cn','2024-03-01','在职','2026-11-23 09:12:00'),
('YG002','李梦琪','👩‍💼','女','admin','admin','ops','运营管理员','运营部','13800138002','limq@mengbao.cn','2024-05-16','在职','2026-11-23 10:08:00'),
('YG003','张浩然','👨‍💻','男','admin','admin','ops','运营管理员','运营部','13800138003','zhanghr@mengbao.cn','2024-07-02','在职','2026-11-22 18:35:00'),
('YG004','陈思雨','👩‍🎧','女','admin','admin','service','客服专员','客服部','13800138004','chensy@mengbao.cn','2024-08-20','在职','2026-11-23 09:47:00'),
('YG005','刘佳宁','👩‍🎧','女','admin','admin','service','客服专员','客服部','13800138005','liujn@mengbao.cn','2024-09-11','在职','2026-11-22 16:22:00'),
('YG006','赵子涵','👩‍📦','女','admin','admin','ops','运营管理员','仓储物流部','13800138006','zhaozh@mengbao.cn','2024-10-08','在职','2026-11-23 08:30:00'),
('YG007','孙一鸣','👨‍📦','男','admin','admin','ops','运营管理员','仓储物流部','13800138007','sunym@mengbao.cn','2025-01-06','在职','2026-11-21 14:05:00'),
('YG008','周雨桐','👩‍✍️','女','admin','admin','ops','运营管理员','内容部','13800138008','zhouyt@mengbao.cn','2025-02-18','在职','2026-11-23 10:20:00'),
('YG009','吴嘉禾','👩‍✍️','女','admin','admin','ops','运营管理员','内容部','13800138009','wujh@mengbao.cn','2025-04-03','在职','2026-11-20 11:46:00'),
('YG010','郑文博','👨‍📊','男','admin','admin','viewer','数据查看员','数据部','13800138010','zhengwb@mengbao.cn','2025-06-12','在职','2026-11-23 09:55:00'),
('YG011','何欣怡','👩‍💼','女','admin','admin','service','客服专员','客服部','13800138011','hexinyi@mengbao.cn','2025-09-01','停用','2026-10-28 17:32:00'),
('YG012','马天宇','👨‍💻','男','admin','admin','viewer','数据查看员','数据部','13800138012','maty@mengbao.cn','2025-11-17','停用','2026-11-02 13:10:00')
ON DUPLICATE KEY UPDATE
 `xm`=VALUES(`xm`),`tx`=VALUES(`tx`),`xb`=VALUES(`xb`),`yhm`=VALUES(`yhm`),`mm`=VALUES(`mm`),
 `jsbm`=VALUES(`jsbm`),`jsmc`=VALUES(`jsmc`),`bm`=VALUES(`bm`),`sj`=VALUES(`sj`),`yx`=VALUES(`yx`),
 `rzrq`=VALUES(`rzrq`),`zt`=VALUES(`zt`),`zhdl`=VALUES(`zhdl`);

-- ============ 活动汇总表 hdxxb（满减/满折/满赠券/秒杀/拼团/优惠券） ============
-- 结构定义（内容由运营端实时全量同步，不在此预置数据）
CREATE TABLE IF NOT EXISTS `pet`.`hdxxb`(
  `hdbh` VARCHAR(16) NOT NULL PRIMARY KEY COMMENT '活动编号 HD001',
  `hdmc` VARCHAR(100) NOT NULL COMMENT '活动名称',
  `hdlx` VARCHAR(20) NOT NULL COMMENT '活动类型：满减/满折/满赠券/秒杀/拼团/优惠券',
  `hdgz` VARCHAR(100) DEFAULT '' COMMENT '活动规则',
  `kssq` DATETIME NULL COMMENT '开始时间',
  `jssq` DATETIME NULL COMMENT '结束时间',
  `syrq` VARCHAR(30) DEFAULT '' COMMENT '适用人群',
  `sypp` VARCHAR(50) DEFAULT '' COMMENT '适用品牌',
  `syfl` VARCHAR(50) DEFAULT '' COMMENT '适用分类',
  `bdsp` TEXT COMMENT '绑定商品（、分隔）',
  `zt` VARCHAR(10) DEFAULT '正常' COMMENT '状态：正常/已下架',
  `kjx` VARCHAR(10) DEFAULT '显示' COMMENT '可见性：显示/隐藏',
  `gxsj` DATETIME NULL COMMENT '更新时间'
) DEFAULT CHARSET=utf8mb4 COMMENT='营销活动汇总表';
