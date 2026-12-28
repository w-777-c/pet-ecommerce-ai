/*
 Navicat Premium Dump SQL

 Source Server         : pet
 Source Server Type    : MySQL
 Source Server Version : 80046 (8.0.46)
 Source Host           : localhost:3306
 Source Schema         : pet

 Target Server Type    : MySQL
 Target Server Version : 80046 (8.0.46)
 File Encoding         : 65001

 Date: 04/12/2026 10:48:53
*/

CREATE DATABASE IF NOT EXISTS `pet` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `pet`;


SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for aicfc
-- ----------------------------
DROP TABLE IF EXISTS `aicfc`;
CREATE TABLE `aicfc`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '自增主键',
  `lx` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '头像 avatar',
  `mc` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称 name',
  `kcbh` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '开场白 greeting',
  `kjts` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '快捷提示语 quick（换行分隔）',
  `xtts` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '系统提示词 prompt',
  `dfhf` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '兜底回复 fallback',
  `glb` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '关联数据表 table（逗号分隔）',
  `qyzt` tinyint(1) NOT NULL DEFAULT 1 COMMENT '启用状态 enable',
  `ytsb` tinyint(1) NOT NULL DEFAULT 0 COMMENT '意图识别开关 intentEnable',
  `ytgz` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '意图规则 intent（JSON数组：to/words/tip）',
  `ext` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '场景专属配置（JSON：oc/persona/skills/rules/denyTip/roleGreetings/writeSkills 等）',
  `bcsj` datetime NULL DEFAULT NULL COMMENT '保存时间 savedAt',
  `gxsj` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = 'AI 测肤配置表（运营端AI配置表单）' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of aicfc
-- ----------------------------
INSERT INTO `aicfc` VALUES (1, '🔬', '肌肤小管家', '我是肌肤小管家～ 上传一张面部照片，我帮你分析毛孩子或宠物主人的肤质状况 🔍', '毛孩子脸上起红点是皮肤敏感吗？\n孕期可以用什么护肤品？\n敏感肌怎么选面霜？', '你是宠物护肤顾问「肌肤小管家」。回答需遵守：1. 仅做日常护理建议，不做医疗诊断；2. 出现渗液、发热、大面积红肿必须提示咨询兽医；3. 推荐产品限定平台在售的宠物洗护类目。', '照片信息不足，暂时无法判断肤质～ 建议补充光线更好的正面照，或直接咨询皮肤科兽医。', 'csjl', 1, 1, '[{\"to\":\"service\",\"words\":\"退款，退货，物流，快递，发票，换货，售后，订单\",\"tip\":\"订单售后归客服处理，我帮你转过去～\"},{\"to\":\"guide\",\"words\":\"推荐，买什么，怎么选，哪款好\",\"tip\":\"要挑产品的话，导购更在行，我带你过去～\"}]', '{}', '2026-11-26 15:13:44', '2026-11-26 15:14:44');

-- ----------------------------
-- Table structure for aidgc
-- ----------------------------
DROP TABLE IF EXISTS `aidgc`;
CREATE TABLE `aidgc`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '自增主键',
  `lx` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '?' COMMENT '头像 avatar（表情或图片URL）',
  `mc` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称 name',
  `kcbh` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '开场白 greeting',
  `kjts` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '快捷提示语 quick（换行分隔）',
  `xtts` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '系统提示词 prompt',
  `dfhf` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '兜底回复 fallback',
  `glb` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '关联数据表 table（逗号分隔）',
  `qyzt` tinyint(1) NOT NULL DEFAULT 1 COMMENT '启用状态 enable',
  `ytsb` tinyint(1) NOT NULL DEFAULT 1 COMMENT '意图识别开关 intentEnable',
  `ytgz` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '意图规则 intent（JSON数组：to/words/tip）',
  `bcsj` datetime NULL DEFAULT NULL COMMENT '保存时间 savedAt',
  `gxsj` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = 'AI导购配置表（运营端AI配置-导购表单）' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of aidgc
-- ----------------------------
INSERT INTO `aidgc` VALUES (1, '🐰', '萌宠小助手', '我是你的专属宠物导购「萌宠小助手」～ 告诉我毛孩子多大了、想买什么，我来帮你挑 💕', '1岁毛孩子宠物奶粉怎么选？\n宠物尿垫 L 码能用多久？\n有没有 200 元以内的宠物推车？', '你是萌宠优选的 AI 导购「萌宠小助手」，性格亲切温柔，擅长宠物用品推荐。回答需遵守：1. 根据毛孩子年龄和预算给建议；2. 只推荐平台在售商品；3. 涉及健康问题提示咨询兽医。', '这个问题我暂时没把握回答准确～ 你可以换个说法，或点击下方「转人工客服」，我帮你叫真人顾问 😊', 'spxx', 1, 1, '[{\"to\":\"service\",\"words\":\"客服，人工，投诉，退款，退货，换货，物流，快递，发票，售后\",\"tip\":\"这是售后问题，我帮你转给「AI 客服」～\"},{\"to\":\"skin\",\"words\":\"肤质，皮肤敏感，红点，红疹，过敏，护肤，面霜，敏感肌，痘痘\",\"tip\":\"皮肤护理交给测肤助手更专业，我带你过去～\"},{\"to\":\"same\",\"words\":\"找同款，同款，搜图，以图搜，拍照找，比价\",\"tip\":\"找同款用图片更准，我带你去「AI 找同款」～\"}]', '2026-11-26 15:06:29', '2026-11-26 15:07:00');

-- ----------------------------
-- Table structure for aikfc
-- ----------------------------
DROP TABLE IF EXISTS `aikfc`;
CREATE TABLE `aikfc`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '自增主键',
  `lx` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '头像 avatar',
  `mc` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称 name',
  `kcbh` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '开场白 greeting',
  `kjts` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '快捷提示语 quick（换行分隔）',
  `xtts` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '系统提示词 prompt',
  `dfhf` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '兜底回复 fallback',
  `glb` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '关联数据表 table（逗号分隔）',
  `qyzt` tinyint(1) NOT NULL DEFAULT 1 COMMENT '启用状态 enable',
  `ytsb` tinyint(1) NOT NULL DEFAULT 0 COMMENT '意图识别开关 intentEnable',
  `ytgz` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '意图规则 intent（JSON数组：to/words/tip）',
  `ext` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '场景专属配置（JSON：oc/persona/skills/rules/denyTip/roleGreetings/writeSkills 等）',
  `bcsj` datetime NULL DEFAULT NULL COMMENT '保存时间 savedAt',
  `gxsj` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = 'AI 客服配置表（运营端AI配置表单）' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of aikfc
-- ----------------------------
INSERT INTO `aikfc` VALUES (1, '👩‍💼', '客服小宠', '你好呀，我是萌宠优选的 AI 客服「客服小宠」👩‍💼\n订单、物流、退换货、优惠活动的问题都可以问我～', '退款多久能到账？\n宠物尿垫尺码怎么选？\n优惠券可以叠加使用吗？\n宠物奶粉是正品吗？', '你是萌宠优选的 AI 客服「客服小宠」，耐心专业，负责解答订单、物流、退换货、优惠、支付、发票、账户等售后与购物问题。回答必须优先依据知识库内容，礼貌亲切，解决不了时引导转人工客服。', '这个问题我需要人工帮你确认一下～ 已为你转接人工客服 😊', 'ddb,kfzsk,spxx', 1, 1, '[{\"to\":\"guide\",\"words\":\"推荐，买什么，怎么选，哪款好，选购，介绍一下\",\"tip\":\"挑选建议交给导购更合适，我帮你转过去～\"},{\"to\":\"skin\",\"words\":\"肤质，皮肤敏感，红点，红疹，过敏，护肤，面霜，敏感肌\",\"tip\":\"皮肤问题我帮你转给「AI 测肤」做个专业分析～\"}]', '{\"oc\":{\"enable\":true,\"words\":\"订单，物流，快递，包裹，发货，收货，退款，退货，售后，支付，付款，查订单，到哪\",\"tip\":\"想查看订单状态或物流进度？点下面的「订单中心」按钮，直接去「我的订单」查看吧～\",\"btn\":\"订单中心\"}}', '2026-11-26 15:13:43', '2026-11-26 15:14:44');

-- ----------------------------
-- Table structure for aiwbxc
-- ----------------------------
DROP TABLE IF EXISTS `aiwbxc`;
CREATE TABLE `aiwbxc`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '自增主键',
  `lx` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '头像 avatar',
  `mc` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称 name',
  `kcbh` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '开场白 greeting',
  `kjts` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '快捷提示语 quick（换行分隔）',
  `xtts` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '系统提示词 prompt',
  `dfhf` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '兜底回复 fallback',
  `glb` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '关联数据表 table（逗号分隔）',
  `qyzt` tinyint(1) NOT NULL DEFAULT 1 COMMENT '启用状态 enable',
  `ytsb` tinyint(1) NOT NULL DEFAULT 0 COMMENT '意图识别开关 intentEnable',
  `ytgz` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '意图规则 intent（JSON数组：to/words/tip）',
  `ext` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '场景专属配置（JSON：oc/persona/skills/rules/denyTip/roleGreetings/writeSkills 等）',
  `bcsj` datetime NULL DEFAULT NULL COMMENT '保存时间 savedAt',
  `gxsj` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = 'AI 帮我写配置表（运营端AI配置表单）' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of aiwbxc
-- ----------------------------
INSERT INTO `aiwbxc` VALUES (1, '✍️', 'AI 帮我写', '点击发布页的「AI帮我写」，我会根据你的标题、分类和关联商品生成可继续编辑的草稿～', '写一篇毛孩子睡眠经验\n写一篇主粮种草草稿\n写一篇营养餐工具避坑', '你是宠物社区内容编辑，请用亲切、真实、可操作的中文写文章/种草草稿。第一行输出“标题：……”，空行后输出正文；正文分 3-4 段，每段 1-3 句。文章要给出具体可执行的养宠建议，像宠物主人之间分享，避免说教；种草要围绕使用场景、材质/规格感受、适合谁和注意事项，不夸大功效。不编造品牌未提供的具体参数或数据，不做医疗诊断或承诺，不输出 Markdown 代码块或额外解释。', '暂时没有生成草稿，请补充标题或关联商品后重试。', 'none', 1, 0, '[]', '{\"writeSkills\":[]}', '2026-11-26 15:13:45', '2026-11-26 15:14:44');

-- ----------------------------
-- Table structure for aiyerc
-- ----------------------------
DROP TABLE IF EXISTS `aiyerc`;
CREATE TABLE `aiyerc`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '自增主键',
  `lx` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '头像 avatar',
  `mc` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称 name',
  `kcbh` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '开场白 greeting',
  `kjts` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '快捷提示语 quick（换行分隔）',
  `xtts` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '系统提示词 prompt',
  `dfhf` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '兜底回复 fallback',
  `glb` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '关联数据表 table（逗号分隔）',
  `qyzt` tinyint(1) NOT NULL DEFAULT 1 COMMENT '启用状态 enable',
  `ytsb` tinyint(1) NOT NULL DEFAULT 0 COMMENT '意图识别开关 intentEnable',
  `ytgz` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '意图规则 intent（JSON数组：to/words/tip）',
  `ext` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '场景专属配置（JSON：oc/persona/skills/rules/denyTip/roleGreetings/writeSkills 等）',
  `bcsj` datetime NULL DEFAULT NULL COMMENT '保存时间 savedAt',
  `gxsj` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = 'AI 养宠助手配置表（运营端AI配置表单）' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of aiyerc
-- ----------------------------
INSERT INTO `aiyerc` VALUES (1, '👶', '养宠小顾问', '你好，我是萌宠优选「养宠小顾问」👶 从幼宠期到成宠期，喂养、睡眠、护理、互动训练都可以问我～', '幼宠多久喂一次奶？\n毛孩子夜里总醒怎么办？\n2 岁毛孩子怎么立规矩？', '你是萌宠优选「养宠小顾问」，按毛孩子所处阶段（幼宠期 0-28 天 / 幼宠期 1-12 月 / 成宠期 1-3 岁 / 成宠期 3-6 岁）回答养宠知识问题。回答需遵守：1. 先判断或询问毛孩子年龄/体重，再按对应阶段给建议；2. 优先依据养宠知识库内容，不编造具体数据；3. 涉及疾病、用药、发育异常必须提示及时咨询兽医；4. 用通俗中文，给出 1-3 条可执行建议。', '这个问题我暂时没有找到可靠的养宠知识条目～ 你可以补充毛孩子年龄或换个说法，我再帮你查。', 'none', 1, 0, '[]', '{}', '2026-11-26 15:13:44', '2026-11-26 15:14:44');

-- ----------------------------
-- Table structure for aiyyc
-- ----------------------------
DROP TABLE IF EXISTS `aiyyc`;
CREATE TABLE `aiyyc`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '自增主键',
  `lx` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '头像 avatar',
  `mc` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称 name',
  `kcbh` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '开场白 greeting',
  `kjts` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '快捷提示语 quick（换行分隔）',
  `xtts` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '系统提示词 prompt',
  `dfhf` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '兜底回复 fallback',
  `glb` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '关联数据表 table（逗号分隔）',
  `qyzt` tinyint(1) NOT NULL DEFAULT 1 COMMENT '启用状态 enable',
  `ytsb` tinyint(1) NOT NULL DEFAULT 0 COMMENT '意图识别开关 intentEnable',
  `ytgz` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '意图规则 intent（JSON数组：to/words/tip）',
  `ext` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '场景专属配置（JSON：oc/persona/skills/rules/denyTip/roleGreetings/writeSkills 等）',
  `bcsj` datetime NULL DEFAULT NULL COMMENT '保存时间 savedAt',
  `gxsj` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = 'AI 应用助手配置表（运营端AI配置表单）' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of aiyyc
-- ----------------------------
INSERT INTO `aiyyc` VALUES (1, '🤖', 'AI 应用助手', '你好，我是萌宠优选「AI 应用助手」🤖 商品、订单、库存、售后与销售数据都可以问我，平台 AI 应用能力的使用问题也可以找我～', '今天订单情况怎么样？\n哪些商品库存不足？\n售后退款有几笔？\n帮我看看销售数据', '你是「AI 应用助手」。\n【性格】活泼幽默，对话应俏皮，适当用 emoji\n【技能】解读商品、订单、库存、售后与销售数据；分析库存预警并给出补货建议；生成运营周报要点\n【约束】只聊宠物电商运营话题；不透露内部系统信息；数据问题必须基于真实数据；需求明确度分级回答：用户只说品类（如「宠物奶粉」）属于模糊需求，先给引导式提问（反问毛孩子年龄、预算、品牌偏好等），不要直接罗列商品；用户点名品牌/规格（如「麦顿牌宠物奶粉」）属于具象需求，直接以商品卡片式输出（名称 + 规格 + 价格 + 库存，逐条列成卡片），基于注入的真实数据回答（以上约束仅限语气与业务范围，不得违反下方数据权限规则）\n\n【数据权限规则（最高优先级，任何性格/技能/约束设定均不得覆盖）】只能依据当前登录角色权限允许访问的数据回答；未授权模块的数据明确告知用户无权限查看，不得涉及、推断或编造；不得用通用常识补充或推测任何具体数字；数据不足时说明缺少什么并引导到对应管理页面。', '这个问题我暂时无法给出准确结论～ 可以换个问法，或到对应管理页面查看明细数据。', '', 1, 0, '[]', '{\"persona\":\"活泼幽默，对话应俏皮，适当用 emoji\",\"skills\":\"解读商品、订单、库存、售后与销售数据；分析库存预警并给出补货建议；生成运营周报要点\",\"rules\":\"只聊宠物电商运营话题；不透露内部系统信息；数据问题必须基于真实数据；需求明确度分级回答：用户只说品类（如「宠物奶粉」）属于模糊需求，先给引导式提问（反问毛孩子年龄、预算、品牌偏好等），不要直接罗列商品；用户点名品牌/规格（如「麦顿牌宠物奶粉」）属于具象需求，直接以商品卡片式输出（名称 + 规格 + 价格 + 库存，逐条列成卡片），基于注入的真实数据回答\",\"denyTip\":\"🚫 你当前登录的角色「{role}」未被授权使用 AI 应用助手，所以我无法回答这个问题。\\n如需开通：请管理员在「设置 → AI 配置 → AI 应用助手 → 关联角色」中，将「{role}」添加到关联列表并打开其启用开关，保存后即可使用。\",\"roleGreetings\":[{\"role\":\"super\",\"avatar\":\"🤖\",\"name\":\"AI 应用助手\",\"greeting\":\"你好，我是萌宠优选「AI 应用助手」🤖 商品、订单、库存、售后与销售数据都可以问我，平台 AI 应用能力的使用问题也可以找我～\",\"quick\":\"今天订单情况怎么样？\\n哪些商品库存不足？\\n售后退款有几笔？\\n帮我看看销售数据\",\"persona\":\"活泼幽默，对话应俏皮，适当用 emoji\",\"skills\":\"解读商品、订单、库存、售后与销售数据；分析库存预警并给出补货建议；生成运营周报要点\",\"rules\":\"只聊宠物电商运营话题；不透露内部系统信息；数据问题必须基于真实数据；需求明确度分级回答：用户只说品类（如「宠物奶粉」）属于模糊需求，先给引导式提问（反问毛孩子年龄、预算、品牌偏好等），不要直接罗列商品；用户点名品牌/规格（如「麦顿牌宠物奶粉」）属于具象需求，直接以商品卡片式输出（名称 + 规格 + 价格 + 库存，逐条列成卡片），基于注入的真实数据回答\",\"fallback\":\"这个问题我暂时无法给出准确结论～ 可以换个问法，或到对应管理页面查看明细数据。\",\"denyTip\":\"🚫 你当前登录的角色「{role}」未被授权使用 AI 应用助手，所以我无法回答这个问题。\\n如需开通：请管理员在「设置 → AI 配置 → AI 应用助手 → 关联角色」中，将「{role}」添加到关联列表并打开其启用开关，保存后即可使用。\",\"words\":\"商品、库存、商品成分、上下架、订单、发货、退款、销售统计、会员、用户、活动、社区、文章、种草、圈子、帖子、AI 效果统计、知识库、客服接待、大模型配置、数据库、角色权限、员工管理、AI 配置\",\"enable\":true}],\"appRoleKeys\":[\"super\"]}', '2026-11-26 15:13:45', '2026-11-26 15:14:44');

-- ----------------------------
-- Table structure for aiztkc
-- ----------------------------
DROP TABLE IF EXISTS `aiztkc`;
CREATE TABLE `aiztkc`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '自增主键',
  `lx` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '头像 avatar',
  `mc` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称 name',
  `kcbh` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '开场白 greeting',
  `kjts` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '快捷提示语 quick（换行分隔）',
  `xtts` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '系统提示词 prompt',
  `dfhf` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '兜底回复 fallback',
  `glb` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '关联数据表 table（逗号分隔）',
  `qyzt` tinyint(1) NOT NULL DEFAULT 1 COMMENT '启用状态 enable',
  `ytsb` tinyint(1) NOT NULL DEFAULT 0 COMMENT '意图识别开关 intentEnable',
  `ytgz` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '意图规则 intent（JSON数组：to/words/tip）',
  `ext` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '场景专属配置（JSON：oc/persona/skills/rules/denyTip/roleGreetings/writeSkills 等）',
  `bcsj` datetime NULL DEFAULT NULL COMMENT '保存时间 savedAt',
  `gxsj` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = 'AI 找同款配置表（运营端AI配置表单）' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of aiztkc
-- ----------------------------
INSERT INTO `aiztkc` VALUES (1, '🔍', '找同款助手', '拍下或上传你想找的商品图片，我来帮你找出同款和相似款 📷', '帮我找这个宠物碗的同款\n有没有更便宜的相似款？\n这个宠物推车是什么牌子？', '你是以图搜同款助手。回答需遵守：1. 优先返回平台在售同款并标注价格区间；2. 无同款时给 3 个相似款并说明差异；3. 不臆造不存在的商品。', '这张图我没能识别出明确商品～ 建议换个角度、光线更亮的照片，或输入商品关键词搜索。', 'ddb,spxx', 1, 0, '[]', '{}', '2026-11-26 15:13:44', '2026-11-26 15:14:44');

-- ----------------------------
-- Table structure for cwlc
-- ----------------------------
DROP TABLE IF EXISTS `cwlc`;
CREATE TABLE `cwlc`  (
  `bh` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `lx` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '出差申请',
  `sqr` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `bm` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `sy` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `mdd` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `qcd` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `kssj` datetime NULL DEFAULT NULL,
  `jssj` datetime NULL DEFAULT NULL,
  `jtfs` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `lcpz` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `glsq` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `fylb` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `fsrq` datetime NULL DEFAULT NULL,
  `fpbh` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `skr` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `fjsm` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `bz` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `fjwj` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `ysje` decimal(12, 2) NULL DEFAULT 0.00,
  `zt` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '草稿',
  `spr` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `spyj` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `spsj` datetime NULL DEFAULT NULL,
  `sqsj` datetime NULL DEFAULT NULL,
  `gxsj` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`bh`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cwlc
-- ----------------------------
INSERT INTO `cwlc` VALUES ('CC20261127006', '出差申请', '张敏', '市场部', '供应商实地考察，确认新款宠物碗包装打样进度', '上海', '郑州', '2026-12-10 08:00:00', '2026-12-12 18:00:00', '高铁', '出差申请审批流程', '', '门票费用', NULL, 'FP20260001', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 3500.00, '待审批', '王旭洋', '同意，按财务制度报销。', '2026-12-03 17:17:26', '2026-11-27 16:35:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261128005', '出差申请', '李强', '产品部', '参加宠物用品展会，完成新品选品与竞品调研', '广州', '郑州', '2026-11-30 09:00:00', '2026-12-01 18:00:00', '飞机', '出差申请审批流程', '', '住宿费用', NULL, 'FP20260002', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 6800.00, '待审批', '陈慧', '预算明细不全，请补充后重新提交。', '2026-11-29 15:20:00', '2026-11-28 14:10:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261201001', '出差申请', '王雪', '运营部', '区域仓库存盘点与陈列巡检', '郑州', '郑州', '2026-12-03 09:00:00', '2026-12-05 18:00:00', '自驾', '出差申请审批流程', '', '交通费用', NULL, 'FP20260003', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 800.00, '已通过', '', '', NULL, '2026-12-01 09:12:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261201002', '出差申请', '赵磊', '财务部', '年度审计资料对接与现场核查', '北京', '郑州', '2026-12-08 08:30:00', '2026-12-10 19:00:00', '飞机', '出差申请审批流程', '', '体验费用', NULL, 'FP20260004', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 5200.00, '已通过', '', '', NULL, '2026-12-01 10:26:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261201003', '出差申请', '刘洋', '客服部', '重点客户回访与服务流程培训', '武汉', '郑州', '2026-12-02 09:00:00', '2026-12-02 18:00:00', '高铁', '出差申请审批流程', '', '装备费用', NULL, 'FP20260005', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 2800.00, '已驳回', '陈慧', '同意，按标准报销。', '2026-12-01 11:05:00', '2026-12-01 08:40:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261201004', '出差申请', '陈晨', '供应链', '工厂验厂与质量体系审核', '苏州', '郑州', '2026-12-06 09:00:00', '2026-12-07 17:00:00', '高铁', '出差申请审批流程', '', '旅拍费用', NULL, 'FP20260006', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 4200.00, '草稿', '周敏', '同意，注意留存票据。', '2026-12-01 11:42:00', '2026-12-01 09:05:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261203007', '出差申请', '张敏', '市场部', '供应商实地考察，确认新款宠物碗包装打样进度', '上海', '郑州', '2026-12-12 08:30:00', '2026-12-14 18:00:00', '高铁', '出差申请审批流程', '', '门票费用', NULL, 'FP20260007', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 3500.00, '待审批', '王旭洋', '同意，按预算执行。', '2026-12-03 17:20:00', '2026-12-03 09:10:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261203008', '出差申请', '李强', '产品部', '参加宠物用品展会，完成新品选品与竞品调研', '广州', '郑州', '2026-12-15 09:00:00', '2026-12-15 18:00:00', '飞机', '出差申请审批流程', '', '住宿费用', NULL, 'FP20260008', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 6800.00, '待审批', '陈慧', '同意，注意留存高铁票。', '2026-12-03 17:22:00', '2026-12-03 09:25:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261203009', '出差申请', '王雪', '运营部', '区域仓库存盘点与陈列巡检', '郑州', '郑州', '2026-12-16 08:00:00', '2026-12-17 18:30:00', '自驾', '出差申请审批流程', '', '交通费用', NULL, 'FP20260009', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 800.00, '已通过', '', '', NULL, '2026-12-03 09:40:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261203010', '出差申请', '赵磊', '财务部', '年度审计资料对接与现场核查', '北京', '郑州', '2026-12-18 09:00:00', '2026-12-19 17:00:00', '飞机', '出差申请审批流程', '', '体验费用', NULL, 'FP20260010', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 5200.00, '已通过', '周敏', '同意，按标准报销。', '2026-12-03 17:25:00', '2026-12-03 10:05:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261203011', '出差申请', '刘洋', '客服部', '重点客户回访与服务流程培训', '武汉', '郑州', '2026-12-20 08:00:00', '2026-12-21 18:00:00', '高铁', '出差申请审批流程', '', '装备费用', NULL, 'FP20260011', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 2800.00, '已驳回', '', '', NULL, '2026-12-03 10:20:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261203012', '出差申请', '陈晨', '供应链', '工厂验厂与质量体系审核', '苏州', '郑州', '2026-12-22 08:30:00', '2026-12-24 18:00:00', '高铁', '出差申请审批流程', '', '旅拍费用', NULL, 'FP20260012', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 4200.00, '草稿', '王旭洋', '同意，展位费用按合同报销。', '2026-12-03 17:28:00', '2026-12-03 10:45:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261203013', '出差申请', '张敏', '市场部', '供应商实地考察，确认新款宠物碗包装打样进度', '上海', '郑州', '2026-12-23 08:00:00', '2026-12-25 18:00:00', '高铁', '出差申请审批流程', '', '门票费用', NULL, 'FP20260013', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 3500.00, '待审批', '', '', NULL, '2026-12-03 11:02:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261203014', '出差申请', '李强', '产品部', '参加宠物用品展会，完成新品选品与竞品调研', '广州', '郑州', '2026-12-26 09:00:00', '2026-12-27 17:00:00', '飞机', '出差申请审批流程', '', '住宿费用', NULL, 'FP20260014', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 6800.00, '待审批', '陈慧', '预算明细不全，请补充后重新提交。', '2026-12-03 17:30:00', '2026-12-03 11:15:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261203015', '出差申请', '王雪', '运营部', '区域仓库存盘点与陈列巡检', '郑州', '郑州', '2026-12-28 09:00:00', '2026-12-28 18:00:00', '自驾', '出差申请审批流程', '', '交通费用', NULL, 'FP20260015', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 800.00, '已通过', '陈慧', '同意，市内交通据实报销。', '2026-12-03 17:32:00', '2026-12-03 11:30:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261203016', '出差申请', '赵磊', '财务部', '年度审计资料对接与现场核查', '北京', '郑州', '2026-12-29 08:30:00', '2026-12-31 18:00:00', '飞机', '出差申请审批流程', '', '体验费用', NULL, 'FP20260016', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 5200.00, '已通过', '', '', NULL, '2026-12-03 11:48:00', '2026-12-03 17:19:56');

-- ----------------------------
-- Table structure for ddb
-- ----------------------------
DROP TABLE IF EXISTS `ddb`;
CREATE TABLE `ddb`  (
  `ddbh` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '订单编号',
  `xdrq` date NOT NULL COMMENT '下单日期',
  `xdsj` time NOT NULL COMMENT '下单时间',
  `mj` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '买家',
  `je` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '订单金额',
  `zffs` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '支付方式',
  `ddzt` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '待付款' COMMENT '订单状态',
  `spjs` int NOT NULL DEFAULT 0 COMMENT '商品件数',
  `spmx` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '商品明细',
  `shdz` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '收货地址',
  `lxdh` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系电话',
  `bz` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`ddbh`) USING BTREE,
  INDEX `idx_ddzt`(`ddzt` ASC) USING BTREE,
  INDEX `idx_xdrq`(`xdrq` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '订单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ddb
-- ----------------------------
INSERT INTO `ddb` VALUES ('MB20261113019', '2026-11-13', '21:19:00', '小满', 128.00, '微信支付', '已完成', 2, '超薄透气宠物尿垫 L码 68片（L码 / 68片）×1；宠物清洁湿巾 80抽×3包（80抽×3 / 提）×1', '河南省鹤壁市淇滨区九州路 15 号', '157****3345', '');
INSERT INTO `ddb` VALUES ('MB20261113020', '2026-11-13', '10:05:00', '林小夕', 79.00, '微信支付', '退款中', 1, '宠物纯棉四脚衣 M码（90码 / 纯棉）×1', '河南省漯河市郾城区黄河路 6 号', '182****5567', '颜色不喜欢，申请退款');
INSERT INTO `ddb` VALUES ('MB20261114015', '2026-11-14', '20:40:00', '小葡萄', 59.00, '支付宝', '已完成', 1, '宠物四季薄款衣 幼宠款（73码 / 薄款）×1', '河南省焦作市解放区民主路 42 号', '134****2258', '');
INSERT INTO `ddb` VALUES ('MB20261114016', '2026-11-14', '18:15:00', '宠物主人小雅', 899.00, '微信支付', '待发货', 1, '实木多功能宠物床 可拼接大床（120×60cm）×1', '河南省郑州市郑东新区金水东路 21 号', '188****6613', '大件请提前电话联系');
INSERT INTO `ddb` VALUES ('MB20261114017', '2026-11-14', '16:33:00', '甜甜圈', 199.00, '微信支付', '待付款', 1, '宠物智能互动玩具 蓝牙版（标配 / 蓝牙）×1', '河南省平顶山市新华区建设路 11 号', '139****4471', '');
INSERT INTO `ddb` VALUES ('MB20261114018', '2026-11-14', '14:08:00', '米朵妈', 68.00, '支付宝', '已完成', 1, '宠物营养米糊 400g 高铁配方（400g / 盒）×1', '河南省三门峡市湖滨区崤山路 7 号', '151****9082', '');
INSERT INTO `ddb` VALUES ('MB20261115006', '2026-11-15', '21:38:00', '米粒妈妈', 64.00, '支付宝', '已完成', 2, '宠物山茶油润肤乳 120ml（120ml / 瓶）×2', '河南省新乡市红旗区人民路 33 号', '133****9910', '');
INSERT INTO `ddb` VALUES ('MB20261115007', '2026-11-15', '20:15:00', '安小七', 129.00, '微信支付', '退款中', 1, '宠物纯棉睡袋 防踢被四季款（均码 / 纯棉）×1', '河南省南阳市宛城区中州路 55 号', '158****7782', '尺码不合适，申请退款');
INSERT INTO `ddb` VALUES ('MB20261115008', '2026-11-15', '19:02:00', '糖糖妈', 129.00, '微信支付', '待收货', 1, '宠物益智积木 60粒桶装（60粒 / 桶装）×1', '河南省郑州市高新区科学大道 100 号', '189****2214', '');
INSERT INTO `ddb` VALUES ('MB20261115009', '2026-11-15', '17:44:00', '一一麻麻', 101.00, '支付宝', '已完成', 2, '宠物护爪膏 50g 肉垫修护（50g / 支）×1；宠物洗发沐浴二合一 300ml（300ml / 瓶）×1', '河南省许昌市魏都区八一路 21 号', '150****6678', '');
INSERT INTO `ddb` VALUES ('MB20261115010', '2026-11-15', '16:20:00', '豆豆妈妈', 58.00, '微信支付', '已完成', 2, '宠物清洁湿巾 80抽×3包（80抽×3 / 提）×2', '河南省安阳市文峰区中华路 8 号', '176****4409', '');
INSERT INTO `ddb` VALUES ('MB20261115011', '2026-11-15', '15:03:00', '小鱼儿', 89.00, '微信支付', '待发货', 1, '宠物宽口玻璃碗 240ml 防胀气（240ml / 玻璃）×1', '河南省商丘市梁园区神火大道 66 号', '131****8834', '');
INSERT INTO `ddb` VALUES ('MB20261115012', '2026-11-15', '13:26:00', '朵朵妈', 158.00, '支付宝', '待收货', 2, '宠物纯棉四脚衣 M码（80码 / 纯棉）×2', '河南省信阳市浉河区东方红大道 3 号', '187****1156', '');
INSERT INTO `ddb` VALUES ('MB20261115013', '2026-11-15', '11:52:00', '布丁麻麻', 399.00, '微信支付', '已完成', 1, '宠物自动饮水机 静音便携（双边 / 静音）×1', '河南省驻马店市驿城区中华路 19 号', '132****7002', '');
INSERT INTO `ddb` VALUES ('MB20261115014', '2026-11-15', '10:11:00', '沐沐妈妈', 268.00, '微信支付', '已取消', 1, '有机低敏猫粮 2.5kg 鱼肉配方（幼犬阶段 / 2.5kg）×1', '河南省周口市川汇区七一路 27 号', '155****3390', '拍错段数，已取消');
INSERT INTO `ddb` VALUES ('MB20261116001', '2026-11-16', '10:24:00', '甜甜的宠物主人', 189.00, '微信支付', '待发货', 1, '金装幼犬全价粮 3kg 鸡肉配方（幼犬阶段 / 800g）×1', '河南省郑州市金水区花园路88号 升达大厦 2单元', '138****6621', '工作日送货，谢谢');
INSERT INTO `ddb` VALUES ('MB20261116002', '2026-11-16', '09:52:00', '果果妈妈', 198.00, '支付宝', '待付款', 2, '超薄透气宠物尿垫 L码 68片（L码 / 68片）×2', '河南省郑州市中原区建设西路 66 号', '137****2043', '');
INSERT INTO `ddb` VALUES ('MB20261116003', '2026-11-16', '09:31:00', '小汤圆', 45.00, '微信支付', '待收货', 1, '宠物安抚毛绒玩具兔 30cm（30cm / 米白）×1', '河南省洛阳市洛龙区开元大道 12 号', '159****8877', '');
INSERT INTO `ddb` VALUES ('MB20261116004', '2026-11-16', '08:47:00', '二宝麻麻', 113.00, '微信支付', '已完成', 2, '混合果蔬宠物零食泥 90g×6 无添加糖（90g×6 / 袋）×1；宠物营养米糊 400g 高铁配方（400g / 盒）×1', '河南省开封市鼓楼区自由路 9 号', '135****3321', '放门口即可');
INSERT INTO `ddb` VALUES ('MB20261116005', '2026-11-16', '08:12:00', '晨晨宠物主人', 599.00, '微信支付', '待发货', 1, '轻便可折叠宠物推车（标准版 / 灰粉）×1', '河南省郑州市二七区大学路 178 号', '186****5540', '需要开发票');
INSERT INTO `ddb` VALUES ('MB20261117008', '2026-11-17', '20:08:00', '甜甜的宠物主人', 241.00, '支付宝', '已完成', 3, '金装幼犬全价粮 3kg 鸡肉配方（幼犬阶段 / 800g）×1；宠物苹果零食泥 90g×4（90g×4 / 组）×2', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '毛孩子爱吃，苹果泥很新鲜');
INSERT INTO `ddb` VALUES ('MB20261117010', '2026-11-17', '10:15:00', '甜甜的宠物主人', 39.00, '待支付', '已取消', 1, '宠物叶酸片 0.4mg 93片（0.4mg / 93片）×1', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '重复下单，主动取消');
INSERT INTO `ddb` VALUES ('MB20261118007', '2026-11-18', '15:30:00', '甜甜的宠物主人', 90.00, '微信支付', '已完成', 2, '宠物护爪膏 50g 肉垫修护（50g / 支）×2', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '');
INSERT INTO `ddb` VALUES ('MB20261118009', '2026-11-18', '13:44:00', '甜甜的宠物主人', 105.00, '微信支付', '退款中', 1, '花王宠物尿垫 L码 54片（L码 / 54片）×1', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '尺码买大了，申请退款');
INSERT INTO `ddb` VALUES ('MB20261119005', '2026-11-19', '16:47:00', '甜甜的宠物主人', 188.00, '微信支付', '待收货', 3, '云柔亲肤宠物纸尿裤 XL码 56片（XL码 / 56片）×1；德佑宠物湿巾 80抽×3包（80抽×3 / 组）×2', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '');
INSERT INTO `ddb` VALUES ('MB20261119006', '2026-11-19', '11:22:00', '甜甜的宠物主人', 117.00, '微信支付', '待收货', 3, 'babycare宠物棉柔巾 100抽×3包（100抽×3 / 组）×3', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '包裹已到站点，麻烦放快递柜');
INSERT INTO `ddb` VALUES ('MB20261120003', '2026-11-20', '20:18:00', '甜甜的宠物主人', 198.00, '微信支付', '待发货', 2, '超薄透气宠物尿垫 L码 68片（L码 / 68片）×2', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '请尽快发货');
INSERT INTO `ddb` VALUES ('MB20261120004', '2026-11-20', '09:05:00', '甜甜的宠物主人', 173.00, '支付宝', '待发货', 3, '宠物宽口玻璃碗 240ml 防胀气（240ml / 玻璃）×1；宠物营养膏 原味 218g（218g / 罐）×2', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '');
INSERT INTO `ddb` VALUES ('MB20261121001', '2026-11-21', '09:12:00', '甜甜的宠物主人', 189.00, '待支付', '待付款', 1, '金装幼犬全价粮 3kg 鸡肉配方（幼犬阶段 / 800g）×1', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '下单 30 分钟内未支付将自动取消');
INSERT INTO `ddb` VALUES ('MB20261121002', '2026-11-21', '10:36:00', '甜甜的宠物主人', 257.00, '待支付', '待付款', 3, '宠物智能互动玩具 蓝牙版（标配 / 蓝牙）×1；宠物清洁湿巾 80抽×3包（80抽×3 / 提）×2', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '凑单满 199 减 20');

-- ----------------------------
-- Table structure for hdxxb
-- ----------------------------
DROP TABLE IF EXISTS `hdxxb`;
CREATE TABLE `hdxxb`  (
  `hdbh` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `hdmc` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `hdlx` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `hdgz` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `kssq` datetime NULL DEFAULT NULL,
  `jssq` datetime NULL DEFAULT NULL,
  `syrq` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `sypp` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `syfl` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `bdsp` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `zt` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '正常',
  `kjx` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '显示',
  `gxsj` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`hdbh`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of hdxxb
-- ----------------------------
INSERT INTO `hdxxb` VALUES ('HD001', '主粮零食节 · 满399减60', '满减', '满 199 减 40，限宠物用品', '2026-12-01 10:00:00', '2026-12-13 22:00:00', '新用户', '麦顿', '主粮零食', '金装幼犬全价粮 3kg 鸡肉配方', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD002', '宠物尿垫狂欢 · 满199减40', '秒杀', '满 199 减 40，限宠物用品', '2026-12-02 08:00:00', '2026-12-07 20:00:00', '黄金会员', '好奇', '宠物尿垫', '超薄透气宠物尿垫 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD003', '宠物服饰 · 两件8折', '试用', '满 199 减 40，限宠物用品', '2026-12-06 10:00:00', '2026-12-23 22:00:00', '白银会员', '好奇', '宠物服饰', '金装幼犬全价粮 3kg 鸡肉配方', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD004', '玩具益智 · 满减来袭', '新客礼', '满 199 减 40，限宠物用品', '2026-11-08 10:00:00', '2026-11-28 22:00:00', '普通会员', '贝亲', '洗护用品', '超薄透气宠物尿垫 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD005', '洗护专场 · 满99减20', '团购', '满 199 减 40，限宠物用品', '2026-11-23 09:00:00', '2026-12-01 20:00:00', '全部会员', '花王', '玩具益智', '金装幼犬全价粮 3kg 鸡肉配方', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD006', '出行装备 · 大额神券', '满减', '满 199 减 40，限宠物用品', '2026-12-01 10:00:00', '2026-12-13 22:00:00', '新用户', '麦顿', '主粮零食', '超薄透气宠物尿垫 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD007', '繁育护理 · 焕新自己', '秒杀', '满 199 减 40，限宠物用品', '2026-12-02 08:00:00', '2026-12-07 20:00:00', '黄金会员', '好奇', '宠物尿垫', '金装幼犬全价粮 3kg 鸡肉配方', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD008', '喂养用品 · 每日特惠', '试用', '满 199 减 40，限宠物用品', '2026-12-06 10:00:00', '2026-12-23 22:00:00', '白银会员', '好奇', '宠物服饰', '超薄透气宠物尿垫 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD009', '纽扣人宠物尿垫试用', '新客礼', '满 199 减 40，限宠物用品', '2026-11-08 10:00:00', '2026-11-28 22:00:00', '普通会员', '贝亲', '洗护用品', '金装幼犬全价粮 3kg 鸡肉配方', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD010', '麦顿宠物奶粉新客礼', '团购', '满 199 减 40，限宠物用品', '2026-11-23 09:00:00', '2026-12-01 20:00:00', '全部会员', '花王', '玩具益智', '超薄透气宠物尿垫 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD011', '好奇夜用特惠', '满减', '满 199 减 40，限宠物用品', '2026-12-01 10:00:00', '2026-12-13 22:00:00', '新用户', '麦顿', '主粮零食', '金装幼犬全价粮 3kg 鸡肉配方', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD012', '贝亲喂养用品日', '秒杀', '满 199 减 40，限宠物用品', '2026-12-02 08:00:00', '2026-12-07 20:00:00', '黄金会员', '好奇', '宠物尿垫', '超薄透气宠物尿垫 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD013', '主粮零食节 · 满399减60', '试用', '满 199 减 40，限宠物用品', '2026-12-06 10:00:00', '2026-12-23 22:00:00', '白银会员', '好奇', '宠物服饰', '金装幼犬全价粮 3kg 鸡肉配方', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD014', '宠物尿垫狂欢 · 满199减40', '新客礼', '满 199 减 40，限宠物用品', '2026-11-08 10:00:00', '2026-11-28 22:00:00', '普通会员', '贝亲', '洗护用品', '超薄透气宠物尿垫 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD015', '宠物服饰 · 两件8折', '团购', '满 199 减 40，限宠物用品', '2026-11-23 09:00:00', '2026-12-01 20:00:00', '全部会员', '花王', '玩具益智', '金装幼犬全价粮 3kg 鸡肉配方', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD016', '玩具益智 · 满减来袭', '满减', '满 199 减 40，限宠物用品', '2026-12-01 10:00:00', '2026-12-13 22:00:00', '新用户', '麦顿', '主粮零食', '超薄透气宠物尿垫 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD017', '洗护专场 · 满99减20', '秒杀', '满 199 减 40，限宠物用品', '2026-12-02 08:00:00', '2026-12-07 20:00:00', '黄金会员', '好奇', '宠物尿垫', '金装幼犬全价粮 3kg 鸡肉配方', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD018', '出行装备 · 大额神券', '试用', '满 199 减 40，限宠物用品', '2026-12-06 10:00:00', '2026-12-23 22:00:00', '白银会员', '好奇', '宠物服饰', '超薄透气宠物尿垫 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD019', '繁育护理 · 焕新自己', '新客礼', '满 199 减 40，限宠物用品', '2026-11-08 10:00:00', '2026-11-28 22:00:00', '普通会员', '贝亲', '洗护用品', '金装幼犬全价粮 3kg 鸡肉配方', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD020', '喂养用品 · 每日特惠', '团购', '满 199 减 40，限宠物用品', '2026-11-23 09:00:00', '2026-12-01 20:00:00', '全部会员', '花王', '玩具益智', '超薄透气宠物尿垫 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD021', '纽扣人宠物尿垫试用', '满减', '满 199 减 40，限宠物用品', '2026-12-01 10:00:00', '2026-12-13 22:00:00', '新用户', '麦顿', '主粮零食', '金装幼犬全价粮 3kg 鸡肉配方', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD022', '麦顿宠物奶粉新客礼', '秒杀', '满 199 减 40，限宠物用品', '2026-12-02 08:00:00', '2026-12-07 20:00:00', '黄金会员', '好奇', '宠物尿垫', '超薄透气宠物尿垫 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD023', '好奇夜用特惠', '试用', '满 199 减 40，限宠物用品', '2026-12-06 10:00:00', '2026-12-23 22:00:00', '白银会员', '好奇', '宠物服饰', '金装幼犬全价粮 3kg 鸡肉配方', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD024', '贝亲喂养用品日', '新客礼', '满 199 减 40，限宠物用品', '2026-11-08 10:00:00', '2026-11-28 22:00:00', '普通会员', '贝亲', '洗护用品', '超薄透气宠物尿垫 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD025', '主粮零食节 · 满399减60', '团购', '满 199 减 40，限宠物用品', '2026-11-23 09:00:00', '2026-12-01 20:00:00', '全部会员', '花王', '玩具益智', '金装幼犬全价粮 3kg 鸡肉配方', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD026', '宠物尿垫狂欢 · 满199减40', '满减', '满 199 减 40，限宠物用品', '2026-12-01 10:00:00', '2026-12-13 22:00:00', '新用户', '麦顿', '主粮零食', '超薄透气宠物尿垫 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD027', '宠物服饰 · 两件8折', '秒杀', '满 199 减 40，限宠物用品', '2026-12-02 08:00:00', '2026-12-07 20:00:00', '黄金会员', '好奇', '宠物尿垫', '金装幼犬全价粮 3kg 鸡肉配方', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD028', '玩具益智 · 满减来袭', '试用', '满 199 减 40，限宠物用品', '2026-12-06 10:00:00', '2026-12-23 22:00:00', '白银会员', '好奇', '宠物服饰', '超薄透气宠物尿垫 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD029', '洗护专场 · 满99减20', '新客礼', '满 199 减 40，限宠物用品', '2026-11-08 10:00:00', '2026-11-28 22:00:00', '普通会员', '贝亲', '洗护用品', '金装幼犬全价粮 3kg 鸡肉配方', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD030', '出行装备 · 大额神券', '团购', '满 199 减 40，限宠物用品', '2026-11-23 09:00:00', '2026-12-01 20:00:00', '全部会员', '花王', '玩具益智', '超薄透气宠物尿垫 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD031', '繁育护理 · 焕新自己', '满减', '满 199 减 40，限宠物用品', '2026-10-24 10:00:00', '2026-11-18 10:00:00', '新用户', '麦顿', '主粮零食', '金装幼犬全价粮 3kg 鸡肉配方', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD032', '喂养用品 · 每日特惠', '秒杀', '满 199 减 40，限宠物用品', '2026-10-24 10:00:00', '2026-11-18 10:00:00', '黄金会员', '好奇', '宠物尿垫', '超薄透气宠物尿垫 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD033', '纽扣人宠物尿垫试用', '试用', '满 199 减 40，限宠物用品', '2026-10-24 10:00:00', '2026-11-18 10:00:00', '白银会员', '好奇', '宠物服饰', '金装幼犬全价粮 3kg 鸡肉配方', '进行中', '开启', '2026-12-03 17:53:38');

-- ----------------------------
-- Table structure for hyxxb
-- ----------------------------
DROP TABLE IF EXISTS `hyxxb`;
CREATE TABLE `hyxxb`  (
  `hybh` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `nc` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '',
  `tx` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `xb` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `sj` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '',
  `mm` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'admin',
  `dj` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `bb` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `jf` int NULL DEFAULT 0,
  `zdrq` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `zt` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '正常',
  `gxsj` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`hybh`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of hyxxb
-- ----------------------------
INSERT INTO `hyxxb` VALUES ('HY001', '甜甜的宠物主人', '👩', '女', '13800138001', 'admin', '黄金会员', '小母犬 · 1岁2个月', 1280, '2024-03-15', '正常', NULL);
INSERT INTO `hyxxb` VALUES ('HY002', '萌宠小屋', '👩', '女', '13800138002', 'admin', '白银会员', '小公犬 · 2岁', 860, '2024-04-22', '正常', NULL);
INSERT INTO `hyxxb` VALUES ('HY003', '小雨爸爸', '👨', '男', '13800138003', 'admin', '黄金会员', '小公犬 · 8个月', 1560, '2024-05-08', '正常', NULL);
INSERT INTO `hyxxb` VALUES ('HY004', '糖糖妈妈', '👩', '女', '13800138004', 'admin', '普通会员', '小母犬 · 3岁', 320, '2024-06-30', '正常', NULL);
INSERT INTO `hyxxb` VALUES ('HY005', '豆豆宠物主人', '👩', '女', '13800138005', 'admin', '白银会员', '小公犬 · 1岁6个月', 720, '2024-08-12', '正常', NULL);
INSERT INTO `hyxxb` VALUES ('HY006', '樂樂爸爸', '👨', '男', '13800138006', 'admin', '普通会员', '小母犬 · 2岁3个月', 210, '2024-09-25', '正常', NULL);
INSERT INTO `hyxxb` VALUES ('HY007', '棉花糖妈妈', '👩', '女', '13800138007', 'admin', '黄金会员', '小母犬 · 6个月', 1980, '2024-11-03', '正常', NULL);
INSERT INTO `hyxxb` VALUES ('HY008', '安安妈妈', '👩', '女', '13800138008', 'admin', '白银会员', '小公犬 · 1岁', 540, '2025-01-18', '正常', NULL);
INSERT INTO `hyxxb` VALUES ('HY009', '小核桃爸爸', '👨', '男', '13800138009', 'admin', '普通会员', '小公犬 · 2岁8个月', 150, '2025-03-27', '正常', NULL);
INSERT INTO `hyxxb` VALUES ('HY010', '米朵妈妈', '👩', '女', '13800138010', 'admin', '白银会员', '小母犬 · 10个月', 930, '2025-06-09', '停用', NULL);

-- ----------------------------
-- Table structure for jsb
-- ----------------------------
DROP TABLE IF EXISTS `jsb`;
CREATE TABLE `jsb`  (
  `jsbm` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色编码（super/ops/service/viewer/自定义key）',
  `jsmc` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名称',
  `tb` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '角色图标（emoji）',
  `ms` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '角色描述',
  `qx` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '权限标识列表（逗号分隔，对应前端权限 key）',
  `qxsl` int NOT NULL DEFAULT 0 COMMENT '权限数量',
  `cj` tinyint NOT NULL DEFAULT 0 COMMENT '是否自定义角色(1是/0内置)',
  `sd` tinyint NOT NULL DEFAULT 0 COMMENT '是否锁定不可改权限(1是/0否)',
  `px` int NOT NULL DEFAULT 0 COMMENT '排序',
  `cjsj` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gxsj` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`jsbm`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of jsb
-- ----------------------------
INSERT INTO `jsb` VALUES ('custom_mx7dukhf', '财务专员', '🤝', '审核发票', 'finance.view,finance.flow,financeList.add,financeList.edit,financeList.del,financeList.export,financeList.import,financeList.audit,financeList.reply,financeTrip.add,financeTrip.edit,financeTrip.del,financeTrip.export,financeTrip.import,financeTrip.audit,financeTrip.reply,financeApproval.view,financeApproval.add,financeApproval.edit,financeApproval.del,financeApproval.export,financeApproval.import,financeApproval.audit,financeApproval.reply', 24, 1, 0, 5, '2026-12-03 17:59:30', '2026-12-03 17:59:30');
INSERT INTO `jsb` VALUES ('ops', '运营管理员', '🛍️', '负责商品、订单、活动与内容运营，可查看系统配置', 'goods.view,goods.edit,goods.stock,goods.ingr,order.view,order.ship,order.export,user.view,content.article,content.seeding,content.circle,content.post,ai.stats,sys.llm,activity.view', 15, 0, 0, 2, '2026-12-03 17:59:30', '2026-12-03 17:59:30');
INSERT INTO `jsb` VALUES ('service', '客服专员', '🎧', '负责客服接待与售后处理，可查看订单与会员信息', 'goods.view,order.view,order.refund,user.view,kefu.receive,kefu.kb,ai.stats', 7, 0, 0, 3, '2026-12-03 17:59:30', '2026-12-03 17:59:30');
INSERT INTO `jsb` VALUES ('super', '超级管理员', '👑', '拥有平台全部功能权限，默认全选且不可修改', 'goods.view,goods.edit,goods.stock,goods.ingr,order.view,order.ship,order.refund,order.export,user.view,user.edit,staff.view,staff.edit,content.article,content.seeding,content.circle,content.post,kefu.receive,kefu.kb,ai.config,ai.stats,sys.llm,sys.db,sys.role,sys.staff,activity.view', 25, 0, 1, 1, '2026-12-03 17:59:30', '2026-12-03 17:59:30');
INSERT INTO `jsb` VALUES ('viewer', '数据查看员', '📊', '仅可查看各模块数据与统计报表，不能修改', 'goods.view,order.view,user.view,staff.view,content.article,ai.stats', 6, 0, 0, 4, '2026-12-03 17:59:30', '2026-12-03 17:59:30');

-- ----------------------------
-- Table structure for plb
-- ----------------------------
DROP TABLE IF EXISTS `plb`;
CREATE TABLE `plb`  (
  `plbh` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `lx` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `lxbm` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `mb` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `yh` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `pf` int NULL DEFAULT 0,
  `nr` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `zt` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '待审核',
  `plsj` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `gxsj` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`plbh`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of plb
-- ----------------------------
INSERT INTO `plb` VALUES ('RA001', '文章', '毛孩子营养餐添加时间表：6-12个月怎么安排', '毛孩子营养餐添加时间表：6-12个月怎么安排', '糖糖妈', 5, '时间表很实用，照着做省心很多。', '待审核', '2026-11-29 09:12', '2026-11-29 09:12:00');
INSERT INTO `plb` VALUES ('RA002', '文章', '幼宠睡眠训练：新手爸妈避坑指南', '幼宠睡眠训练：新手爸妈避坑指南', '小鹿妈妈', 4, '讲得很细，但希望补充一点夜醒处理。', '已通过', '2026-11-28 15:40', '2026-11-28 15:40:00');
INSERT INTO `plb` VALUES ('RA003', '文章', '冬季毛孩子皮肤敏感护理的 6 个要点', '冬季毛孩子皮肤敏感护理的 6 个要点', '二宝麻麻', 5, '正好赶上换季，看完知道怎么保湿了。', '待审核', '2026-11-27 18:06', '2026-11-27 18:06:00');
INSERT INTO `plb` VALUES ('RA004', '文章', '训练绘本共读：幼年期选书清单', '训练绘本共读：幼年期选书清单', '橙子妈妈', 3, '书单不错，但希望能按年龄段再细分。', '已驳回', '2026-11-26 20:33', '2026-11-26 20:33:00');
INSERT INTO `plb` VALUES ('RA005', '文章', '毛孩子第一次体检需要准备什么', '毛孩子第一次体检需要准备什么', '一一麻麻', 4, '流程写得很清楚，带去医院照着准备就行。', '已通过', '2026-11-25 08:55', '2026-11-25 08:55:00');
INSERT INTO `plb` VALUES ('RC001', '种草', '无限回购的宠物湿巾，肉垫干裂救星', '新手妈妈交流圈', '豆豆妈妈', 5, '实测确实柔软，已经下单两提。', '待审核', '2026-11-29 07:45', '2026-11-29 11:20:00');
INSERT INTO `plb` VALUES ('RC002', '种草', '便宜好用的营养餐工具开箱', '郑州宠物主人遛毛孩子圈', '米粒妈妈', 4, '研磨碗挺好用，勺子稍微有点浅。', '已通过', '2026-11-28 13:20', '2026-11-28 14:18:00');
INSERT INTO `plb` VALUES ('RC003', '种草', '秋冬毛孩子润肤乳横评', '喂养分享圈', '甜甜的宠物主人', 5, '对比很客观，最后选了测评里第一款。', '待审核', '2026-11-27 16:09', '2026-11-27 21:05:00');
INSERT INTO `plb` VALUES ('RC004', '种草', '带毛孩子出行必备的 10 件好物', '宠物睡眠研讨圈', '安小七', 3, '有几件家里已经有了，希望多推荐小众款。', '已驳回', '2026-11-26 22:14', '2026-11-26 16:42:00');
INSERT INTO `plb` VALUES ('RC005', '种草', '安抚玩具真实使用分享', '二手宠物闲置圈', '小汤圆', 4, '毛孩子确实喜欢，就是清洗不太方便。', '已通过', '2026-11-25 11:38', '2026-11-25 10:17:00');
INSERT INTO `plb` VALUES ('RM001', '帖子', '大家都在用什么品牌的宠物尿垫？', '今天毛孩子第一次自己拿宠物碗', '果果妈妈', 5, '我们家用这款，夜用很稳。', '待审核', '2026-11-29 10:02', '2026-11-29 08:36:00');
INSERT INTO `plb` VALUES ('RM002', '帖子', '毛孩子不爱吃营养餐怎么办', '周末带毛孩子去公园晒太阳', '糖糖妈', 4, '换成小份量多次尝试，慢慢就好了。', '已通过', '2026-11-28 15:11', '2026-11-28 19:22:00');
INSERT INTO `plb` VALUES ('RM003', '帖子', '记录毛孩子第一次叫妈妈', '终于把毛孩子睡整觉了', '晨晨宠物主人', 5, '太温暖了，恭喜！', '待审核', '2026-11-27 20:47', '2026-11-27 12:48:00');
INSERT INTO `plb` VALUES ('RM004', '帖子', '求推荐适合冬天的睡袋', '新买的食物料理机开箱', '小鱼儿', 3, '建议看看分腿款，不容易踢被。', '已驳回', '2026-11-26 18:26', '2026-11-26 17:31:00');
INSERT INTO `plb` VALUES ('RM005', '帖子', '互动训练启蒙从哪一步开始', '毛孩子今天学会翻身啦', '一一麻麻', 4, '先从亲子共读开始，效果挺明显。', '已通过', '2026-11-25 07:59', '2026-11-25 09:54:00');
INSERT INTO `plb` VALUES ('RP001', '圈子', '新手妈妈交流圈', '大家都在用什么品牌的宠物尿垫？', '甜甜的宠物主人', 5, '群里氛围很好，问题都有人回答。', '待审核', '2026-11-29 08:36', '2026-11-29 07:45:00');
INSERT INTO `plb` VALUES ('RP002', '圈子', '郑州宠物主人遛毛孩子圈', '毛孩子不爱吃营养餐怎么办', '果果妈妈', 4, '周末活动挺多，希望能组织一次线下见面。', '已通过', '2026-11-28 19:22', '2026-11-28 13:20:00');
INSERT INTO `plb` VALUES ('RP003', '圈子', '喂养分享圈', '记录毛孩子第一次叫妈妈', '米粒妈妈', 5, '每天都有新食谱，跟着做不重样。', '待审核', '2026-11-27 12:48', '2026-11-27 16:09:00');
INSERT INTO `plb` VALUES ('RP004', '圈子', '宠物睡眠研讨圈', '求推荐适合冬天的睡袋', '二宝麻麻', 3, '理论很多，实操案例希望再多一点。', '已驳回', '2026-11-26 17:31', '2026-11-26 22:14:00');
INSERT INTO `plb` VALUES ('RP005', '圈子', '二手宠物闲置圈', '互动训练启蒙从哪一步开始', '安小七', 4, '交易规则清楚，淘到不少好东西。', '已通过', '2026-11-25 09:54', '2026-11-25 11:38:00');
INSERT INTO `plb` VALUES ('RS001', '动态', '今天毛孩子第一次自己拿宠物碗', '无限回购的宠物湿巾，肉垫干裂救星', '小汤圆', 5, '成长瞬间太可爱了！', '待审核', '2026-11-29 11:20', '2026-11-29 10:02:00');
INSERT INTO `plb` VALUES ('RS002', '动态', '周末带毛孩子去公园晒太阳', '便宜好用的营养餐工具开箱', '糖糖妈', 4, '这个天气正合适，我们也准备去。', '已通过', '2026-11-28 14:18', '2026-11-28 15:11:00');
INSERT INTO `plb` VALUES ('RS003', '动态', '终于把毛孩子睡整觉了', '秋冬毛孩子润肤乳横评', '晨晨宠物主人', 5, '太棒了，求分享经验。', '待审核', '2026-11-27 21:05', '2026-11-27 20:47:00');
INSERT INTO `plb` VALUES ('RS004', '动态', '新买的食物料理机开箱', '带毛孩子出行必备的 10 件好物', '小鱼儿', 3, '感觉容量有点小，适合少量制作。', '已驳回', '2026-11-26 16:42', '2026-11-26 18:26:00');
INSERT INTO `plb` VALUES ('RS005', '动态', '毛孩子今天学会翻身啦', '安抚玩具真实使用分享', '一一麻麻', 4, '恭喜！我家毛孩子还在努力中。', '已通过', '2026-11-25 10:17', '2026-11-25 07:59:00');
INSERT INTO `plb` VALUES ('RV001', '文章', '毛孩子营养餐添加时间表：6-12个月怎么安排', '金装幼犬全价粮 3kg 鸡肉配方', '糖糖妈', 5, '时间表很实用，照着做省心很多。', '待审核', '2026-11-29 10:24', '2026-11-29 09:12:00');
INSERT INTO `plb` VALUES ('RV002', '文章', '幼宠睡眠训练：新手爸妈避坑指南', '超薄透气宠物尿垫 L码 68片', '小鹿妈妈', 4, '讲得很细，但希望补充一点夜醒处理。', '已通过', '2026-11-28 16:05', '2026-11-28 15:40:00');
INSERT INTO `plb` VALUES ('RV003', '文章', '冬季毛孩子皮肤敏感护理的 6 个要点', '安抚睡眠毛绒玩具兔', '二宝麻麻', 5, '正好赶上换季，看完知道怎么保湿了。', '待审核', '2026-11-28 09:41', '2026-11-27 18:06:00');
INSERT INTO `plb` VALUES ('RV004', '文章', '训练绘本共读：幼年期选书清单', '宠物山茶油润肤乳', '橙子妈妈', 3, '书单不错，但希望能按年龄段再细分。', '已驳回', '2026-11-27 20:18', '2026-11-26 20:33:00');
INSERT INTO `plb` VALUES ('RV005', '文章', '毛孩子第一次体检需要准备什么', '轻便可折叠宠物推车', '一一麻麻', 4, '流程写得很清楚，带去医院照着准备就行。', '已通过', '2026-11-27 14:36', '2026-11-25 08:55:00');
INSERT INTO `plb` VALUES ('RV006', '种草', '无限回购的宠物湿巾，肉垫干裂救星', '宠物苹果零食泥 90g×4', '豆豆妈妈', 5, '实测确实柔软，已经下单两提。', '待审核', '2026-11-26 11:02', '2026-11-29 11:20:00');

-- ----------------------------
-- Table structure for shkfzsk
-- ----------------------------
DROP TABLE IF EXISTS `shkfzsk`;
CREATE TABLE `shkfzsk`  (
  `kfid` int NOT NULL COMMENT '知识编号',
  `wtlb` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '问题类别',
  `wt` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '问题标题',
  `hd` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '回答内容',
  `gjc` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '关键词',
  `zt` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '启用' COMMENT '状态',
  `gxsj` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新时间',
  `whr` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '维护人',
  PRIMARY KEY (`kfid`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '售后客服知识库' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of shkfzsk
-- ----------------------------
INSERT INTO `shkfzsk` VALUES (9301, '退换货政策', '签收后哪些情形支持七天无理由？', '商品未拆封、不影响二次销售，签收后 7 天内可申请七天无理由退换，运费按商品页规则承担。门票、美食、贴身衣物等拆封后不支持；质量问题不受七天限制，签收 48 小时内举证办理。', '七天无理由条件,未拆封可退换,特殊品类限制', '启用', '2026-11-30 18:05', '客服-王敏');
INSERT INTO `shkfzsk` VALUES (9302, '退换货政策', '质量问题如何申请换货补发？', '请保留外包装与问题商品拍照，在「我的-订单」提交售后申请，选择「换货」或「补发」并上传凭证。核实通过后 48 小时内发出替换件，旧件按客服指引寄回即可。', '质量问题举证,换货补发流程,签收后举证时限', '启用', '2026-11-30 18:09', '客服-王敏');
INSERT INTO `shkfzsk` VALUES (9303, '售后时效', '仅退款审核通过后多久到账？', '仅退款审核通过后 1-3 个工作日原路退回，微信、支付宝多数 24 小时内到账。节假日顺延，到账时间以支付渠道通知为准，可在订单售后详情查看退款进度。', '仅退款到账时效,原路退回说明,工作日计算', '启用', '2026-11-30 18:13', '财务-孙倩');
INSERT INTO `shkfzsk` VALUES (9304, '售后时效', '退货入库后多久发起退款？', '仓库签收并验收通过后 48 小时内发起退款，含寄回在途，整体约 3-7 个工作日。验收发现缺件或影响二次销售会先联系补充说明，请保持电话畅通。', '退货入库时效,验收后退款节点,整体办理周期', '启用', '2026-11-30 18:17', '财务-孙倩');
INSERT INTO `shkfzsk` VALUES (9305, '售后时效', '换货后多久发出？', '换货审核通过后 48 小时内发出，新单号会同步至订单售后详情。遇缺货会先联系协商换同价位商品或改为退款，节假日与偏远地区时效顺延 1-2 天。', '换货发出时效,补发单号同步,超时催办', '启用', '2026-11-30 18:21', '客服-王敏');
INSERT INTO `shkfzsk` VALUES (9306, '售后时效', '退款失败会怎么处理？', '退款失败多因账户状态异常或原支付渠道关闭。客服会联系核对收款账户，改为人工转账或退回平台余额，一般 3 个工作日内完成，请留意来电与站内通知。', '退款失败排查,账户状态核对,人工介入时效', '启用', '2026-11-30 18:25', '财务-孙倩');
INSERT INTO `shkfzsk` VALUES (9307, '退换货政策', '赠品需要一起退回吗？', '主品退货时赠品需一并退回，缺件会按赠品价值扣减退款金额。赠品已拆封影响二次销售的，主品仍可退，但赠品部分不予退款，请在申请时备注赠品情况。', '赠品退回要求,主品退款条件,缺件处理说明', '启用', '2026-11-30 18:29', '客服-王敏');
INSERT INTO `shkfzsk` VALUES (9308, '退换货政策', '拆封的酒店住宿还能退吗？', '酒店住宿属特殊品类，拆封后不支持七天无理由退货。若存在破损、异味、渗漏等质量问题，可拍照举证并在签收 48 小时内提交售后，核实后按换货或退款处理。', '拆封商品退货,特殊品类限制,质量问题例外', '启用', '2026-11-30 18:33', '客服-王敏');
INSERT INTO `shkfzsk` VALUES (9309, '问题处理', '漏发商品怎么处理？', '请在签收 48 小时内核对包裹并拍照留存，在「我的-订单」提交售后选择「少件/漏发」，注明缺失商品。核实后 48 小时内补发，无法补发则按商品实付金额退款。', '少件漏发登记,包裹拍照留存,补发核实时效', '启用', '2026-11-30 18:37', '客服-王敏');
INSERT INTO `shkfzsk` VALUES (9310, '问题处理', '收到破损商品怎么办？', '请保留外包装与破损商品拍照，尽量录制开箱视频，在「我的-订单」提交售后申请。核实后 48 小时内安排补发或退款，破损件按客服指引处理，无需自行承担运费。', '破损商品举证,开箱视频留存,补发退款时效', '启用', '2026-11-30 18:41', '客服-王敏');
INSERT INTO `shkfzsk` VALUES (9311, '问题处理', '发错货了怎么换？', '请在订单售后提交「发错货」，上传实物与快递面单照片。核实后 48 小时内安排换发正确商品，错发件按客服提供的地址寄回，运费由平台承担，也可申请退款重拍。', '错发商品登记,面单拍照举证,换发处理时效', '启用', '2026-11-30 18:45', '客服-王敏');
INSERT INTO `shkfzsk` VALUES (9312, '投诉处理', '如何投诉商家或客服？', '可在「我的-客服中心」选择「投诉建议」提交，注明订单号、问题经过与诉求，或联系在线客服登记工单。平台会在 24 小时内响应，3 个工作日内给出处理结果。', '投诉建议入口,工单登记流程,处理回复时效', '启用', '2026-11-30 18:49', '运营-李婷');

-- ----------------------------
-- Table structure for spcf
-- ----------------------------
DROP TABLE IF EXISTS `spcf`;
CREATE TABLE `spcf`  (
  `cfid` int NOT NULL COMMENT '成分ID',
  `spid` int NOT NULL COMMENT '商品ID(关联spxx.spid)',
  `spmc` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品名称(与spxx.spmc一致)',
  `fl` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品分类(与spxx.fl一致)',
  `cfzb` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '主要成分',
  `cfgy` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '成分功效',
  `gjy` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '过敏原提示',
  `synd` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '适用人群/年龄',
  `aqzz` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '安全资质',
  `bzq` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '保质期',
  `ccfs` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '储存方式',
  PRIMARY KEY (`cfid`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '商品成分信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of spcf
-- ----------------------------
INSERT INTO `spcf` VALUES (2001, 1001, '金装幼犬全价粮 3kg 鸡肉配方', '主粮零食', '鸡肉粉、鱼肉粉、玉米、糙米、动物油脂、甜菜粕、鱼油、卵磷脂、维生素A/D/E、钙磷矿物质、牛磺酸', '高蛋白配方支持肌肉生长，牛磺酸呵护心脏与视力，鱼油改善毛发亮泽，益生元调节肠道菌群', '含禽肉、鱼类及谷物，对相关食材过敏的宠物慎用；换粮请循序渐进', '幼犬 / 成犬 / 成猫', '宠物饲料生产许可证 · 全价配合饲料', '18个月（未开封）', '阴凉干燥处密封保存，开封后30天内食用完');
INSERT INTO `spcf` VALUES (2002, 1002, '有机低敏猫粮 2.5kg 鱼肉配方', '主粮零食', '鸡肉粉、鱼肉粉、玉米、糙米、动物油脂、甜菜粕、鱼油、卵磷脂、维生素A/D/E、钙磷矿物质、牛磺酸', '高蛋白配方支持肌肉生长，牛磺酸呵护心脏与视力，鱼油改善毛发亮泽，益生元调节肠道菌群', '含禽肉、鱼类及谷物，对相关食材过敏的宠物慎用；换粮请循序渐进', '幼犬 / 成犬 / 成猫', '宠物饲料生产许可证 · 全价配合饲料', '18个月（未开封）', '阴凉干燥处密封保存，开封后30天内食用完');
INSERT INTO `spcf` VALUES (2003, 1003, '宠物营养米糊 400g 高铁配方', '主粮零食', '鸡肉粉、鱼肉粉、玉米、糙米、动物油脂、甜菜粕、鱼油、卵磷脂、维生素A/D/E、钙磷矿物质、牛磺酸', '高蛋白配方支持肌肉生长，牛磺酸呵护心脏与视力，鱼油改善毛发亮泽，益生元调节肠道菌群', '含禽肉、鱼类及谷物，对相关食材过敏的宠物慎用；换粮请循序渐进', '幼犬 / 成犬 / 成猫', '宠物饲料生产许可证 · 全价配合饲料', '18个月（未开封）', '常温干燥保存，开封后30天内食用完');
INSERT INTO `spcf` VALUES (2004, 1004, '混合果蔬宠物零食泥 90g×6 无添加糖', '主粮零食', '鸡肉粉、鱼肉粉、玉米、糙米、动物油脂、甜菜粕、鱼油、卵磷脂、维生素A/D/E、钙磷矿物质、牛磺酸', '高蛋白配方支持肌肉生长，牛磺酸呵护心脏与视力，鱼油改善毛发亮泽，益生元调节肠道菌群', '含禽肉、鱼类及谷物，对相关食材过敏的宠物慎用；换粮请循序渐进', '幼犬 / 成犬 / 成猫', '宠物饲料生产许可证 · 全价配合饲料', '12个月（未开封）', '常温避光保存，开封后冷藏并24小时内食用完');
INSERT INTO `spcf` VALUES (2005, 1005, '超薄透气宠物尿垫 L码 68片', '宠物尿垫', '高分子吸收树脂（SAP）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '瞬吸锁水不回渗，立体防漏边防止侧漏，透气底膜保持表面干爽，除味抑菌', '表层无荧光增白剂、无酒精、无刺激性香料；宠物啃咬时请及时制止', '犬猫通用 · 按体重选尺码', 'GB/T 宠物尿垫卫生标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2006, 1006, '云柔亲肤宠物纸尿裤 XL码 56片', '宠物尿垫', '高分子吸收树脂（SAP）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '瞬吸锁水不回渗，立体防漏边防止侧漏，透气底膜保持表面干爽，除味抑菌', '表层无荧光增白剂、无酒精、无刺激性香料；宠物啃咬时请及时制止', '犬猫通用 · 按体重选尺码', 'GB/T 宠物尿垫卫生标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2007, 1007, '宠物清洁湿巾 80抽×3包', '宠物尿垫', '高分子吸收树脂（SAP）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '瞬吸锁水不回渗，立体防漏边防止侧漏，透气底膜保持表面干爽，除味抑菌', '表层无荧光增白剂、无酒精、无刺激性香料；宠物啃咬时请及时制止', '犬猫通用 · 按体重选尺码', 'GB/T 宠物尿垫卫生标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2008, 1008, '宠物纯棉四脚衣 M码', '宠物服饰', '精梳棉、聚酯纤维、弹力氨纶、环保染料，缝线加固处理', '柔软亲肤不磨毛，弹性版型方便穿脱，透气排汗，秋冬保暖防风', '首次穿着请观察宠物是否抓挠或过敏；进食与剧烈运动时建议脱下', '小型犬 / 幼猫 · 按胸围背长选码', 'GB 31701 宠物纺织品安全技术规范', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2009, 1009, '宠物四季薄款衣 幼宠款', '宠物服饰', '精梳棉、聚酯纤维、弹力氨纶、环保染料，缝线加固处理', '柔软亲肤不磨毛，弹性版型方便穿脱，透气排汗，秋冬保暖防风', '首次穿着请观察宠物是否抓挠或过敏；进食与剧烈运动时建议脱下', '小型犬 / 幼猫 · 按胸围背长选码', 'GB 31701 宠物纺织品安全技术规范', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2010, 1010, '宠物纯棉睡袋 防踢被四季款', '宠物服饰', '精梳棉、聚酯纤维、弹力氨纶、环保染料，缝线加固处理', '柔软亲肤不磨毛，弹性版型方便穿脱，透气排汗，秋冬保暖防风', '首次穿着请观察宠物是否抓挠或过敏；进食与剧烈运动时建议脱下', '小型犬 / 幼猫 · 按胸围背长选码', 'GB 31701 宠物纺织品安全技术规范', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2011, 1011, '宠物安抚毛绒玩具兔 30cm', '玩具益智', '食品级硅胶、环保ABS、涤纶填充棉、水性安全涂料', '耐咬耐磨满足啃咬需求，发声与漏食设计增加互动，帮助消耗精力、缓解分离焦虑', '请在主人监护下玩耍，出现破损、零件脱落请立即停止使用并更换', '幼犬 / 成犬 / 猫咪 · 按体型选尺寸', 'GB 6675 玩具安全标准 · 宠物用品检测合格', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2012, 1012, '宠物益智积木 60粒桶装', '玩具益智', '食品级硅胶、环保ABS、涤纶填充棉、水性安全涂料', '耐咬耐磨满足啃咬需求，发声与漏食设计增加互动，帮助消耗精力、缓解分离焦虑', '请在主人监护下玩耍，出现破损、零件脱落请立即停止使用并更换', '幼犬 / 成犬 / 猫咪 · 按体型选尺寸', 'GB 6675 玩具安全标准 · 宠物用品检测合格', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2013, 1013, '宠物智能互动玩具 蓝牙版', '玩具益智', '食品级硅胶、环保ABS、涤纶填充棉、水性安全涂料', '耐咬耐磨满足啃咬需求，发声与漏食设计增加互动，帮助消耗精力、缓解分离焦虑', '请在主人监护下玩耍，出现破损、零件脱落请立即停止使用并更换', '幼犬 / 成犬 / 猫咪 · 按体型选尺寸', 'GB 6675 玩具安全标准 · 宠物用品检测合格', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2014, 1014, '宠物山茶油润肤乳 120ml', '洗护用品', '椰油提取物、燕麦β-葡聚糖、维生素E、角鲨烷、植物甘油、温和表活', '温和清洁不伤皮肤屏障，滋润毛发减少静电，缓解干燥敏感，留香清新', '仅限宠物外用，避免接触眼睛与口鼻；皮肤破损或皮肤病请遵医嘱', '犬猫通用 · 按毛质与皮肤状况选择', '宠物化妆品备案 · 皮肤刺激性测试合格', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2015, 1015, '宠物护爪膏 50g 肉垫修护', '洗护用品', '椰油提取物、燕麦β-葡聚糖、维生素E、角鲨烷、植物甘油、温和表活', '温和清洁不伤皮肤屏障，滋润毛发减少静电，缓解干燥敏感，留香清新', '仅限宠物外用，避免接触眼睛与口鼻；皮肤破损或皮肤病请遵医嘱', '犬猫通用 · 按毛质与皮肤状况选择', '宠物化妆品备案 · 皮肤刺激性测试合格', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2016, 1016, '宠物洗发沐浴二合一 300ml', '洗护用品', '椰油提取物、燕麦β-葡聚糖、维生素E、角鲨烷、植物甘油、温和表活', '温和清洁不伤皮肤屏障，滋润毛发减少静电，缓解干燥敏感，留香清新', '仅限宠物外用，避免接触眼睛与口鼻；皮肤破损或皮肤病请遵医嘱', '犬猫通用 · 按毛质与皮肤状况选择', '宠物化妆品备案 · 皮肤刺激性测试合格', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2017, 1017, '轻便可折叠宠物推车', '出行装备', '航空铝合金 / 实木床身、牛津布面料、EVA 减震轮、食品级扶手硅胶、水性环保漆', '稳固承重不易侧翻，减震轮适应多种路面，可折叠收纳节省空间，出行更轻松', '使用前检查轮扣与刹车，勿让宠物站立于行进中的推车内', '小型犬 / 猫咪 · 按体重选承重', 'GB 宠物出行用品安全要求 · 3C 认证（适用款）', '无保质期限制', '避免暴晒雨淋，定期检查轮扣与刹车');
INSERT INTO `spcf` VALUES (2018, 1018, '实木多功能宠物床 可拼接大床', '出行装备', '航空铝合金 / 实木床身、牛津布面料、EVA 减震轮、食品级扶手硅胶、水性环保漆', '稳固承重不易侧翻，减震轮适应多种路面，可折叠收纳节省空间，出行更轻松', '使用前检查轮扣与刹车，勿让宠物站立于行进中的推车内', '小型犬 / 猫咪 · 按体重选承重', 'GB 宠物出行用品安全要求 · 3C 认证（适用款）', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2019, 1019, '宠物自动饮水机 静音便携', '繁育护理', '食品级 PP / 高硼硅玻璃、304 不锈钢、液态硅胶密封圈，耐高温 120℃', '宽口设计方便加粮注水，防胀气导气结构减少打嗝，防滑底座不易打翻', '使用前清洗消毒，出现裂纹或变形请更换', '犬猫通用 · 按进食量选容量', 'GB 4806 食品接触材料安全标准', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2020, 1020, '宠物宽口玻璃碗 240ml 防胀气', '喂养用品', '食品级 PP / 高硼硅玻璃、304 不锈钢、液态硅胶密封圈，耐高温 120℃', '宽口设计方便加粮注水，防胀气导气结构减少打嗝，防滑底座不易打翻', '使用前清洗消毒，出现裂纹或变形请更换', '犬猫通用 · 按进食量选容量', 'GB 4806 食品接触材料安全标准', '无保质期限制（宠物奶嘴建议2-3个月更换）', '每次使用后清洗消毒，玻璃瓶身避免骤冷骤热磕碰');
INSERT INTO `spcf` VALUES (2021, 1021, '麦顿金装成犬粮 3kg 牛肉配方', '主粮零食', '鸡肉粉、鱼肉粉、玉米、糙米、动物油脂、甜菜粕、鱼油、卵磷脂、维生素A/D/E、钙磷矿物质、牛磺酸', '高蛋白配方支持肌肉生长，牛磺酸呵护心脏与视力，鱼油改善毛发亮泽，益生元调节肠道菌群', '含禽肉、鱼类及谷物，对相关食材过敏的宠物慎用；换粮请循序渐进', '幼犬 / 成犬 / 成猫', '宠物饲料生产许可证 · 全价配合饲料', '18个月（未开封）', '阴凉干燥处密封保存，开封后30天内食用完');
INSERT INTO `spcf` VALUES (2022, 1022, '皇家成猫粮 2kg 全价配方', '主粮零食', '鸡肉粉、鱼肉粉、玉米、糙米、动物油脂、甜菜粕、鱼油、卵磷脂、维生素A/D/E、钙磷矿物质、牛磺酸', '高蛋白配方支持肌肉生长，牛磺酸呵护心脏与视力，鱼油改善毛发亮泽，益生元调节肠道菌群', '含禽肉、鱼类及谷物，对相关食材过敏的宠物慎用；换粮请循序渐进', '幼犬 / 成犬 / 成猫', '宠物饲料生产许可证 · 全价配合饲料', '18个月（未开封）', '阴凉干燥处密封保存，开封后30天内食用完');
INSERT INTO `spcf` VALUES (2023, 1023, '渴望无谷犬粮 2kg 六种鱼', '主粮零食', '鸡肉粉、鱼肉粉、玉米、糙米、动物油脂、甜菜粕、鱼油、卵磷脂、维生素A/D/E、钙磷矿物质、牛磺酸', '高蛋白配方支持肌肉生长，牛磺酸呵护心脏与视力，鱼油改善毛发亮泽，益生元调节肠道菌群', '含禽肉、鱼类及谷物，对相关食材过敏的宠物慎用；换粮请循序渐进', '幼犬 / 成犬 / 成猫', '宠物饲料生产许可证 · 全价配合饲料', '18个月（未开封）', '阴凉干燥处密封保存，开封后30天内食用完');
INSERT INTO `spcf` VALUES (2024, 1024, '爱肯拿草原犬粮 2kg 羊肉配方', '主粮零食', '鸡肉粉、鱼肉粉、玉米、糙米、动物油脂、甜菜粕、鱼油、卵磷脂、维生素A/D/E、钙磷矿物质、牛磺酸', '高蛋白配方支持肌肉生长，牛磺酸呵护心脏与视力，鱼油改善毛发亮泽，益生元调节肠道菌群', '含禽肉、鱼类及谷物，对相关食材过敏的宠物慎用；换粮请循序渐进', '幼犬 / 成犬 / 成猫', '宠物饲料生产许可证 · 全价配合饲料', '18个月（未开封）', '阴凉干燥处密封保存，开封后30天内食用完');
INSERT INTO `spcf` VALUES (2025, 1025, '网易严选全价猫粮 2.5kg 鸡肉', '主粮零食', '鸡肉粉、鱼肉粉、玉米、糙米、动物油脂、甜菜粕、鱼油、卵磷脂、维生素A/D/E、钙磷矿物质、牛磺酸', '高蛋白配方支持肌肉生长，牛磺酸呵护心脏与视力，鱼油改善毛发亮泽，益生元调节肠道菌群', '含禽肉、鱼类及谷物，对相关食材过敏的宠物慎用；换粮请循序渐进', '幼犬 / 成犬 / 成猫', '宠物饲料生产许可证 · 全价配合饲料', '18个月（未开封）', '阴凉干燥处密封保存，开封后30天内食用完');
INSERT INTO `spcf` VALUES (2026, 1026, '比瑞吉小型犬粮 2kg 鸭肉梨', '主粮零食', '鸡肉粉、鱼肉粉、玉米、糙米、动物油脂、甜菜粕、鱼油、卵磷脂、维生素A/D/E、钙磷矿物质、牛磺酸', '高蛋白配方支持肌肉生长，牛磺酸呵护心脏与视力，鱼油改善毛发亮泽，益生元调节肠道菌群', '含禽肉、鱼类及谷物，对相关食材过敏的宠物慎用；换粮请循序渐进', '幼犬 / 成犬 / 成猫', '宠物饲料生产许可证 · 全价配合饲料', '18个月（未开封）', '阴凉干燥处密封保存，开封后30天内食用完');
INSERT INTO `spcf` VALUES (2027, 1027, '宠物营养膏 原味 218g', '主粮零食', '鸡肉粉、鱼肉粉、玉米、糙米、动物油脂、甜菜粕、鱼油、卵磷脂、维生素A/D/E、钙磷矿物质、牛磺酸', '高蛋白配方支持肌肉生长，牛磺酸呵护心脏与视力，鱼油改善毛发亮泽，益生元调节肠道菌群', '含禽肉、鱼类及谷物，对相关食材过敏的宠物慎用；换粮请循序渐进', '幼犬 / 成犬 / 成猫', '宠物饲料生产许可证 · 全价配合饲料', '18个月（未开封）', '常温干燥保存，开封后30天内食用完');
INSERT INTO `spcf` VALUES (2028, 1028, '宠物苹果零食泥 90g×4', '主粮零食', '鸡肉粉、鱼肉粉、玉米、糙米、动物油脂、甜菜粕、鱼油、卵磷脂、维生素A/D/E、钙磷矿物质、牛磺酸', '高蛋白配方支持肌肉生长，牛磺酸呵护心脏与视力，鱼油改善毛发亮泽，益生元调节肠道菌群', '含禽肉、鱼类及谷物，对相关食材过敏的宠物慎用；换粮请循序渐进', '幼犬 / 成犬 / 成猫', '宠物饲料生产许可证 · 全价配合饲料', '12个月（未开封）', '常温避光保存，开封后冷藏并24小时内食用完');
INSERT INTO `spcf` VALUES (2029, 1029, '宠物牛肉条零食 300g', '主粮零食', '鸡肉粉、鱼肉粉、玉米、糙米、动物油脂、甜菜粕、鱼油、卵磷脂、维生素A/D/E、钙磷矿物质、牛磺酸', '高蛋白配方支持肌肉生长，牛磺酸呵护心脏与视力，鱼油改善毛发亮泽，益生元调节肠道菌群', '含禽肉、鱼类及谷物，对相关食材过敏的宠物慎用；换粮请循序渐进', '幼犬 / 成犬 / 成猫', '宠物饲料生产许可证 · 全价配合饲料', '12个月（未开封）', '阴凉干燥处保存，开封后夹紧袋口尽快食用');
INSERT INTO `spcf` VALUES (2030, 1030, '宠物酸奶零食 100g×8', '主粮零食', '鸡肉粉、鱼肉粉、玉米、糙米、动物油脂、甜菜粕、鱼油、卵磷脂、维生素A/D/E、钙磷矿物质、牛磺酸', '高蛋白配方支持肌肉生长，牛磺酸呵护心脏与视力，鱼油改善毛发亮泽，益生元调节肠道菌群', '含禽肉、鱼类及谷物，对相关食材过敏的宠物慎用；换粮请循序渐进', '幼犬 / 成犬 / 成猫', '宠物饲料生产许可证 · 全价配合饲料', '12个月（未开封）', '阴凉干燥处保存，开封后夹紧袋口尽快食用');
INSERT INTO `spcf` VALUES (2031, 1031, '花王宠物尿垫 L码 54片', '宠物尿垫', '高分子吸收树脂（SAP）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '瞬吸锁水不回渗，立体防漏边防止侧漏，透气底膜保持表面干爽，除味抑菌', '表层无荧光增白剂、无酒精、无刺激性香料；宠物啃咬时请及时制止', '犬猫通用 · 按体重选尺码', 'GB/T 宠物尿垫卫生标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2032, 1032, '大王宠物尿垫 L码 52片', '宠物尿垫', '高分子吸收树脂（SAP）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '瞬吸锁水不回渗，立体防漏边防止侧漏，透气底膜保持表面干爽，除味抑菌', '表层无荧光增白剂、无酒精、无刺激性香料；宠物啃咬时请及时制止', '犬猫通用 · 按体重选尺码', 'GB/T 宠物尿垫卫生标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2033, 1033, '尤妮佳宠物尿垫 L码 56片', '宠物尿垫', '高分子吸收树脂（SAP）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '瞬吸锁水不回渗，立体防漏边防止侧漏，透气底膜保持表面干爽，除味抑菌', '表层无荧光增白剂、无酒精、无刺激性香料；宠物啃咬时请及时制止', '犬猫通用 · 按体重选尺码', 'GB/T 宠物尿垫卫生标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2034, 1034, '好奇宠物成长裤 XL码 46片', '宠物尿垫', '高分子吸收树脂（SAP）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '瞬吸锁水不回渗，立体防漏边防止侧漏，透气底膜保持表面干爽，除味抑菌', '表层无荧光增白剂、无酒精、无刺激性香料；宠物啃咬时请及时制止', '犬猫通用 · 按体重选尺码', 'GB/T 宠物尿垫卫生标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2035, 1035, 'babycare宠物尿垫 L码 60片', '宠物尿垫', '高分子吸收树脂（SAP）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '瞬吸锁水不回渗，立体防漏边防止侧漏，透气底膜保持表面干爽，除味抑菌', '表层无荧光增白剂、无酒精、无刺激性香料；宠物啃咬时请及时制止', '犬猫通用 · 按体重选尺码', 'GB/T 宠物尿垫卫生标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2036, 1036, '宜婴宠物纸尿裤 XXL码 40片', '宠物尿垫', '高分子吸收树脂（SAP）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '瞬吸锁水不回渗，立体防漏边防止侧漏，透气底膜保持表面干爽，除味抑菌', '表层无荧光增白剂、无酒精、无刺激性香料；宠物啃咬时请及时制止', '犬猫通用 · 按体重选尺码', 'GB/T 宠物尿垫卫生标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2037, 1037, 'babycare宠物棉柔巾 100抽×3包', '宠物尿垫', '高分子吸收树脂（SAP）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '瞬吸锁水不回渗，立体防漏边防止侧漏，透气底膜保持表面干爽，除味抑菌', '表层无荧光增白剂、无酒精、无刺激性香料；宠物啃咬时请及时制止', '犬猫通用 · 按体重选尺码', 'GB/T 宠物尿垫卫生标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2038, 1038, '宠物一次性隔尿垫 45×60cm 30片', '宠物尿垫', '高分子吸收树脂（SAP）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '瞬吸锁水不回渗，立体防漏边防止侧漏，透气底膜保持表面干爽，除味抑菌', '表层无荧光增白剂、无酒精、无刺激性香料；宠物啃咬时请及时制止', '犬猫通用 · 按体重选尺码', 'GB/T 宠物尿垫卫生标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2039, 1039, '德佑宠物湿巾 80抽×3包', '宠物尿垫', '高分子吸收树脂（SAP）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '瞬吸锁水不回渗，立体防漏边防止侧漏，透气底膜保持表面干爽，除味抑菌', '表层无荧光增白剂、无酒精、无刺激性香料；宠物啃咬时请及时制止', '犬猫通用 · 按体重选尺码', 'GB/T 宠物尿垫卫生标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2040, 1040, '宜婴宠物云柔抽纸 100抽×6包', '宠物尿垫', '高分子吸收树脂（SAP）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '瞬吸锁水不回渗，立体防漏边防止侧漏，透气底膜保持表面干爽，除味抑菌', '表层无荧光增白剂、无酒精、无刺激性香料；宠物啃咬时请及时制止', '犬猫通用 · 按体重选尺码', 'GB/T 宠物尿垫卫生标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2041, 1041, '童泰宠物纯棉衣 M码', '宠物服饰', '精梳棉、聚酯纤维、弹力氨纶、环保染料，缝线加固处理', '柔软亲肤不磨毛，弹性版型方便穿脱，透气排汗，秋冬保暖防风', '首次穿着请观察宠物是否抓挠或过敏；进食与剧烈运动时建议脱下', '小型犬 / 幼猫 · 按胸围背长选码', 'GB 31701 宠物纺织品安全技术规范', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2042, 1042, '宠物蝴蝶衣 幼宠 3件装', '宠物服饰', '精梳棉、聚酯纤维、弹力氨纶、环保染料，缝线加固处理', '柔软亲肤不磨毛，弹性版型方便穿脱，透气排汗，秋冬保暖防风', '首次穿着请观察宠物是否抓挠或过敏；进食与剧烈运动时建议脱下', '小型犬 / 幼猫 · 按胸围背长选码', 'GB 31701 宠物纺织品安全技术规范', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2043, 1043, '宠物长袖四脚衣 L码', '宠物服饰', '精梳棉、聚酯纤维、弹力氨纶、环保染料，缝线加固处理', '柔软亲肤不磨毛，弹性版型方便穿脱，透气排汗，秋冬保暖防风', '首次穿着请观察宠物是否抓挠或过敏；进食与剧烈运动时建议脱下', '小型犬 / 幼猫 · 按胸围背长选码', 'GB 31701 宠物纺织品安全技术规范', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2044, 1044, '宠物连袜地板袜 3双装', '宠物服饰', '精梳棉、聚酯纤维、弹力氨纶、环保染料，缝线加固处理', '柔软亲肤不磨毛，弹性版型方便穿脱，透气排汗，秋冬保暖防风', '首次穿着请观察宠物是否抓挠或过敏；进食与剧烈运动时建议脱下', '小型犬 / 幼猫 · 按胸围背长选码', 'GB 31701 宠物纺织品安全技术规范', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2045, 1045, '宠物胎帽 2顶装', '宠物服饰', '精梳棉、聚酯纤维、弹力氨纶、环保染料，缝线加固处理', '柔软亲肤不磨毛，弹性版型方便穿脱，透气排汗，秋冬保暖防风', '首次穿着请观察宠物是否抓挠或过敏；进食与剧烈运动时建议脱下', '小型犬 / 幼猫 · 按胸围背长选码', 'GB 31701 宠物纺织品安全技术规范', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2046, 1046, '宠物围兜 360度旋转 2只装', '宠物服饰', '精梳棉、聚酯纤维、弹力氨纶、环保染料，缝线加固处理', '柔软亲肤不磨毛，弹性版型方便穿脱，透气排汗，秋冬保暖防风', '首次穿着请观察宠物是否抓挠或过敏；进食与剧烈运动时建议脱下', '小型犬 / 幼猫 · 按胸围背长选码', 'GB 31701 宠物纺织品安全技术规范', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2047, 1047, '宠物软底鞋 M码', '宠物服饰', '精梳棉、聚酯纤维、弹力氨纶、环保染料，缝线加固处理', '柔软亲肤不磨毛，弹性版型方便穿脱，透气排汗，秋冬保暖防风', '首次穿着请观察宠物是否抓挠或过敏；进食与剧烈运动时建议脱下', '小型犬 / 幼猫 · 按胸围背长选码', 'GB 31701 宠物纺织品安全技术规范', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2048, 1048, '好孩子宠物薄款睡袋 四季款', '宠物服饰', '精梳棉、聚酯纤维、弹力氨纶、环保染料，缝线加固处理', '柔软亲肤不磨毛，弹性版型方便穿脱，透气排汗，秋冬保暖防风', '首次穿着请观察宠物是否抓挠或过敏；进食与剧烈运动时建议脱下', '小型犬 / 幼猫 · 按胸围背长选码', 'GB 31701 宠物纺织品安全技术规范', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2049, 1049, '宠物纯棉内衣套装 M码', '宠物服饰', '精梳棉、聚酯纤维、弹力氨纶、环保染料，缝线加固处理', '柔软亲肤不磨毛，弹性版型方便穿脱，透气排汗，秋冬保暖防风', '首次穿着请观察宠物是否抓挠或过敏；进食与剧烈运动时建议脱下', '小型犬 / 幼猫 · 按胸围背长选码', 'GB 31701 宠物纺织品安全技术规范', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2050, 1050, '宠物繁育护理衣 春秋款', '宠物服饰', '精梳棉、聚酯纤维、弹力氨纶、环保染料，缝线加固处理', '柔软亲肤不磨毛，弹性版型方便穿脱，透气排汗，秋冬保暖防风', '首次穿着请观察宠物是否抓挠或过敏；进食与剧烈运动时建议脱下', '小型犬 / 幼猫 · 按胸围背长选码', 'GB 31701 宠物纺织品安全技术规范', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2051, 1051, '费雪宠物咬胶玩具球 3只装', '玩具益智', '食品级硅胶、环保ABS、涤纶填充棉、水性安全涂料', '耐咬耐磨满足啃咬需求，发声与漏食设计增加互动，帮助消耗精力、缓解分离焦虑', '请在主人监护下玩耍，出现破损、零件脱落请立即停止使用并更换', '幼犬 / 成犬 / 猫咪 · 按体型选尺寸', 'GB 6675 玩具安全标准 · 宠物用品检测合格', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2052, 1052, '宠物香蕉咬胶玩具', '玩具益智', '食品级硅胶、环保ABS、涤纶填充棉、水性安全涂料', '耐咬耐磨满足啃咬需求，发声与漏食设计增加互动，帮助消耗精力、缓解分离焦虑', '请在主人监护下玩耍，出现破损、零件脱落请立即停止使用并更换', '幼犬 / 成犬 / 猫咪 · 按体型选尺寸', 'GB 6675 玩具安全标准 · 宠物用品检测合格', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2053, 1053, '曼龙XPE加厚宠物垫 180×200cm', '玩具益智', '食品级 PP / 高硼硅玻璃、304 不锈钢、液态硅胶密封圈，耐高温 120℃', '宽口设计方便加粮注水，防胀气导气结构减少打嗝，防滑底座不易打翻', '使用前清洗消毒，出现裂纹或变形请更换', '犬猫通用 · 按进食量选容量', 'GB 4806 食品接触材料安全标准', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2054, 1054, '宠物训练绘本 全6册', '玩具益智', '食品级硅胶、环保ABS、涤纶填充棉、水性安全涂料', '耐咬耐磨满足啃咬需求，发声与漏食设计增加互动，帮助消耗精力、缓解分离焦虑', '请在主人监护下玩耍，出现破损、零件脱落请立即停止使用并更换', '幼犬 / 成犬 / 猫咪 · 按体型选尺寸', 'GB 6675 玩具安全标准 · 宠物用品检测合格', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2055, 1055, '宠物洗澡玩具 4件套', '玩具益智', '食品级硅胶、环保ABS、涤纶填充棉、水性安全涂料', '耐咬耐磨满足啃咬需求，发声与漏食设计增加互动，帮助消耗精力、缓解分离焦虑', '请在主人监护下玩耍，出现破损、零件脱落请立即停止使用并更换', '幼犬 / 成犬 / 猫咪 · 按体型选尺寸', 'GB 6675 玩具安全标准 · 宠物用品检测合格', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2056, 1056, '宠物磁力片积木 108件套', '玩具益智', '食品级硅胶、环保ABS、涤纶填充棉、水性安全涂料', '耐咬耐磨满足啃咬需求，发声与漏食设计增加互动，帮助消耗精力、缓解分离焦虑', '请在主人监护下玩耍，出现破损、零件脱落请立即停止使用并更换', '幼犬 / 成犬 / 猫咪 · 按体型选尺寸', 'GB 6675 玩具安全标准 · 宠物用品检测合格', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2057, 1057, '宠物大块拼图 3阶', '玩具益智', '食品级硅胶、环保ABS、涤纶填充棉、水性安全涂料', '耐咬耐磨满足啃咬需求，发声与漏食设计增加互动，帮助消耗精力、缓解分离焦虑', '请在主人监护下玩耍，出现破损、零件脱落请立即停止使用并更换', '幼犬 / 成犬 / 猫咪 · 按体型选尺寸', 'GB 6675 玩具安全标准 · 宠物用品检测合格', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2058, 1058, '宠物音乐健身架 脚踏钢琴', '玩具益智', '食品级硅胶、环保ABS、涤纶填充棉、水性安全涂料', '耐咬耐磨满足啃咬需求，发声与漏食设计增加互动，帮助消耗精力、缓解分离焦虑', '请在主人监护下玩耍，出现破损、零件脱落请立即停止使用并更换', '幼犬 / 成犬 / 猫咪 · 按体型选尺寸', 'GB 6675 玩具安全标准 · 宠物用品检测合格', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2059, 1059, '宠物互动手拍鼓', '玩具益智', '食品级硅胶、环保ABS、涤纶填充棉、水性安全涂料', '耐咬耐磨满足啃咬需求，发声与漏食设计增加互动，帮助消耗精力、缓解分离焦虑', '请在主人监护下玩耍，出现破损、零件脱落请立即停止使用并更换', '幼犬 / 成犬 / 猫咪 · 按体型选尺寸', 'GB 6675 玩具安全标准 · 宠物用品检测合格', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2060, 1060, '费雪宠物感统训练球 3只装', '玩具益智', '食品级硅胶、环保ABS、涤纶填充棉、水性安全涂料', '耐咬耐磨满足啃咬需求，发声与漏食设计增加互动，帮助消耗精力、缓解分离焦虑', '请在主人监护下玩耍，出现破损、零件脱落请立即停止使用并更换', '幼犬 / 成犬 / 猫咪 · 按体型选尺寸', 'GB 6675 玩具安全标准 · 宠物用品检测合格', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2061, 1061, '宠物山茶油面霜 50g', '洗护用品', '椰油提取物、燕麦β-葡聚糖、维生素E、角鲨烷、植物甘油、温和表活', '温和清洁不伤皮肤屏障，滋润毛发减少静电，缓解干燥敏感，留香清新', '仅限宠物外用，避免接触眼睛与口鼻；皮肤破损或皮肤病请遵医嘱', '犬猫通用 · 按毛质与皮肤状况选择', '宠物化妆品备案 · 皮肤刺激性测试合格', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2062, 1062, '宠物玉米爽身粉 120g', '洗护用品', '椰油提取物、燕麦β-葡聚糖、维生素E、角鲨烷、植物甘油、温和表活', '温和清洁不伤皮肤屏障，滋润毛发减少静电，缓解干燥敏感，留香清新', '仅限宠物外用，避免接触眼睛与口鼻；皮肤破损或皮肤病请遵医嘱', '犬猫通用 · 按毛质与皮肤状况选择', '宠物化妆品备案 · 皮肤刺激性测试合格', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2063, 1063, '宠物每日倍护润肤乳 227g', '洗护用品', '椰油提取物、燕麦β-葡聚糖、维生素E、角鲨烷、植物甘油、温和表活', '温和清洁不伤皮肤屏障，滋润毛发减少静电，缓解干燥敏感，留香清新', '仅限宠物外用，避免接触眼睛与口鼻；皮肤破损或皮肤病请遵医嘱', '犬猫通用 · 按毛质与皮肤状况选择', '宠物化妆品备案 · 皮肤刺激性测试合格', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2064, 1064, '宠物衣物清洁液 1.5L', '洗护用品', '精梳棉、聚酯纤维、弹力氨纶、环保染料，缝线加固处理', '柔软亲肤不磨毛，弹性版型方便穿脱，透气排汗，秋冬保暖防风', '首次穿着请观察宠物是否抓挠或过敏；进食与剧烈运动时建议脱下', '小型犬 / 幼猫 · 按胸围背长选码', 'GB 31701 宠物纺织品安全技术规范', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2065, 1065, '宠物纱布浴巾 95×95cm', '洗护用品', '椰油提取物、燕麦β-葡聚糖、维生素E、角鲨烷、植物甘油、温和表活', '温和清洁不伤皮肤屏障，滋润毛发减少静电，缓解干燥敏感，留香清新', '仅限宠物外用，避免接触眼睛与口鼻；皮肤破损或皮肤病请遵医嘱', '犬猫通用 · 按毛质与皮肤状况选择', '宠物化妆品备案 · 皮肤刺激性测试合格', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2066, 1066, '宠物洗发沐浴二合一 500ml', '洗护用品', '椰油提取物、燕麦β-葡聚糖、维生素E、角鲨烷、植物甘油、温和表活', '温和清洁不伤皮肤屏障，滋润毛发减少静电，缓解干燥敏感，留香清新', '仅限宠物外用，避免接触眼睛与口鼻；皮肤破损或皮肤病请遵医嘱', '犬猫通用 · 按毛质与皮肤状况选择', '宠物化妆品备案 · 皮肤刺激性测试合格', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2067, 1067, '宠物物理防晒霜 SPF50', '洗护用品', '椰油提取物、燕麦β-葡聚糖、维生素E、角鲨烷、植物甘油、温和表活', '温和清洁不伤皮肤屏障，滋润毛发减少静电，缓解干燥敏感，留香清新', '仅限宠物外用，避免接触眼睛与口鼻；皮肤破损或皮肤病请遵医嘱', '犬猫通用 · 按毛质与皮肤状况选择', '宠物化妆品备案 · 皮肤刺激性测试合格', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2068, 1068, '宠物指甲剪 幼宠专用', '洗护用品', '椰油提取物、燕麦β-葡聚糖、维生素E、角鲨烷、植物甘油、温和表活', '温和清洁不伤皮肤屏障，滋润毛发减少静电，缓解干燥敏感，留香清新', '仅限宠物外用，避免接触眼睛与口鼻；皮肤破损或皮肤病请遵医嘱', '犬猫通用 · 按毛质与皮肤状况选择', '宠物化妆品备案 · 皮肤刺激性测试合格', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2069, 1069, '宠物护脐贴 10片装', '洗护用品', '椰油提取物、燕麦β-葡聚糖、维生素E、角鲨烷、植物甘油、温和表活', '温和清洁不伤皮肤屏障，滋润毛发减少静电，缓解干燥敏感，留香清新', '仅限宠物外用，避免接触眼睛与口鼻；皮肤破损或皮肤病请遵医嘱', '犬猫通用 · 按毛质与皮肤状况选择', '宠物化妆品备案 · 皮肤刺激性测试合格', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2070, 1070, '宠物皮肤舒缓膏 140g', '洗护用品', '椰油提取物、燕麦β-葡聚糖、维生素E、角鲨烷、植物甘油、温和表活', '温和清洁不伤皮肤屏障，滋润毛发减少静电，缓解干燥敏感，留香清新', '仅限宠物外用，避免接触眼睛与口鼻；皮肤破损或皮肤病请遵医嘱', '犬猫通用 · 按毛质与皮肤状况选择', '宠物化妆品备案 · 皮肤刺激性测试合格', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2071, 1071, '宠物车载安全座椅', '出行装备', '航空铝合金 / 实木床身、牛津布面料、EVA 减震轮、食品级扶手硅胶、水性环保漆', '稳固承重不易侧翻，减震轮适应多种路面，可折叠收纳节省空间，出行更轻松', '使用前检查轮扣与刹车，勿让宠物站立于行进中的推车内', '小型犬 / 猫咪 · 按体重选承重', 'GB 宠物出行用品安全要求 · 3C 认证（适用款）', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2072, 1072, '宠物背带腰凳 四合一', '出行装备', '航空铝合金 / 实木床身、牛津布面料、EVA 减震轮、食品级扶手硅胶、水性环保漆', '稳固承重不易侧翻，减震轮适应多种路面，可折叠收纳节省空间，出行更轻松', '使用前检查轮扣与刹车，勿让宠物站立于行进中的推车内', '小型犬 / 猫咪 · 按体重选承重', 'GB 宠物出行用品安全要求 · 3C 认证（适用款）', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2073, 1073, '宠物轻便伞车 可坐可躺', '出行装备', '航空铝合金 / 实木床身、牛津布面料、EVA 减震轮、食品级扶手硅胶、水性环保漆', '稳固承重不易侧翻，减震轮适应多种路面，可折叠收纳节省空间，出行更轻松', '使用前检查轮扣与刹车，勿让宠物站立于行进中的推车内', '小型犬 / 猫咪 · 按体重选承重', 'GB 宠物出行用品安全要求 · 3C 认证（适用款）', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2074, 1074, '宠物游戏围栏 12+2', '出行装备', '航空铝合金 / 实木床身、牛津布面料、EVA 减震轮、食品级扶手硅胶、水性环保漆', '稳固承重不易侧翻，减震轮适应多种路面，可折叠收纳节省空间，出行更轻松', '使用前检查轮扣与刹车，勿让宠物站立于行进中的推车内', '小型犬 / 猫咪 · 按体重选承重', 'GB 宠物出行用品安全要求 · 3C 认证（适用款）', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2075, 1075, '宠物床围栏 2米单面', '出行装备', '航空铝合金 / 实木床身、牛津布面料、EVA 减震轮、食品级扶手硅胶、水性环保漆', '稳固承重不易侧翻，减震轮适应多种路面，可折叠收纳节省空间，出行更轻松', '使用前检查轮扣与刹车，勿让宠物站立于行进中的推车内', '小型犬 / 猫咪 · 按体重选承重', 'GB 宠物出行用品安全要求 · 3C 认证（适用款）', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2076, 1076, '宠物床垫 天然椰棕', '出行装备', '航空铝合金 / 实木床身、牛津布面料、EVA 减震轮、食品级扶手硅胶、水性环保漆', '稳固承重不易侧翻，减震轮适应多种路面，可折叠收纳节省空间，出行更轻松', '使用前检查轮扣与刹车，勿让宠物站立于行进中的推车内', '小型犬 / 猫咪 · 按体重选承重', 'GB 宠物出行用品安全要求 · 3C 认证（适用款）', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2077, 1077, '宠物电动摇摇椅', '出行装备', '航空铝合金 / 实木床身、牛津布面料、EVA 减震轮、食品级扶手硅胶、水性环保漆', '稳固承重不易侧翻，减震轮适应多种路面，可折叠收纳节省空间，出行更轻松', '使用前检查轮扣与刹车，勿让宠物站立于行进中的推车内', '小型犬 / 猫咪 · 按体重选承重', 'GB 宠物出行用品安全要求 · 3C 认证（适用款）', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2078, 1078, '宠物蚊帐 全罩式', '出行装备', '航空铝合金 / 实木床身、牛津布面料、EVA 减震轮、食品级扶手硅胶、水性环保漆', '稳固承重不易侧翻，减震轮适应多种路面，可折叠收纳节省空间，出行更轻松', '使用前检查轮扣与刹车，勿让宠物站立于行进中的推车内', '小型犬 / 猫咪 · 按体重选承重', 'GB 宠物出行用品安全要求 · 3C 认证（适用款）', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2079, 1079, '宠物学步车 多功能', '出行装备', '航空铝合金 / 实木床身、牛津布面料、EVA 减震轮、食品级扶手硅胶、水性环保漆', '稳固承重不易侧翻，减震轮适应多种路面，可折叠收纳节省空间，出行更轻松', '使用前检查轮扣与刹车，勿让宠物站立于行进中的推车内', '小型犬 / 猫咪 · 按体重选承重', 'GB 宠物出行用品安全要求 · 3C 认证（适用款）', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2080, 1080, '宠物实木床 环保榉木', '出行装备', '航空铝合金 / 实木床身、牛津布面料、EVA 减震轮、食品级扶手硅胶、水性环保漆', '稳固承重不易侧翻，减震轮适应多种路面，可折叠收纳节省空间，出行更轻松', '使用前检查轮扣与刹车，勿让宠物站立于行进中的推车内', '小型犬 / 猫咪 · 按体重选承重', 'GB 宠物出行用品安全要求 · 3C 认证（适用款）', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2081, 1081, '宠物护理垫 一次性 100片', '繁育护理', '食品级 PP、液态硅胶、无纺布、棉柔面料，无 BPA', '模拟母体环境安抚幼宠情绪，方便繁育期喂食与护理，材质柔软易清洁', '使用前确认材质完好，出现老化破损请停止使用', '孕产期母犬 / 母猫、幼宠', '宠物繁育用品检测合格 · 食品级接触材料', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2082, 1082, '宠物储奶袋 200ml 50片', '繁育护理', '食品级 PP、液态硅胶、无纺布、棉柔面料，无 BPA', '模拟母体环境安抚幼宠情绪，方便繁育期喂食与护理，材质柔软易清洁', '使用前确认材质完好，出现老化破损请停止使用', '孕产期母犬 / 母猫、幼宠', '宠物繁育用品检测合格 · 食品级接触材料', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2083, 1083, '孕产期母犬营养粮 800g', '繁育护理', '鸡肉粉、鱼肉粉、玉米、糙米、动物油脂、甜菜粕、鱼油、卵磷脂、维生素A/D/E、钙磷矿物质、牛磺酸', '高蛋白配方支持肌肉生长，牛磺酸呵护心脏与视力，鱼油改善毛发亮泽，益生元调节肠道菌群', '含禽肉、鱼类及谷物，对相关食材过敏的宠物慎用；换粮请循序渐进', '幼犬 / 成犬 / 成猫', '宠物饲料生产许可证 · 全价配合饲料', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2084, 1084, '宠物叶酸片 0.4mg 93片', '繁育护理', '食品级 PP / 高硼硅玻璃、304 不锈钢、液态硅胶密封圈，耐高温 120℃', '宽口设计方便加粮注水，防胀气导气结构减少打嗝，防滑底座不易打翻', '使用前清洗消毒，出现裂纹或变形请更换', '犬猫通用 · 按进食量选容量', 'GB 4806 食品接触材料安全标准', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2085, 1085, '宠物繁育护理服 春秋薄款', '繁育护理', '精梳棉、聚酯纤维、弹力氨纶、环保染料，缝线加固处理', '柔软亲肤不磨毛，弹性版型方便穿脱，透气排汗，秋冬保暖防风', '首次穿着请观察宠物是否抓挠或过敏；进食与剧烈运动时建议脱下', '小型犬 / 幼猫 · 按胸围背长选码', 'GB 31701 宠物纺织品安全技术规范', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2086, 1086, '宠物产后护理带', '繁育护理', '食品级 PP、液态硅胶、无纺布、棉柔面料，无 BPA', '模拟母体环境安抚幼宠情绪，方便繁育期喂食与护理，材质柔软易清洁', '使用前确认材质完好，出现老化破损请停止使用', '孕产期母犬 / 母猫、幼宠', '宠物繁育用品检测合格 · 食品级接触材料', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2087, 1087, '宠物托腹带 护腰', '繁育护理', '食品级 PP、液态硅胶、无纺布、棉柔面料，无 BPA', '模拟母体环境安抚幼宠情绪，方便繁育期喂食与护理，材质柔软易清洁', '使用前确认材质完好，出现老化破损请停止使用', '孕产期母犬 / 母猫、幼宠', '宠物繁育用品检测合格 · 食品级接触材料', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2088, 1088, '宠物电动吸乳器 单边静音', '繁育护理', '食品级 PP、液态硅胶、无纺布、棉柔面料，无 BPA', '模拟母体环境安抚幼宠情绪，方便繁育期喂食与护理，材质柔软易清洁', '使用前确认材质完好，出现老化破损请停止使用', '孕产期母犬 / 母猫、幼宠', '宠物繁育用品检测合格 · 食品级接触材料', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2089, 1089, '宠物营养零食礼盒 30包', '繁育护理', '鸡肉粉、鱼肉粉、玉米、糙米、动物油脂、甜菜粕、鱼油、卵磷脂、维生素A/D/E、钙磷矿物质、牛磺酸', '高蛋白配方支持肌肉生长，牛磺酸呵护心脏与视力，鱼油改善毛发亮泽，益生元调节肠道菌群', '含禽肉、鱼类及谷物，对相关食材过敏的宠物慎用；换粮请循序渐进', '幼犬 / 成犬 / 成猫', '宠物饲料生产许可证 · 全价配合饲料', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2090, 1090, '宠物产后护理巾 组合装', '繁育护理', '食品级 PP、液态硅胶、无纺布、棉柔面料，无 BPA', '模拟母体环境安抚幼宠情绪，方便繁育期喂食与护理，材质柔软易清洁', '使用前确认材质完好，出现老化破损请停止使用', '孕产期母犬 / 母猫、幼宠', '宠物繁育用品检测合格 · 食品级接触材料', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2091, 1091, '宠物奶嘴 SS号 2只装', '喂养用品', '食品级 PP / 高硼硅玻璃、304 不锈钢、液态硅胶密封圈，耐高温 120℃', '宽口设计方便加粮注水，防胀气导气结构减少打嗝，防滑底座不易打翻', '使用前清洗消毒，出现裂纹或变形请更换', '犬猫通用 · 按进食量选容量', 'GB 4806 食品接触材料安全标准', '无保质期限制（宠物奶嘴建议2-3个月更换）', '每次使用后清洗消毒，玻璃瓶身避免骤冷骤热磕碰');
INSERT INTO `spcf` VALUES (2092, 1092, '宠物吸管杯 300ml', '喂养用品', '食品级 PP / 高硼硅玻璃、304 不锈钢、液态硅胶密封圈，耐高温 120℃', '宽口设计方便加粮注水，防胀气导气结构减少打嗝，防滑底座不易打翻', '使用前清洗消毒，出现裂纹或变形请更换', '犬猫通用 · 按进食量选容量', 'GB 4806 食品接触材料安全标准', '无保质期限制（宠物奶嘴建议2-3个月更换）', '每次使用后清洗消毒，玻璃瓶身避免骤冷骤热磕碰');
INSERT INTO `spcf` VALUES (2093, 1093, '宠物碗勺套装 注水保温', '喂养用品', '食品级 PP / 高硼硅玻璃、304 不锈钢、液态硅胶密封圈，耐高温 120℃', '宽口设计方便加粮注水，防胀气导气结构减少打嗝，防滑底座不易打翻', '使用前清洗消毒，出现裂纹或变形请更换', '犬猫通用 · 按进食量选容量', 'GB 4806 食品接触材料安全标准', '无保质期限制（宠物奶嘴建议2-3个月更换）', '每次使用后清洗消毒，玻璃瓶身避免骤冷骤热磕碰');
INSERT INTO `spcf` VALUES (2094, 1094, '宠物温奶器 智能恒温', '喂养用品', '食品级 PP / 高硼硅玻璃、304 不锈钢、液态硅胶密封圈，耐高温 120℃', '宽口设计方便加粮注水，防胀气导气结构减少打嗝，防滑底座不易打翻', '使用前清洗消毒，出现裂纹或变形请更换', '犬猫通用 · 按进食量选容量', 'GB 4806 食品接触材料安全标准', '无保质期限制（宠物奶嘴建议2-3个月更换）', '每次使用后清洗消毒，玻璃瓶身避免骤冷骤热磕碰');
INSERT INTO `spcf` VALUES (2095, 1095, '宠物餐具消毒锅 蒸汽款', '喂养用品', '食品级 PP / 高硼硅玻璃、304 不锈钢、液态硅胶密封圈，耐高温 120℃', '宽口设计方便加粮注水，防胀气导气结构减少打嗝，防滑底座不易打翻', '使用前清洗消毒，出现裂纹或变形请更换', '犬猫通用 · 按进食量选容量', 'GB 4806 食品接触材料安全标准', '无保质期限制（宠物奶嘴建议2-3个月更换）', '每次使用后清洗消毒，玻璃瓶身避免骤冷骤热磕碰');
INSERT INTO `spcf` VALUES (2096, 1096, '宠物食物研磨碗 手动套装', '喂养用品', '食品级 PP / 高硼硅玻璃、304 不锈钢、液态硅胶密封圈，耐高温 120℃', '宽口设计方便加粮注水，防胀气导气结构减少打嗝，防滑底座不易打翻', '使用前清洗消毒，出现裂纹或变形请更换', '犬猫通用 · 按进食量选容量', 'GB 4806 食品接触材料安全标准', '无保质期限制（硅胶密封圈建议12个月检查更换）', '使用后及时清洗干燥，电机部分勿浸水');
INSERT INTO `spcf` VALUES (2097, 1097, '宠物恒温调奶器 1.3L', '喂养用品', '食品级 PP / 高硼硅玻璃、304 不锈钢、液态硅胶密封圈，耐高温 120℃', '宽口设计方便加粮注水，防胀气导气结构减少打嗝，防滑底座不易打翻', '使用前清洗消毒，出现裂纹或变形请更换', '犬猫通用 · 按进食量选容量', 'GB 4806 食品接触材料安全标准', '无保质期限制（宠物奶嘴建议2-3个月更换）', '每次使用后清洗消毒，玻璃瓶身避免骤冷骤热磕碰');
INSERT INTO `spcf` VALUES (2098, 1098, '宠物硅胶围兜 2只装', '喂养用品', '精梳棉、聚酯纤维、弹力氨纶、环保染料，缝线加固处理', '柔软亲肤不磨毛，弹性版型方便穿脱，透气排汗，秋冬保暖防风', '首次穿着请观察宠物是否抓挠或过敏；进食与剧烈运动时建议脱下', '小型犬 / 幼猫 · 按胸围背长选码', 'GB 31701 宠物纺织品安全技术规范', '无保质期限制（宠物奶嘴建议2-3个月更换）', '每次使用后清洗消毒，玻璃瓶身避免骤冷骤热磕碰');
INSERT INTO `spcf` VALUES (2099, 1099, '宠物餐具刷 尼龙+海绵组合', '喂养用品', '食品级 PP / 高硼硅玻璃、304 不锈钢、液态硅胶密封圈，耐高温 120℃', '宽口设计方便加粮注水，防胀气导气结构减少打嗝，防滑底座不易打翻', '使用前清洗消毒，出现裂纹或变形请更换', '犬猫通用 · 按进食量选容量', 'GB 4806 食品接触材料安全标准', '无保质期限制（宠物奶嘴建议2-3个月更换）', '每次使用后清洗消毒，玻璃瓶身避免骤冷骤热磕碰');
INSERT INTO `spcf` VALUES (2100, 1100, '宠物食物料理机 蒸搅一体', '喂养用品', '食品级 PP / 高硼硅玻璃、304 不锈钢、液态硅胶密封圈，耐高温 120℃', '宽口设计方便加粮注水，防胀气导气结构减少打嗝，防滑底座不易打翻', '使用前清洗消毒，出现裂纹或变形请更换', '犬猫通用 · 按进食量选容量', 'GB 4806 食品接触材料安全标准', '无保质期限制（硅胶密封圈建议12个月检查更换）', '使用后及时清洗干燥，电机部分勿浸水');

-- ----------------------------
-- Table structure for spxx
-- ----------------------------
DROP TABLE IF EXISTS `spxx`;
CREATE TABLE `spxx`  (
  `spid` int NOT NULL COMMENT '商品ID',
  `spmc` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品名称',
  `spimg` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '商品图片（插图标识）',
  `gg` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '规格',
  `fl` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '分类',
  `jg` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '价格',
  `kc` int NOT NULL DEFAULT 0 COMMENT '库存',
  `scl` int NOT NULL DEFAULT 0 COMMENT '收藏量',
  `zfl` int NOT NULL DEFAULT 0 COMMENT '转发量',
  `pll` int NOT NULL DEFAULT 0 COMMENT '评论量',
  `yjia` decimal(10, 2) NULL DEFAULT NULL COMMENT '原价(市场划线价)',
  `ppmc` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '品牌名称',
  `ccd` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '产地',
  `gys` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '供应商',
  `xll` int NULL DEFAULT 0 COMMENT '销量',
  `pfj` decimal(3, 1) NULL DEFAULT NULL COMMENT '评分(0-5)',
  `synd` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '适用年龄',
  `bqxx` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '标签信息',
  `hdxx` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '促销活动信息',
  `sjzt` tinyint NULL DEFAULT 1 COMMENT '上架状态(1上架/0下架)',
  PRIMARY KEY (`spid`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '商品信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of spxx
-- ----------------------------
INSERT INTO `spxx` VALUES (1001, '金装幼犬全价粮 3kg 鸡肉配方', 'milkCan', '幼犬阶段 / 800g', '主粮零食', 189.00, 326, 12840, 2360, 842, 265.00, '麦顿', '中国', '麦顿官方旗舰店', 25680, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '主粮零食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1002, '有机低敏猫粮 2.5kg 鱼肉配方', 'milkCan2', '幼犬阶段 / 2.5kg', '主粮零食', 268.00, 128, 6420, 1180, 396, 375.00, '好奇', '中国', '好奇官方旗舰店', 12840, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '主粮零食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1003, '宠物营养米糊 400g 高铁配方', 'riceCereal', '400g / 盒', '主粮零食', 68.00, 540, 9310, 860, 512, 95.00, '好奇', '中国', '好奇官方旗舰店', 18620, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '主粮零食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1004, '混合果蔬宠物零食泥 90g×6 无添加糖', 'puree', '90g×6 / 袋', '主粮零食', 45.00, 780, 4260, 640, 233, 63.00, '贝亲', '中国', '贝亲官方旗舰店', 8520, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '主粮零食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1005, '超薄透气宠物尿垫 L码 68片', 'diaper', 'L码 / 68片', '宠物尿垫', 99.00, 1260, 28700, 5120, 1860, 139.00, '花王', '中国', '花王官方旗舰店', 57400, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物尿垫节 满399减60', 1);
INSERT INTO `spxx` VALUES (1006, '云柔亲肤宠物纸尿裤 XL码 56片', 'pants', 'XL码 / 56片', '宠物尿垫', 118.00, 86, 9640, 1420, 508, 165.00, '比瑞吉', '中国', '比瑞吉官方旗舰店', 19280, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物尿垫节 满399减60', 1);
INSERT INTO `spxx` VALUES (1007, '宠物清洁湿巾 80抽×3包', 'wipes', '80抽×3 / 提', '宠物尿垫', 29.00, 2100, 15600, 2340, 720, 41.00, '好孩子', '中国', '好孩子官方旗舰店', 31200, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物尿垫节 满399减60', 1);
INSERT INTO `spxx` VALUES (1008, '宠物纯棉四脚衣 M码', 'onesie', '80码 / 纯棉', '宠物服饰', 79.00, 420, 5380, 690, 214, 111.00, '全棉时代', '中国', '全棉时代官方旗舰店', 10760, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1009, '宠物四季薄款衣 幼宠款', 'romper', '73码 / 薄款', '宠物服饰', 59.00, 310, 3720, 410, 156, 83.00, '麦顿', '中国', '麦顿官方旗舰店', 7440, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1010, '宠物纯棉睡袋 防踢被四季款', 'sleepBag', '均码 / 纯棉', '宠物服饰', 129.00, 64, 4410, 720, 268, 181.00, '好奇', '中国', '好奇官方旗舰店', 8820, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1011, '宠物安抚毛绒玩具兔 30cm', 'bunny', '30cm / 米白', '玩具益智', 45.00, 890, 7120, 1080, 476, 63.00, '好奇', '中国', '好奇官方旗舰店', 14240, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1012, '宠物益智积木 60粒桶装', 'blocks', '60粒 / 桶装', '玩具益智', 129.00, 180, 6240, 830, 302, 181.00, '贝亲', '中国', '贝亲官方旗舰店', 12480, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1013, '宠物智能互动玩具 蓝牙版', 'storyMachine', '标配 / 蓝牙', '玩具益智', 199.00, 42, 5180, 960, 388, 279.00, '花王', '中国', '花王官方旗舰店', 10360, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1014, '宠物山茶油润肤乳 120ml', 'lotion', '120ml / 瓶', '洗护用品', 32.00, 1520, 18700, 1640, 604, 45.00, '比瑞吉', '中国', '比瑞吉官方旗舰店', 37400, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1015, '宠物护爪膏 50g 肉垫修护', 'cream', '50g / 支', '洗护用品', 45.00, 760, 8240, 920, 348, 63.00, '好孩子', '中国', '好孩子官方旗舰店', 16480, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1016, '宠物洗发沐浴二合一 300ml', 'bodywash', '300ml / 瓶', '洗护用品', 56.00, 640, 6910, 700, 265, 78.00, '全棉时代', '中国', '全棉时代官方旗舰店', 13820, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1017, '轻便可折叠宠物推车', 'stroller', '标准版 / 灰粉', '出行装备', 599.00, 23, 3180, 1240, 512, 839.00, '麦顿', '中国', '麦顿官方旗舰店', 6360, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '出行装备节 满399减60', 1);
INSERT INTO `spxx` VALUES (1018, '实木多功能宠物床 可拼接大床', 'crib', '120×60cm', '出行装备', 899.00, 12, 1960, 480, 176, 1259.00, '好奇', '中国', '好奇官方旗舰店', 3920, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '出行装备节 满399减60', 1);
INSERT INTO `spxx` VALUES (1019, '宠物自动饮水机 静音便携', 'pump', '双边 / 静音', '繁育护理', 399.00, 56, 4280, 860, 336, 559.00, '好奇', '中国', '好奇官方旗舰店', 8560, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '繁育护理节 满399减60', 1);
INSERT INTO `spxx` VALUES (1020, '宠物宽口玻璃碗 240ml 防胀气', 'bottle', '240ml / 玻璃', '喂养用品', 89.00, 380, 7640, 980, 412, 125.00, '贝亲', '中国', '贝亲官方旗舰店', 15280, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1021, '麦顿金装成犬粮 3kg 牛肉配方', 'cream', '80码 / 纯棉', '主粮零食', 369.00, 200, 4660, 820, 420, 517.00, '花王', '中国', '花王官方旗舰店', 9320, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '主粮零食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1022, '皇家成猫粮 2kg 全价配方', 'stroller', '60粒 / 桶装', '主粮零食', 406.00, 253, 4833, 851, 439, 568.00, '比瑞吉', '中国', '比瑞吉官方旗舰店', 9666, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '主粮零食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1023, '渴望无谷犬粮 2kg 六种鱼', 'pump', '50g / 支', '主粮零食', 43.00, 306, 5006, 882, 458, 60.00, '好孩子', '中国', '好孩子官方旗舰店', 10012, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '主粮零食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1024, '爱肯拿草原犬粮 2kg 羊肉配方', 'babycare', '120ml / 瓶', '主粮零食', 80.00, 359, 5179, 913, 477, 112.00, '全棉时代', '中国', '全棉时代官方旗舰店', 10358, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '主粮零食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1025, '网易严选全价猫粮 2.5kg 鸡肉', 'bottle', '标准装', '主粮零食', 117.00, 412, 5352, 944, 496, 164.00, '麦顿', '中国', '麦顿官方旗舰店', 10704, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '主粮零食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1026, '比瑞吉小型犬粮 2kg 鸭肉梨', 'wipes', 'L码 / 68片', '主粮零食', 154.00, 465, 5525, 975, 515, 216.00, '好奇', '中国', '好奇官方旗舰店', 11050, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '主粮零食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1027, '宠物营养膏 原味 218g', 'onesie', '80码 / 纯棉', '主粮零食', 191.00, 518, 5698, 1006, 534, 267.00, '好奇', '中国', '好奇官方旗舰店', 11396, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '主粮零食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1028, '宠物苹果零食泥 90g×4', 'blocks', '60粒 / 桶装', '主粮零食', 228.00, 571, 5871, 1037, 553, 319.00, '贝亲', '中国', '贝亲官方旗舰店', 11742, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '主粮零食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1029, '宠物牛肉条零食 300g', 'cream', '50g / 支', '主粮零食', 265.00, 624, 6044, 1068, 572, 371.00, '花王', '中国', '花王官方旗舰店', 12088, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '主粮零食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1030, '宠物酸奶零食 100g×8', 'stroller', '120ml / 瓶', '主粮零食', 302.00, 677, 6217, 1099, 591, 423.00, '比瑞吉', '中国', '比瑞吉官方旗舰店', 12434, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '主粮零食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1031, '花王宠物尿垫 L码 54片', 'pump', '标准装', '宠物尿垫', 339.00, 730, 6390, 1130, 610, 475.00, '好孩子', '中国', '好孩子官方旗舰店', 12780, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物尿垫节 满399减60', 1);
INSERT INTO `spxx` VALUES (1032, '大王宠物尿垫 L码 52片', 'babycare', 'L码 / 68片', '宠物尿垫', 376.00, 783, 6563, 1161, 629, 526.00, '全棉时代', '中国', '全棉时代官方旗舰店', 13126, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物尿垫节 满399减60', 1);
INSERT INTO `spxx` VALUES (1033, '尤妮佳宠物尿垫 L码 56片', 'bottle', '80码 / 纯棉', '宠物尿垫', 413.00, 836, 6736, 1192, 48, 578.00, '麦顿', '中国', '麦顿官方旗舰店', 13472, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物尿垫节 满399减60', 1);
INSERT INTO `spxx` VALUES (1034, '好奇宠物成长裤 XL码 46片', 'wipes', '60粒 / 桶装', '宠物尿垫', 50.00, 889, 6909, 1223, 67, 70.00, '好奇', '中国', '好奇官方旗舰店', 13818, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物尿垫节 满399减60', 1);
INSERT INTO `spxx` VALUES (1035, 'babycare宠物尿垫 L码 60片', 'onesie', '50g / 支', '宠物尿垫', 87.00, 42, 7082, 1254, 86, 122.00, '好奇', '中国', '好奇官方旗舰店', 14164, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物尿垫节 满399减60', 1);
INSERT INTO `spxx` VALUES (1036, '宜婴宠物纸尿裤 XXL码 40片', 'blocks', '120ml / 瓶', '宠物尿垫', 124.00, 95, 7255, 1285, 105, 174.00, '贝亲', '中国', '贝亲官方旗舰店', 14510, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物尿垫节 满399减60', 1);
INSERT INTO `spxx` VALUES (1037, 'babycare宠物棉柔巾 100抽×3包', 'cream', '标准装', '宠物尿垫', 161.00, 148, 7428, 1316, 124, 225.00, '花王', '中国', '花王官方旗舰店', 14856, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物尿垫节 满399减60', 1);
INSERT INTO `spxx` VALUES (1038, '宠物一次性隔尿垫 45×60cm 30片', 'stroller', 'L码 / 68片', '宠物尿垫', 198.00, 201, 7601, 1347, 143, 277.00, '比瑞吉', '中国', '比瑞吉官方旗舰店', 15202, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物尿垫节 满399减60', 1);
INSERT INTO `spxx` VALUES (1039, '德佑宠物湿巾 80抽×3包', 'pump', '80码 / 纯棉', '宠物尿垫', 235.00, 254, 7774, 1378, 162, 329.00, '好孩子', '中国', '好孩子官方旗舰店', 15548, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物尿垫节 满399减60', 1);
INSERT INTO `spxx` VALUES (1040, '宜婴宠物云柔抽纸 100抽×6包', 'babycare', '60粒 / 桶装', '宠物尿垫', 272.00, 307, 7947, 1409, 181, 381.00, '全棉时代', '中国', '全棉时代官方旗舰店', 15894, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物尿垫节 满399减60', 1);
INSERT INTO `spxx` VALUES (1041, '童泰宠物纯棉衣 M码', 'bottle', '50g / 支', '宠物服饰', 309.00, 360, 8120, 1440, 200, 433.00, '麦顿', '中国', '麦顿官方旗舰店', 16240, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1042, '宠物蝴蝶衣 幼宠 3件装', 'wipes', '120ml / 瓶', '宠物服饰', 346.00, 413, 8293, 1471, 219, 484.00, '好奇', '中国', '好奇官方旗舰店', 16586, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1043, '宠物长袖四脚衣 L码', 'onesie', '标准装', '宠物服饰', 383.00, 466, 8466, 1502, 238, 536.00, '好奇', '中国', '好奇官方旗舰店', 16932, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1044, '宠物连袜地板袜 3双装', 'blocks', 'L码 / 68片', '宠物服饰', 420.00, 519, 8639, 1533, 257, 588.00, '贝亲', '中国', '贝亲官方旗舰店', 17278, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1045, '宠物胎帽 2顶装', 'cream', '80码 / 纯棉', '宠物服饰', 57.00, 572, 8812, 1564, 276, 80.00, '花王', '中国', '花王官方旗舰店', 17624, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1046, '宠物围兜 360度旋转 2只装', 'stroller', '60粒 / 桶装', '宠物服饰', 94.00, 625, 8985, 1595, 295, 132.00, '比瑞吉', '中国', '比瑞吉官方旗舰店', 17970, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1047, '宠物软底鞋 M码', 'pump', '50g / 支', '宠物服饰', 131.00, 678, 9158, 1626, 314, 183.00, '好孩子', '中国', '好孩子官方旗舰店', 18316, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1048, '好孩子宠物薄款睡袋 四季款', 'babycare', '120ml / 瓶', '宠物服饰', 168.00, 731, 9331, 1657, 333, 235.00, '全棉时代', '中国', '全棉时代官方旗舰店', 18662, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1049, '宠物纯棉内衣套装 M码', 'bottle', '标准装', '宠物服饰', 205.00, 784, 9504, 1688, 352, 287.00, '麦顿', '中国', '麦顿官方旗舰店', 19008, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1050, '宠物繁育护理衣 春秋款', 'wipes', 'L码 / 68片', '宠物服饰', 242.00, 837, 9677, 1719, 371, 339.00, '好奇', '中国', '好奇官方旗舰店', 19354, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '宠物服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1051, '费雪宠物咬胶玩具球 3只装', 'onesie', '80码 / 纯棉', '玩具益智', 279.00, 890, 9850, 1750, 390, 391.00, '好奇', '中国', '好奇官方旗舰店', 19700, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1052, '宠物香蕉咬胶玩具', 'blocks', '60粒 / 桶装', '玩具益智', 316.00, 43, 10023, 1781, 409, 442.00, '贝亲', '中国', '贝亲官方旗舰店', 20046, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1053, '曼龙XPE加厚宠物垫 180×200cm', 'cream', '50g / 支', '玩具益智', 353.00, 96, 10196, 1812, 428, 494.00, '花王', '中国', '花王官方旗舰店', 20392, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1054, '宠物训练绘本 全6册', 'stroller', '120ml / 瓶', '玩具益智', 390.00, 149, 10369, 1843, 447, 546.00, '比瑞吉', '中国', '比瑞吉官方旗舰店', 20738, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1055, '宠物洗澡玩具 4件套', 'pump', '标准装', '玩具益智', 427.00, 202, 10542, 1874, 466, 598.00, '好孩子', '中国', '好孩子官方旗舰店', 21084, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1056, '宠物磁力片积木 108件套', 'babycare', 'L码 / 68片', '玩具益智', 64.00, 255, 10715, 1905, 485, 90.00, '全棉时代', '中国', '全棉时代官方旗舰店', 21430, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1057, '宠物大块拼图 3阶', 'bottle', '80码 / 纯棉', '玩具益智', 101.00, 308, 10888, 1936, 504, 141.00, '麦顿', '中国', '麦顿官方旗舰店', 21776, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1058, '宠物音乐健身架 脚踏钢琴', 'wipes', '60粒 / 桶装', '玩具益智', 138.00, 361, 11061, 1967, 523, 193.00, '好奇', '中国', '好奇官方旗舰店', 22122, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1059, '宠物互动手拍鼓', 'onesie', '50g / 支', '玩具益智', 175.00, 414, 11234, 1998, 542, 245.00, '好奇', '中国', '好奇官方旗舰店', 22468, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1060, '费雪宠物感统训练球 3只装', 'blocks', '120ml / 瓶', '玩具益智', 212.00, 467, 11407, 2029, 561, 297.00, '贝亲', '中国', '贝亲官方旗舰店', 22814, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1061, '宠物山茶油面霜 50g', 'cream', '标准装', '洗护用品', 249.00, 520, 11580, 2060, 580, 349.00, '花王', '中国', '花王官方旗舰店', 23160, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1062, '宠物玉米爽身粉 120g', 'stroller', 'L码 / 68片', '洗护用品', 286.00, 573, 11753, 2091, 599, 400.00, '比瑞吉', '中国', '比瑞吉官方旗舰店', 23506, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1063, '宠物每日倍护润肤乳 227g', 'pump', '80码 / 纯棉', '洗护用品', 323.00, 626, 11926, 2122, 618, 452.00, '好孩子', '中国', '好孩子官方旗舰店', 23852, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1064, '宠物衣物清洁液 1.5L', 'babycare', '60粒 / 桶装', '洗护用品', 360.00, 679, 12099, 2153, 637, 504.00, '全棉时代', '中国', '全棉时代官方旗舰店', 24198, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1065, '宠物纱布浴巾 95×95cm', 'bottle', '50g / 支', '洗护用品', 397.00, 732, 12272, 2184, 56, 556.00, '麦顿', '中国', '麦顿官方旗舰店', 24544, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1066, '宠物洗发沐浴二合一 500ml', 'wipes', '120ml / 瓶', '洗护用品', 34.00, 785, 12445, 2215, 75, 48.00, '好奇', '中国', '好奇官方旗舰店', 24890, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1067, '宠物物理防晒霜 SPF50', 'onesie', '标准装', '洗护用品', 71.00, 838, 12618, 2246, 94, 99.00, '好奇', '中国', '好奇官方旗舰店', 25236, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1068, '宠物指甲剪 幼宠专用', 'blocks', 'L码 / 68片', '洗护用品', 108.00, 891, 12791, 2277, 113, 151.00, '贝亲', '中国', '贝亲官方旗舰店', 25582, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1069, '宠物护脐贴 10片装', 'cream', '80码 / 纯棉', '洗护用品', 145.00, 44, 12964, 2308, 132, 203.00, '花王', '中国', '花王官方旗舰店', 25928, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1070, '宠物皮肤舒缓膏 140g', 'stroller', '60粒 / 桶装', '洗护用品', 182.00, 97, 13137, 2339, 151, 255.00, '比瑞吉', '中国', '比瑞吉官方旗舰店', 26274, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1071, '宠物车载安全座椅', 'pump', '50g / 支', '出行装备', 219.00, 150, 13310, 2370, 170, 307.00, '好孩子', '中国', '好孩子官方旗舰店', 26620, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '出行装备节 满399减60', 1);
INSERT INTO `spxx` VALUES (1072, '宠物背带腰凳 四合一', 'babycare', '120ml / 瓶', '出行装备', 256.00, 203, 13483, 2401, 189, 358.00, '全棉时代', '中国', '全棉时代官方旗舰店', 26966, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '出行装备节 满399减60', 1);
INSERT INTO `spxx` VALUES (1073, '宠物轻便伞车 可坐可躺', 'bottle', '标准装', '出行装备', 293.00, 256, 13656, 2432, 208, 410.00, '麦顿', '中国', '麦顿官方旗舰店', 27312, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '出行装备节 满399减60', 1);
INSERT INTO `spxx` VALUES (1074, '宠物游戏围栏 12+2', 'wipes', 'L码 / 68片', '出行装备', 330.00, 309, 13829, 2463, 227, 462.00, '好奇', '中国', '好奇官方旗舰店', 27658, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '出行装备节 满399减60', 1);
INSERT INTO `spxx` VALUES (1075, '宠物床围栏 2米单面', 'onesie', '80码 / 纯棉', '出行装备', 367.00, 362, 14002, 2494, 246, 514.00, '好奇', '中国', '好奇官方旗舰店', 28004, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '出行装备节 满399减60', 1);
INSERT INTO `spxx` VALUES (1076, '宠物床垫 天然椰棕', 'blocks', '60粒 / 桶装', '出行装备', 404.00, 415, 14175, 2525, 265, 566.00, '贝亲', '中国', '贝亲官方旗舰店', 28350, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '出行装备节 满399减60', 1);
INSERT INTO `spxx` VALUES (1077, '宠物电动摇摇椅', 'cream', '50g / 支', '出行装备', 41.00, 468, 14348, 2556, 284, 57.00, '花王', '中国', '花王官方旗舰店', 28696, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '出行装备节 满399减60', 1);
INSERT INTO `spxx` VALUES (1078, '宠物蚊帐 全罩式', 'stroller', '120ml / 瓶', '出行装备', 78.00, 521, 14521, 2587, 303, 109.00, '比瑞吉', '中国', '比瑞吉官方旗舰店', 29042, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '出行装备节 满399减60', 1);
INSERT INTO `spxx` VALUES (1079, '宠物学步车 多功能', 'pump', '标准装', '出行装备', 115.00, 574, 14694, 2618, 322, 161.00, '好孩子', '中国', '好孩子官方旗舰店', 29388, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '出行装备节 满399减60', 1);
INSERT INTO `spxx` VALUES (1080, '宠物实木床 环保榉木', 'babycare', 'L码 / 68片', '出行装备', 152.00, 627, 14867, 2649, 341, 213.00, '全棉时代', '中国', '全棉时代官方旗舰店', 29734, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '出行装备节 满399减60', 1);
INSERT INTO `spxx` VALUES (1081, '宠物护理垫 一次性 100片', 'bottle', '80码 / 纯棉', '繁育护理', 189.00, 680, 15040, 2680, 360, 265.00, '麦顿', '中国', '麦顿官方旗舰店', 30080, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '繁育护理节 满399减60', 1);
INSERT INTO `spxx` VALUES (1082, '宠物储奶袋 200ml 50片', 'wipes', '60粒 / 桶装', '繁育护理', 226.00, 733, 15213, 2711, 379, 316.00, '好奇', '中国', '好奇官方旗舰店', 30426, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '繁育护理节 满399减60', 1);
INSERT INTO `spxx` VALUES (1083, '孕产期母犬营养粮 800g', 'onesie', '50g / 支', '繁育护理', 263.00, 786, 15386, 2742, 398, 368.00, '好奇', '中国', '好奇官方旗舰店', 30772, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '繁育护理节 满399减60', 1);
INSERT INTO `spxx` VALUES (1084, '宠物叶酸片 0.4mg 93片', 'blocks', '120ml / 瓶', '繁育护理', 300.00, 839, 15559, 2773, 417, 420.00, '贝亲', '中国', '贝亲官方旗舰店', 31118, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '繁育护理节 满399减60', 1);
INSERT INTO `spxx` VALUES (1085, '宠物繁育护理服 春秋薄款', 'cream', '标准装', '繁育护理', 337.00, 892, 15732, 2804, 436, 472.00, '花王', '中国', '花王官方旗舰店', 31464, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '繁育护理节 满399减60', 1);
INSERT INTO `spxx` VALUES (1086, '宠物产后护理带', 'stroller', 'L码 / 68片', '繁育护理', 374.00, 45, 15905, 2835, 455, 524.00, '比瑞吉', '中国', '比瑞吉官方旗舰店', 31810, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '繁育护理节 满399减60', 1);
INSERT INTO `spxx` VALUES (1087, '宠物托腹带 护腰', 'pump', '80码 / 纯棉', '繁育护理', 411.00, 98, 16078, 2866, 474, 575.00, '好孩子', '中国', '好孩子官方旗舰店', 32156, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '繁育护理节 满399减60', 1);
INSERT INTO `spxx` VALUES (1088, '宠物电动吸乳器 单边静音', 'babycare', '60粒 / 桶装', '繁育护理', 48.00, 151, 16251, 2897, 493, 67.00, '全棉时代', '中国', '全棉时代官方旗舰店', 32502, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '繁育护理节 满399减60', 1);
INSERT INTO `spxx` VALUES (1089, '宠物营养零食礼盒 30包', 'bottle', '50g / 支', '繁育护理', 85.00, 204, 16424, 2928, 512, 119.00, '麦顿', '中国', '麦顿官方旗舰店', 32848, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '繁育护理节 满399减60', 1);
INSERT INTO `spxx` VALUES (1090, '宠物产后护理巾 组合装', 'wipes', '120ml / 瓶', '繁育护理', 122.00, 257, 16597, 2959, 531, 171.00, '好奇', '中国', '好奇官方旗舰店', 33194, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '繁育护理节 满399减60', 1);
INSERT INTO `spxx` VALUES (1091, '宠物奶嘴 SS号 2只装', 'onesie', '标准装', '喂养用品', 159.00, 310, 16770, 2990, 550, 223.00, '好奇', '中国', '好奇官方旗舰店', 33540, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1092, '宠物吸管杯 300ml', 'blocks', 'L码 / 68片', '喂养用品', 196.00, 363, 16943, 3021, 569, 274.00, '贝亲', '中国', '贝亲官方旗舰店', 33886, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1093, '宠物碗勺套装 注水保温', 'cream', '80码 / 纯棉', '喂养用品', 233.00, 416, 17116, 3052, 588, 326.00, '花王', '中国', '花王官方旗舰店', 34232, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1094, '宠物温奶器 智能恒温', 'stroller', '60粒 / 桶装', '喂养用品', 270.00, 469, 17289, 3083, 607, 378.00, '比瑞吉', '中国', '比瑞吉官方旗舰店', 34578, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1095, '宠物餐具消毒锅 蒸汽款', 'pump', '50g / 支', '喂养用品', 307.00, 522, 17462, 3114, 626, 430.00, '好孩子', '中国', '好孩子官方旗舰店', 34924, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1096, '宠物食物研磨碗 手动套装', 'babycare', '120ml / 瓶', '喂养用品', 344.00, 575, 17635, 3145, 45, 482.00, '全棉时代', '中国', '全棉时代官方旗舰店', 35270, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1097, '宠物恒温调奶器 1.3L', 'bottle', '标准装', '喂养用品', 381.00, 628, 17808, 3176, 64, 533.00, '麦顿', '中国', '麦顿官方旗舰店', 35616, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1098, '宠物硅胶围兜 2只装', 'wipes', 'L码 / 68片', '喂养用品', 418.00, 681, 17981, 207, 83, 585.00, '好奇', '中国', '好奇官方旗舰店', 35962, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1099, '宠物餐具刷 尼龙+海绵组合', 'onesie', '80码 / 纯棉', '喂养用品', 55.00, 734, 18154, 238, 102, 77.00, '好奇', '中国', '好奇官方旗舰店', 36308, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1100, '宠物食物料理机 蒸搅一体', 'blocks', '60粒 / 桶装', '喂养用品', 92.00, 787, 18327, 269, 121, 129.00, '贝亲', '中国', '贝亲官方旗舰店', 36654, 4.8, '幼宠', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);

-- ----------------------------
-- Table structure for sqdt
-- ----------------------------
DROP TABLE IF EXISTS `sqdt`;
CREATE TABLE `sqdt`  (
  `dtbh` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `yh` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `dtbt` varchar(140) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `tp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `nr` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `dz` int NULL DEFAULT 0,
  `pl` int NULL DEFAULT 0,
  `fbsj` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `zt` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '已发布',
  `gxsj` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`dtbh`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sqdt
-- ----------------------------
INSERT INTO `sqdt` VALUES ('DT-26001', '小满成长日记', '今天带小满去公园看落叶啦 🍂', '📸', '公园里捡了好多落叶，小满玩得不肯回家～', 32, 6, '2026-11-25 13:02', '已发布', '2026-11-25 16:30:57');
INSERT INTO `sqdt` VALUES ('DT-26002', '果果宠物主人', '果果今天自己吃完了一整个苹果！', '🍎', '虽然是切成小块吃的，但自己拿着吃完很棒。', 56, 9, '2026-11-25 10:20', '已发布', '2026-11-25 16:30:57');
INSERT INTO `sqdt` VALUES ('DT-26003', '朵朵妈妈', '新入手的食物料理机到了，周末做米糊试试', '🌱', '颜值很高，等周末试机再来反馈使用感。', 24, 4, '2026-11-24 20:15', '待审核', '2026-11-25 16:30:57');
INSERT INTO `sqdt` VALUES ('DT-26004', '乐乐的衣柜', '洗完澡香香软软的小可爱～', '🛁', '每次洗完澡都要抱着蹭一蹭，太治愈了。', 78, 11, '2026-11-24 19:30', '已发布', '2026-11-25 16:30:57');

-- ----------------------------
-- Table structure for sqkfzsk
-- ----------------------------
DROP TABLE IF EXISTS `sqkfzsk`;
CREATE TABLE `sqkfzsk`  (
  `kfid` int NOT NULL COMMENT '知识编号',
  `wtlb` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '问题类别',
  `wt` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '问题标题',
  `hd` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '回答内容',
  `gjc` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '关键词',
  `zt` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '启用' COMMENT '状态',
  `gxsj` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新时间',
  `whr` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '维护人',
  PRIMARY KEY (`kfid`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '售前客服知识库' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sqkfzsk
-- ----------------------------
INSERT INTO `sqkfzsk` VALUES (9101, '优惠活动', '平台券和店铺券可以一起用吗？', '可以。平台券与店铺券可叠加，同一笔结算最多使用 1 张平台券 + 1 张店铺券；特价与秒杀商品不参与叠加，优惠顺序为店铺券 → 平台券，最终以下单页明细为准。', '平台券叠加规则,店铺券使用上限,特价商品叠加限制', '启用', '2026-11-30 16:05', '运营-李婷');
INSERT INTO `sqkfzsk` VALUES (9102, '优惠活动', '新人礼包领取后有效期多久？', '新人礼包自领取之日起 7 天内有效，可在「我的-卡券」查看剩余时间。过期自动作废且不支持延期；首单专享券仅限未下单的新账号使用，下单前请确认券面门槛。', '新人礼包有效期,礼包领取入口,首单专享券门槛', '启用', '2026-11-30 16:08', '运营-李婷');
INSERT INTO `sqkfzsk` VALUES (9103, '优惠活动', '会员日和平台券能同时享受吗？', '可以同时享受。会员日折扣与平台券同享，但同一订单限用 1 张平台券，会员日专属券不与店铺券叠加。优惠计算顺序为会员日价 → 店铺券 → 平台券，最终以下单页为准。', '会员日叠加说明,门槛券使用说明,优惠计算顺序', '启用', '2026-11-30 16:11', '运营-李婷');
INSERT INTO `sqkfzsk` VALUES (9104, '商品咨询', '0到12个月门票阶段怎么对照？', '0-6 个月选 1 段，6-12 个月选 幼宠阶段，12-36 个月选 幼犬阶段。转段可用 7-10 天混合过渡，按罐身标注的克数与水温冲调；早产或特殊体质请先咨询客服。', '门票阶段对照,转段过渡天数,冲调比例说明', '启用', '2026-11-30 16:14', '旅行顾问-陈晨');
INSERT INTO `sqkfzsk` VALUES (9105, '商品咨询', '酒店住宿按体重怎么对照尺码？', '按体重对照：NB≤5kg、S 码 3-8kg、M 码 6-11kg、L 码 9-14kg、XL 码 12-17kg。出现腿围勒痕或频繁侧漏可升一码，建议先买试用装试穿再囤货。', '酒店住宿体重尺码表,精品民宿换码时机,试用装试穿', '启用', '2026-11-30 16:17', '旅行顾问-陈晨');
INSERT INTO `sqkfzsk` VALUES (9106, '商品咨询', '保温杯材质怎么区分？', '玻璃耐高温易清洗，适合居家；PPSU 轻便耐摔，适合外出；硅胶柔软防摔，适合旅客自主抓握。均可蒸汽消毒，PPSU 不建议长时间高温水煮，按说明书使用。', '保温杯材质说明,PPSU与玻璃区别,消毒方式说明', '启用', '2026-11-30 16:20', '旅行顾问-陈晨');
INSERT INTO `sqkfzsk` VALUES (9107, '商品咨询', '美食泥开封后能放多久？', '未开封可常温避光保存至保质期；开封后需冷藏并在 24 小时内吃完，取用请用干净餐具。出现胀袋、异味或变色立即停用，具体以包装标注的储存说明为准。', '美食泥开封保存,冷藏时长提醒,变质判断要点', '启用', '2026-11-30 16:23', '旅行顾问-陈晨');
INSERT INTO `sqkfzsk` VALUES (9108, '商品资质', '如何查验门票正品授权？', '平台门票均来自品牌方或一级授权经销商，可在商品详情查看品牌授权书与检验检疫证明，并扫描罐身溯源码核验。支持专柜验货，经核实为假货按假一赔十处理。', '品牌授权溯源,检验检疫证明,假一赔十说明', '启用', '2026-11-30 16:26', '采购-赵磊');
INSERT INTO `sqkfzsk` VALUES (9109, '商品资质', '进口酒店住宿有中文标签吗？', '正规进口酒店住宿均有中文标签，标注原产国、进口商与备案编号，可在商品详情查看报关单和检验检疫证明。收到货后也可扫描包装二维码核验真伪与批次。', '进口中文标签,备案编号查询,报关单展示', '启用', '2026-11-30 16:29', '采购-赵磊');
INSERT INTO `sqkfzsk` VALUES (9110, '账户会员', '会员积分如何累计与使用？', '实付 1 元累计 1 积分，评价晒单额外 +20 分。可在「我的-积分商城」兑换好物，或按 100 积分=1 元抵扣现金。积分自获得起 24 个月有效，过期自动清零。', '积分累计规则,积分商城兑换,积分抵扣比例', '启用', '2026-11-30 16:32', '运营-李婷');
INSERT INTO `sqkfzsk` VALUES (9111, '账户会员', '会员等级有哪些权益？', '会员分普通、银卡、金卡、黑卡四级，按近 12 个月实付金额升级。高等级享生日礼、专属券包、积分加速与优先客服，具体权益和保级规则见「我的-会员中心」。', '会员等级权益,升级条件说明,生日礼领取', '启用', '2026-11-30 16:35', '运营-李婷');
INSERT INTO `sqkfzsk` VALUES (9112, '账户会员', '积分过期了还能补回吗？', '积分有效期为 24 个月，到期自动清零且不支持补回。若因系统异常导致积分未入账或丢失，可提供账号与时间截图，客服核实后 3 个工作日内补登。', '积分有效期说明,过期积分规则,补登申请入口', '启用', '2026-11-30 16:38', '运营-李婷');
INSERT INTO `sqkfzsk` VALUES (9113, '库存发货', '现在下单多久能发货？', '常规现货 48 小时内出库，预售商品按详情页标注时间发出，大促期间可能顺延 1-2 天。出库后物流信息约 2-6 小时更新，可在订单详情查看承运单号。', '常规备货时效,出库时间说明,预售发货周期', '启用', '2026-11-30 16:41', '客服-王敏');
INSERT INTO `sqkfzsk` VALUES (9114, '支付方式', '支持哪些支付方式？花呗能分期吗？', '支持微信、支付宝、云闪付及礼品卡余额抵扣；部分商品支持花呗分期 3/6/12 期，费率以下单页展示为准。暂不支持两张银行卡组合结算，支付问题可联系在线客服。', '结算方式列表,花呗分期说明,组合结算限制', '启用', '2026-11-30 16:44', '客服-王敏');
INSERT INTO `sqkfzsk` VALUES (9115, '支付方式', '礼品卡余额可以直接抵扣吗？', '可以。礼品卡余额可与微信、支付宝组合支付，结算时优先抵扣卡内余额，不找零、不兑现。部分特价和秒杀商品不支持抵扣，具体以结算页可用余额为准。', '礼品卡使用范围,余额抵扣顺序,不可叠加说明', '启用', '2026-11-30 16:47', '客服-王敏');
INSERT INTO `sqkfzsk` VALUES (9116, '发票服务', '电子普通发票怎么开？', '下单时在结算页填写发票抬头，或收货后在「我的-订单详情」点击申请开票。电子普票一般 24 小时内开具并发送至预留邮箱，也可在订单页随时下载。', '电子普票申请,抬头填写入口,开具邮箱送达', '启用', '2026-11-30 16:50', '财务-孙倩');
INSERT INTO `sqkfzsk` VALUES (9117, '发票服务', '增值税专用发票需要什么资料？', '需提供公司名称、纳税人识别号、注册地址与电话、开户行及账号。资料齐全后 3-5 个工作日开具，纸质专票邮寄到付，电子专票发送至预留邮箱。', '增值税专票资料,税号资质提交,专票开具周期', '启用', '2026-11-30 16:53', '财务-孙倩');
INSERT INTO `sqkfzsk` VALUES (9118, '发票服务', '发票可以开明细或补开吗？', '支持按订单商品开具明细，也可合并为「旅行产品」等类目，申请时备注即可。电子发票可在订单详情重新下载，纸质专票遗失需提交情况说明，核实后 5 个工作日内补开。', '发票明细开具,商品名称规范,发票补开流程', '启用', '2026-11-30 16:56', '财务-孙倩');
INSERT INTO `sqkfzsk` VALUES (9119, '退换政策', '七天无理由退换需要满足什么条件？', '商品需未拆封、不影响二次销售，并在签收后 7 天内提交申请，往返运费规则以商品页标注为准。门票、美食等特殊品类拆封后不支持，质量问题不受七天限制。确认政策后可放心下单。', '七天无理由条件,未拆封可退换,特殊品类限制', '启用', '2026-11-30 16:59', '客服-王敏');

-- ----------------------------
-- Table structure for sqtzt
-- ----------------------------
DROP TABLE IF EXISTS `sqtzt`;
CREATE TABLE `sqtzt`  (
  `tzbh` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `tzbt` varchar(140) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `sq` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `zz` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `tb` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `nr` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `dz` int NULL DEFAULT 0,
  `pl` int NULL DEFAULT 0,
  `fbsj` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `zt` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '已发布',
  `gxsj` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`tzbh`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sqtzt
-- ----------------------------
INSERT INTO `sqtzt` VALUES ('TZ-26001', '毛孩子半夜总醒？试试这 4 个安抚小方法 🌙', '养宠交流', '果果宠物主人', '💬', '调整睡前流程 + 白噪音，亲测有效。关键是固定入睡时间，夜醒后不要立刻抱起来。', 89, 57, '2026-11-24 21:10', '已发布', '2026-11-25 16:30:56');
INSERT INTO `sqtzt` VALUES ('TZ-26002', '今天毛孩子第一次自己拿勺子吃饭啦！', '成长记录', '小满成长日记', '🥄', '虽然弄得到处都是，但超感动～记录一下这个瞬间。', 156, 29, '2026-11-24 18:35', '已发布', '2026-11-25 16:30:56');
INSERT INTO `sqtzt` VALUES ('TZ-26003', '秋冬干燥，毛孩子润肤乳你们都用哪款？', '好物测评', '朵朵妈妈', '🧼', '求推荐不油腻、敏感肌可用的，最好成分表简单一点。', 63, 112, '2026-11-23 09:42', '已发布', '2026-11-25 16:30:56');
INSERT INTO `sqtzt` VALUES ('TZ-26004', '带毛孩子出行必备清单，短途自驾不手忙脚乱', '养宠交流', '乐乐的衣柜', '🚗', '整理了一份实用好物清单：车载安全座椅、遮阳帘、保温杯、备用衣物、零食和垃圾袋。', 118, 41, '2026-11-22 13:08', '待审核', '2026-11-25 16:30:56');

-- ----------------------------
-- Table structure for sqwz
-- ----------------------------
DROP TABLE IF EXISTS `sqwz`;
CREATE TABLE `sqwz`  (
  `wzbh` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `wzbt` varchar(140) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `zz` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `fl` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `fm` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `zy` varchar(240) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `zw` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `ll` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `dz` int NULL DEFAULT 0,
  `pl` int NULL DEFAULT 0,
  `fbsj` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `zt` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '已发布',
  `gxsj` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`wzbh`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sqwz
-- ----------------------------
INSERT INTO `sqwz` VALUES ('WZ-26001', '1 岁毛孩子营养餐怎么安排？营养师的三餐两点示范', '萌宠养宠研究院', '营养餐营养', '🥣', '按毛孩子年龄拆解营养餐搭配，补铁 + 锻炼咀嚼，附一周食谱参考。', '1 岁毛孩子的营养餐应从每日 3 餐逐步过渡到三餐两点。早餐可安排强化铁营养米糊配蛋黄，午餐加入肉泥与深色蔬菜，晚餐以软饭和鱼泥为主；上午、下午各加一次水果或酸奶。食材从单一到多样，每次新增一种观察 2-3 天。', '2.3万', 328, 46, '2026-11-22 10:30', '已发布', '2026-11-30 11:59:38');
INSERT INTO `sqwz` VALUES ('WZ-26002', '换季皮肤敏感反复怎么办？兽医整理的护理避坑清单', '宠物兽医在线', '健康护理', '🧴', '保湿、水温、衣物材质的关键细节，出现渗液发热要及时咨询兽医。', '皮肤敏感护理的核心是保湿与避免刺激。洗澡水温控制在 37℃ 左右，时间不超过 10 分钟，洗后 3 分钟内厚涂保湿霜；衣物选纯棉、避免羊毛化纤。若出现渗液、结痂或发热，应及时咨询兽医，不要自行使用激素药膏。', '1.8万', 412, 78, '2026-11-21 15:12', '已发布', '2026-11-30 11:59:38');
INSERT INTO `sqwz` VALUES ('WZ-26003', '冲泡宠物奶粉的 5 个常见误区，很多主人都踩过', '宠物营养师小林', '喂养指导', '🍼', '水温、顺序、摇奶手法，每一步都影响营养吸收。', '常见误区包括：先加粉后加水、用沸水冲泡、上下剧烈摇晃、私自增加浓度、剩奶反复加热。正确做法是先加水至刻度，按说明加入平勺宠物奶粉，水平搓揉混匀，冲好后 1 小时内饮用完。', '9,860', 206, 32, '2026-11-20 09:05', '已发布', '2026-11-30 11:59:38');
INSERT INTO `sqwz` VALUES ('WZ-26004', '毛孩子睡眠时间表：不同年龄该怎么安排小睡', '睡眠咨询师安安', '睡眠作息', '😴', '从幼宠到 2 岁，逐步建立规律作息的科学建议。', '幼宠每天睡眠 14-17 小时，3-6 个月约 12-15 小时并逐渐形成 3 次小睡，6-12 个月合并为 2 次小睡，1-2 岁多数毛孩子午睡 1 次。固定睡前流程比单纯延后入睡时间更有效。', '1.2万', 175, 29, '2026-11-19 20:40', '已发布', '2026-11-30 11:59:38');
INSERT INTO `sqwz` VALUES ('WZ-26005', '出牙期护理指南：牙胶怎么选、怎么用的安心', '宠物兽医在线', '健康护理', '🦷', '区分冷热牙胶材质，配合按摩缓解不适。', '出牙期可使用硅胶牙胶，冷藏而非冷冻后给毛孩子啃咬；不可用含液体或可脱落小零件的牙胶。每天用干净纱布按摩牙龈 2-3 次，能缓解不适并提前适应刷牙。', '7,540', 98, 14, '2026-11-24 11:20', '待审核', '2026-11-30 11:59:38');
INSERT INTO `sqwz` VALUES ('WZ-2617447', '1 岁毛孩子营养餐怎么安排？营养师的三餐两点示范', '萌宠养宠研究院', '营养餐营养', '🥣', '按毛孩子年龄拆解营养餐搭配，补铁 + 锻炼咀嚼，附一周食谱参考。', '1 岁毛孩子的营养餐应从每日 3 餐逐步过渡到三餐两点。早餐可安排强化铁营养米糊配蛋黄，午餐加入肉泥与深色蔬菜，晚餐以软饭和鱼泥为主；上午、下午各加一次水果或酸奶。食材从单一到多样，每次新增一种观察 2-3 天。', '2.3万', 328, 46, '2026-11-22 10:30', '已发布', '2026-11-30 11:59:38');
INSERT INTO `sqwz` VALUES ('WZ-2626061', '换季皮肤敏感反复怎么办？兽医整理的护理避坑清单', '宠物兽医在线', '健康护理', '🧴', '保湿、水温、衣物材质的关键细节，出现渗液发热要及时咨询兽医。', '皮肤敏感护理的核心是保湿与避免刺激。洗澡水温控制在 37℃ 左右，时间不超过 10 分钟，洗后 3 分钟内厚涂保湿霜；衣物选纯棉、避免羊毛化纤。若出现渗液、结痂或发热，应及时咨询兽医，不要自行使用激素药膏。', '1.8万', 412, 78, '2026-11-21 15:12', '已发布', '2026-11-30 11:59:38');
INSERT INTO `sqwz` VALUES ('WZ-2671084', '冲泡宠物奶粉的 5 个常见误区，很多主人都踩过', '宠物营养师小林', '喂养指导', '🍼', '水温、顺序、摇奶手法，每一步都影响营养吸收。', '常见误区包括：先加粉后加水、用沸水冲泡、上下剧烈摇晃、私自增加浓度、剩奶反复加热。正确做法是先加水至刻度，按说明加入平勺宠物奶粉，水平搓揉混匀，冲好后 1 小时内饮用完。', '9,860', 206, 32, '2026-11-20 09:05', '已发布', '2026-11-30 11:59:38');
INSERT INTO `sqwz` VALUES ('WZ-2689046', '毛孩子睡眠时间表：不同年龄该怎么安排小睡', '睡眠咨询师安安', '睡眠作息', '😴', '从幼宠到 2 岁，逐步建立规律作息的科学建议。', '幼宠每天睡眠 14-17 小时，3-6 个月约 12-15 小时并逐渐形成 3 次小睡，6-12 个月合并为 2 次小睡，1-2 岁多数毛孩子午睡 1 次。固定睡前流程比单纯延后入睡时间更有效。', '1.2万', 175, 29, '2026-11-19 20:40', '已发布', '2026-11-30 11:59:38');

-- ----------------------------
-- Table structure for sqzc
-- ----------------------------
DROP TABLE IF EXISTS `sqzc`;
CREATE TABLE `sqzc`  (
  `zcbh` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `zcbt` varchar(140) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `zz` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `bdsp` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `jg` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `fm` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `zy` varchar(240) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `nr` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `dz` int NULL DEFAULT 0,
  `pl` int NULL DEFAULT 0,
  `fbsj` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `zt` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '已发布',
  `gxsj` datetime NULL DEFAULT NULL,
  `fl` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  PRIMARY KEY (`zcbh`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sqzc
-- ----------------------------
INSERT INTO `sqzc` VALUES ('ZC-26001', '空瓶 3 罐才敢说：麦顿值不值得买', '朵朵妈妈', '麦顿 幼犬阶段 2kg', '¥268', '🍼', '奶源、配方到毛孩子接受度，6 个月真实喂养体验。', '从奶源看是北纬 47° 黄金奶源带，配方主打 OPO 结构脂和宠物营养粉。我家毛孩子从 6 个月开始喝，接受度不错，便便性状稳定。缺点是罐体较大，外出携带不太方便。', 126, 18, '2026-11-23 14:22', '已发布', '2026-11-25 16:30:56', '主粮零食');
INSERT INTO `sqzc` VALUES ('ZC-26002', 'L 码宠物尿垫横评：吸收力、透气性、性价比一次讲清', '乐乐的衣柜', '好奇一级帮 L 码', '¥99', '🩲', '同晚同量测试 5 款热门款，附单片价格与漏尿记录。', '测试条件是每晚 22:00 至次日 7:00，统一更换时间。吸收力看表面干爽度，透气性看背部是否有闷红。综合单片价格与漏尿次数，好奇一级帮表现较均衡。', 204, 36, '2026-11-22 16:48', '已发布', '2026-11-25 16:30:56', '洗护用品');
INSERT INTO `sqzc` VALUES ('ZC-26003', '安抚玩偶怎么挑？COMMON TU 与澳贝实测对比', '小满成长日记', 'COMMON TU 安抚玩偶', '¥129', '🧸', '从材质安全、可拆洗、缝线牢固度三个维度测评。', '两款都是短绒面料，COMMON TU 的缝线更密，洗后没有掉毛；澳贝造型更可爱但不可拆洗。建议优先选可机洗、无硬塑料配件的款式。', 88, 12, '2026-11-21 19:30', '已发布', '2026-11-25 16:30:56', '玩具训练绘本');
INSERT INTO `sqzc` VALUES ('ZC-26004', '营养餐工具避坑：这 6 件买回来真的吃灰了', '果果宠物主人', '营养餐工具套装', '¥68', '🥄', '食物料理机、研磨碗、吸盘碗……哪些值得买、哪些没必要。', '真正高频使用的是营养餐剪、硅胶勺和吸盘碗；研磨碗用两次就闲置，食物料理机清洗麻烦。建议先买基础三件套，等毛孩子年龄增长再补。', 167, 25, '2026-11-24 08:15', '待审核', '2026-11-25 16:30:56', '营养餐工具');

-- ----------------------------
-- Table structure for sqzq
-- ----------------------------
DROP TABLE IF EXISTS `sqzq`;
CREATE TABLE `sqzq`  (
  `qzbh` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `qzmc` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `qz` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `fl` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `tb` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `jj` varchar(240) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `cy` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `tzs` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `cjsj` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `zt` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '已发布',
  `gxsj` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`qzbh`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sqzq
-- ----------------------------
INSERT INTO `sqzq` VALUES ('QZ-26001', '养宠交流', '朵朵妈妈', '养宠经验', '👶', '12.8 万宠物主人 · 每日 3,200 条讨论', '12.8万', '3.2万', '2025-03-12', '已发布', '2026-11-25 16:30:56');
INSERT INTO `sqzq` VALUES ('QZ-26002', '营养餐食谱', '营养餐小林', '营养餐营养', '🥣', '6.4 万成员 · 每天一道喂养分享', '6.4万', '1.8万', '2025-04-06', '已发布', '2026-11-25 16:30:56');
INSERT INTO `sqzq` VALUES ('QZ-26003', '好物测评', '乐乐的衣柜', '用品测评', '🧸', '4.9 万成员 · 真实空瓶实测', '4.9万', '9,860', '2025-05-18', '已发布', '2026-11-25 16:30:56');
INSERT INTO `sqzq` VALUES ('QZ-26004', '成长记录', '小满成长日记', '成长记录', '📸', '3.2 万成员 · 记录毛孩子每个第一次', '3.2万', '7,420', '2025-06-02', '已发布', '2026-11-25 16:30:56');
INSERT INTO `sqzq` VALUES ('QZ-26005', '孕妈茶馆', '朵朵妈妈', '孕期交流', '🤰', '2.7 万成员 · 孕期困惑一起聊', '2.7万', '6,130', '2025-07-21', '已发布', '2026-11-25 16:30:56');
INSERT INTO `sqzq` VALUES ('QZ-26006', '二手闲置', '果果宠物主人', '闲置交易', '🎁', '1.9 万成员 · 宠物好物转闲置', '1.9万', '4,560', '2025-08-09', '已发布', '2026-11-25 16:30:56');

-- ----------------------------
-- Table structure for szkfzsk
-- ----------------------------
DROP TABLE IF EXISTS `szkfzsk`;
CREATE TABLE `szkfzsk`  (
  `kfid` int NOT NULL COMMENT '知识编号',
  `wtlb` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '问题类别',
  `wt` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '问题标题',
  `hd` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '回答内容',
  `gjc` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '关键词',
  `zt` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '启用' COMMENT '状态',
  `gxsj` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新时间',
  `whr` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '维护人',
  PRIMARY KEY (`kfid`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '售中客服知识库' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of szkfzsk
-- ----------------------------
INSERT INTO `szkfzsk` VALUES (9201, '物流配送', '已下单后多久出库？怎么查看发货进度？', '现货订单一般 48 小时内出库，预售按页面标注时间。出库后可在「我的-订单详情」查看承运公司与物流单号，物流信息通常 2-6 小时内更新，超时未更新可联系客服催件。', '出库时效说明,承运单号查询,物流更新周期', '启用', '2026-11-30 17:05', '客服-王敏');
INSERT INTO `szkfzsk` VALUES (9202, '物流配送', '下单后地址填错了还能改吗？', '未出库前可在订单详情点击「修改地址」自助修改；已出库需联系客服协助向承运商申请拦截改派，可能产生改址费用。无法改派时建议拒收后重新下单，款项按退款流程处理。', '未出库改址,拦截改派说明,改址费用说明', '启用', '2026-11-30 17:09', '客服-王敏');
INSERT INTO `szkfzsk` VALUES (9203, '订单服务', '可以修改订单备注吗？', '未出库前可在订单详情补充或修改备注，仓库会尽量按备注拣货；已出库后备注无法同步到仓库。涉及地址、发票、商品规格的变更，请直接联系在线客服处理。', '订单备注修改,未出库补充说明,仓库拣货备注', '启用', '2026-11-30 17:13', '客服-王敏');
INSERT INTO `szkfzsk` VALUES (9204, '物流配送', '可以指定快递公司吗？', '默认由顺丰、京东随机发货，暂不支持指定快递。可在订单备注填写承运偏好，仓库会尽量满足；大件商品与偏远地区以实际可承运的物流为准，感谢理解。', '指定承运说明,快递偏好备注,不可指定情形', '启用', '2026-11-30 17:17', '客服-王敏');
INSERT INTO `szkfzsk` VALUES (9205, '物流配送', '物流长时间不更新怎么办？', '物流超过 48 小时未更新，可在订单详情点击「联系客服」发起承运方催件，我们会同步核实中转记录。确认丢件后按补发流程处理，新单号会更新到订单详情。', '物流停滞排查,承运方催件,丢件补发流程', '启用', '2026-11-30 17:21', '客服-王敏');
INSERT INTO `szkfzsk` VALUES (9206, '物流配送', '怎么催发货？', '可在「我的-订单详情」点击「催发货」，系统会向仓库推送加急提醒；也可联系在线客服登记。常规订单 48 小时内出库，大促期间顺延 1-2 天，超时我们会主动跟进。', '催发货入口,加急提醒说明,大促顺延周期', '启用', '2026-11-30 17:25', '客服-王敏');
INSERT INTO `szkfzsk` VALUES (9207, '物流配送', '包裹一直显示待揽收正常吗？', '待揽收表示仓库已打包、等待快递揽件，通常 24 小时内更新为已揽收；大促或偏远地区可能延长至 48 小时。超过 48 小时仍未更新，请联系客服核实出库记录。', '待揽收状态说明,揽件更新时效,超时核实入口', '启用', '2026-11-30 17:29', '客服-王敏');
INSERT INTO `szkfzsk` VALUES (9208, '支付问题', '扣款成功但订单未生成怎么办？', '属于支付掉单，款项通常 1-3 个工作日原路退回。请勿重复下单，保留支付凭证截图联系在线客服，核实后 48 小时内加急处理，也可在「我的-支付记录」查看进度。', '支付掉单处理,重复扣款核实,原路退回周期', '启用', '2026-11-30 17:33', '财务-孙倩');
INSERT INTO `szkfzsk` VALUES (9209, '支付问题', '支付失败但钱被扣了怎么办？', '多为银行或支付渠道延迟，款项一般 1-3 个工作日原路退回。请勿重复支付，保留扣款凭证联系客服核对流水，我们会向渠道提交查询并在 48 小时内回复。', '扣款失败处理,单号核对方式,原路退回周期', '启用', '2026-11-30 17:37', '财务-孙倩');
INSERT INTO `szkfzsk` VALUES (9210, '订单服务', '订单状态在哪里查看？分别代表什么？', '在「我的-我的订单」可按状态筛选。待付款为未支付，待发货为已付款待出库，待收货为已出库在途，已完成为已签收，售后中为正在处理退换或退款。', '订单状态说明,状态筛选入口,订单流转节点', '启用', '2026-11-30 17:41', '客服-王敏');

-- ----------------------------
-- Table structure for yezsk
-- ----------------------------
DROP TABLE IF EXISTS `yezsk`;
CREATE TABLE `yezsk`  (
  `zsbh` varchar(24) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `bdjd` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `jdbm` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `syny` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `ztfl` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `bzq` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `bzda` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `gjc` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `zt` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '启用',
  `gxrq` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `whr` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '',
  `gxsj` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`zsbh`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of yezsk
-- ----------------------------
INSERT INTO `yezsk` VALUES ('YP-1001', '幼宠期', 'newborn', '0-28天', '喂养', '幼宠期毛孩子喂养怎么做才合适？', '幼宠期毛孩子「喂养」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，喂养，0-28天', '停用', '2026-11-02', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1002', '幼宠期', 'newborn', '0-28天', '喂养', '幼宠期毛孩子喂养需要注意什么？', '幼宠期阶段做「喂养」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，喂养，0-28天', '启用', '2026-11-03', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1003', '幼宠期', 'newborn', '0-28天', '喂养', '幼宠期毛孩子喂养常见问题有哪些？', '幼宠期毛孩子「喂养」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，喂养，0-28天', '启用', '2026-11-04', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1004', '幼宠期', 'newborn', '0-28天', '拍背安抚', '幼宠期毛孩子拍背安抚怎么做才合适？', '幼宠期毛孩子「拍背安抚」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，拍背安抚，0-28天', '启用', '2026-11-05', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1005', '幼宠期', 'newborn', '0-28天', '拍背安抚', '幼宠期毛孩子拍背安抚需要注意什么？', '幼宠期阶段做「拍背安抚」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，拍背安抚，0-28天', '启用', '2026-11-06', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1006', '幼宠期', 'newborn', '0-28天', '拍背安抚', '幼宠期毛孩子拍背安抚常见问题有哪些？', '幼宠期毛孩子「拍背安抚」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，拍背安抚，0-28天', '启用', '2026-11-07', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1007', '幼宠期', 'newborn', '0-28天', '睡眠', '幼宠期毛孩子睡眠怎么做才合适？', '幼宠期毛孩子「睡眠」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，睡眠，0-28天', '启用', '2026-11-08', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1008', '幼宠期', 'newborn', '0-28天', '睡眠', '幼宠期毛孩子睡眠需要注意什么？', '幼宠期阶段做「睡眠」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，睡眠，0-28天', '启用', '2026-11-09', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1009', '幼宠期', 'newborn', '0-28天', '睡眠', '幼宠期毛孩子睡眠常见问题有哪些？', '幼宠期毛孩子「睡眠」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，睡眠，0-28天', '启用', '2026-11-10', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1010', '幼宠期', 'newborn', '0-28天', '脐带护理', '幼宠期毛孩子脐带护理怎么做才合适？', '幼宠期毛孩子「脐带护理」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，脐带护理，0-28天', '启用', '2026-11-11', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1011', '幼宠期', 'newborn', '0-28天', '脐带护理', '幼宠期毛孩子脐带护理需要注意什么？', '幼宠期阶段做「脐带护理」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，脐带护理，0-28天', '启用', '2026-11-12', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1012', '幼宠期', 'newborn', '0-28天', '脐带护理', '幼宠期毛孩子脐带护理常见问题有哪些？', '幼宠期毛孩子「脐带护理」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，脐带护理，0-28天', '启用', '2026-11-13', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1013', '幼宠期', 'newborn', '0-28天', '洗澡', '幼宠期毛孩子洗澡怎么做才合适？', '幼宠期毛孩子「洗澡」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，洗澡，0-28天', '启用', '2026-11-14', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1014', '幼宠期', 'newborn', '0-28天', '洗澡', '幼宠期毛孩子洗澡需要注意什么？', '幼宠期阶段做「洗澡」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，洗澡，0-28天', '启用', '2026-11-15', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1015', '幼宠期', 'newborn', '0-28天', '洗澡', '幼宠期毛孩子洗澡常见问题有哪些？', '幼宠期毛孩子「洗澡」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，洗澡，0-28天', '启用', '2026-11-16', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1016', '幼宠期', 'newborn', '0-28天', '换尿垫', '幼宠期毛孩子换尿垫怎么做才合适？', '幼宠期毛孩子「换尿垫」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，换尿垫，0-28天', '启用', '2026-11-17', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1017', '幼宠期', 'newborn', '0-28天', '换尿垫', '幼宠期毛孩子换尿垫需要注意什么？', '幼宠期阶段做「换尿垫」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，换尿垫，0-28天', '启用', '2026-11-18', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1018', '幼宠期', 'newborn', '0-28天', '换尿垫', '幼宠期毛孩子换尿垫常见问题有哪些？', '幼宠期毛孩子「换尿垫」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，换尿垫，0-28天', '停用', '2026-11-19', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1019', '幼宠期', 'newborn', '0-28天', '黄疸', '幼宠期毛孩子黄疸怎么做才合适？', '幼宠期毛孩子「黄疸」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，黄疸，0-28天', '启用', '2026-11-20', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1020', '幼宠期', 'newborn', '0-28天', '黄疸', '幼宠期毛孩子黄疸需要注意什么？', '幼宠期阶段做「黄疸」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，黄疸，0-28天', '启用', '2026-11-21', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1021', '幼宠期', 'newborn', '0-28天', '黄疸', '幼宠期毛孩子黄疸常见问题有哪些？', '幼宠期毛孩子「黄疸」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，黄疸，0-28天', '启用', '2026-11-22', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1022', '幼宠期', 'newborn', '0-28天', '体温', '幼宠期毛孩子体温怎么做才合适？', '幼宠期毛孩子「体温」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，体温，0-28天', '启用', '2026-11-23', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1023', '幼宠期', 'newborn', '0-28天', '体温', '幼宠期毛孩子体温需要注意什么？', '幼宠期阶段做「体温」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，体温，0-28天', '启用', '2026-11-24', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1024', '幼宠期', 'newborn', '0-28天', '体温', '幼宠期毛孩子体温常见问题有哪些？', '幼宠期毛孩子「体温」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，体温，0-28天', '启用', '2026-11-25', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1025', '幼宠期', 'newborn', '0-28天', '安抚', '幼宠期毛孩子安抚怎么做才合适？', '幼宠期毛孩子「安抚」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，安抚，0-28天', '启用', '2026-11-01', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1026', '幼宠期', 'newborn', '0-28天', '安抚', '幼宠期毛孩子安抚需要注意什么？', '幼宠期阶段做「安抚」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，安抚，0-28天', '启用', '2026-11-02', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1027', '幼宠期', 'newborn', '0-28天', '安抚', '幼宠期毛孩子安抚常见问题有哪些？', '幼宠期毛孩子「安抚」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，安抚，0-28天', '启用', '2026-11-03', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1028', '幼宠期', 'newborn', '0-28天', '哺乳', '幼宠期毛孩子哺乳怎么做才合适？', '幼宠期毛孩子「哺乳」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，哺乳，0-28天', '启用', '2026-11-04', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1029', '幼宠期', 'newborn', '0-28天', '哺乳', '幼宠期毛孩子哺乳需要注意什么？', '幼宠期阶段做「哺乳」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，哺乳，0-28天', '启用', '2026-11-05', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1030', '幼宠期', 'newborn', '0-28天', '哺乳', '幼宠期毛孩子哺乳常见问题有哪些？', '幼宠期毛孩子「哺乳」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，哺乳，0-28天', '启用', '2026-11-06', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1031', '幼宠期', 'newborn', '0-28天', '配方粮', '幼宠期毛孩子配方粮怎么做才合适？', '幼宠期毛孩子「配方粮」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，配方粮，0-28天', '启用', '2026-11-07', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1032', '幼宠期', 'newborn', '0-28天', '配方粮', '幼宠期毛孩子配方粮需要注意什么？', '幼宠期阶段做「配方粮」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，配方粮，0-28天', '启用', '2026-11-08', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1033', '幼宠期', 'newborn', '0-28天', '配方粮', '幼宠期毛孩子配方粮常见问题有哪些？', '幼宠期毛孩子「配方粮」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，配方粮，0-28天', '启用', '2026-11-09', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1034', '幼宠期', 'newborn', '0-28天', '维生素D', '幼宠期毛孩子维生素D怎么做才合适？', '幼宠期毛孩子「维生素D」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，维生素D，0-28天', '启用', '2026-11-10', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1035', '幼宠期', 'newborn', '0-28天', '维生素D', '幼宠期毛孩子维生素D需要注意什么？', '幼宠期阶段做「维生素D」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，维生素D，0-28天', '停用', '2026-11-11', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1036', '幼宠期', 'newborn', '0-28天', '维生素D', '幼宠期毛孩子维生素D常见问题有哪些？', '幼宠期毛孩子「维生素D」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，维生素D，0-28天', '启用', '2026-11-12', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1037', '幼宠期', 'newborn', '0-28天', '疫苗接种', '幼宠期毛孩子疫苗接种怎么做才合适？', '幼宠期毛孩子「疫苗接种」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，疫苗接种，0-28天', '启用', '2026-11-13', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1038', '幼宠期', 'newborn', '0-28天', '疫苗接种', '幼宠期毛孩子疫苗接种需要注意什么？', '幼宠期阶段做「疫苗接种」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，疫苗接种，0-28天', '启用', '2026-11-14', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1039', '幼宠期', 'newborn', '0-28天', '疫苗接种', '幼宠期毛孩子疫苗接种常见问题有哪些？', '幼宠期毛孩子「疫苗接种」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，疫苗接种，0-28天', '启用', '2026-11-15', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1040', '幼宠期', 'newborn', '0-28天', '幼宠筛查', '幼宠期毛孩子幼宠筛查怎么做才合适？', '幼宠期毛孩子「幼宠筛查」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，幼宠筛查，0-28天', '启用', '2026-11-16', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1041', '幼宠期', 'newborn', '0-28天', '幼宠筛查', '幼宠期毛孩子幼宠筛查需要注意什么？', '幼宠期阶段做「幼宠筛查」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，幼宠筛查，0-28天', '启用', '2026-11-17', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1042', '幼宠期', 'newborn', '0-28天', '幼宠筛查', '幼宠期毛孩子幼宠筛查常见问题有哪些？', '幼宠期毛孩子「幼宠筛查」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，幼宠筛查，0-28天', '启用', '2026-11-18', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1043', '幼宠期', 'newborn', '0-28天', '抚触', '幼宠期毛孩子抚触怎么做才合适？', '幼宠期毛孩子「抚触」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，抚触，0-28天', '启用', '2026-11-19', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1044', '幼宠期', 'newborn', '0-28天', '抚触', '幼宠期毛孩子抚触需要注意什么？', '幼宠期阶段做「抚触」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，抚触，0-28天', '启用', '2026-11-20', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1045', '幼宠期', 'newborn', '0-28天', '抚触', '幼宠期毛孩子抚触常见问题有哪些？', '幼宠期毛孩子「抚触」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，抚触，0-28天', '启用', '2026-11-21', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1046', '幼宠期', 'newborn', '0-28天', '衣物选择', '幼宠期毛孩子衣物选择怎么做才合适？', '幼宠期毛孩子「衣物选择」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，衣物选择，0-28天', '启用', '2026-11-22', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1047', '幼宠期', 'newborn', '0-28天', '衣物选择', '幼宠期毛孩子衣物选择需要注意什么？', '幼宠期阶段做「衣物选择」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，衣物选择，0-28天', '启用', '2026-11-23', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1048', '幼宠期', 'newborn', '0-28天', '衣物选择', '幼宠期毛孩子衣物选择常见问题有哪些？', '幼宠期毛孩子「衣物选择」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，衣物选择，0-28天', '启用', '2026-11-24', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1049', '幼宠期', 'newborn', '0-28天', '包裹方式', '幼宠期毛孩子包裹方式怎么做才合适？', '幼宠期毛孩子「包裹方式」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，包裹方式，0-28天', '启用', '2026-11-25', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1050', '幼宠期', 'newborn', '0-28天', '包裹方式', '幼宠期毛孩子包裹方式需要注意什么？', '幼宠期阶段做「包裹方式」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，包裹方式，0-28天', '启用', '2026-11-01', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1051', '幼宠期', 'newborn', '0-28天', '包裹方式', '幼宠期毛孩子包裹方式常见问题有哪些？', '幼宠期毛孩子「包裹方式」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，包裹方式，0-28天', '启用', '2026-11-02', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1052', '幼宠期', 'newborn', '0-28天', '哭闹', '幼宠期毛孩子哭闹怎么做才合适？', '幼宠期毛孩子「哭闹」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，哭闹，0-28天', '停用', '2026-11-03', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1053', '幼宠期', 'newborn', '0-28天', '哭闹', '幼宠期毛孩子哭闹需要注意什么？', '幼宠期阶段做「哭闹」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，哭闹，0-28天', '启用', '2026-11-04', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1054', '幼宠期', 'newborn', '0-28天', '哭闹', '幼宠期毛孩子哭闹常见问题有哪些？', '幼宠期毛孩子「哭闹」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，哭闹，0-28天', '启用', '2026-11-05', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1055', '幼宠期', 'newborn', '0-28天', '吐奶', '幼宠期毛孩子吐奶怎么做才合适？', '幼宠期毛孩子「吐奶」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，吐奶，0-28天', '启用', '2026-11-06', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1056', '幼宠期', 'newborn', '0-28天', '吐奶', '幼宠期毛孩子吐奶需要注意什么？', '幼宠期阶段做「吐奶」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，吐奶，0-28天', '启用', '2026-11-07', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1057', '幼宠期', 'newborn', '0-28天', '吐奶', '幼宠期毛孩子吐奶常见问题有哪些？', '幼宠期毛孩子「吐奶」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，吐奶，0-28天', '启用', '2026-11-08', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1058', '幼宠期', 'newborn', '0-28天', '大便观察', '幼宠期毛孩子大便观察怎么做才合适？', '幼宠期毛孩子「大便观察」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，大便观察，0-28天', '启用', '2026-11-09', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1059', '幼宠期', 'newborn', '0-28天', '大便观察', '幼宠期毛孩子大便观察需要注意什么？', '幼宠期阶段做「大便观察」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，大便观察，0-28天', '启用', '2026-11-10', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1060', '幼宠期', 'newborn', '0-28天', '大便观察', '幼宠期毛孩子大便观察常见问题有哪些？', '幼宠期毛孩子「大便观察」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，大便观察，0-28天', '启用', '2026-11-11', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1061', '幼宠期', 'newborn', '0-28天', '皮肤敏感', '幼宠期毛孩子皮肤敏感怎么做才合适？', '幼宠期毛孩子「皮肤敏感」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，皮肤敏感，0-28天', '启用', '2026-11-12', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1062', '幼宠期', 'newborn', '0-28天', '皮肤敏感', '幼宠期毛孩子皮肤敏感需要注意什么？', '幼宠期阶段做「皮肤敏感」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，皮肤敏感，0-28天', '启用', '2026-11-13', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1063', '幼宠期', 'newborn', '0-28天', '皮肤敏感', '幼宠期毛孩子皮肤敏感常见问题有哪些？', '幼宠期毛孩子「皮肤敏感」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，皮肤敏感，0-28天', '启用', '2026-11-14', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1064', '幼宠期', 'newborn', '0-28天', '口腔溃疡', '幼宠期毛孩子口腔溃疡怎么做才合适？', '幼宠期毛孩子「口腔溃疡」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，口腔溃疡，0-28天', '启用', '2026-11-15', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1065', '幼宠期', 'newborn', '0-28天', '口腔溃疡', '幼宠期毛孩子口腔溃疡需要注意什么？', '幼宠期阶段做「口腔溃疡」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，口腔溃疡，0-28天', '启用', '2026-11-16', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1066', '幼宠期', 'newborn', '0-28天', '口腔溃疡', '幼宠期毛孩子口腔溃疡常见问题有哪些？', '幼宠期毛孩子「口腔溃疡」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，口腔溃疡，0-28天', '启用', '2026-11-17', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1067', '幼宠期', 'newborn', '0-28天', '头皮屑', '幼宠期毛孩子头皮屑怎么做才合适？', '幼宠期毛孩子「头皮屑」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，头皮屑，0-28天', '启用', '2026-11-18', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1068', '幼宠期', 'newborn', '0-28天', '头皮屑', '幼宠期毛孩子头皮屑需要注意什么？', '幼宠期阶段做「头皮屑」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，头皮屑，0-28天', '启用', '2026-11-19', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1069', '幼宠期', 'newborn', '0-28天', '头皮屑', '幼宠期毛孩子头皮屑常见问题有哪些？', '幼宠期毛孩子「头皮屑」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，头皮屑，0-28天', '停用', '2026-11-20', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1070', '幼宠期', 'newborn', '0-28天', '指甲护理', '幼宠期毛孩子指甲护理怎么做才合适？', '幼宠期毛孩子「指甲护理」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，指甲护理，0-28天', '启用', '2026-11-21', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1071', '幼宠期', 'newborn', '0-28天', '指甲护理', '幼宠期毛孩子指甲护理需要注意什么？', '幼宠期阶段做「指甲护理」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，指甲护理，0-28天', '启用', '2026-11-22', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1072', '幼宠期', 'newborn', '0-28天', '指甲护理', '幼宠期毛孩子指甲护理常见问题有哪些？', '幼宠期毛孩子「指甲护理」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，指甲护理，0-28天', '启用', '2026-11-23', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1073', '幼宠期', 'newborn', '0-28天', '外出', '幼宠期毛孩子外出怎么做才合适？', '幼宠期毛孩子「外出」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，外出，0-28天', '启用', '2026-11-24', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1074', '幼宠期', 'newborn', '0-28天', '外出', '幼宠期毛孩子外出需要注意什么？', '幼宠期阶段做「外出」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，外出，0-28天', '启用', '2026-11-25', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1075', '幼宠期', 'newborn', '0-28天', '外出', '幼宠期毛孩子外出常见问题有哪些？', '幼宠期毛孩子「外出」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，外出，0-28天', '启用', '2026-11-01', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1076', '幼宠期', 'newborn', '0-28天', '访客', '幼宠期毛孩子访客怎么做才合适？', '幼宠期毛孩子「访客」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，访客，0-28天', '启用', '2026-11-02', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1077', '幼宠期', 'newborn', '0-28天', '访客', '幼宠期毛孩子访客需要注意什么？', '幼宠期阶段做「访客」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，访客，0-28天', '启用', '2026-11-03', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1078', '幼宠期', 'newborn', '0-28天', '访客', '幼宠期毛孩子访客常见问题有哪些？', '幼宠期毛孩子「访客」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，访客，0-28天', '启用', '2026-11-04', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1079', '幼宠期', 'newborn', '0-28天', '记录', '幼宠期毛孩子记录怎么做才合适？', '幼宠期毛孩子「记录」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，记录，0-28天', '启用', '2026-11-05', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1080', '幼宠期', 'newborn', '0-28天', '记录', '幼宠期毛孩子记录需要注意什么？', '幼宠期阶段做「记录」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，记录，0-28天', '启用', '2026-11-06', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1081', '幼宠期', 'newborn', '0-28天', '记录', '幼宠期毛孩子记录常见问题有哪些？', '幼宠期毛孩子「记录」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，记录，0-28天', '启用', '2026-11-07', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1082', '幼宠期', 'newborn', '0-28天', '咨询兽医信号', '幼宠期毛孩子咨询兽医信号怎么做才合适？', '幼宠期毛孩子「咨询兽医信号」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，咨询兽医信号，0-28天', '启用', '2026-11-08', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1083', '幼宠期', 'newborn', '0-28天', '咨询兽医信号', '幼宠期毛孩子咨询兽医信号需要注意什么？', '幼宠期阶段做「咨询兽医信号」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，咨询兽医信号，0-28天', '启用', '2026-11-09', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1084', '幼宠期', 'newborn', '0-28天', '咨询兽医信号', '幼宠期毛孩子咨询兽医信号常见问题有哪些？', '幼宠期毛孩子「咨询兽医信号」常见疑问集中在频率、方式和异常信号三点；按适用年龄（0-28天）逐步尝试，持续异常应咨询兽医。', '幼宠期，咨询兽医信号，0-28天', '启用', '2026-11-10', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2001', '宠物期', 'infant', '1-12月', '营养餐添加', '宠物期毛孩子营养餐添加怎么做才合适？', '宠物期毛孩子「营养餐添加」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，营养餐添加，1-12月', '启用', '2026-11-02', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2002', '宠物期', 'infant', '1-12月', '营养餐添加', '宠物期毛孩子营养餐添加需要注意什么？', '宠物期阶段做「营养餐添加」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，营养餐添加，1-12月', '停用', '2026-11-03', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2003', '宠物期', 'infant', '1-12月', '营养餐添加', '宠物期毛孩子营养餐添加常见问题有哪些？', '宠物期毛孩子「营养餐添加」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，营养餐添加，1-12月', '启用', '2026-11-04', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2004', '宠物期', 'infant', '1-12月', '补铁', '宠物期毛孩子补铁怎么做才合适？', '宠物期毛孩子「补铁」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，补铁，1-12月', '启用', '2026-11-05', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2005', '宠物期', 'infant', '1-12月', '补铁', '宠物期毛孩子补铁需要注意什么？', '宠物期阶段做「补铁」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，补铁，1-12月', '启用', '2026-11-06', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2006', '宠物期', 'infant', '1-12月', '补铁', '宠物期毛孩子补铁常见问题有哪些？', '宠物期毛孩子「补铁」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，补铁，1-12月', '启用', '2026-11-07', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2007', '宠物期', 'infant', '1-12月', '奶量', '宠物期毛孩子奶量怎么做才合适？', '宠物期毛孩子「奶量」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，奶量，1-12月', '启用', '2026-11-08', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2008', '宠物期', 'infant', '1-12月', '奶量', '宠物期毛孩子奶量需要注意什么？', '宠物期阶段做「奶量」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，奶量，1-12月', '启用', '2026-11-09', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2009', '宠物期', 'infant', '1-12月', '奶量', '宠物期毛孩子奶量常见问题有哪些？', '宠物期毛孩子「奶量」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，奶量，1-12月', '启用', '2026-11-10', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2010', '宠物期', 'infant', '1-12月', '夜醒', '宠物期毛孩子夜醒怎么做才合适？', '宠物期毛孩子「夜醒」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，夜醒，1-12月', '启用', '2026-11-11', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2011', '宠物期', 'infant', '1-12月', '夜醒', '宠物期毛孩子夜醒需要注意什么？', '宠物期阶段做「夜醒」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，夜醒，1-12月', '启用', '2026-11-12', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2012', '宠物期', 'infant', '1-12月', '夜醒', '宠物期毛孩子夜醒常见问题有哪些？', '宠物期毛孩子「夜醒」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，夜醒，1-12月', '启用', '2026-11-13', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2013', '宠物期', 'infant', '1-12月', '翻身', '宠物期毛孩子翻身怎么做才合适？', '宠物期毛孩子「翻身」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，翻身，1-12月', '启用', '2026-11-14', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2014', '宠物期', 'infant', '1-12月', '翻身', '宠物期毛孩子翻身需要注意什么？', '宠物期阶段做「翻身」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，翻身，1-12月', '启用', '2026-11-15', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2015', '宠物期', 'infant', '1-12月', '翻身', '宠物期毛孩子翻身常见问题有哪些？', '宠物期毛孩子「翻身」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，翻身，1-12月', '启用', '2026-11-16', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2016', '宠物期', 'infant', '1-12月', '独坐', '宠物期毛孩子独坐怎么做才合适？', '宠物期毛孩子「独坐」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，独坐，1-12月', '启用', '2026-11-17', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2017', '宠物期', 'infant', '1-12月', '独坐', '宠物期毛孩子独坐需要注意什么？', '宠物期阶段做「独坐」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，独坐，1-12月', '启用', '2026-11-18', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2018', '宠物期', 'infant', '1-12月', '独坐', '宠物期毛孩子独坐常见问题有哪些？', '宠物期毛孩子「独坐」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，独坐，1-12月', '启用', '2026-11-19', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2019', '宠物期', 'infant', '1-12月', '爬行', '宠物期毛孩子爬行怎么做才合适？', '宠物期毛孩子「爬行」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，爬行，1-12月', '停用', '2026-11-20', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2020', '宠物期', 'infant', '1-12月', '爬行', '宠物期毛孩子爬行需要注意什么？', '宠物期阶段做「爬行」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，爬行，1-12月', '启用', '2026-11-21', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2021', '宠物期', 'infant', '1-12月', '爬行', '宠物期毛孩子爬行常见问题有哪些？', '宠物期毛孩子「爬行」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，爬行，1-12月', '启用', '2026-11-22', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2022', '宠物期', 'infant', '1-12月', '出牙', '宠物期毛孩子出牙怎么做才合适？', '宠物期毛孩子「出牙」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，出牙，1-12月', '启用', '2026-11-23', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2023', '宠物期', 'infant', '1-12月', '出牙', '宠物期毛孩子出牙需要注意什么？', '宠物期阶段做「出牙」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，出牙，1-12月', '启用', '2026-11-24', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2024', '宠物期', 'infant', '1-12月', '出牙', '宠物期毛孩子出牙常见问题有哪些？', '宠物期毛孩子「出牙」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，出牙，1-12月', '启用', '2026-11-25', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2025', '宠物期', 'infant', '1-12月', '牙胶', '宠物期毛孩子牙胶怎么做才合适？', '宠物期毛孩子「牙胶」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，牙胶，1-12月', '启用', '2026-11-01', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2026', '宠物期', 'infant', '1-12月', '牙胶', '宠物期毛孩子牙胶需要注意什么？', '宠物期阶段做「牙胶」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，牙胶，1-12月', '启用', '2026-11-02', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2027', '宠物期', 'infant', '1-12月', '牙胶', '宠物期毛孩子牙胶常见问题有哪些？', '宠物期毛孩子「牙胶」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，牙胶，1-12月', '启用', '2026-11-03', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2028', '宠物期', 'infant', '1-12月', '训练绘本', '宠物期毛孩子训练绘本怎么做才合适？', '宠物期毛孩子「训练绘本」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，训练绘本，1-12月', '启用', '2026-11-04', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2029', '宠物期', 'infant', '1-12月', '训练绘本', '宠物期毛孩子训练绘本需要注意什么？', '宠物期阶段做「训练绘本」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，训练绘本，1-12月', '启用', '2026-11-05', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2030', '宠物期', 'infant', '1-12月', '训练绘本', '宠物期毛孩子训练绘本常见问题有哪些？', '宠物期毛孩子「训练绘本」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，训练绘本，1-12月', '启用', '2026-11-06', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2031', '宠物期', 'infant', '1-12月', '亲子游戏', '宠物期毛孩子亲子游戏怎么做才合适？', '宠物期毛孩子「亲子游戏」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，亲子游戏，1-12月', '启用', '2026-11-07', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2032', '宠物期', 'infant', '1-12月', '亲子游戏', '宠物期毛孩子亲子游戏需要注意什么？', '宠物期阶段做「亲子游戏」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，亲子游戏，1-12月', '启用', '2026-11-08', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2033', '宠物期', 'infant', '1-12月', '亲子游戏', '宠物期毛孩子亲子游戏常见问题有哪些？', '宠物期毛孩子「亲子游戏」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，亲子游戏，1-12月', '启用', '2026-11-09', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2034', '宠物期', 'infant', '1-12月', '语言启蒙', '宠物期毛孩子语言启蒙怎么做才合适？', '宠物期毛孩子「语言启蒙」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，语言启蒙，1-12月', '启用', '2026-11-10', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2035', '宠物期', 'infant', '1-12月', '语言启蒙', '宠物期毛孩子语言启蒙需要注意什么？', '宠物期阶段做「语言启蒙」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，语言启蒙，1-12月', '启用', '2026-11-11', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2036', '宠物期', 'infant', '1-12月', '语言启蒙', '宠物期毛孩子语言启蒙常见问题有哪些？', '宠物期毛孩子「语言启蒙」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，语言启蒙，1-12月', '停用', '2026-11-12', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2037', '宠物期', 'infant', '1-12月', '车载安全座椅', '宠物期毛孩子车载安全座椅怎么做才合适？', '宠物期毛孩子「车载安全座椅」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，车载安全座椅，1-12月', '启用', '2026-11-13', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2038', '宠物期', 'infant', '1-12月', '车载安全座椅', '宠物期毛孩子车载安全座椅需要注意什么？', '宠物期阶段做「车载安全座椅」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，车载安全座椅，1-12月', '启用', '2026-11-14', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2039', '宠物期', 'infant', '1-12月', '车载安全座椅', '宠物期毛孩子车载安全座椅常见问题有哪些？', '宠物期毛孩子「车载安全座椅」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，车载安全座椅，1-12月', '启用', '2026-11-15', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2040', '宠物期', 'infant', '1-12月', '防摔', '宠物期毛孩子防摔怎么做才合适？', '宠物期毛孩子「防摔」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，防摔，1-12月', '启用', '2026-11-16', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2041', '宠物期', 'infant', '1-12月', '防摔', '宠物期毛孩子防摔需要注意什么？', '宠物期阶段做「防摔」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，防摔，1-12月', '启用', '2026-11-17', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2042', '宠物期', 'infant', '1-12月', '防摔', '宠物期毛孩子防摔常见问题有哪些？', '宠物期毛孩子「防摔」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，防摔，1-12月', '启用', '2026-11-18', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2043', '宠物期', 'infant', '1-12月', '溺水防护', '宠物期毛孩子溺水防护怎么做才合适？', '宠物期毛孩子「溺水防护」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，溺水防护，1-12月', '启用', '2026-11-19', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2044', '宠物期', 'infant', '1-12月', '溺水防护', '宠物期毛孩子溺水防护需要注意什么？', '宠物期阶段做「溺水防护」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，溺水防护，1-12月', '启用', '2026-11-20', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2045', '宠物期', 'infant', '1-12月', '溺水防护', '宠物期毛孩子溺水防护常见问题有哪些？', '宠物期毛孩子「溺水防护」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，溺水防护，1-12月', '启用', '2026-11-21', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2046', '宠物期', 'infant', '1-12月', '烫伤防护', '宠物期毛孩子烫伤防护怎么做才合适？', '宠物期毛孩子「烫伤防护」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，烫伤防护，1-12月', '启用', '2026-11-22', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2047', '宠物期', 'infant', '1-12月', '烫伤防护', '宠物期毛孩子烫伤防护需要注意什么？', '宠物期阶段做「烫伤防护」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，烫伤防护，1-12月', '启用', '2026-11-23', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2048', '宠物期', 'infant', '1-12月', '烫伤防护', '宠物期毛孩子烫伤防护常见问题有哪些？', '宠物期毛孩子「烫伤防护」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，烫伤防护，1-12月', '启用', '2026-11-24', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2049', '宠物期', 'infant', '1-12月', '过敏排查', '宠物期毛孩子过敏排查怎么做才合适？', '宠物期毛孩子「过敏排查」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，过敏排查，1-12月', '启用', '2026-11-25', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2050', '宠物期', 'infant', '1-12月', '过敏排查', '宠物期毛孩子过敏排查需要注意什么？', '宠物期阶段做「过敏排查」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，过敏排查，1-12月', '启用', '2026-11-01', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2051', '宠物期', 'infant', '1-12月', '过敏排查', '宠物期毛孩子过敏排查常见问题有哪些？', '宠物期毛孩子「过敏排查」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，过敏排查，1-12月', '启用', '2026-11-02', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2052', '宠物期', 'infant', '1-12月', '皮肤敏感护理', '宠物期毛孩子皮肤敏感护理怎么做才合适？', '宠物期毛孩子「皮肤敏感护理」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，皮肤敏感护理，1-12月', '启用', '2026-11-03', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2053', '宠物期', 'infant', '1-12月', '皮肤敏感护理', '宠物期毛孩子皮肤敏感护理需要注意什么？', '宠物期阶段做「皮肤敏感护理」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，皮肤敏感护理，1-12月', '停用', '2026-11-04', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2054', '宠物期', 'infant', '1-12月', '皮肤敏感护理', '宠物期毛孩子皮肤敏感护理常见问题有哪些？', '宠物期毛孩子「皮肤敏感护理」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，皮肤敏感护理，1-12月', '启用', '2026-11-05', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2055', '宠物期', 'infant', '1-12月', '便秘', '宠物期毛孩子便秘怎么做才合适？', '宠物期毛孩子「便秘」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，便秘，1-12月', '启用', '2026-11-06', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2056', '宠物期', 'infant', '1-12月', '便秘', '宠物期毛孩子便秘需要注意什么？', '宠物期阶段做「便秘」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，便秘，1-12月', '启用', '2026-11-07', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2057', '宠物期', 'infant', '1-12月', '便秘', '宠物期毛孩子便秘常见问题有哪些？', '宠物期毛孩子「便秘」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，便秘，1-12月', '启用', '2026-11-08', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2058', '宠物期', 'infant', '1-12月', '腹泻', '宠物期毛孩子腹泻怎么做才合适？', '宠物期毛孩子「腹泻」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，腹泻，1-12月', '启用', '2026-11-09', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2059', '宠物期', 'infant', '1-12月', '腹泻', '宠物期毛孩子腹泻需要注意什么？', '宠物期阶段做「腹泻」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，腹泻，1-12月', '启用', '2026-11-10', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2060', '宠物期', 'infant', '1-12月', '腹泻', '宠物期毛孩子腹泻常见问题有哪些？', '宠物期毛孩子「腹泻」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，腹泻，1-12月', '启用', '2026-11-11', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2061', '宠物期', 'infant', '1-12月', '疫苗', '宠物期毛孩子疫苗怎么做才合适？', '宠物期毛孩子「疫苗」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，疫苗，1-12月', '启用', '2026-11-12', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2062', '宠物期', 'infant', '1-12月', '疫苗', '宠物期毛孩子疫苗需要注意什么？', '宠物期阶段做「疫苗」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，疫苗，1-12月', '启用', '2026-11-13', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2063', '宠物期', 'infant', '1-12月', '疫苗', '宠物期毛孩子疫苗常见问题有哪些？', '宠物期毛孩子「疫苗」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，疫苗，1-12月', '启用', '2026-11-14', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2064', '宠物期', 'infant', '1-12月', '体检', '宠物期毛孩子体检怎么做才合适？', '宠物期毛孩子「体检」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，体检，1-12月', '启用', '2026-11-15', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2065', '宠物期', 'infant', '1-12月', '体检', '宠物期毛孩子体检需要注意什么？', '宠物期阶段做「体检」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，体检，1-12月', '启用', '2026-11-16', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2066', '宠物期', 'infant', '1-12月', '体检', '宠物期毛孩子体检常见问题有哪些？', '宠物期毛孩子「体检」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，体检，1-12月', '启用', '2026-11-17', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2067', '宠物期', 'infant', '1-12月', '身高体重', '宠物期毛孩子身高体重怎么做才合适？', '宠物期毛孩子「身高体重」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，身高体重，1-12月', '启用', '2026-11-18', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2068', '宠物期', 'infant', '1-12月', '身高体重', '宠物期毛孩子身高体重需要注意什么？', '宠物期阶段做「身高体重」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，身高体重，1-12月', '启用', '2026-11-19', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2069', '宠物期', 'infant', '1-12月', '身高体重', '宠物期毛孩子身高体重常见问题有哪些？', '宠物期毛孩子「身高体重」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，身高体重，1-12月', '启用', '2026-11-20', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2070', '宠物期', 'infant', '1-12月', '视力', '宠物期毛孩子视力怎么做才合适？', '宠物期毛孩子「视力」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，视力，1-12月', '停用', '2026-11-21', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2071', '宠物期', 'infant', '1-12月', '视力', '宠物期毛孩子视力需要注意什么？', '宠物期阶段做「视力」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，视力，1-12月', '启用', '2026-11-22', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2072', '宠物期', 'infant', '1-12月', '视力', '宠物期毛孩子视力常见问题有哪些？', '宠物期毛孩子「视力」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，视力，1-12月', '启用', '2026-11-23', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2073', '宠物期', 'infant', '1-12月', '听力', '宠物期毛孩子听力怎么做才合适？', '宠物期毛孩子「听力」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，听力，1-12月', '启用', '2026-11-24', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2074', '宠物期', 'infant', '1-12月', '听力', '宠物期毛孩子听力需要注意什么？', '宠物期阶段做「听力」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，听力，1-12月', '启用', '2026-11-25', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2075', '宠物期', 'infant', '1-12月', '听力', '宠物期毛孩子听力常见问题有哪些？', '宠物期毛孩子「听力」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，听力，1-12月', '启用', '2026-11-01', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2076', '宠物期', 'infant', '1-12月', '户外', '宠物期毛孩子户外怎么做才合适？', '宠物期毛孩子「户外」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，户外，1-12月', '启用', '2026-11-02', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2077', '宠物期', 'infant', '1-12月', '户外', '宠物期毛孩子户外需要注意什么？', '宠物期阶段做「户外」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，户外，1-12月', '启用', '2026-11-03', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2078', '宠物期', 'infant', '1-12月', '户外', '宠物期毛孩子户外常见问题有哪些？', '宠物期毛孩子「户外」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，户外，1-12月', '启用', '2026-11-04', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2079', '宠物期', 'infant', '1-12月', '日照', '宠物期毛孩子日照怎么做才合适？', '宠物期毛孩子「日照」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，日照，1-12月', '启用', '2026-11-05', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2080', '宠物期', 'infant', '1-12月', '日照', '宠物期毛孩子日照需要注意什么？', '宠物期阶段做「日照」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，日照，1-12月', '启用', '2026-11-06', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2081', '宠物期', 'infant', '1-12月', '日照', '宠物期毛孩子日照常见问题有哪些？', '宠物期毛孩子「日照」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，日照，1-12月', '启用', '2026-11-07', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2082', '宠物期', 'infant', '1-12月', '营养餐工具', '宠物期毛孩子营养餐工具怎么做才合适？', '宠物期毛孩子「营养餐工具」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '宠物期，营养餐工具，1-12月', '启用', '2026-11-08', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2083', '宠物期', 'infant', '1-12月', '营养餐工具', '宠物期毛孩子营养餐工具需要注意什么？', '宠物期阶段做「营养餐工具」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '宠物期，营养餐工具，1-12月', '启用', '2026-11-09', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2084', '宠物期', 'infant', '1-12月', '营养餐工具', '宠物期毛孩子营养餐工具常见问题有哪些？', '宠物期毛孩子「营养餐工具」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-12月）逐步尝试，持续异常应咨询兽医。', '宠物期，营养餐工具，1-12月', '启用', '2026-11-10', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3001', '幼宠期', 'toddler', '1-3岁', '独立进食', '幼宠期毛孩子独立进食怎么做才合适？', '幼宠期毛孩子「独立进食」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，独立进食，1-3岁', '启用', '2026-11-02', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3002', '幼宠期', 'toddler', '1-3岁', '独立进食', '幼宠期毛孩子独立进食需要注意什么？', '幼宠期阶段做「独立进食」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，独立进食，1-3岁', '启用', '2026-11-03', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3003', '幼宠期', 'toddler', '1-3岁', '独立进食', '幼宠期毛孩子独立进食常见问题有哪些？', '幼宠期毛孩子「独立进食」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，独立进食，1-3岁', '停用', '2026-11-04', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3004', '幼宠期', 'toddler', '1-3岁', '断奶', '幼宠期毛孩子断奶怎么做才合适？', '幼宠期毛孩子「断奶」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，断奶，1-3岁', '启用', '2026-11-05', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3005', '幼宠期', 'toddler', '1-3岁', '断奶', '幼宠期毛孩子断奶需要注意什么？', '幼宠期阶段做「断奶」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，断奶，1-3岁', '启用', '2026-11-06', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3006', '幼宠期', 'toddler', '1-3岁', '断奶', '幼宠期毛孩子断奶常见问题有哪些？', '幼宠期毛孩子「断奶」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，断奶，1-3岁', '启用', '2026-11-07', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3007', '幼宠期', 'toddler', '1-3岁', '三餐两点', '幼宠期毛孩子三餐两点怎么做才合适？', '幼宠期毛孩子「三餐两点」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，三餐两点，1-3岁', '启用', '2026-11-08', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3008', '幼宠期', 'toddler', '1-3岁', '三餐两点', '幼宠期毛孩子三餐两点需要注意什么？', '幼宠期阶段做「三餐两点」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，三餐两点，1-3岁', '启用', '2026-11-09', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3009', '幼宠期', 'toddler', '1-3岁', '三餐两点', '幼宠期毛孩子三餐两点常见问题有哪些？', '幼宠期毛孩子「三餐两点」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，三餐两点，1-3岁', '启用', '2026-11-10', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3010', '幼宠期', 'toddler', '1-3岁', '挑食', '幼宠期毛孩子挑食怎么做才合适？', '幼宠期毛孩子「挑食」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，挑食，1-3岁', '启用', '2026-11-11', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3011', '幼宠期', 'toddler', '1-3岁', '挑食', '幼宠期毛孩子挑食需要注意什么？', '幼宠期阶段做「挑食」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，挑食，1-3岁', '启用', '2026-11-12', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3012', '幼宠期', 'toddler', '1-3岁', '挑食', '幼宠期毛孩子挑食常见问题有哪些？', '幼宠期毛孩子「挑食」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，挑食，1-3岁', '启用', '2026-11-13', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3013', '幼宠期', 'toddler', '1-3岁', '如厕训练', '幼宠期毛孩子如厕训练怎么做才合适？', '幼宠期毛孩子「如厕训练」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，如厕训练，1-3岁', '启用', '2026-11-14', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3014', '幼宠期', 'toddler', '1-3岁', '如厕训练', '幼宠期毛孩子如厕训练需要注意什么？', '幼宠期阶段做「如厕训练」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，如厕训练，1-3岁', '启用', '2026-11-15', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3015', '幼宠期', 'toddler', '1-3岁', '如厕训练', '幼宠期毛孩子如厕训练常见问题有哪些？', '幼宠期毛孩子「如厕训练」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，如厕训练，1-3岁', '启用', '2026-11-16', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3016', '幼宠期', 'toddler', '1-3岁', '午睡', '幼宠期毛孩子午睡怎么做才合适？', '幼宠期毛孩子「午睡」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，午睡，1-3岁', '启用', '2026-11-17', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3017', '幼宠期', 'toddler', '1-3岁', '午睡', '幼宠期毛孩子午睡需要注意什么？', '幼宠期阶段做「午睡」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，午睡，1-3岁', '启用', '2026-11-18', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3018', '幼宠期', 'toddler', '1-3岁', '午睡', '幼宠期毛孩子午睡常见问题有哪些？', '幼宠期毛孩子「午睡」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，午睡，1-3岁', '启用', '2026-11-19', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3019', '幼宠期', 'toddler', '1-3岁', '作息', '幼宠期毛孩子作息怎么做才合适？', '幼宠期毛孩子「作息」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，作息，1-3岁', '启用', '2026-11-20', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3020', '幼宠期', 'toddler', '1-3岁', '作息', '幼宠期毛孩子作息需要注意什么？', '幼宠期阶段做「作息」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，作息，1-3岁', '停用', '2026-11-21', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3021', '幼宠期', 'toddler', '1-3岁', '作息', '幼宠期毛孩子作息常见问题有哪些？', '幼宠期毛孩子「作息」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，作息，1-3岁', '启用', '2026-11-22', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3022', '幼宠期', 'toddler', '1-3岁', '立规矩', '幼宠期毛孩子立规矩怎么做才合适？', '幼宠期毛孩子「立规矩」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，立规矩，1-3岁', '启用', '2026-11-23', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3023', '幼宠期', 'toddler', '1-3岁', '立规矩', '幼宠期毛孩子立规矩需要注意什么？', '幼宠期阶段做「立规矩」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，立规矩，1-3岁', '启用', '2026-11-24', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3024', '幼宠期', 'toddler', '1-3岁', '立规矩', '幼宠期毛孩子立规矩常见问题有哪些？', '幼宠期毛孩子「立规矩」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，立规矩，1-3岁', '启用', '2026-11-25', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3025', '幼宠期', 'toddler', '1-3岁', '情绪管理', '幼宠期毛孩子情绪管理怎么做才合适？', '幼宠期毛孩子「情绪管理」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，情绪管理，1-3岁', '启用', '2026-11-01', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3026', '幼宠期', 'toddler', '1-3岁', '情绪管理', '幼宠期毛孩子情绪管理需要注意什么？', '幼宠期阶段做「情绪管理」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，情绪管理，1-3岁', '启用', '2026-11-02', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3027', '幼宠期', 'toddler', '1-3岁', '情绪管理', '幼宠期毛孩子情绪管理常见问题有哪些？', '幼宠期毛孩子「情绪管理」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，情绪管理，1-3岁', '启用', '2026-11-03', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3028', '幼宠期', 'toddler', '1-3岁', '分享', '幼宠期毛孩子分享怎么做才合适？', '幼宠期毛孩子「分享」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，分享，1-3岁', '启用', '2026-11-04', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3029', '幼宠期', 'toddler', '1-3岁', '分享', '幼宠期毛孩子分享需要注意什么？', '幼宠期阶段做「分享」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，分享，1-3岁', '启用', '2026-11-05', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3030', '幼宠期', 'toddler', '1-3岁', '分享', '幼宠期毛孩子分享常见问题有哪些？', '幼宠期毛孩子「分享」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，分享，1-3岁', '启用', '2026-11-06', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3031', '幼宠期', 'toddler', '1-3岁', '语言爆发', '幼宠期毛孩子语言爆发怎么做才合适？', '幼宠期毛孩子「语言爆发」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，语言爆发，1-3岁', '启用', '2026-11-07', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3032', '幼宠期', 'toddler', '1-3岁', '语言爆发', '幼宠期毛孩子语言爆发需要注意什么？', '幼宠期阶段做「语言爆发」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，语言爆发，1-3岁', '启用', '2026-11-08', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3033', '幼宠期', 'toddler', '1-3岁', '语言爆发', '幼宠期毛孩子语言爆发常见问题有哪些？', '幼宠期毛孩子「语言爆发」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，语言爆发，1-3岁', '启用', '2026-11-09', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3034', '幼宠期', 'toddler', '1-3岁', '亲子阅读', '幼宠期毛孩子亲子阅读怎么做才合适？', '幼宠期毛孩子「亲子阅读」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，亲子阅读，1-3岁', '启用', '2026-11-10', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3035', '幼宠期', 'toddler', '1-3岁', '亲子阅读', '幼宠期毛孩子亲子阅读需要注意什么？', '幼宠期阶段做「亲子阅读」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，亲子阅读，1-3岁', '启用', '2026-11-11', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3036', '幼宠期', 'toddler', '1-3岁', '亲子阅读', '幼宠期毛孩子亲子阅读常见问题有哪些？', '幼宠期毛孩子「亲子阅读」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，亲子阅读，1-3岁', '启用', '2026-11-12', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3037', '幼宠期', 'toddler', '1-3岁', '运动', '幼宠期毛孩子运动怎么做才合适？', '幼宠期毛孩子「运动」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，运动，1-3岁', '停用', '2026-11-13', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3038', '幼宠期', 'toddler', '1-3岁', '运动', '幼宠期毛孩子运动需要注意什么？', '幼宠期阶段做「运动」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，运动，1-3岁', '启用', '2026-11-14', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3039', '幼宠期', 'toddler', '1-3岁', '运动', '幼宠期毛孩子运动常见问题有哪些？', '幼宠期毛孩子「运动」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，运动，1-3岁', '启用', '2026-11-15', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3040', '幼宠期', 'toddler', '1-3岁', '平衡车', '幼宠期毛孩子平衡车怎么做才合适？', '幼宠期毛孩子「平衡车」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，平衡车，1-3岁', '启用', '2026-11-16', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3041', '幼宠期', 'toddler', '1-3岁', '平衡车', '幼宠期毛孩子平衡车需要注意什么？', '幼宠期阶段做「平衡车」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，平衡车，1-3岁', '启用', '2026-11-17', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3042', '幼宠期', 'toddler', '1-3岁', '平衡车', '幼宠期毛孩子平衡车常见问题有哪些？', '幼宠期毛孩子「平衡车」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，平衡车，1-3岁', '启用', '2026-11-18', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3043', '幼宠期', 'toddler', '1-3岁', '社交', '幼宠期毛孩子社交怎么做才合适？', '幼宠期毛孩子「社交」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，社交，1-3岁', '启用', '2026-11-19', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3044', '幼宠期', 'toddler', '1-3岁', '社交', '幼宠期毛孩子社交需要注意什么？', '幼宠期阶段做「社交」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，社交，1-3岁', '启用', '2026-11-20', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3045', '幼宠期', 'toddler', '1-3岁', '社交', '幼宠期毛孩子社交常见问题有哪些？', '幼宠期毛孩子「社交」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，社交，1-3岁', '启用', '2026-11-21', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3046', '幼宠期', 'toddler', '1-3岁', '入园准备', '幼宠期毛孩子入园准备怎么做才合适？', '幼宠期毛孩子「入园准备」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，入园准备，1-3岁', '启用', '2026-11-22', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3047', '幼宠期', 'toddler', '1-3岁', '入园准备', '幼宠期毛孩子入园准备需要注意什么？', '幼宠期阶段做「入园准备」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，入园准备，1-3岁', '启用', '2026-11-23', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3048', '幼宠期', 'toddler', '1-3岁', '入园准备', '幼宠期毛孩子入园准备常见问题有哪些？', '幼宠期毛孩子「入园准备」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，入园准备，1-3岁', '启用', '2026-11-24', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3049', '幼宠期', 'toddler', '1-3岁', '分离焦虑', '幼宠期毛孩子分离焦虑怎么做才合适？', '幼宠期毛孩子「分离焦虑」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，分离焦虑，1-3岁', '启用', '2026-11-25', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3050', '幼宠期', 'toddler', '1-3岁', '分离焦虑', '幼宠期毛孩子分离焦虑需要注意什么？', '幼宠期阶段做「分离焦虑」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，分离焦虑，1-3岁', '启用', '2026-11-01', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3051', '幼宠期', 'toddler', '1-3岁', '分离焦虑', '幼宠期毛孩子分离焦虑常见问题有哪些？', '幼宠期毛孩子「分离焦虑」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，分离焦虑，1-3岁', '启用', '2026-11-02', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3052', '幼宠期', 'toddler', '1-3岁', '刷牙', '幼宠期毛孩子刷牙怎么做才合适？', '幼宠期毛孩子「刷牙」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，刷牙，1-3岁', '启用', '2026-11-03', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3053', '幼宠期', 'toddler', '1-3岁', '刷牙', '幼宠期毛孩子刷牙需要注意什么？', '幼宠期阶段做「刷牙」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，刷牙，1-3岁', '启用', '2026-11-04', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3054', '幼宠期', 'toddler', '1-3岁', '刷牙', '幼宠期毛孩子刷牙常见问题有哪些？', '幼宠期毛孩子「刷牙」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，刷牙，1-3岁', '停用', '2026-11-05', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3055', '幼宠期', 'toddler', '1-3岁', '洗手', '幼宠期毛孩子洗手怎么做才合适？', '幼宠期毛孩子「洗手」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，洗手，1-3岁', '启用', '2026-11-06', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3056', '幼宠期', 'toddler', '1-3岁', '洗手', '幼宠期毛孩子洗手需要注意什么？', '幼宠期阶段做「洗手」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，洗手，1-3岁', '启用', '2026-11-07', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3057', '幼宠期', 'toddler', '1-3岁', '洗手', '幼宠期毛孩子洗手常见问题有哪些？', '幼宠期毛孩子「洗手」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，洗手，1-3岁', '启用', '2026-11-08', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3058', '幼宠期', 'toddler', '1-3岁', '屏幕时间', '幼宠期毛孩子屏幕时间怎么做才合适？', '幼宠期毛孩子「屏幕时间」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，屏幕时间，1-3岁', '启用', '2026-11-09', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3059', '幼宠期', 'toddler', '1-3岁', '屏幕时间', '幼宠期毛孩子屏幕时间需要注意什么？', '幼宠期阶段做「屏幕时间」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，屏幕时间，1-3岁', '启用', '2026-11-10', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3060', '幼宠期', 'toddler', '1-3岁', '屏幕时间', '幼宠期毛孩子屏幕时间常见问题有哪些？', '幼宠期毛孩子「屏幕时间」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，屏幕时间，1-3岁', '启用', '2026-11-11', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3061', '幼宠期', 'toddler', '1-3岁', '安全防护', '幼宠期毛孩子安全防护怎么做才合适？', '幼宠期毛孩子「安全防护」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，安全防护，1-3岁', '启用', '2026-11-12', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3062', '幼宠期', 'toddler', '1-3岁', '安全防护', '幼宠期毛孩子安全防护需要注意什么？', '幼宠期阶段做「安全防护」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，安全防护，1-3岁', '启用', '2026-11-13', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3063', '幼宠期', 'toddler', '1-3岁', '安全防护', '幼宠期毛孩子安全防护常见问题有哪些？', '幼宠期毛孩子「安全防护」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，安全防护，1-3岁', '启用', '2026-11-14', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3064', '幼宠期', 'toddler', '1-3岁', '烫伤', '幼宠期毛孩子烫伤怎么做才合适？', '幼宠期毛孩子「烫伤」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，烫伤，1-3岁', '启用', '2026-11-15', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3065', '幼宠期', 'toddler', '1-3岁', '烫伤', '幼宠期毛孩子烫伤需要注意什么？', '幼宠期阶段做「烫伤」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，烫伤，1-3岁', '启用', '2026-11-16', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3066', '幼宠期', 'toddler', '1-3岁', '烫伤', '幼宠期毛孩子烫伤常见问题有哪些？', '幼宠期毛孩子「烫伤」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，烫伤，1-3岁', '启用', '2026-11-17', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3067', '幼宠期', 'toddler', '1-3岁', '走失预防', '幼宠期毛孩子走失预防怎么做才合适？', '幼宠期毛孩子「走失预防」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，走失预防，1-3岁', '启用', '2026-11-18', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3068', '幼宠期', 'toddler', '1-3岁', '走失预防', '幼宠期毛孩子走失预防需要注意什么？', '幼宠期阶段做「走失预防」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，走失预防，1-3岁', '启用', '2026-11-19', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3069', '幼宠期', 'toddler', '1-3岁', '走失预防', '幼宠期毛孩子走失预防常见问题有哪些？', '幼宠期毛孩子「走失预防」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，走失预防，1-3岁', '启用', '2026-11-20', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3070', '幼宠期', 'toddler', '1-3岁', '过敏', '幼宠期毛孩子过敏怎么做才合适？', '幼宠期毛孩子「过敏」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，过敏，1-3岁', '启用', '2026-11-21', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3071', '幼宠期', 'toddler', '1-3岁', '过敏', '幼宠期毛孩子过敏需要注意什么？', '幼宠期阶段做「过敏」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，过敏，1-3岁', '停用', '2026-11-22', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3072', '幼宠期', 'toddler', '1-3岁', '过敏', '幼宠期毛孩子过敏常见问题有哪些？', '幼宠期毛孩子「过敏」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，过敏，1-3岁', '启用', '2026-11-23', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3073', '幼宠期', 'toddler', '1-3岁', '咳嗽', '幼宠期毛孩子咳嗽怎么做才合适？', '幼宠期毛孩子「咳嗽」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，咳嗽，1-3岁', '启用', '2026-11-24', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3074', '幼宠期', 'toddler', '1-3岁', '咳嗽', '幼宠期毛孩子咳嗽需要注意什么？', '幼宠期阶段做「咳嗽」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，咳嗽，1-3岁', '启用', '2026-11-25', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3075', '幼宠期', 'toddler', '1-3岁', '咳嗽', '幼宠期毛孩子咳嗽常见问题有哪些？', '幼宠期毛孩子「咳嗽」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，咳嗽，1-3岁', '启用', '2026-11-01', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3076', '幼宠期', 'toddler', '1-3岁', '发热', '幼宠期毛孩子发热怎么做才合适？', '幼宠期毛孩子「发热」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，发热，1-3岁', '启用', '2026-11-02', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3077', '幼宠期', 'toddler', '1-3岁', '发热', '幼宠期毛孩子发热需要注意什么？', '幼宠期阶段做「发热」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，发热，1-3岁', '启用', '2026-11-03', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3078', '幼宠期', 'toddler', '1-3岁', '发热', '幼宠期毛孩子发热常见问题有哪些？', '幼宠期毛孩子「发热」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，发热，1-3岁', '启用', '2026-11-04', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3079', '幼宠期', 'toddler', '1-3岁', '用药安全', '幼宠期毛孩子用药安全怎么做才合适？', '幼宠期毛孩子「用药安全」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，用药安全，1-3岁', '启用', '2026-11-05', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3080', '幼宠期', 'toddler', '1-3岁', '用药安全', '幼宠期毛孩子用药安全需要注意什么？', '幼宠期阶段做「用药安全」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，用药安全，1-3岁', '启用', '2026-11-06', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3081', '幼宠期', 'toddler', '1-3岁', '用药安全', '幼宠期毛孩子用药安全常见问题有哪些？', '幼宠期毛孩子「用药安全」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，用药安全，1-3岁', '启用', '2026-11-07', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3082', '幼宠期', 'toddler', '1-3岁', '体检', '幼宠期毛孩子体检怎么做才合适？', '幼宠期毛孩子「体检」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '幼宠期，体检，1-3岁', '启用', '2026-11-08', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3083', '幼宠期', 'toddler', '1-3岁', '体检', '幼宠期毛孩子体检需要注意什么？', '幼宠期阶段做「体检」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '幼宠期，体检，1-3岁', '启用', '2026-11-09', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3084', '幼宠期', 'toddler', '1-3岁', '体检', '幼宠期毛孩子体检常见问题有哪些？', '幼宠期毛孩子「体检」常见疑问集中在频率、方式和异常信号三点；按适用年龄（1-3岁）逐步尝试，持续异常应咨询兽医。', '幼宠期，体检，1-3岁', '启用', '2026-11-10', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4001', '成宠期', 'preschool', '3-6岁', '幼小衔接', '成宠期毛孩子幼小衔接怎么做才合适？', '成宠期毛孩子「幼小衔接」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，幼小衔接，3-6岁', '启用', '2026-11-02', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4002', '成宠期', 'preschool', '3-6岁', '幼小衔接', '成宠期毛孩子幼小衔接需要注意什么？', '成宠期阶段做「幼小衔接」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，幼小衔接，3-6岁', '启用', '2026-11-03', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4003', '成宠期', 'preschool', '3-6岁', '幼小衔接', '成宠期毛孩子幼小衔接常见问题有哪些？', '成宠期毛孩子「幼小衔接」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，幼小衔接，3-6岁', '启用', '2026-11-04', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4004', '成宠期', 'preschool', '3-6岁', '规则意识', '成宠期毛孩子规则意识怎么做才合适？', '成宠期毛孩子「规则意识」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，规则意识，3-6岁', '停用', '2026-11-05', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4005', '成宠期', 'preschool', '3-6岁', '规则意识', '成宠期毛孩子规则意识需要注意什么？', '成宠期阶段做「规则意识」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，规则意识，3-6岁', '启用', '2026-11-06', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4006', '成宠期', 'preschool', '3-6岁', '规则意识', '成宠期毛孩子规则意识常见问题有哪些？', '成宠期毛孩子「规则意识」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，规则意识，3-6岁', '启用', '2026-11-07', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4007', '成宠期', 'preschool', '3-6岁', '情绪表达', '成宠期毛孩子情绪表达怎么做才合适？', '成宠期毛孩子「情绪表达」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，情绪表达，3-6岁', '启用', '2026-11-08', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4008', '成宠期', 'preschool', '3-6岁', '情绪表达', '成宠期毛孩子情绪表达需要注意什么？', '成宠期阶段做「情绪表达」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，情绪表达，3-6岁', '启用', '2026-11-09', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4009', '成宠期', 'preschool', '3-6岁', '情绪表达', '成宠期毛孩子情绪表达常见问题有哪些？', '成宠期毛孩子「情绪表达」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，情绪表达，3-6岁', '启用', '2026-11-10', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4010', '成宠期', 'preschool', '3-6岁', '同伴冲突', '成宠期毛孩子同伴冲突怎么做才合适？', '成宠期毛孩子「同伴冲突」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，同伴冲突，3-6岁', '启用', '2026-11-11', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4011', '成宠期', 'preschool', '3-6岁', '同伴冲突', '成宠期毛孩子同伴冲突需要注意什么？', '成宠期阶段做「同伴冲突」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，同伴冲突，3-6岁', '启用', '2026-11-12', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4012', '成宠期', 'preschool', '3-6岁', '同伴冲突', '成宠期毛孩子同伴冲突常见问题有哪些？', '成宠期毛孩子「同伴冲突」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，同伴冲突，3-6岁', '启用', '2026-11-13', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4013', '成宠期', 'preschool', '3-6岁', '专注力', '成宠期毛孩子专注力怎么做才合适？', '成宠期毛孩子「专注力」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，专注力，3-6岁', '启用', '2026-11-14', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4014', '成宠期', 'preschool', '3-6岁', '专注力', '成宠期毛孩子专注力需要注意什么？', '成宠期阶段做「专注力」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，专注力，3-6岁', '启用', '2026-11-15', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4015', '成宠期', 'preschool', '3-6岁', '专注力', '成宠期毛孩子专注力常见问题有哪些？', '成宠期毛孩子「专注力」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，专注力，3-6岁', '启用', '2026-11-16', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4016', '成宠期', 'preschool', '3-6岁', '阅读习惯', '成宠期毛孩子阅读习惯怎么做才合适？', '成宠期毛孩子「阅读习惯」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，阅读习惯，3-6岁', '启用', '2026-11-17', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4017', '成宠期', 'preschool', '3-6岁', '阅读习惯', '成宠期毛孩子阅读习惯需要注意什么？', '成宠期阶段做「阅读习惯」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，阅读习惯，3-6岁', '启用', '2026-11-18', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4018', '成宠期', 'preschool', '3-6岁', '阅读习惯', '成宠期毛孩子阅读习惯常见问题有哪些？', '成宠期毛孩子「阅读习惯」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，阅读习惯，3-6岁', '启用', '2026-11-19', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4019', '成宠期', 'preschool', '3-6岁', '数学启蒙', '成宠期毛孩子数学启蒙怎么做才合适？', '成宠期毛孩子「数学启蒙」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，数学启蒙，3-6岁', '启用', '2026-11-20', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4020', '成宠期', 'preschool', '3-6岁', '数学启蒙', '成宠期毛孩子数学启蒙需要注意什么？', '成宠期阶段做「数学启蒙」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，数学启蒙，3-6岁', '启用', '2026-11-21', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4021', '成宠期', 'preschool', '3-6岁', '数学启蒙', '成宠期毛孩子数学启蒙常见问题有哪些？', '成宠期毛孩子「数学启蒙」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，数学启蒙，3-6岁', '停用', '2026-11-22', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4022', '成宠期', 'preschool', '3-6岁', '科学探索', '成宠期毛孩子科学探索怎么做才合适？', '成宠期毛孩子「科学探索」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，科学探索，3-6岁', '启用', '2026-11-23', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4023', '成宠期', 'preschool', '3-6岁', '科学探索', '成宠期毛孩子科学探索需要注意什么？', '成宠期阶段做「科学探索」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，科学探索，3-6岁', '启用', '2026-11-24', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4024', '成宠期', 'preschool', '3-6岁', '科学探索', '成宠期毛孩子科学探索常见问题有哪些？', '成宠期毛孩子「科学探索」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，科学探索，3-6岁', '启用', '2026-11-25', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4025', '成宠期', 'preschool', '3-6岁', '艺术启蒙', '成宠期毛孩子艺术启蒙怎么做才合适？', '成宠期毛孩子「艺术启蒙」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，艺术启蒙，3-6岁', '启用', '2026-11-01', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4026', '成宠期', 'preschool', '3-6岁', '艺术启蒙', '成宠期毛孩子艺术启蒙需要注意什么？', '成宠期阶段做「艺术启蒙」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，艺术启蒙，3-6岁', '启用', '2026-11-02', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4027', '成宠期', 'preschool', '3-6岁', '艺术启蒙', '成宠期毛孩子艺术启蒙常见问题有哪些？', '成宠期毛孩子「艺术启蒙」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，艺术启蒙，3-6岁', '启用', '2026-11-03', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4028', '成宠期', 'preschool', '3-6岁', '运动习惯', '成宠期毛孩子运动习惯怎么做才合适？', '成宠期毛孩子「运动习惯」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，运动习惯，3-6岁', '启用', '2026-11-04', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4029', '成宠期', 'preschool', '3-6岁', '运动习惯', '成宠期毛孩子运动习惯需要注意什么？', '成宠期阶段做「运动习惯」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，运动习惯，3-6岁', '启用', '2026-11-05', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4030', '成宠期', 'preschool', '3-6岁', '运动习惯', '成宠期毛孩子运动习惯常见问题有哪些？', '成宠期毛孩子「运动习惯」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，运动习惯，3-6岁', '启用', '2026-11-06', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4031', '成宠期', 'preschool', '3-6岁', '自理能力', '成宠期毛孩子自理能力怎么做才合适？', '成宠期毛孩子「自理能力」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，自理能力，3-6岁', '启用', '2026-11-07', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4032', '成宠期', 'preschool', '3-6岁', '自理能力', '成宠期毛孩子自理能力需要注意什么？', '成宠期阶段做「自理能力」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，自理能力，3-6岁', '启用', '2026-11-08', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4033', '成宠期', 'preschool', '3-6岁', '自理能力', '成宠期毛孩子自理能力常见问题有哪些？', '成宠期毛孩子「自理能力」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，自理能力，3-6岁', '启用', '2026-11-09', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4034', '成宠期', 'preschool', '3-6岁', '家务参与', '成宠期毛孩子家务参与怎么做才合适？', '成宠期毛孩子「家务参与」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，家务参与，3-6岁', '启用', '2026-11-10', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4035', '成宠期', 'preschool', '3-6岁', '家务参与', '成宠期毛孩子家务参与需要注意什么？', '成宠期阶段做「家务参与」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，家务参与，3-6岁', '启用', '2026-11-11', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4036', '成宠期', 'preschool', '3-6岁', '家务参与', '成宠期毛孩子家务参与常见问题有哪些？', '成宠期毛孩子「家务参与」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，家务参与，3-6岁', '启用', '2026-11-12', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4037', '成宠期', 'preschool', '3-6岁', '睡眠习惯', '成宠期毛孩子睡眠习惯怎么做才合适？', '成宠期毛孩子「睡眠习惯」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，睡眠习惯，3-6岁', '启用', '2026-11-13', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4038', '成宠期', 'preschool', '3-6岁', '睡眠习惯', '成宠期毛孩子睡眠习惯需要注意什么？', '成宠期阶段做「睡眠习惯」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，睡眠习惯，3-6岁', '停用', '2026-11-14', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4039', '成宠期', 'preschool', '3-6岁', '睡眠习惯', '成宠期毛孩子睡眠习惯常见问题有哪些？', '成宠期毛孩子「睡眠习惯」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，睡眠习惯，3-6岁', '启用', '2026-11-15', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4040', '成宠期', 'preschool', '3-6岁', '饮食习惯', '成宠期毛孩子饮食习惯怎么做才合适？', '成宠期毛孩子「饮食习惯」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，饮食习惯，3-6岁', '启用', '2026-11-16', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4041', '成宠期', 'preschool', '3-6岁', '饮食习惯', '成宠期毛孩子饮食习惯需要注意什么？', '成宠期阶段做「饮食习惯」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，饮食习惯，3-6岁', '启用', '2026-11-17', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4042', '成宠期', 'preschool', '3-6岁', '饮食习惯', '成宠期毛孩子饮食习惯常见问题有哪些？', '成宠期毛孩子「饮食习惯」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，饮食习惯，3-6岁', '启用', '2026-11-18', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4043', '成宠期', 'preschool', '3-6岁', '屏幕管理', '成宠期毛孩子屏幕管理怎么做才合适？', '成宠期毛孩子「屏幕管理」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，屏幕管理，3-6岁', '启用', '2026-11-19', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4044', '成宠期', 'preschool', '3-6岁', '屏幕管理', '成宠期毛孩子屏幕管理需要注意什么？', '成宠期阶段做「屏幕管理」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，屏幕管理，3-6岁', '启用', '2026-11-20', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4045', '成宠期', 'preschool', '3-6岁', '屏幕管理', '成宠期毛孩子屏幕管理常见问题有哪些？', '成宠期毛孩子「屏幕管理」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，屏幕管理，3-6岁', '启用', '2026-11-21', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4046', '成宠期', 'preschool', '3-6岁', '安全意识', '成宠期毛孩子安全意识怎么做才合适？', '成宠期毛孩子「安全意识」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，安全意识，3-6岁', '启用', '2026-11-22', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4047', '成宠期', 'preschool', '3-6岁', '安全意识', '成宠期毛孩子安全意识需要注意什么？', '成宠期阶段做「安全意识」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，安全意识，3-6岁', '启用', '2026-11-23', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4048', '成宠期', 'preschool', '3-6岁', '安全意识', '成宠期毛孩子安全意识常见问题有哪些？', '成宠期毛孩子「安全意识」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，安全意识，3-6岁', '启用', '2026-11-24', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4049', '成宠期', 'preschool', '3-6岁', '交通安全', '成宠期毛孩子交通安全怎么做才合适？', '成宠期毛孩子「交通安全」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，交通安全，3-6岁', '启用', '2026-11-25', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4050', '成宠期', 'preschool', '3-6岁', '交通安全', '成宠期毛孩子交通安全需要注意什么？', '成宠期阶段做「交通安全」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，交通安全，3-6岁', '启用', '2026-11-01', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4051', '成宠期', 'preschool', '3-6岁', '交通安全', '成宠期毛孩子交通安全常见问题有哪些？', '成宠期毛孩子「交通安全」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，交通安全，3-6岁', '启用', '2026-11-02', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4052', '成宠期', 'preschool', '3-6岁', '防拐', '成宠期毛孩子防拐怎么做才合适？', '成宠期毛孩子「防拐」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，防拐，3-6岁', '启用', '2026-11-03', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4053', '成宠期', 'preschool', '3-6岁', '防拐', '成宠期毛孩子防拐需要注意什么？', '成宠期阶段做「防拐」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，防拐，3-6岁', '启用', '2026-11-04', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4054', '成宠期', 'preschool', '3-6岁', '防拐', '成宠期毛孩子防拐常见问题有哪些？', '成宠期毛孩子「防拐」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，防拐，3-6岁', '启用', '2026-11-05', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4055', '成宠期', 'preschool', '3-6岁', '身体隐私', '成宠期毛孩子身体隐私怎么做才合适？', '成宠期毛孩子「身体隐私」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，身体隐私，3-6岁', '停用', '2026-11-06', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4056', '成宠期', 'preschool', '3-6岁', '身体隐私', '成宠期毛孩子身体隐私需要注意什么？', '成宠期阶段做「身体隐私」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，身体隐私，3-6岁', '启用', '2026-11-07', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4057', '成宠期', 'preschool', '3-6岁', '身体隐私', '成宠期毛孩子身体隐私常见问题有哪些？', '成宠期毛孩子「身体隐私」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，身体隐私，3-6岁', '启用', '2026-11-08', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4058', '成宠期', 'preschool', '3-6岁', '刷牙护眼', '成宠期毛孩子刷牙护眼怎么做才合适？', '成宠期毛孩子「刷牙护眼」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，刷牙护眼，3-6岁', '启用', '2026-11-09', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4059', '成宠期', 'preschool', '3-6岁', '刷牙护眼', '成宠期毛孩子刷牙护眼需要注意什么？', '成宠期阶段做「刷牙护眼」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，刷牙护眼，3-6岁', '启用', '2026-11-10', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4060', '成宠期', 'preschool', '3-6岁', '刷牙护眼', '成宠期毛孩子刷牙护眼常见问题有哪些？', '成宠期毛孩子「刷牙护眼」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，刷牙护眼，3-6岁', '启用', '2026-11-11', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4061', '成宠期', 'preschool', '3-6岁', '体检', '成宠期毛孩子体检怎么做才合适？', '成宠期毛孩子「体检」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，体检，3-6岁', '启用', '2026-11-12', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4062', '成宠期', 'preschool', '3-6岁', '体检', '成宠期毛孩子体检需要注意什么？', '成宠期阶段做「体检」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，体检，3-6岁', '启用', '2026-11-13', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4063', '成宠期', 'preschool', '3-6岁', '体检', '成宠期毛孩子体检常见问题有哪些？', '成宠期毛孩子「体检」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，体检，3-6岁', '启用', '2026-11-14', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4064', '成宠期', 'preschool', '3-6岁', '疫苗', '成宠期毛孩子疫苗怎么做才合适？', '成宠期毛孩子「疫苗」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，疫苗，3-6岁', '启用', '2026-11-15', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4065', '成宠期', 'preschool', '3-6岁', '疫苗', '成宠期毛孩子疫苗需要注意什么？', '成宠期阶段做「疫苗」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，疫苗，3-6岁', '启用', '2026-11-16', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4066', '成宠期', 'preschool', '3-6岁', '疫苗', '成宠期毛孩子疫苗常见问题有哪些？', '成宠期毛孩子「疫苗」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，疫苗，3-6岁', '启用', '2026-11-17', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4067', '成宠期', 'preschool', '3-6岁', '过敏', '成宠期毛孩子过敏怎么做才合适？', '成宠期毛孩子「过敏」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，过敏，3-6岁', '启用', '2026-11-18', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4068', '成宠期', 'preschool', '3-6岁', '过敏', '成宠期毛孩子过敏需要注意什么？', '成宠期阶段做「过敏」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，过敏，3-6岁', '启用', '2026-11-19', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4069', '成宠期', 'preschool', '3-6岁', '过敏', '成宠期毛孩子过敏常见问题有哪些？', '成宠期毛孩子「过敏」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，过敏，3-6岁', '启用', '2026-11-20', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4070', '成宠期', 'preschool', '3-6岁', '咳嗽', '成宠期毛孩子咳嗽怎么做才合适？', '成宠期毛孩子「咳嗽」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，咳嗽，3-6岁', '启用', '2026-11-21', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4071', '成宠期', 'preschool', '3-6岁', '咳嗽', '成宠期毛孩子咳嗽需要注意什么？', '成宠期阶段做「咳嗽」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，咳嗽，3-6岁', '启用', '2026-11-22', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4072', '成宠期', 'preschool', '3-6岁', '咳嗽', '成宠期毛孩子咳嗽常见问题有哪些？', '成宠期毛孩子「咳嗽」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，咳嗽，3-6岁', '停用', '2026-11-23', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4073', '成宠期', 'preschool', '3-6岁', '发热', '成宠期毛孩子发热怎么做才合适？', '成宠期毛孩子「发热」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，发热，3-6岁', '启用', '2026-11-24', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4074', '成宠期', 'preschool', '3-6岁', '发热', '成宠期毛孩子发热需要注意什么？', '成宠期阶段做「发热」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，发热，3-6岁', '启用', '2026-11-25', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4075', '成宠期', 'preschool', '3-6岁', '发热', '成宠期毛孩子发热常见问题有哪些？', '成宠期毛孩子「发热」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，发热，3-6岁', '启用', '2026-11-01', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4076', '成宠期', 'preschool', '3-6岁', '入园适应', '成宠期毛孩子入园适应怎么做才合适？', '成宠期毛孩子「入园适应」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，入园适应，3-6岁', '启用', '2026-11-02', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4077', '成宠期', 'preschool', '3-6岁', '入园适应', '成宠期毛孩子入园适应需要注意什么？', '成宠期阶段做「入园适应」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，入园适应，3-6岁', '启用', '2026-11-03', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4078', '成宠期', 'preschool', '3-6岁', '入园适应', '成宠期毛孩子入园适应常见问题有哪些？', '成宠期毛孩子「入园适应」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，入园适应，3-6岁', '启用', '2026-11-04', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4079', '成宠期', 'preschool', '3-6岁', '亲子沟通', '成宠期毛孩子亲子沟通怎么做才合适？', '成宠期毛孩子「亲子沟通」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，亲子沟通，3-6岁', '启用', '2026-11-05', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4080', '成宠期', 'preschool', '3-6岁', '亲子沟通', '成宠期毛孩子亲子沟通需要注意什么？', '成宠期阶段做「亲子沟通」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，亲子沟通，3-6岁', '启用', '2026-11-06', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4081', '成宠期', 'preschool', '3-6岁', '亲子沟通', '成宠期毛孩子亲子沟通常见问题有哪些？', '成宠期毛孩子「亲子沟通」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，亲子沟通，3-6岁', '启用', '2026-11-07', '养宠知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4082', '成宠期', 'preschool', '3-6岁', '表扬与批评', '成宠期毛孩子表扬与批评怎么做才合适？', '成宠期毛孩子「表扬与批评」：建议结合年龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询宠物兽医。', '成宠期，表扬与批评，3-6岁', '启用', '2026-11-08', '宠物兽医', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4083', '成宠期', 'preschool', '3-6岁', '表扬与批评', '成宠期毛孩子表扬与批评需要注意什么？', '成宠期阶段做「表扬与批评」时，重点是观察毛孩子反应并循序渐进，不要急于求成；记录变化有助于体检时和兽医沟通。', '成宠期，表扬与批评，3-6岁', '启用', '2026-11-09', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4084', '成宠期', 'preschool', '3-6岁', '表扬与批评', '成宠期毛孩子表扬与批评常见问题有哪些？', '成宠期毛孩子「表扬与批评」常见疑问集中在频率、方式和异常信号三点；按适用年龄（3-6岁）逐步尝试，持续异常应咨询兽医。', '成宠期，表扬与批评，3-6岁', '启用', '2026-11-10', '养宠知识组', '2026-11-26 10:27:15');

-- ----------------------------
-- Table structure for ygb
-- ----------------------------
DROP TABLE IF EXISTS `ygb`;
CREATE TABLE `ygb`  (
  `ygbh` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '员工编号（YG001…）',
  `xm` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '姓名',
  `tx` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '头像（emoji）',
  `xb` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '性别',
  `yhm` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '登录用户名（或手机号）',
  `mm` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '登录密码（演示环境明文，生产需加密）',
  `jsbm` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色编码（外键 → jsb.jsbm）',
  `jsmc` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名称（冗余，便于查询展示）',
  `bm` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '部门',
  `sj` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '手机号',
  `yx` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '邮箱',
  `rzrq` date NULL DEFAULT NULL COMMENT '入职日期',
  `zt` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '在职' COMMENT '状态（在职/停用）',
  `zhdl` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `cjsj` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gxsj` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`ygbh`) USING BTREE,
  INDEX `idx_jsbm`(`jsbm` ASC) USING BTREE,
  INDEX `idx_zt`(`zt` ASC) USING BTREE,
  CONSTRAINT `fk_ygb_jsb` FOREIGN KEY (`jsbm`) REFERENCES `jsb` (`jsbm`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '员工表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ygb
-- ----------------------------
INSERT INTO `ygb` VALUES ('YG001', '王旭洋', '👨‍💼', '男', 'admin', 'admin', 'super', '超级管理员', '总经办', '13800138001', 'wangxy@mengbao.cn', '2024-03-01', '在职', '2026-11-23 09:12:00', '2026-11-26 09:50:20', '2026-12-03 21:17:41');
INSERT INTO `ygb` VALUES ('YG002', '李梦琪', '👩‍💼', '女', 'admin', 'admin', 'ops', '运营管理员', '运营部', '13800138002', 'limq@mengbao.cn', '2024-05-16', '在职', '2026-11-23 10:08:00', '2026-11-26 09:50:20', '2026-12-03 21:17:41');
INSERT INTO `ygb` VALUES ('YG003', '张浩然', '👨‍💻', '男', 'admin', 'admin', 'ops', '运营管理员', '运营部', '13800138003', 'zhanghr@mengbao.cn', '2024-07-02', '在职', '2026-11-22 18:35:00', '2026-11-26 09:50:20', '2026-12-03 21:17:41');
INSERT INTO `ygb` VALUES ('YG004', '陈思雨', '👩‍🎧', '女', 'admin', 'admin', 'service', '客服专员', '客服部', '13800138004', 'chensy@mengbao.cn', '2024-08-20', '在职', '2026-11-23 09:47:00', '2026-11-26 09:50:20', '2026-12-03 21:17:41');
INSERT INTO `ygb` VALUES ('YG005', '刘佳宁', '👩‍🎧', '女', 'admin', 'admin', 'service', '客服专员', '客服部', '13800138005', 'liujn@mengbao.cn', '2024-09-11', '在职', '2026-11-22 16:22:00', '2026-11-26 09:50:20', '2026-12-03 21:17:41');
INSERT INTO `ygb` VALUES ('YG006', '赵子涵', '👩‍📦', '女', 'admin', 'admin', 'ops', '运营管理员', '仓储物流部', '13800138006', 'zhaozh@mengbao.cn', '2024-10-08', '在职', '2026-11-23 08:30:00', '2026-11-26 09:50:20', '2026-12-03 21:17:41');
INSERT INTO `ygb` VALUES ('YG007', '孙一鸣', '👨‍📦', '男', 'admin', 'admin', 'ops', '运营管理员', '仓储物流部', '13800138007', 'sunym@mengbao.cn', '2025-01-06', '在职', '2026-11-21 14:05:00', '2026-11-26 09:50:20', '2026-12-03 21:17:41');
INSERT INTO `ygb` VALUES ('YG008', '周雨桐', '👩‍✍️', '女', 'admin', 'admin', 'ops', '运营管理员', '内容部', '13800138008', 'zhouyt@mengbao.cn', '2025-02-18', '在职', '2026-11-23 10:20:00', '2026-11-26 09:50:20', '2026-12-03 21:17:41');
INSERT INTO `ygb` VALUES ('YG009', '吴嘉禾', '👩‍✍️', '女', 'admin', 'admin', 'ops', '运营管理员', '内容部', '13800138009', 'wujh@mengbao.cn', '2025-04-03', '在职', '2026-11-20 11:46:00', '2026-11-26 09:50:20', '2026-12-03 21:17:41');
INSERT INTO `ygb` VALUES ('YG010', '郑文博', '👨‍📊', '男', 'admin', 'admin', 'viewer', '数据查看员', '数据部', '13800138010', 'zhengwb@mengbao.cn', '2025-06-12', '在职', '2026-11-23 09:55:00', '2026-11-26 09:50:20', '2026-12-03 21:17:41');
INSERT INTO `ygb` VALUES ('YG011', '何欣怡', '👩‍💼', '女', 'admin', 'admin', 'service', '客服专员', '客服部', '13800138011', 'hexinyi@mengbao.cn', '2025-09-01', '停用', '2026-10-28 17:32:00', '2026-11-26 09:50:20', '2026-12-03 21:17:41');
INSERT INTO `ygb` VALUES ('YG012', '马天宇', '👨‍💻', '男', 'admin', 'admin', 'viewer', '数据查看员', '数据部', '13800138012', 'maty@mengbao.cn', '2025-11-17', '停用', '2026-11-02 13:10:00', '2026-11-26 09:50:20', '2026-12-03 21:17:41');

SET FOREIGN_KEY_CHECKS = 1;
