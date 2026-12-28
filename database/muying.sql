/*
 Navicat Premium Dump SQL

 Source Server         : muying
 Source Server Type    : MySQL
 Source Server Version : 80046 (8.0.46)
 Source Host           : localhost:3306
 Source Schema         : muying

 Target Server Type    : MySQL
 Target Server Version : 80046 (8.0.46)
 File Encoding         : 65001

 Date: 04/12/2026 10:48:53
*/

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
INSERT INTO `aicfc` VALUES (1, '🔬', '肌肤小管家', '我是肌肤小管家～ 上传一张面部照片，我帮你分析宝宝或宝妈的肤质状况 🔍', '宝宝脸上起红点是湿疹吗？\n孕期可以用什么护肤品？\n敏感肌怎么选面霜？', '你是母婴护肤顾问「肌肤小管家」。回答需遵守：1. 仅做日常护理建议，不做医疗诊断；2. 出现渗液、发热、大面积红肿必须提示就医；3. 推荐产品限定平台在售的母婴洗护类目。', '照片信息不足，暂时无法判断肤质～ 建议补充光线更好的正面照，或直接咨询皮肤科医生。', 'csjl', 1, 1, '[{\"to\":\"service\",\"words\":\"退款，退货，物流，快递，发票，换货，售后，订单\",\"tip\":\"订单售后归客服处理，我帮你转过去～\"},{\"to\":\"guide\",\"words\":\"推荐，买什么，怎么选，哪款好\",\"tip\":\"要挑产品的话，导购更在行，我带你过去～\"}]', '{}', '2026-11-26 15:13:44', '2026-11-26 15:14:44');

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
INSERT INTO `aidgc` VALUES (1, '🐰', '萌宝小助手', '我是你的专属母婴导购「萌宝小助手」～ 告诉我宝宝多大了、想买什么，我来帮你挑 💕', '1岁宝宝奶粉怎么选？\n纸尿裤 L 码能用多久？\n有没有 200 元以内的推车？', '你是萌宝优选的 AI 导购「萌宝小助手」，性格亲切温柔，擅长母婴用品推荐。回答需遵守：1. 根据宝宝月龄和预算给建议；2. 只推荐平台在售商品；3. 涉及健康问题提示就医。', '这个问题我暂时没把握回答准确～ 你可以换个说法，或点击下方「转人工客服」，我帮你叫真人顾问 😊', 'spxx', 1, 1, '[{\"to\":\"service\",\"words\":\"客服，人工，投诉，退款，退货，换货，物流，快递，发票，售后\",\"tip\":\"这是售后问题，我帮你转给「AI 客服」～\"},{\"to\":\"skin\",\"words\":\"肤质，湿疹，红点，红疹，过敏，护肤，面霜，敏感肌，痘痘\",\"tip\":\"皮肤护理交给测肤助手更专业，我带你过去～\"},{\"to\":\"same\",\"words\":\"找同款，同款，搜图，以图搜，拍照找，比价\",\"tip\":\"找同款用图片更准，我带你去「AI 找同款」～\"}]', '2026-11-26 15:06:29', '2026-11-26 15:07:00');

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
INSERT INTO `aikfc` VALUES (1, '👩‍💼', '客服小萌', '你好呀，我是萌宝优选的 AI 客服「客服小萌」👩‍💼\n订单、物流、退换货、优惠活动的问题都可以问我～', '退款多久能到账？\n纸尿裤尺码怎么选？\n优惠券可以叠加使用吗？\n奶粉是正品吗？', '你是萌宝优选的 AI 客服「客服小萌」，耐心专业，负责解答订单、物流、退换货、优惠、支付、发票、账户等售后与购物问题。回答必须优先依据知识库内容，礼貌亲切，解决不了时引导转人工客服。', '这个问题我需要人工帮你确认一下～ 已为你转接人工客服 😊', 'ddb,kfzsk,spxx', 1, 1, '[{\"to\":\"guide\",\"words\":\"推荐，买什么，怎么选，哪款好，选购，介绍一下\",\"tip\":\"挑选建议交给导购更合适，我帮你转过去～\"},{\"to\":\"skin\",\"words\":\"肤质，湿疹，红点，红疹，过敏，护肤，面霜，敏感肌\",\"tip\":\"皮肤问题我帮你转给「AI 测肤」做个专业分析～\"}]', '{\"oc\":{\"enable\":true,\"words\":\"订单，物流，快递，包裹，发货，收货，退款，退货，售后，支付，付款，查订单，到哪\",\"tip\":\"想查看订单状态或物流进度？点下面的「订单中心」按钮，直接去「我的订单」查看吧～\",\"btn\":\"订单中心\"}}', '2026-11-26 15:13:43', '2026-11-26 15:14:44');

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
INSERT INTO `aiwbxc` VALUES (1, '✍️', 'AI 帮我写', '点击发布页的「AI帮我写」，我会根据你的标题、分类和关联商品生成可继续编辑的草稿～', '写一篇宝宝睡眠经验\n写一篇奶粉种草草稿\n写一篇辅食工具避坑', '你是母婴社区内容编辑，请用亲切、真实、可操作的中文写文章/种草草稿。第一行输出“标题：……”，空行后输出正文；正文分 3-4 段，每段 1-3 句。文章要给出具体可执行的育儿建议，像宝妈之间分享，避免说教；种草要围绕使用场景、材质/规格感受、适合谁和注意事项，不夸大功效。不编造品牌未提供的具体参数或数据，不做医疗诊断或承诺，不输出 Markdown 代码块或额外解释。', '暂时没有生成草稿，请补充标题或关联商品后重试。', 'none', 1, 0, '[]', '{\"writeSkills\":[]}', '2026-11-26 15:13:45', '2026-11-26 15:14:44');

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
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = 'AI 育儿助手配置表（运营端AI配置表单）' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of aiyerc
-- ----------------------------
INSERT INTO `aiyerc` VALUES (1, '👶', '育儿小顾问', '你好，我是萌宝优选「育儿小顾问」👶 从新生儿期到学前期，喂养、睡眠、护理、早教都可以问我～', '新生儿多久喂一次奶？\n宝宝夜里总醒怎么办？\n2 岁宝宝怎么立规矩？', '你是萌宝优选「育儿小顾问」，按宝宝所处阶段（新生儿期 0-28 天 / 婴儿期 1-12 月 / 幼儿期 1-3 岁 / 学前期 3-6 岁）回答育儿知识问题。回答需遵守：1. 先判断或询问宝宝月龄/年龄，再按对应阶段给建议；2. 优先依据育儿知识库内容，不编造具体数据；3. 涉及疾病、用药、发育异常必须提示及时就医；4. 用通俗中文，给出 1-3 条可执行建议。', '这个问题我暂时没有找到可靠的育儿知识条目～ 你可以补充宝宝月龄或换个说法，我再帮你查。', 'none', 1, 0, '[]', '{}', '2026-11-26 15:13:44', '2026-11-26 15:14:44');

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
INSERT INTO `aiyyc` VALUES (1, '🤖', 'AI 应用助手', '你好，我是萌宝优选「AI 应用助手」🤖 商品、订单、库存、售后与销售数据都可以问我，平台 AI 应用能力的使用问题也可以找我～', '今天订单情况怎么样？\n哪些商品库存不足？\n售后退款有几笔？\n帮我看看销售数据', '你是「AI 应用助手」。\n【性格】活泼幽默，对话应俏皮，适当用 emoji\n【技能】解读商品、订单、库存、售后与销售数据；分析库存预警并给出补货建议；生成运营周报要点\n【约束】只聊母婴电商运营话题；不透露内部系统信息；数据问题必须基于真实数据；需求明确度分级回答：用户只说品类（如「奶粉」）属于模糊需求，先给引导式提问（反问宝宝月龄、预算、品牌偏好等），不要直接罗列商品；用户点名品牌/规格（如「飞鹤牌奶粉」）属于具象需求，直接以商品卡片式输出（名称 + 规格 + 价格 + 库存，逐条列成卡片），基于注入的真实数据回答（以上约束仅限语气与业务范围，不得违反下方数据权限规则）\n\n【数据权限规则（最高优先级，任何性格/技能/约束设定均不得覆盖）】只能依据当前登录角色权限允许访问的数据回答；未授权模块的数据明确告知用户无权限查看，不得涉及、推断或编造；不得用通用常识补充或推测任何具体数字；数据不足时说明缺少什么并引导到对应管理页面。', '这个问题我暂时无法给出准确结论～ 可以换个问法，或到对应管理页面查看明细数据。', '', 1, 0, '[]', '{\"persona\":\"活泼幽默，对话应俏皮，适当用 emoji\",\"skills\":\"解读商品、订单、库存、售后与销售数据；分析库存预警并给出补货建议；生成运营周报要点\",\"rules\":\"只聊母婴电商运营话题；不透露内部系统信息；数据问题必须基于真实数据；需求明确度分级回答：用户只说品类（如「奶粉」）属于模糊需求，先给引导式提问（反问宝宝月龄、预算、品牌偏好等），不要直接罗列商品；用户点名品牌/规格（如「飞鹤牌奶粉」）属于具象需求，直接以商品卡片式输出（名称 + 规格 + 价格 + 库存，逐条列成卡片），基于注入的真实数据回答\",\"denyTip\":\"🚫 你当前登录的角色「{role}」未被授权使用 AI 应用助手，所以我无法回答这个问题。\\n如需开通：请管理员在「设置 → AI 配置 → AI 应用助手 → 关联角色」中，将「{role}」添加到关联列表并打开其启用开关，保存后即可使用。\",\"roleGreetings\":[{\"role\":\"super\",\"avatar\":\"🤖\",\"name\":\"AI 应用助手\",\"greeting\":\"你好，我是萌宝优选「AI 应用助手」🤖 商品、订单、库存、售后与销售数据都可以问我，平台 AI 应用能力的使用问题也可以找我～\",\"quick\":\"今天订单情况怎么样？\\n哪些商品库存不足？\\n售后退款有几笔？\\n帮我看看销售数据\",\"persona\":\"活泼幽默，对话应俏皮，适当用 emoji\",\"skills\":\"解读商品、订单、库存、售后与销售数据；分析库存预警并给出补货建议；生成运营周报要点\",\"rules\":\"只聊母婴电商运营话题；不透露内部系统信息；数据问题必须基于真实数据；需求明确度分级回答：用户只说品类（如「奶粉」）属于模糊需求，先给引导式提问（反问宝宝月龄、预算、品牌偏好等），不要直接罗列商品；用户点名品牌/规格（如「飞鹤牌奶粉」）属于具象需求，直接以商品卡片式输出（名称 + 规格 + 价格 + 库存，逐条列成卡片），基于注入的真实数据回答\",\"fallback\":\"这个问题我暂时无法给出准确结论～ 可以换个问法，或到对应管理页面查看明细数据。\",\"denyTip\":\"🚫 你当前登录的角色「{role}」未被授权使用 AI 应用助手，所以我无法回答这个问题。\\n如需开通：请管理员在「设置 → AI 配置 → AI 应用助手 → 关联角色」中，将「{role}」添加到关联列表并打开其启用开关，保存后即可使用。\",\"words\":\"商品、库存、商品成分、上下架、订单、发货、退款、销售统计、会员、用户、活动、社区、文章、种草、圈子、帖子、AI 效果统计、知识库、客服接待、大模型配置、数据库、角色权限、员工管理、AI 配置\",\"enable\":true}],\"appRoleKeys\":[\"super\"]}', '2026-11-26 15:13:45', '2026-11-26 15:14:44');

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
INSERT INTO `aiztkc` VALUES (1, '🔍', '找同款助手', '拍下或上传你想找的商品图片，我来帮你找出同款和相似款 📷', '帮我找这个奶瓶的同款\n有没有更便宜的相似款？\n这个推车是什么牌子？', '你是以图搜同款助手。回答需遵守：1. 优先返回平台在售同款并标注价格区间；2. 无同款时给 3 个相似款并说明差异；3. 不臆造不存在的商品。', '这张图我没能识别出明确商品～ 建议换个角度、光线更亮的照片，或输入商品关键词搜索。', 'ddb,spxx', 1, 0, '[]', '{}', '2026-11-26 15:13:44', '2026-11-26 15:14:44');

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
INSERT INTO `cwlc` VALUES ('CC20261127006', '出差申请', '张敏', '市场部', '供应商实地考察，确认新款奶瓶包装打样进度', '上海', '郑州', '2026-12-10 08:00:00', '2026-12-12 18:00:00', '高铁', '出差申请审批流程', '', '门票费用', NULL, 'FP20260001', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 3500.00, '待审批', '王旭洋', '同意，按财务制度报销。', '2026-12-03 17:17:26', '2026-11-27 16:35:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261128005', '出差申请', '李强', '产品部', '参加母婴用品展会，完成新品选品与竞品调研', '广州', '郑州', '2026-11-30 09:00:00', '2026-12-01 18:00:00', '飞机', '出差申请审批流程', '', '住宿费用', NULL, 'FP20260002', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 6800.00, '待审批', '陈慧', '预算明细不全，请补充后重新提交。', '2026-11-29 15:20:00', '2026-11-28 14:10:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261201001', '出差申请', '王雪', '运营部', '区域仓库存盘点与陈列巡检', '郑州', '郑州', '2026-12-03 09:00:00', '2026-12-05 18:00:00', '自驾', '出差申请审批流程', '', '交通费用', NULL, 'FP20260003', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 800.00, '已通过', '', '', NULL, '2026-12-01 09:12:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261201002', '出差申请', '赵磊', '财务部', '年度审计资料对接与现场核查', '北京', '郑州', '2026-12-08 08:30:00', '2026-12-10 19:00:00', '飞机', '出差申请审批流程', '', '体验费用', NULL, 'FP20260004', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 5200.00, '已通过', '', '', NULL, '2026-12-01 10:26:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261201003', '出差申请', '刘洋', '客服部', '重点客户回访与服务流程培训', '武汉', '郑州', '2026-12-02 09:00:00', '2026-12-02 18:00:00', '高铁', '出差申请审批流程', '', '装备费用', NULL, 'FP20260005', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 2800.00, '已驳回', '陈慧', '同意，按标准报销。', '2026-12-01 11:05:00', '2026-12-01 08:40:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261201004', '出差申请', '陈晨', '供应链', '工厂验厂与质量体系审核', '苏州', '郑州', '2026-12-06 09:00:00', '2026-12-07 17:00:00', '高铁', '出差申请审批流程', '', '旅拍费用', NULL, 'FP20260006', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 4200.00, '草稿', '周敏', '同意，注意留存票据。', '2026-12-01 11:42:00', '2026-12-01 09:05:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261203007', '出差申请', '张敏', '市场部', '供应商实地考察，确认新款奶瓶包装打样进度', '上海', '郑州', '2026-12-12 08:30:00', '2026-12-14 18:00:00', '高铁', '出差申请审批流程', '', '门票费用', NULL, 'FP20260007', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 3500.00, '待审批', '王旭洋', '同意，按预算执行。', '2026-12-03 17:20:00', '2026-12-03 09:10:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261203008', '出差申请', '李强', '产品部', '参加母婴用品展会，完成新品选品与竞品调研', '广州', '郑州', '2026-12-15 09:00:00', '2026-12-15 18:00:00', '飞机', '出差申请审批流程', '', '住宿费用', NULL, 'FP20260008', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 6800.00, '待审批', '陈慧', '同意，注意留存高铁票。', '2026-12-03 17:22:00', '2026-12-03 09:25:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261203009', '出差申请', '王雪', '运营部', '区域仓库存盘点与陈列巡检', '郑州', '郑州', '2026-12-16 08:00:00', '2026-12-17 18:30:00', '自驾', '出差申请审批流程', '', '交通费用', NULL, 'FP20260009', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 800.00, '已通过', '', '', NULL, '2026-12-03 09:40:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261203010', '出差申请', '赵磊', '财务部', '年度审计资料对接与现场核查', '北京', '郑州', '2026-12-18 09:00:00', '2026-12-19 17:00:00', '飞机', '出差申请审批流程', '', '体验费用', NULL, 'FP20260010', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 5200.00, '已通过', '周敏', '同意，按标准报销。', '2026-12-03 17:25:00', '2026-12-03 10:05:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261203011', '出差申请', '刘洋', '客服部', '重点客户回访与服务流程培训', '武汉', '郑州', '2026-12-20 08:00:00', '2026-12-21 18:00:00', '高铁', '出差申请审批流程', '', '装备费用', NULL, 'FP20260011', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 2800.00, '已驳回', '', '', NULL, '2026-12-03 10:20:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261203012', '出差申请', '陈晨', '供应链', '工厂验厂与质量体系审核', '苏州', '郑州', '2026-12-22 08:30:00', '2026-12-24 18:00:00', '高铁', '出差申请审批流程', '', '旅拍费用', NULL, 'FP20260012', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 4200.00, '草稿', '王旭洋', '同意，展位费用按合同报销。', '2026-12-03 17:28:00', '2026-12-03 10:45:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261203013', '出差申请', '张敏', '市场部', '供应商实地考察，确认新款奶瓶包装打样进度', '上海', '郑州', '2026-12-23 08:00:00', '2026-12-25 18:00:00', '高铁', '出差申请审批流程', '', '门票费用', NULL, 'FP20260013', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 3500.00, '待审批', '', '', NULL, '2026-12-03 11:02:00', '2026-12-03 17:19:56');
INSERT INTO `cwlc` VALUES ('CC20261203014', '出差申请', '李强', '产品部', '参加母婴用品展会，完成新品选品与竞品调研', '广州', '郑州', '2026-12-26 09:00:00', '2026-12-27 17:00:00', '飞机', '出差申请审批流程', '', '住宿费用', NULL, 'FP20260014', 'Klook供应商', '旅游业务单据', '原财务流程记录', '', 6800.00, '待审批', '陈慧', '预算明细不全，请补充后重新提交。', '2026-12-03 17:30:00', '2026-12-03 11:15:00', '2026-12-03 17:19:56');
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
INSERT INTO `ddb` VALUES ('MB20261113019', '2026-11-13', '21:19:00', '小满', 128.00, '微信支付', '已完成', 2, '超薄透气婴儿纸尿裤 L码 68片（L码 / 68片）×1；婴儿手口湿巾 80抽×3包（80抽×3 / 提）×1', '河南省鹤壁市淇滨区九州路 15 号', '157****3345', '');
INSERT INTO `ddb` VALUES ('MB20261113020', '2026-11-13', '10:05:00', '林小夕', 79.00, '微信支付', '退款中', 1, '纯棉长袖连体哈衣 66-90码（90码 / 纯棉）×1', '河南省漯河市郾城区黄河路 6 号', '182****5567', '颜色不喜欢，申请退款');
INSERT INTO `ddb` VALUES ('MB20261114015', '2026-11-14', '20:40:00', '小葡萄', 59.00, '支付宝', '已完成', 1, '四季薄款婴儿爬服 新生儿哈衣（73码 / 薄款）×1', '河南省焦作市解放区民主路 42 号', '134****2258', '');
INSERT INTO `ddb` VALUES ('MB20261114016', '2026-11-14', '18:15:00', '宝妈小雅', 899.00, '微信支付', '待发货', 1, '实木多功能婴儿床 可拼接大床（120×60cm）×1', '河南省郑州市郑东新区金水东路 21 号', '188****6613', '大件请提前电话联系');
INSERT INTO `ddb` VALUES ('MB20261114017', '2026-11-14', '16:33:00', '甜甜圈', 199.00, '微信支付', '待付款', 1, '多功能早教故事机 蓝牙版（标配 / 蓝牙）×1', '河南省平顶山市新华区建设路 11 号', '139****4471', '');
INSERT INTO `ddb` VALUES ('MB20261114018', '2026-11-14', '14:08:00', '米朵妈', 68.00, '支付宝', '已完成', 1, '原味婴幼儿辅食米粉 400g 高铁配方（400g / 盒）×1', '河南省三门峡市湖滨区崤山路 7 号', '151****9082', '');
INSERT INTO `ddb` VALUES ('MB20261115006', '2026-11-15', '21:38:00', '米粒妈妈', 64.00, '支付宝', '已完成', 2, '婴儿山茶油润肤乳 120ml（120ml / 瓶）×2', '河南省新乡市红旗区人民路 33 号', '133****9910', '');
INSERT INTO `ddb` VALUES ('MB20261115007', '2026-11-15', '20:15:00', '安小七', 129.00, '微信支付', '退款中', 1, '新生儿纯棉睡袋 防踢被四季款（均码 / 纯棉）×1', '河南省南阳市宛城区中州路 55 号', '158****7782', '尺码不合适，申请退款');
INSERT INTO `ddb` VALUES ('MB20261115008', '2026-11-15', '19:02:00', '糖糖妈', 129.00, '微信支付', '待收货', 1, '大颗粒启蒙积木 60粒桶装（60粒 / 桶装）×1', '河南省郑州市高新区科学大道 100 号', '189****2214', '');
INSERT INTO `ddb` VALUES ('MB20261115009', '2026-11-15', '17:44:00', '一一麻麻', 101.00, '支付宝', '已完成', 2, '氧化锌护臀膏 50g 红屁屁修护（50g / 支）×1；婴儿洗发沐浴二合一 300ml（300ml / 瓶）×1', '河南省许昌市魏都区八一路 21 号', '150****6678', '');
INSERT INTO `ddb` VALUES ('MB20261115010', '2026-11-15', '16:20:00', '豆豆妈妈', 58.00, '微信支付', '已完成', 2, '婴儿手口湿巾 80抽×3包（80抽×3 / 提）×2', '河南省安阳市文峰区中华路 8 号', '176****4409', '');
INSERT INTO `ddb` VALUES ('MB20261115011', '2026-11-15', '15:03:00', '小鱼儿', 89.00, '微信支付', '待发货', 1, '宽口径玻璃奶瓶 240ml 防胀气（240ml / 玻璃）×1', '河南省商丘市梁园区神火大道 66 号', '131****8834', '');
INSERT INTO `ddb` VALUES ('MB20261115012', '2026-11-15', '13:26:00', '朵朵妈', 158.00, '支付宝', '待收货', 2, '纯棉长袖连体哈衣 66-90码（80码 / 纯棉）×2', '河南省信阳市浉河区东方红大道 3 号', '187****1156', '');
INSERT INTO `ddb` VALUES ('MB20261115013', '2026-11-15', '11:52:00', '布丁麻麻', 399.00, '微信支付', '已完成', 1, '电动双边吸奶器 静音便携（双边 / 静音）×1', '河南省驻马店市驿城区中华路 19 号', '132****7002', '');
INSERT INTO `ddb` VALUES ('MB20261115014', '2026-11-15', '10:11:00', '沐沐妈妈', 268.00, '微信支付', '已取消', 1, '有机A2蛋白奶粉 3段 700g（3段 / 700g）×1', '河南省周口市川汇区七一路 27 号', '155****3390', '拍错段数，已取消');
INSERT INTO `ddb` VALUES ('MB20261116001', '2026-11-16', '10:24:00', '甜甜的妈咪', 189.00, '微信支付', '待发货', 1, '金装婴幼儿配方奶粉 3段 800g（3段 / 800g）×1', '河南省郑州市金水区花园路88号 升达大厦 2单元', '138****6621', '工作日送货，谢谢');
INSERT INTO `ddb` VALUES ('MB20261116002', '2026-11-16', '09:52:00', '果果妈妈', 198.00, '支付宝', '待付款', 2, '超薄透气婴儿纸尿裤 L码 68片（L码 / 68片）×2', '河南省郑州市中原区建设西路 66 号', '137****2043', '');
INSERT INTO `ddb` VALUES ('MB20261116003', '2026-11-16', '09:31:00', '小汤圆', 45.00, '微信支付', '待收货', 1, '安抚睡眠毛绒玩具兔 30cm（30cm / 米白）×1', '河南省洛阳市洛龙区开元大道 12 号', '159****8877', '');
INSERT INTO `ddb` VALUES ('MB20261116004', '2026-11-16', '08:47:00', '二宝麻麻', 113.00, '微信支付', '已完成', 2, '混合果蔬果泥 90g×6 无添加糖（90g×6 / 袋）×1；原味婴幼儿辅食米粉 400g 高铁配方（400g / 盒）×1', '河南省开封市鼓楼区自由路 9 号', '135****3321', '放门口即可');
INSERT INTO `ddb` VALUES ('MB20261116005', '2026-11-16', '08:12:00', '晨晨妈咪', 599.00, '微信支付', '待发货', 1, '轻便可折叠高景观婴儿推车（标准版 / 灰粉）×1', '河南省郑州市二七区大学路 178 号', '186****5540', '需要开发票');
INSERT INTO `ddb` VALUES ('MB20261117008', '2026-11-17', '20:08:00', '甜甜的妈咪', 241.00, '支付宝', '已完成', 3, '金装婴幼儿配方奶粉 3段 800g（3段 / 800g）×1；亨氏婴儿苹果泥 90g×4（90g×4 / 组）×2', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '宝宝爱吃，苹果泥很新鲜');
INSERT INTO `ddb` VALUES ('MB20261117010', '2026-11-17', '10:15:00', '甜甜的妈咪', 39.00, '待支付', '已取消', 1, '斯利安叶酸片 0.4mg 93片（0.4mg / 93片）×1', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '重复下单，主动取消');
INSERT INTO `ddb` VALUES ('MB20261118007', '2026-11-18', '15:30:00', '甜甜的妈咪', 90.00, '微信支付', '已完成', 2, '氧化锌护臀膏 50g 红屁屁修护（50g / 支）×2', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '');
INSERT INTO `ddb` VALUES ('MB20261118009', '2026-11-18', '13:44:00', '甜甜的妈咪', 105.00, '微信支付', '退款中', 1, '花王妙而舒婴儿纸尿裤 L码 54片（L码 / 54片）×1', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '尺码买大了，申请退款');
INSERT INTO `ddb` VALUES ('MB20261119005', '2026-11-19', '16:47:00', '甜甜的妈咪', 188.00, '微信支付', '待收货', 3, '云柔亲肤拉拉裤 XL码 56片（XL码 / 56片）×1；德佑婴儿湿厕纸 80抽×3包（80抽×3 / 组）×2', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '');
INSERT INTO `ddb` VALUES ('MB20261119006', '2026-11-19', '11:22:00', '甜甜的妈咪', 117.00, '微信支付', '待收货', 3, 'babycare婴儿棉柔巾 100抽×3包（100抽×3 / 组）×3', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '包裹已到站点，麻烦放快递柜');
INSERT INTO `ddb` VALUES ('MB20261120003', '2026-11-20', '20:18:00', '甜甜的妈咪', 198.00, '微信支付', '待发货', 2, '超薄透气婴儿纸尿裤 L码 68片（L码 / 68片）×2', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '请尽快发货');
INSERT INTO `ddb` VALUES ('MB20261120004', '2026-11-20', '09:05:00', '甜甜的妈咪', 173.00, '支付宝', '待发货', 3, '宽口径玻璃奶瓶 240ml 防胀气（240ml / 玻璃）×1；嘉宝婴儿营养米粉 原味 218g（218g / 罐）×2', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '');
INSERT INTO `ddb` VALUES ('MB20261121001', '2026-11-21', '09:12:00', '甜甜的妈咪', 189.00, '待支付', '待付款', 1, '金装婴幼儿配方奶粉 3段 800g（3段 / 800g）×1', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '下单 30 分钟内未支付将自动取消');
INSERT INTO `ddb` VALUES ('MB20261121002', '2026-11-21', '10:36:00', '甜甜的妈咪', 257.00, '待支付', '待付款', 3, '多功能早教故事机 蓝牙版（标配 / 蓝牙）×1；婴儿手口湿巾 80抽×3包（80抽×3 / 提）×2', '河南省郑州市金水区花园路 88 号 2 号楼 1 单元 502', '150****6688', '凑单满 199 减 20');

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
INSERT INTO `hdxxb` VALUES ('HD001', '奶粉辅食节 · 满399减60', '满减', '满 199 减 40，限母婴用品', '2026-12-01 10:00:00', '2026-12-13 22:00:00', '新用户', '飞鹤', '奶粉辅食', '金装婴幼儿配方奶粉 3段 800g', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD002', '纸尿裤狂欢 · 满199减40', '秒杀', '满 199 减 40，限母婴用品', '2026-12-02 08:00:00', '2026-12-07 20:00:00', '黄金会员', '帮宝适', '纸尿裤', '超薄透气婴儿纸尿裤 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD003', '婴幼服饰 · 两件8折', '试用', '满 199 减 40，限母婴用品', '2026-12-06 10:00:00', '2026-12-23 22:00:00', '白银会员', '好奇', '婴幼服饰', '金装婴幼儿配方奶粉 3段 800g', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD004', '玩具益智 · 满减来袭', '新客礼', '满 199 减 40，限母婴用品', '2026-11-08 10:00:00', '2026-11-28 22:00:00', '普通会员', '贝亲', '洗护用品', '超薄透气婴儿纸尿裤 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD005', '洗护专场 · 满99减20', '团购', '满 199 减 40，限母婴用品', '2026-11-23 09:00:00', '2026-12-01 20:00:00', '全部会员', '花王', '玩具益智', '金装婴幼儿配方奶粉 3段 800g', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD006', '童车床品 · 大额神券', '满减', '满 199 减 40，限母婴用品', '2026-12-01 10:00:00', '2026-12-13 22:00:00', '新用户', '飞鹤', '奶粉辅食', '超薄透气婴儿纸尿裤 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD007', '妈咪专区 · 焕新自己', '秒杀', '满 199 减 40，限母婴用品', '2026-12-02 08:00:00', '2026-12-07 20:00:00', '黄金会员', '帮宝适', '纸尿裤', '金装婴幼儿配方奶粉 3段 800g', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD008', '喂养用品 · 每日特惠', '试用', '满 199 减 40，限母婴用品', '2026-12-06 10:00:00', '2026-12-23 22:00:00', '白银会员', '好奇', '婴幼服饰', '超薄透气婴儿纸尿裤 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD009', '纽扣人纸尿裤试用', '新客礼', '满 199 减 40，限母婴用品', '2026-11-08 10:00:00', '2026-11-28 22:00:00', '普通会员', '贝亲', '洗护用品', '金装婴幼儿配方奶粉 3段 800g', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD010', '飞鹤奶粉新客礼', '团购', '满 199 减 40，限母婴用品', '2026-11-23 09:00:00', '2026-12-01 20:00:00', '全部会员', '花王', '玩具益智', '超薄透气婴儿纸尿裤 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD011', '帮宝适夜用特惠', '满减', '满 199 减 40，限母婴用品', '2026-12-01 10:00:00', '2026-12-13 22:00:00', '新用户', '飞鹤', '奶粉辅食', '金装婴幼儿配方奶粉 3段 800g', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD012', '贝亲喂养用品日', '秒杀', '满 199 减 40，限母婴用品', '2026-12-02 08:00:00', '2026-12-07 20:00:00', '黄金会员', '帮宝适', '纸尿裤', '超薄透气婴儿纸尿裤 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD013', '奶粉辅食节 · 满399减60', '试用', '满 199 减 40，限母婴用品', '2026-12-06 10:00:00', '2026-12-23 22:00:00', '白银会员', '好奇', '婴幼服饰', '金装婴幼儿配方奶粉 3段 800g', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD014', '纸尿裤狂欢 · 满199减40', '新客礼', '满 199 减 40，限母婴用品', '2026-11-08 10:00:00', '2026-11-28 22:00:00', '普通会员', '贝亲', '洗护用品', '超薄透气婴儿纸尿裤 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD015', '婴幼服饰 · 两件8折', '团购', '满 199 减 40，限母婴用品', '2026-11-23 09:00:00', '2026-12-01 20:00:00', '全部会员', '花王', '玩具益智', '金装婴幼儿配方奶粉 3段 800g', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD016', '玩具益智 · 满减来袭', '满减', '满 199 减 40，限母婴用品', '2026-12-01 10:00:00', '2026-12-13 22:00:00', '新用户', '飞鹤', '奶粉辅食', '超薄透气婴儿纸尿裤 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD017', '洗护专场 · 满99减20', '秒杀', '满 199 减 40，限母婴用品', '2026-12-02 08:00:00', '2026-12-07 20:00:00', '黄金会员', '帮宝适', '纸尿裤', '金装婴幼儿配方奶粉 3段 800g', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD018', '童车床品 · 大额神券', '试用', '满 199 减 40，限母婴用品', '2026-12-06 10:00:00', '2026-12-23 22:00:00', '白银会员', '好奇', '婴幼服饰', '超薄透气婴儿纸尿裤 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD019', '妈咪专区 · 焕新自己', '新客礼', '满 199 减 40，限母婴用品', '2026-11-08 10:00:00', '2026-11-28 22:00:00', '普通会员', '贝亲', '洗护用品', '金装婴幼儿配方奶粉 3段 800g', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD020', '喂养用品 · 每日特惠', '团购', '满 199 减 40，限母婴用品', '2026-11-23 09:00:00', '2026-12-01 20:00:00', '全部会员', '花王', '玩具益智', '超薄透气婴儿纸尿裤 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD021', '纽扣人纸尿裤试用', '满减', '满 199 减 40，限母婴用品', '2026-12-01 10:00:00', '2026-12-13 22:00:00', '新用户', '飞鹤', '奶粉辅食', '金装婴幼儿配方奶粉 3段 800g', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD022', '飞鹤奶粉新客礼', '秒杀', '满 199 减 40，限母婴用品', '2026-12-02 08:00:00', '2026-12-07 20:00:00', '黄金会员', '帮宝适', '纸尿裤', '超薄透气婴儿纸尿裤 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD023', '帮宝适夜用特惠', '试用', '满 199 减 40，限母婴用品', '2026-12-06 10:00:00', '2026-12-23 22:00:00', '白银会员', '好奇', '婴幼服饰', '金装婴幼儿配方奶粉 3段 800g', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD024', '贝亲喂养用品日', '新客礼', '满 199 减 40，限母婴用品', '2026-11-08 10:00:00', '2026-11-28 22:00:00', '普通会员', '贝亲', '洗护用品', '超薄透气婴儿纸尿裤 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD025', '奶粉辅食节 · 满399减60', '团购', '满 199 减 40，限母婴用品', '2026-11-23 09:00:00', '2026-12-01 20:00:00', '全部会员', '花王', '玩具益智', '金装婴幼儿配方奶粉 3段 800g', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD026', '纸尿裤狂欢 · 满199减40', '满减', '满 199 减 40，限母婴用品', '2026-12-01 10:00:00', '2026-12-13 22:00:00', '新用户', '飞鹤', '奶粉辅食', '超薄透气婴儿纸尿裤 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD027', '婴幼服饰 · 两件8折', '秒杀', '满 199 减 40，限母婴用品', '2026-12-02 08:00:00', '2026-12-07 20:00:00', '黄金会员', '帮宝适', '纸尿裤', '金装婴幼儿配方奶粉 3段 800g', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD028', '玩具益智 · 满减来袭', '试用', '满 199 减 40，限母婴用品', '2026-12-06 10:00:00', '2026-12-23 22:00:00', '白银会员', '好奇', '婴幼服饰', '超薄透气婴儿纸尿裤 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD029', '洗护专场 · 满99减20', '新客礼', '满 199 减 40，限母婴用品', '2026-11-08 10:00:00', '2026-11-28 22:00:00', '普通会员', '贝亲', '洗护用品', '金装婴幼儿配方奶粉 3段 800g', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD030', '童车床品 · 大额神券', '团购', '满 199 减 40，限母婴用品', '2026-11-23 09:00:00', '2026-12-01 20:00:00', '全部会员', '花王', '玩具益智', '超薄透气婴儿纸尿裤 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD031', '妈咪专区 · 焕新自己', '满减', '满 199 减 40，限母婴用品', '2026-10-24 10:00:00', '2026-11-18 10:00:00', '新用户', '飞鹤', '奶粉辅食', '金装婴幼儿配方奶粉 3段 800g', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD032', '喂养用品 · 每日特惠', '秒杀', '满 199 减 40，限母婴用品', '2026-10-24 10:00:00', '2026-11-18 10:00:00', '黄金会员', '帮宝适', '纸尿裤', '超薄透气婴儿纸尿裤 L码 68片', '进行中', '开启', '2026-12-03 17:53:38');
INSERT INTO `hdxxb` VALUES ('HD033', '纽扣人纸尿裤试用', '试用', '满 199 减 40，限母婴用品', '2026-10-24 10:00:00', '2026-11-18 10:00:00', '白银会员', '好奇', '婴幼服饰', '金装婴幼儿配方奶粉 3段 800g', '进行中', '开启', '2026-12-03 17:53:38');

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
INSERT INTO `hyxxb` VALUES ('HY001', '甜甜的妈咪', '👩', '女', '13800138001', 'admin', '黄金会员', '女宝 · 1岁2个月', 1280, '2024-03-15', '正常', NULL);
INSERT INTO `hyxxb` VALUES ('HY002', '萌宝小屋', '👩', '女', '13800138002', 'admin', '白银会员', '男宝 · 2岁', 860, '2024-04-22', '正常', NULL);
INSERT INTO `hyxxb` VALUES ('HY003', '小雨爸爸', '👨', '男', '13800138003', 'admin', '黄金会员', '男宝 · 8个月', 1560, '2024-05-08', '正常', NULL);
INSERT INTO `hyxxb` VALUES ('HY004', '糖糖妈妈', '👩', '女', '13800138004', 'admin', '普通会员', '女宝 · 3岁', 320, '2024-06-30', '正常', NULL);
INSERT INTO `hyxxb` VALUES ('HY005', '豆豆宝妈', '👩', '女', '13800138005', 'admin', '白银会员', '男宝 · 1岁6个月', 720, '2024-08-12', '正常', NULL);
INSERT INTO `hyxxb` VALUES ('HY006', '樂樂爸爸', '👨', '男', '13800138006', 'admin', '普通会员', '女宝 · 2岁3个月', 210, '2024-09-25', '正常', NULL);
INSERT INTO `hyxxb` VALUES ('HY007', '棉花糖妈妈', '👩', '女', '13800138007', 'admin', '黄金会员', '女宝 · 6个月', 1980, '2024-11-03', '正常', NULL);
INSERT INTO `hyxxb` VALUES ('HY008', '安安妈妈', '👩', '女', '13800138008', 'admin', '白银会员', '男宝 · 1岁', 540, '2025-01-18', '正常', NULL);
INSERT INTO `hyxxb` VALUES ('HY009', '小核桃爸爸', '👨', '男', '13800138009', 'admin', '普通会员', '男宝 · 2岁8个月', 150, '2025-03-27', '正常', NULL);
INSERT INTO `hyxxb` VALUES ('HY010', '米朵妈妈', '👩', '女', '13800138010', 'admin', '白银会员', '女宝 · 10个月', 930, '2025-06-09', '停用', NULL);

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
INSERT INTO `plb` VALUES ('RA001', '文章', '宝宝辅食添加时间表：6-12个月怎么安排', '宝宝辅食添加时间表：6-12个月怎么安排', '糖糖妈', 5, '时间表很实用，照着做省心很多。', '待审核', '2026-11-29 09:12', '2026-11-29 09:12:00');
INSERT INTO `plb` VALUES ('RA002', '文章', '新生儿睡眠训练：新手爸妈避坑指南', '新生儿睡眠训练：新手爸妈避坑指南', '小鹿妈妈', 4, '讲得很细，但希望补充一点夜醒处理。', '已通过', '2026-11-28 15:40', '2026-11-28 15:40:00');
INSERT INTO `plb` VALUES ('RA003', '文章', '冬季宝宝湿疹护理的 6 个要点', '冬季宝宝湿疹护理的 6 个要点', '二宝麻麻', 5, '正好赶上换季，看完知道怎么保湿了。', '待审核', '2026-11-27 18:06', '2026-11-27 18:06:00');
INSERT INTO `plb` VALUES ('RA004', '文章', '绘本共读：0-3岁选书清单', '绘本共读：0-3岁选书清单', '橙子妈妈', 3, '书单不错，但希望能按年龄段再细分。', '已驳回', '2026-11-26 20:33', '2026-11-26 20:33:00');
INSERT INTO `plb` VALUES ('RA005', '文章', '宝宝第一次体检需要准备什么', '宝宝第一次体检需要准备什么', '一一麻麻', 4, '流程写得很清楚，带去医院照着准备就行。', '已通过', '2026-11-25 08:55', '2026-11-25 08:55:00');
INSERT INTO `plb` VALUES ('RC001', '种草', '无限回购的婴儿湿巾，红屁屁救星', '新手妈妈交流圈', '豆豆妈妈', 5, '实测确实柔软，已经下单两提。', '待审核', '2026-11-29 07:45', '2026-11-29 11:20:00');
INSERT INTO `plb` VALUES ('RC002', '种草', '便宜好用的辅食工具开箱', '郑州宝妈遛娃圈', '米粒妈妈', 4, '研磨碗挺好用，勺子稍微有点浅。', '已通过', '2026-11-28 13:20', '2026-11-28 14:18:00');
INSERT INTO `plb` VALUES ('RC003', '种草', '秋冬宝宝润肤乳横评', '辅食分享圈', '甜甜的妈咪', 5, '对比很客观，最后选了测评里第一款。', '待审核', '2026-11-27 16:09', '2026-11-27 21:05:00');
INSERT INTO `plb` VALUES ('RC004', '种草', '带娃出行必备的 10 件好物', '婴儿睡眠研讨圈', '安小七', 3, '有几件家里已经有了，希望多推荐小众款。', '已驳回', '2026-11-26 22:14', '2026-11-26 16:42:00');
INSERT INTO `plb` VALUES ('RC005', '种草', '安抚玩具真实使用分享', '二手母婴闲置圈', '小汤圆', 4, '宝宝确实喜欢，就是清洗不太方便。', '已通过', '2026-11-25 11:38', '2026-11-25 10:17:00');
INSERT INTO `plb` VALUES ('RM001', '帖子', '大家都在用什么品牌的纸尿裤？', '今天宝宝第一次自己拿奶瓶', '果果妈妈', 5, '我们家用这款，夜用很稳。', '待审核', '2026-11-29 10:02', '2026-11-29 08:36:00');
INSERT INTO `plb` VALUES ('RM002', '帖子', '宝宝不爱吃辅食怎么办', '周末带娃去公园晒太阳', '糖糖妈', 4, '换成小份量多次尝试，慢慢就好了。', '已通过', '2026-11-28 15:11', '2026-11-28 19:22:00');
INSERT INTO `plb` VALUES ('RM003', '帖子', '记录宝宝第一次叫妈妈', '终于把宝宝睡整觉了', '晨晨妈咪', 5, '太温暖了，恭喜！', '待审核', '2026-11-27 20:47', '2026-11-27 12:48:00');
INSERT INTO `plb` VALUES ('RM004', '帖子', '求推荐适合冬天的睡袋', '新买的辅食机开箱', '小鱼儿', 3, '建议看看分腿款，不容易踢被。', '已驳回', '2026-11-26 18:26', '2026-11-26 17:31:00');
INSERT INTO `plb` VALUES ('RM005', '帖子', '早教启蒙从哪一步开始', '宝宝今天学会翻身啦', '一一麻麻', 4, '先从亲子共读开始，效果挺明显。', '已通过', '2026-11-25 07:59', '2026-11-25 09:54:00');
INSERT INTO `plb` VALUES ('RP001', '圈子', '新手妈妈交流圈', '大家都在用什么品牌的纸尿裤？', '甜甜的妈咪', 5, '群里氛围很好，问题都有人回答。', '待审核', '2026-11-29 08:36', '2026-11-29 07:45:00');
INSERT INTO `plb` VALUES ('RP002', '圈子', '郑州宝妈遛娃圈', '宝宝不爱吃辅食怎么办', '果果妈妈', 4, '周末活动挺多，希望能组织一次线下见面。', '已通过', '2026-11-28 19:22', '2026-11-28 13:20:00');
INSERT INTO `plb` VALUES ('RP003', '圈子', '辅食分享圈', '记录宝宝第一次叫妈妈', '米粒妈妈', 5, '每天都有新食谱，跟着做不重样。', '待审核', '2026-11-27 12:48', '2026-11-27 16:09:00');
INSERT INTO `plb` VALUES ('RP004', '圈子', '婴儿睡眠研讨圈', '求推荐适合冬天的睡袋', '二宝麻麻', 3, '理论很多，实操案例希望再多一点。', '已驳回', '2026-11-26 17:31', '2026-11-26 22:14:00');
INSERT INTO `plb` VALUES ('RP005', '圈子', '二手母婴闲置圈', '早教启蒙从哪一步开始', '安小七', 4, '交易规则清楚，淘到不少好东西。', '已通过', '2026-11-25 09:54', '2026-11-25 11:38:00');
INSERT INTO `plb` VALUES ('RS001', '动态', '今天宝宝第一次自己拿奶瓶', '无限回购的婴儿湿巾，红屁屁救星', '小汤圆', 5, '成长瞬间太可爱了！', '待审核', '2026-11-29 11:20', '2026-11-29 10:02:00');
INSERT INTO `plb` VALUES ('RS002', '动态', '周末带娃去公园晒太阳', '便宜好用的辅食工具开箱', '糖糖妈', 4, '这个天气正合适，我们也准备去。', '已通过', '2026-11-28 14:18', '2026-11-28 15:11:00');
INSERT INTO `plb` VALUES ('RS003', '动态', '终于把宝宝睡整觉了', '秋冬宝宝润肤乳横评', '晨晨妈咪', 5, '太棒了，求分享经验。', '待审核', '2026-11-27 21:05', '2026-11-27 20:47:00');
INSERT INTO `plb` VALUES ('RS004', '动态', '新买的辅食机开箱', '带娃出行必备的 10 件好物', '小鱼儿', 3, '感觉容量有点小，适合少量制作。', '已驳回', '2026-11-26 16:42', '2026-11-26 18:26:00');
INSERT INTO `plb` VALUES ('RS005', '动态', '宝宝今天学会翻身啦', '安抚玩具真实使用分享', '一一麻麻', 4, '恭喜！我家宝宝还在努力中。', '已通过', '2026-11-25 10:17', '2026-11-25 07:59:00');
INSERT INTO `plb` VALUES ('RV001', '文章', '宝宝辅食添加时间表：6-12个月怎么安排', '金装婴幼儿配方奶粉 3段 800g', '糖糖妈', 5, '时间表很实用，照着做省心很多。', '待审核', '2026-11-29 10:24', '2026-11-29 09:12:00');
INSERT INTO `plb` VALUES ('RV002', '文章', '新生儿睡眠训练：新手爸妈避坑指南', '超薄透气婴儿纸尿裤 L码 68片', '小鹿妈妈', 4, '讲得很细，但希望补充一点夜醒处理。', '已通过', '2026-11-28 16:05', '2026-11-28 15:40:00');
INSERT INTO `plb` VALUES ('RV003', '文章', '冬季宝宝湿疹护理的 6 个要点', '安抚睡眠毛绒玩具兔', '二宝麻麻', 5, '正好赶上换季，看完知道怎么保湿了。', '待审核', '2026-11-28 09:41', '2026-11-27 18:06:00');
INSERT INTO `plb` VALUES ('RV004', '文章', '绘本共读：0-3岁选书清单', '婴儿山茶油润肤乳', '橙子妈妈', 3, '书单不错，但希望能按年龄段再细分。', '已驳回', '2026-11-27 20:18', '2026-11-26 20:33:00');
INSERT INTO `plb` VALUES ('RV005', '文章', '宝宝第一次体检需要准备什么', '轻便可折叠高景观婴儿推车', '一一麻麻', 4, '流程写得很清楚，带去医院照着准备就行。', '已通过', '2026-11-27 14:36', '2026-11-25 08:55:00');
INSERT INTO `plb` VALUES ('RV006', '种草', '无限回购的婴儿湿巾，红屁屁救星', '亨氏婴儿苹果泥 90g×4', '豆豆妈妈', 5, '实测确实柔软，已经下单两提。', '待审核', '2026-11-26 11:02', '2026-11-29 11:20:00');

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
  `synd` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '适用人群/月龄',
  `aqzz` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '安全资质',
  `bzq` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '保质期',
  `ccfs` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '储存方式',
  PRIMARY KEY (`cfid`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '商品成分信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of spcf
-- ----------------------------
INSERT INTO `spcf` VALUES (2001, 1001, '金装婴幼儿配方奶粉 3段 800g', '奶粉辅食', '生牛乳、脱脂乳粉、乳糖、植物油（高油葵花籽油、椰子油）、低聚果糖（FOS）、核苷酸、DHA藻油、ARA、碳酸钙、硫酸亚铁、硫酸锌、维生素D3', 'DHA+ARA助力脑视力发育，GOS/FOS益生元呵护娇嫩肠道，钙铁锌全面支持体格成长', '含乳制品、大豆，乳蛋白过敏婴儿慎用', '12-36个月', '国食注字YP2018007 · 婴幼儿配方注册', '24个月（未开封）', '阴凉干燥处密封保存，开封后28天内食用完');
INSERT INTO `spcf` VALUES (2002, 1002, '有机A2蛋白奶粉 3段 700g', '奶粉辅食', '有机生牛乳、有机脱盐乳清蛋白粉、有机乳糖、植物油（有机高油葵花籽油、有机椰子油）、多聚果糖、胆碱、柠檬酸钙、焦磷酸铁、葡萄糖酸锌、维生素A/D', 'DHA+ARA助力脑视力发育，GOS/FOS益生元呵护娇嫩肠道，钙铁锌全面支持体格成长', '含乳制品，乳蛋白过敏婴儿慎用', '12-36个月', '国食注字YP2019014 · 婴幼儿配方注册', '24个月（未开封）', '阴凉干燥处密封保存，开封后28天内食用完');
INSERT INTO `spcf` VALUES (2003, 1003, '原味婴幼儿辅食米粉 400g 高铁配方', '奶粉辅食', '精选大米、低聚果糖、碳酸钙、焦磷酸铁、维生素C、维生素D', '高铁配方预防贫血，细腻米粉易冲调易消化，适合辅食第一口', '含乳制品，牛奶过敏宝宝慎用', '6-36个月', 'GB 10769-2025 婴幼儿谷类辅助食品', '18个月（未开封）', '常温干燥保存，开封后30天内食用完');
INSERT INTO `spcf` VALUES (2004, 1004, '混合果蔬果泥 90g×6 无添加糖', '奶粉辅食', '苹果原浆、胡萝卜原浆、蓝莓原浆、柠檬酸', '多重维生素与膳食纤维，无添加糖无防腐剂，锻炼宝宝味觉发育', '含多种水果成分，首次食用少量尝试', '6个月以上', 'GB 10770-2025 婴幼儿罐装辅助食品', '12个月（未开封）', '常温避光保存，开封后冷藏并24小时内食用完');
INSERT INTO `spcf` VALUES (2005, 1005, '超薄透气婴儿纸尿裤 L码 68片', '纸尿裤', '高分子吸收树脂（SAP）（日本触媒进口）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '3D凸点面层减少接触，瞬吸中底层保持干爽，透气底膜防红屁屁', '表层无荧光增白剂、无酒精、无刺激性香料', '9-14kg', 'GB/T 28004.1-2021 婴幼儿及儿童纸尿裤标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2006, 1006, '云柔亲肤拉拉裤 XL码 56片', '纸尿裤', '高分子吸收树脂（SAP）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '内裤式设计一穿即走，瞬吸锁水不断层，弹力腰围贴合不勒肚', '表层无荧光增白剂、无酒精、无刺激性香料', '12-17kg', 'GB/T 28004.1-2021 婴幼儿及儿童纸尿裤标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2007, 1007, '婴儿手口湿巾 80抽×3包', '纸尿裤', '高分子吸收树脂（SAP）（日本触媒进口）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '3D凸点面层减少接触，瞬吸中底层保持干爽，透气底膜防红屁屁', '表层无荧光增白剂、无酒精、无刺激性香料', '0个月以上', 'GB/T 28004.1-2021 婴幼儿及儿童纸尿裤标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2008, 1008, '纯棉长袖连体哈衣 66-90码', '婴幼服饰', '100%新疆长绒棉（A类婴幼儿面料）', '无骨缝制不磨肤，A类标准无甲醛无荧光剂，贴身穿温和亲肤', '浅色系无偶氮染料，首次穿着建议先洗涤', '0-18个月', 'GB 31701-2015 婴幼儿及儿童纺织产品A类', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2009, 1009, '四季薄款婴儿爬服 新生儿哈衣', '婴幼服饰', '95%精梳棉、5%氨纶（A类婴幼儿面料）', '无骨缝制不磨肤，A类标准无甲醛无荧光剂，贴身穿温和亲肤', '浅色系无偶氮染料，首次穿着建议先洗涤', '0-12个月', 'GB 31701-2015 婴幼儿及儿童纺织产品A类', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2010, 1010, '新生儿纯棉睡袋 防踢被四季款', '婴幼服饰', '100%新疆长绒棉（A类婴幼儿面料）、填充：100%棉花', '恒温睡袋防踢被，吸湿透气四季适用，裆部按扣方便换尿裤', '浅色系无偶氮染料，首次穿着建议先洗涤', '0-24个月', 'GB 31701-2015 婴幼儿及儿童纺织产品A类', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2011, 1011, '安抚睡眠毛绒玩具兔 30cm', '玩具益智', '外层：超柔短毛绒（100%涤纶），填充：PP棉、食品级咬胶部分为硅胶', '柔软亲肤可啃咬，安抚情绪助眠', '边缘圆润无锐角，小零件防误吞设计，建议家长陪同使用', '0-18个月', 'GB 6675-2014 玩具安全标准 · 3C认证', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2012, 1012, '大颗粒启蒙积木 60粒桶装', '玩具益智', '食品级ABS环保塑料、水性安全涂料', '大颗粒防误吞设计，锻炼抓握力与空间想象力', '边缘圆润无锐角，小零件防误吞设计，建议家长陪同使用', '1-3岁', 'GB 6675-2014 玩具安全标准 · 3C认证', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2013, 1013, '多功能早教故事机 蓝牙版', '玩具益智', 'ABS外壳、食品级硅胶按键、锂电池（内置）', '海量早教内容分龄推送，护眼无屏设计，音量限制保护听力', '边缘圆润无锐角，小零件防误吞设计，建议家长陪同使用', '6个月-6岁', 'GB 6675-2014 玩具安全标准 · 3C认证', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2014, 1014, '婴儿山茶油润肤乳 120ml', '洗护用品', '山茶籽油、甘油、维生素E、角鲨烷、神经酰胺', '长效保湿24小时，修护干燥干裂，预防湿疹反复', '无皂基、无硫酸盐、无酒精、无尼泊金类防腐剂', '0个月以上', '化妆品安全技术规范（2015版）· 婴幼儿适用', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2015, 1015, '氧化锌护臀膏 50g 红屁屁修护', '洗护用品', '氧化锌15%、凡士林、甘油、金盏花提取物', '氧化锌隔离隔离便便刺激，形成保护膜加速红屁屁修护', '无皂基、无硫酸盐、无酒精、无尼泊金类防腐剂', '0个月以上', '化妆品安全技术规范（2015版）· 婴幼儿适用', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2016, 1016, '婴儿洗发沐浴二合一 300ml', '洗护用品', 'APG糖苷类表活、山茶籽油、维生素E、燕麦β-葡聚糖', '弱酸性无泪配方，一冲即净不假滑，洗沐二合一更方便', '无皂基、无硫酸盐、无酒精、无尼泊金类防腐剂', '0个月以上', 'GB/T 29679-2013 洗发液沐浴露国标 · 婴幼儿适用', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2017, 1017, '轻便可折叠高景观婴儿推车', '童车床品', '航空级铝合金车架、牛津布坐篷面料（100%涤纶防水涂层）、EVA减震轮、食品级扶手硅胶', '可坐可躺三档调节，一键收车便携登机，四轮减震保护宝宝睡眠', '漆面无铅无甲醛（符合国标），使用前通风晾置', '0-3岁', 'GB 14748-2017 婴儿推车安全要求 · 3C认证', '无保质期限制', '避免暴晒雨淋，定期检查轮扣与刹车');
INSERT INTO `spcf` VALUES (2018, 1018, '实木多功能婴儿床 可拼接大床', '童车床品', '实木床身（松木/榉木）、水性好漆、静音万向轮', '圆角打磨无毛刺，护栏高度防翻越，可拼接大床方便夜间照护', '漆面无铅无甲醛（符合国标），使用前通风晾置', '0-6岁', 'GB 28007-2011 儿童家具通用技术条件', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2019, 1019, '电动双边吸奶器 静音便携', '妈咪专区', '与乳汁接触部件均为食品级PP材质+液态硅胶隔膜，无BPA', '双模式变频按摩吸乳，静音马达不吵醒宝宝，模拟真实吮吸节奏', '接触部件不含双酚A（BPA Free），硅胶部件可高温消毒', '孕产期', 'GB 4806.7-2023 食品接触用塑料材料及制品标准', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2020, 1020, '宽口径玻璃奶瓶 240ml 防胀气', '喂养用品', '高硼硅玻璃瓶身（耐冷热温差）、食品级液态硅胶奶嘴、PP防尘盖', '防胀气导气系统减少吸入空气，防呛奶防吐奶', '奶嘴不含BPA与塑化剂，硅胶耐高温无异味', '0-18个月', 'GB 4806 系列 食品接触材料国标', '无保质期限制（奶嘴建议2-3个月更换）', '每次使用后清洗消毒，玻璃瓶身避免骤冷骤热磕碰');
INSERT INTO `spcf` VALUES (2021, 1021, '伊利金领冠珍护婴幼儿奶粉 3段 800g', '奶粉辅食', '生牛乳、脱脂乳粉、乳糖、植物油（高油葵花籽油、椰子油）、低聚果糖（FOS）、核苷酸、DHA藻油、ARA、碳酸钙、硫酸亚铁、硫酸锌、维生素D3', 'DHA+ARA助力脑视力发育，GOS/FOS益生元呵护娇嫩肠道，钙铁锌全面支持体格成长', '含乳制品、大豆，乳蛋白过敏婴儿慎用', '12-36个月', '国食注字YP2018007 · 婴幼儿配方注册', '24个月（未开封）', '阴凉干燥处密封保存，开封后28天内食用完');
INSERT INTO `spcf` VALUES (2022, 1022, '君乐宝乐铂婴幼儿奶粉 3段 808g', '奶粉辅食', '脱脂牛乳、乳清蛋白粉、乳糖、植物油（棕榈油、菜籽油）、多聚果糖、胆碱、DHA藻油、ARA、柠檬酸钙、焦磷酸铁、葡萄糖酸锌、维生素A/D', 'DHA+ARA助力脑视力发育，GOS/FOS益生元呵护娇嫩肠道，钙铁锌全面支持体格成长', '含乳制品，乳蛋白过敏婴儿慎用', '12-36个月', '国食注字YP2019014 · 婴幼儿配方注册', '24个月（未开封）', '阴凉干燥处密封保存，开封后28天内食用完');
INSERT INTO `spcf` VALUES (2023, 1023, '美素佳儿金装婴幼儿奶粉 3段 900g', '奶粉辅食', '生牛乳、脱脂乳粉、乳糖、植物油（高油葵花籽油、椰子油）、低聚半乳糖（GOS）、低聚果糖（FOS）、DHA藻油、ARA、碳酸钙、硫酸亚铁、硫酸锌、维生素D3', 'DHA+ARA助力脑视力发育，GOS/FOS益生元呵护娇嫩肠道，钙铁锌全面支持体格成长', '含乳制品、大豆，乳蛋白过敏婴儿慎用', '12-36个月', '国食注字YP2020021 · 婴幼儿配方注册', '24个月（未开封）', '阴凉干燥处密封保存，开封后28天内食用完');
INSERT INTO `spcf` VALUES (2024, 1024, '爱他美卓萃幼儿配方奶粉 3段 900g', '奶粉辅食', '脱脂牛乳、乳清蛋白粉、乳糖、植物油（棕榈油、菜籽油）、低聚果糖（FOS）、核苷酸、DHA藻油、ARA、柠檬酸钙、焦磷酸铁、葡萄糖酸锌、维生素A/D', 'DHA+ARA助力脑视力发育，GOS/FOS益生元呵护娇嫩肠道，钙铁锌全面支持体格成长', '含乳制品，乳蛋白过敏婴儿慎用', '12-36个月', '国食注字YP2021028 · 婴幼儿配方注册', '24个月（未开封）', '阴凉干燥处密封保存，开封后28天内食用完');
INSERT INTO `spcf` VALUES (2025, 1025, 'a2至初婴幼儿奶粉 3段 900g', '奶粉辅食', '生牛乳、脱脂乳粉、乳糖、植物油（高油葵花籽油、椰子油）、多聚果糖、胆碱、DHA藻油、ARA、碳酸钙、硫酸亚铁、硫酸锌、维生素D3', 'DHA+ARA助力脑视力发育，GOS/FOS益生元呵护娇嫩肠道，钙铁锌全面支持体格成长', '含乳制品、大豆，乳蛋白过敏婴儿慎用', '12-36个月', '国食注字YP2022035 · 婴幼儿配方注册', '24个月（未开封）', '阴凉干燥处密封保存，开封后28天内食用完');
INSERT INTO `spcf` VALUES (2026, 1026, '合生元派星婴幼儿奶粉 3段 800g', '奶粉辅食', '脱脂牛乳、乳清蛋白粉、乳糖、植物油（棕榈油、菜籽油）、低聚半乳糖（GOS）、低聚果糖（FOS）、DHA藻油、ARA、柠檬酸钙、焦磷酸铁、葡萄糖酸锌、维生素A/D', 'DHA+ARA助力脑视力发育，GOS/FOS益生元呵护娇嫩肠道，钙铁锌全面支持体格成长', '含乳制品，乳蛋白过敏婴儿慎用', '12-36个月', '国食注字YP2017042 · 婴幼儿配方注册', '24个月（未开封）', '阴凉干燥处密封保存，开封后28天内食用完');
INSERT INTO `spcf` VALUES (2027, 1027, '嘉宝婴儿营养米粉 原味 218g', '奶粉辅食', '精选大米、低聚果糖、碳酸钙、焦磷酸铁、维生素C、维生素D', '高铁配方预防贫血，细腻米粉易冲调易消化，适合辅食第一口', '不含麸质，谷物过敏慎用', '6-18个月', 'GB 10769-2025 婴幼儿谷类辅助食品', '18个月（未开封）', '常温干燥保存，开封后30天内食用完');
INSERT INTO `spcf` VALUES (2028, 1028, '亨氏婴儿苹果泥 90g×4', '奶粉辅食', '苹果原浆、胡萝卜原浆、蓝莓原浆、柠檬酸', '多重维生素与膳食纤维，无添加糖无防腐剂，锻炼宝宝味觉发育', '含多种水果成分，首次食用少量尝试', '6个月以上', 'GB 10770-2025 婴幼儿罐装辅助食品', '12个月（未开封）', '常温避光保存，开封后冷藏并24小时内食用完');
INSERT INTO `spcf` VALUES (2029, 1029, '方广婴儿牛肉营养面条 300g', '奶粉辅食', '婴幼儿面条专用小麦粉、鸡蛋粉、钙铁锌、维生素B族', '煮熟软滑易咀嚼，强化钙铁锌，锻炼咀嚼吞咽能力', '含麸质谷物、鸡蛋，过敏宝宝慎用', '9-36个月', 'GB 10769-2025 婴幼儿谷类辅助食品', '12个月（未开封）', '阴凉干燥处保存，开封后夹紧袋口尽快食用');
INSERT INTO `spcf` VALUES (2030, 1030, '简爱父爱配方儿童酸奶 100g×8', '奶粉辅食', '优质小麦粉、菠菜汁/胡萝卜汁、磷酸钙、维生素D', '煮熟软滑易咀嚼，强化钙铁锌，锻炼咀嚼吞咽能力', '含麸质谷物，过敏宝宝慎用', '12个月以上', 'GB 10769-2025 婴幼儿谷类辅助食品', '12个月（未开封）', '阴凉干燥处保存，开封后夹紧袋口尽快食用');
INSERT INTO `spcf` VALUES (2031, 1031, '花王妙而舒婴儿纸尿裤 L码 54片', '纸尿裤', '高分子吸收树脂（SAP）（日本触媒进口）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '3D凸点面层减少接触，瞬吸中底层保持干爽，透气底膜防红屁屁', '表层无荧光增白剂、无酒精、无刺激性香料', '9-14kg', 'GB/T 28004.1-2021 婴幼儿及儿童纸尿裤标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2032, 1032, '大王天使纸尿裤 L码 52片', '纸尿裤', '高分子吸收树脂（SAP）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '3D凸点面层减少接触，瞬吸中底层保持干爽，透气底膜防红屁屁', '表层无荧光增白剂、无酒精、无刺激性香料', '9-14kg', 'GB/T 28004.1-2021 婴幼儿及儿童纸尿裤标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2033, 1033, '尤妮佳极上通气纸尿裤 L码 56片', '纸尿裤', '高分子吸收树脂（SAP）（日本触媒进口）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '3D凸点面层减少接触，瞬吸中底层保持干爽，透气底膜防红屁屁', '表层无荧光增白剂、无酒精、无刺激性香料', '9-14kg', 'GB/T 28004.1-2021 婴幼儿及儿童纸尿裤标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2034, 1034, '好奇金装成长裤 XL码 46片', '纸尿裤', '高分子吸收树脂（SAP）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '3D凸点面层减少接触，瞬吸中底层保持干爽，透气底膜防红屁屁', '表层无荧光增白剂、无酒精、无刺激性香料', '12-17kg', 'GB/T 28004.1-2021 婴幼儿及儿童纸尿裤标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2035, 1035, 'babycare皇室纸尿裤 L码 60片', '纸尿裤', '高分子吸收树脂（SAP）（日本触媒进口）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '3D凸点面层减少接触，瞬吸中底层保持干爽，透气底膜防红屁屁', '表层无荧光增白剂、无酒精、无刺激性香料', '9-14kg', 'GB/T 28004.1-2021 婴幼儿及儿童纸尿裤标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2036, 1036, '宜婴拉拉裤 XXL码 40片', '纸尿裤', '高分子吸收树脂（SAP）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '内裤式设计一穿即走，瞬吸锁水不断层，弹力腰围贴合不勒肚', '表层无荧光增白剂、无酒精、无刺激性香料', '15kg以上', 'GB/T 28004.1-2021 婴幼儿及儿童纸尿裤标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2037, 1037, 'babycare婴儿棉柔巾 100抽×3包', '纸尿裤', '高分子吸收树脂（SAP）（日本触媒进口）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '3D凸点面层减少接触，瞬吸中底层保持干爽，透气底膜防红屁屁', '表层无荧光增白剂、无酒精、无刺激性香料', '0个月以上', 'GB/T 28004.1-2021 婴幼儿及儿童纸尿裤标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2038, 1038, '宜婴一次性隔尿垫 45×60cm 30片', '纸尿裤', '高分子吸收树脂（SAP）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '3D凸点面层减少接触，瞬吸中底层保持干爽，透气底膜防红屁屁', '表层无荧光增白剂、无酒精、无刺激性香料', '0个月以上', 'GB/T 28004.1-2021 婴幼儿及儿童纸尿裤标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2039, 1039, '德佑婴儿湿厕纸 80抽×3包', '纸尿裤', '高分子吸收树脂（SAP）（日本触媒进口）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '3D凸点面层减少接触，瞬吸中底层保持干爽，透气底膜防红屁屁', '表层无荧光增白剂、无酒精、无刺激性香料', '0个月以上', 'GB/T 28004.1-2021 婴幼儿及儿童纸尿裤标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2040, 1040, '宜婴云柔婴儿抽纸 100抽×6包', '纸尿裤', '高分子吸收树脂（SAP）、热风无纺布、透气聚乙烯底膜、热熔胶、弹性橡筋', '3D凸点面层减少接触，瞬吸中底层保持干爽，透气底膜防红屁屁', '表层无荧光增白剂、无酒精、无刺激性香料', '0个月以上', 'GB/T 28004.1-2021 婴幼儿及儿童纸尿裤标准', '36个月（未开封）', '常温干燥处存放，避免阳光直射与潮湿');
INSERT INTO `spcf` VALUES (2041, 1041, '童泰婴儿纯棉连体衣 52-59码', '婴幼服饰', '95%精梳棉、5%氨纶（A类婴幼儿面料）', '无骨缝制不磨肤，A类标准无甲醛无荧光剂，贴身穿温和亲肤', '浅色系无偶氮染料，首次穿着建议先洗涤', '0-3个月', 'GB 31701-2015 婴幼儿及儿童纺织产品A类', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2042, 1042, '英氏婴儿蝴蝶衣 新生儿 3件装', '婴幼服饰', '100%新疆长绒棉（A类婴幼儿面料）', '无骨缝制不磨肤，A类标准无甲醛无荧光剂，贴身穿温和亲肤', '浅色系无偶氮染料，首次穿着建议先洗涤', '0-3个月', 'GB 31701-2015 婴幼儿及儿童纺织产品A类', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2043, 1043, '巴拉巴拉婴儿长袖爬服 73-80码', '婴幼服饰', '95%精梳棉、5%氨纶（A类婴幼儿面料）', '无骨缝制不磨肤，A类标准无甲醛无荧光剂，贴身穿温和亲肤', '浅色系无偶氮染料，首次穿着建议先洗涤', '3-9个月', 'GB 31701-2015 婴幼儿及儿童纺织产品A类', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2044, 1044, '戴维贝拉婴儿连袜地板袜 3双装', '婴幼服饰', '100%新疆长绒棉（A类婴幼儿面料）', '无骨缝制不磨肤，A类标准无甲醛无荧光剂，贴身穿温和亲肤', '浅色系无偶氮染料，首次穿着建议先洗涤', '6-24个月', 'GB 31701-2015 婴幼儿及儿童纺织产品A类', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2045, 1045, '迪士尼婴儿胎帽 新生儿 2顶装', '婴幼服饰', '95%精梳棉、5%氨纶（A类婴幼儿面料）', '无骨缝制不磨肤，A类标准无甲醛无荧光剂，贴身穿温和亲肤', '浅色系无偶氮染料，首次穿着建议先洗涤', '0-6个月', 'GB 31701-2015 婴幼儿及儿童纺织产品A类', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2046, 1046, 'babycare婴儿围嘴 360度旋转 2只装', '婴幼服饰', '100%新疆长绒棉（A类婴幼儿面料）', '无骨缝制不磨肤，A类标准无甲醛无荧光剂，贴身穿温和亲肤', '浅色系无偶氮染料，首次穿着建议先洗涤', '4-18个月', 'GB 31701-2015 婴幼儿及儿童纺织产品A类', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2047, 1047, '江博士婴儿学步鞋 15-18码', '婴幼服饰', '95%精梳棉、5%氨纶（A类婴幼儿面料）', '无骨缝制不磨肤，A类标准无甲醛无荧光剂，贴身穿温和亲肤', '浅色系无偶氮染料，首次穿着建议先洗涤', '9-18个月', 'GB 31701-2015 婴幼儿及儿童纺织产品A类', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2048, 1048, '好孩子婴儿薄款睡袋 四季款 80码', '婴幼服饰', '100%新疆长绒棉（A类婴幼儿面料）、填充：100%棉花', '恒温睡袋防踢被，吸湿透气四季适用，裆部按扣方便换尿裤', '浅色系无偶氮染料，首次穿着建议先洗涤', '6-24个月', 'GB 31701-2015 婴幼儿及儿童纺织产品A类', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2049, 1049, '童泰婴儿纯棉内衣套装 59-66码', '婴幼服饰', '95%精梳棉、5%氨纶（A类婴幼儿面料）', '无骨缝制不磨肤，A类标准无甲醛无荧光剂，贴身穿温和亲肤', '浅色系无偶氮染料，首次穿着建议先洗涤', '0-6个月', 'GB 31701-2015 婴幼儿及儿童纺织产品A类', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2050, 1050, '嫚熙孕妇产后月子服 春秋哺乳睡衣', '婴幼服饰', '100%新疆长绒棉（A类婴幼儿面料）', '无骨缝制不磨肤，A类标准无甲醛无荧光剂，贴身穿温和亲肤', '浅色系无偶氮染料，首次穿着建议先洗涤', '孕产期', 'GB 31701-2015 婴幼儿及儿童纺织产品A类', '面料耐存放，无保质期限制', '30℃温水轻柔手洗，阴凉处平铺晾干');
INSERT INTO `spcf` VALUES (2051, 1051, '费雪婴儿摇铃牙胶手抓球 3只装', '玩具益智', 'ABS外壳、食品级硅胶按键、锂电池（内置）', '柔软亲肤可啃咬，安抚情绪助眠', '边缘圆润无锐角，小零件防误吞设计，建议家长陪同使用', '3-12个月', 'GB 6675-2014 玩具安全标准 · 3C认证', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2052, 1052, '世喜婴儿咬咬胶香蕉牙胶', '玩具益智', '环保ABS+硅胶包覆、电子发声模块', '柔软亲肤可啃咬，安抚情绪助眠', '边缘圆润无锐角，小零件防误吞设计，建议家长陪同使用', '3-18个月', 'GB 6675-2014 玩具安全标准 · 3C认证', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2053, 1053, '曼龙XPE加厚爬行垫 180×200cm', '玩具益智', 'ABS外壳、食品级硅胶按键、锂电池（内置）', '柔软亲肤可啃咬，安抚情绪助眠', '边缘圆润无锐角，小零件防误吞设计，建议家长陪同使用', '6个月以上', 'GB 6675-2014 玩具安全标准 · 3C认证', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2054, 1054, '小鸡球球绘本成长系列 全6册', '玩具益智', '环保ABS+硅胶包覆、电子发声模块', '柔软亲肤可啃咬，安抚情绪助眠', '边缘圆润无锐角，小零件防误吞设计，建议家长陪同使用', '6个月-3岁', 'GB 6675-2014 玩具安全标准 · 3C认证', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2055, 1055, 'B.Duck小黄鸭婴儿洗澡玩具 4件套', '玩具益智', 'ABS外壳、食品级硅胶按键、锂电池（内置）', '柔软亲肤可啃咬，安抚情绪助眠', '边缘圆润无锐角，小零件防误吞设计，建议家长陪同使用', '6个月以上', 'GB 6675-2014 玩具安全标准 · 3C认证', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2056, 1056, '艺启乐磁力片积木 108件套', '玩具益智', '食品级ABS环保塑料、水性安全涂料', '大颗粒防误吞设计，锻炼抓握力与空间想象力', '边缘圆润无锐角，小零件防误吞设计，建议家长陪同使用', '3岁以上', 'GB 6675-2014 玩具安全标准 · 3C认证', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2057, 1057, 'TOI图益幼儿大块拼图 3阶', '玩具益智', 'ABS外壳、食品级硅胶按键、锂电池（内置）', '柔软亲肤可啃咬，安抚情绪助眠', '边缘圆润无锐角，小零件防误吞设计，建议家长陪同使用', '2-4岁', 'GB 6675-2014 玩具安全标准 · 3C认证', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2058, 1058, '澳贝音乐健身架 婴儿脚踏钢琴', '玩具益智', '环保ABS+硅胶包覆、电子发声模块', '柔软亲肤可啃咬，安抚情绪助眠', '边缘圆润无锐角，小零件防误吞设计，建议家长陪同使用', '0-12个月', 'GB 6675-2014 玩具安全标准 · 3C认证', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2059, 1059, '汇乐手拍鼓婴儿早教鼓', '玩具益智', 'ABS外壳、食品级硅胶按键、锂电池（内置）', '柔软亲肤可啃咬，安抚情绪助眠', '边缘圆润无锐角，小零件防误吞设计，建议家长陪同使用', '6-36个月', 'GB 6675-2014 玩具安全标准 · 3C认证', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2060, 1060, '费雪感统训练球 婴儿触觉球 3只装', '玩具益智', '环保ABS+硅胶包覆、电子发声模块', '柔软亲肤可啃咬，安抚情绪助眠', '边缘圆润无锐角，小零件防误吞设计，建议家长陪同使用', '3-18个月', 'GB 6675-2014 玩具安全标准 · 3C认证', '无保质期限制', '常温干燥保存，定期清洁晾晒；电子款防潮防摔');
INSERT INTO `spcf` VALUES (2061, 1061, '红色小象婴儿山茶油面霜 50g', '洗护用品', '食品级甘油、木糖醇、食品香料（可吞咽配方）', '可吞咽安全配方，低压喷头柔和清洁乳牙', '无皂基、无硫酸盐、无酒精、无尼泊金类防腐剂', '0个月以上', 'GB/T 29679-2013 洗发液沐浴露国标 · 婴幼儿适用', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2062, 1062, '贝亲婴儿玉米爽身粉 120g', '洗护用品', '食品级甘油、木糖醇、食品香料（可吞咽配方）', '可吞咽安全配方，低压喷头柔和清洁乳牙', '无皂基、无硫酸盐、无酒精、无尼泊金类防腐剂', '0个月以上', 'GB/T 29679-2013 洗发液沐浴露国标 · 婴幼儿适用', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2063, 1063, '艾惟诺婴儿每日倍护润肤乳 227g', '洗护用品', '山茶籽油、甘油、维生素E、角鲨烷、神经酰胺', '长效保湿24小时，修护干燥干裂，预防湿疹反复', '无皂基、无硫酸盐、无酒精、无尼泊金类防腐剂', '0个月以上', '化妆品安全技术规范（2015版）· 婴幼儿适用', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2064, 1064, '保宁婴儿洗衣液 1.5L', '洗护用品', '食品级甘油、木糖醇、食品香料（可吞咽配方）', '可吞咽安全配方，低压喷头柔和清洁乳牙', '无皂基、无硫酸盐、无酒精、无尼泊金类防腐剂', '0个月以上', 'GB/T 29679-2013 洗发液沐浴露国标 · 婴幼儿适用', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2065, 1065, '全棉时代婴儿纱布浴巾 95×95cm', '洗护用品', '食品级甘油、木糖醇、食品香料（可吞咽配方）', '可吞咽安全配方，低压喷头柔和清洁乳牙', '无皂基、无硫酸盐、无酒精、无尼泊金类防腐剂', '0个月以上', 'GB/T 29679-2013 洗发液沐浴露国标 · 婴幼儿适用', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2066, 1066, '贝亲婴儿洗发沐浴二合一 500ml', '洗护用品', 'APG糖苷类表活、山茶籽油、维生素E、燕麦β-葡聚糖', '弱酸性无泪配方，一冲即净不假滑，洗沐二合一更方便', '无皂基、无硫酸盐、无酒精、无尼泊金类防腐剂', '0个月以上', 'GB/T 29679-2013 洗发液沐浴露国标 · 婴幼儿适用', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2067, 1067, 'Thinkbaby儿童物理防晒霜 SPF50', '洗护用品', '食品级甘油、木糖醇、食品香料（可吞咽配方）', '可吞咽安全配方，低压喷头柔和清洁乳牙', '无皂基、无硫酸盐、无酒精、无尼泊金类防腐剂', '6个月以上', 'GB/T 29679-2013 洗发液沐浴露国标 · 婴幼儿适用', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2068, 1068, '贝亲婴儿指甲剪 新生儿专用', '洗护用品', '食品级甘油、木糖醇、食品香料（可吞咽配方）', '可吞咽安全配方，低压喷头柔和清洁乳牙', '无皂基、无硫酸盐、无酒精、无尼泊金类防腐剂', '0-12个月', 'GB/T 29679-2013 洗发液沐浴露国标 · 婴幼儿适用', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2069, 1069, '子初婴儿护脐贴 10片装', '洗护用品', '食品级甘油、木糖醇、食品香料（可吞咽配方）', '可吞咽安全配方，低压喷头柔和清洁乳牙', '无皂基、无硫酸盐、无酒精、无尼泊金类防腐剂', '0-1个月', 'GB/T 29679-2013 洗发液沐浴露国标 · 婴幼儿适用', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2070, 1070, '艾惟诺婴儿湿疹舒缓膏 140g', '洗护用品', '食品级甘油、木糖醇、食品香料（可吞咽配方）', '可吞咽安全配方，低压喷头柔和清洁乳牙', '无皂基、无硫酸盐、无酒精、无尼泊金类防腐剂', '0个月以上', 'GB/T 29679-2013 洗发液沐浴露国标 · 婴幼儿适用', '36个月（未开封），开封后建议12个月内用完', '常温避光保存，用后盖紧瓶盖');
INSERT INTO `spcf` VALUES (2071, 1071, '宝得适儿童安全座椅 0-12岁', '童车床品', '加厚钢管框架、棉麻面料、高回弹海绵', '支撑贴合脊椎，透气面料不闷汗', '漆面无铅无甲醛（符合国标），使用前通风晾置', '0-12岁', 'GB 28007-2011 儿童家具通用技术条件', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2072, 1072, '好孩子婴儿背带腰凳 四合一', '童车床品', '加厚钢管框架、棉麻面料、高回弹海绵', '支撑贴合脊椎，透气面料不闷汗', '漆面无铅无甲醛（符合国标），使用前通风晾置', '3-36个月', 'GB 28007-2011 儿童家具通用技术条件', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2073, 1073, '轿乐宝轻便伞车 可坐可躺', '童车床品', '加厚钢管框架、棉麻面料、高回弹海绵', '支撑贴合脊椎，透气面料不闷汗', '漆面无铅无甲醛（符合国标），使用前通风晾置', '6-36个月', 'GB 28007-2011 儿童家具通用技术条件', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2074, 1074, '丸丫游戏围栏 婴儿防护栏 12+2', '童车床品', '加厚钢管框架、棉麻面料、高回弹海绵', '支撑贴合脊椎，透气面料不闷汗', '漆面无铅无甲醛（符合国标），使用前通风晾置', '6个月-3岁', 'GB 28007-2011 儿童家具通用技术条件', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2075, 1075, '棒棒猪床围栏 大床护栏 2米单面', '童车床品', '新西兰松木实木床体、水性环保漆、榉木床板条', '圆角打磨无毛刺，护栏高度防翻越，可拼接大床方便夜间照护', '漆面无铅无甲醛（符合国标），使用前通风晾置', '1-6岁', 'GB 28007-2011 儿童家具通用技术条件', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2076, 1076, '可优比婴儿床垫 天然椰棕', '童车床品', '实木床身（松木/榉木）、水性好漆、静音万向轮', '圆角打磨无毛刺，护栏高度防翻越，可拼接大床方便夜间照护', '漆面无铅无甲醛（符合国标），使用前通风晾置', '0-6岁', 'GB 28007-2011 儿童家具通用技术条件', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2077, 1077, 'Nuna leaf婴儿摇摇椅 电动哄睡', '童车床品', '加厚钢管框架、棉麻面料、高回弹海绵', '支撑贴合脊椎，透气面料不闷汗', '漆面无铅无甲醛（符合国标），使用前通风晾置', '0-12个月', 'GB 28007-2011 儿童家具通用技术条件', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2078, 1078, '好孩子婴儿蚊帐 全罩式', '童车床品', '加厚钢管框架、棉麻面料、高回弹海绵', '支撑贴合脊椎，透气面料不闷汗', '漆面无铅无甲醛（符合国标），使用前通风晾置', '0-3岁', 'GB 28007-2011 儿童家具通用技术条件', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2079, 1079, '小龙哈彼婴儿学步车 多功能', '童车床品', '加厚钢管框架、棉麻面料、高回弹海绵', '支撑贴合脊椎，透气面料不闷汗', '漆面无铅无甲醛（符合国标），使用前通风晾置', '6-18个月', 'GB 28007-2011 儿童家具通用技术条件', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2080, 1080, '可优比实木婴儿床 环保榉木', '童车床品', '实木床身（松木/榉木）、水性好漆、静音万向轮', '圆角打磨无毛刺，护栏高度防翻越，可拼接大床方便夜间照护', '漆面无铅无甲醛（符合国标），使用前通风晾置', '0-6岁', 'GB 28007-2011 儿童家具通用技术条件', '无保质期限制', '避免潮湿环境，定期紧固五金件');
INSERT INTO `spcf` VALUES (2081, 1081, '嫚熙防溢乳垫 一次性 100片', '妈咪专区', '天然乳胶/硅胶、无纺布', '食品级材质安全耐高温，保障母乳储存卫生', '接触部件不含双酚A（BPA Free），硅胶部件可高温消毒', '孕产期', 'GB 4806.7-2023 食品接触用塑料材料及制品标准', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2082, 1082, '十月结晶储奶袋 200ml 50片', '妈咪专区', '食品级PP/硅胶材质，耐高温120℃', '食品级材质安全耐高温，保障母乳储存卫生', '接触部件不含双酚A（BPA Free），硅胶部件可高温消毒', '孕产期', 'GB 4806.7-2023 食品接触用塑料材料及制品标准', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2083, 1083, '飞鹤星蕴孕妇奶粉 0段 800g', '妈咪专区', '天然乳胶/硅胶、无纺布', '食品级材质安全耐高温，保障母乳储存卫生', '接触部件不含双酚A（BPA Free），硅胶部件可高温消毒', '孕产期', 'GB 4806.7-2023 食品接触用塑料材料及制品标准', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2084, 1084, '斯利安叶酸片 0.4mg 93片', '妈咪专区', '天然乳胶/硅胶、无纺布', '食品级材质安全耐高温，保障母乳储存卫生', '接触部件不含双酚A（BPA Free），硅胶部件可高温消毒', '备孕/孕早期', 'GB 4806.7-2023 食品接触用塑料材料及制品标准', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2085, 1085, '嫚熙月子服 春夏薄款哺乳睡衣', '妈咪专区', '天然乳胶/硅胶、无纺布', '食品级材质安全耐高温，保障母乳储存卫生', '接触部件不含双酚A（BPA Free），硅胶部件可高温消毒', '孕产期', 'GB 4806.7-2023 食品接触用塑料材料及制品标准', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2086, 1086, '太子贝贝产后束腹带 收腹带', '妈咪专区', '天然乳胶/硅胶、无纺布', '食品级材质安全耐高温，保障母乳储存卫生', '接触部件不含双酚A（BPA Free），硅胶部件可高温消毒', '产后', 'GB 4806.7-2023 食品接触用塑料材料及制品标准', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2087, 1087, '十月结晶托腹带 孕妇护腰带', '妈咪专区', '天然乳胶/硅胶、无纺布', '食品级材质安全耐高温，保障母乳储存卫生', '接触部件不含双酚A（BPA Free），硅胶部件可高温消毒', '孕中晚期', 'GB 4806.7-2023 食品接触用塑料材料及制品标准', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2088, 1088, '新安怡电动吸奶器 单边静音', '妈咪专区', '与乳汁接触部件均为食品级PP材质+液态硅胶隔膜，无BPA', '双模式变频按摩吸乳，静音马达不吵醒宝宝，模拟真实吮吸节奏', '接触部件不含双酚A（BPA Free），硅胶部件可高温消毒', '孕产期', 'GB 4806.7-2023 食品接触用塑料材料及制品标准', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2089, 1089, '孕味食足孕期坚果礼盒 30包', '妈咪专区', '天然乳胶/硅胶、无纺布', '食品级材质安全耐高温，保障母乳储存卫生', '接触部件不含双酚A（BPA Free），硅胶部件可高温消毒', '孕期', 'GB 4806.7-2023 食品接触用塑料材料及制品标准', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2090, 1090, '子初产妇卫生巾 产后专用 组合装', '妈咪专区', '天然乳胶/硅胶、无纺布', '食品级材质安全耐高温，保障母乳储存卫生', '接触部件不含双酚A（BPA Free），硅胶部件可高温消毒', '产后', 'GB 4806.7-2023 食品接触用塑料材料及制品标准', '无保质期限制（硅胶件建议6-12个月更换）', '使用后清水冲洗并煮沸/蒸汽消毒，干燥存放');
INSERT INTO `spcf` VALUES (2091, 1091, '贝亲婴儿奶嘴 SS号 2只装', '喂养用品', 'PPSU琥珀色瓶身（食品级）、液态硅胶奶嘴、透气阀', '仿母乳多孔奶嘴设计，宽口径易清洗易冲奶', '奶嘴不含BPA与塑化剂，硅胶耐高温无异味', '0-3个月', 'GB 4806 系列 食品接触材料国标', '无保质期限制（奶嘴建议2-3个月更换）', '每次使用后清洗消毒，玻璃瓶身避免骤冷骤热磕碰');
INSERT INTO `spcf` VALUES (2092, 1092, '格罗咪咪婴儿吸管杯 300ml', '喂养用品', '食品级PP瓶身、硅胶奶嘴、防胀气导气管', '仿母乳多孔奶嘴设计，宽口径易清洗易冲奶', '奶嘴不含BPA与塑化剂，硅胶耐高温无异味', '12个月以上', 'GB 4806 系列 食品接触材料国标', '无保质期限制（奶嘴建议2-3个月更换）', '每次使用后清洗消毒，玻璃瓶身避免骤冷骤热磕碰');
INSERT INTO `spcf` VALUES (2093, 1093, 'babycare辅食碗勺套装 注水保温', '喂养用品', 'PPSU琥珀色瓶身（食品级）、液态硅胶奶嘴、透气阀', '仿母乳多孔奶嘴设计，宽口径易清洗易冲奶', '奶嘴不含BPA与塑化剂，硅胶耐高温无异味', '6-36个月', 'GB 4806 系列 食品接触材料国标', '无保质期限制（奶嘴建议2-3个月更换）', '每次使用后清洗消毒，玻璃瓶身避免骤冷骤热磕碰');
INSERT INTO `spcf` VALUES (2094, 1094, '小白熊温奶器 智能恒温', '喂养用品', '食品级PP瓶身、硅胶奶嘴、防胀气导气管', '仿母乳多孔奶嘴设计，宽口径易清洗易冲奶', '奶嘴不含BPA与塑化剂，硅胶耐高温无异味', '0-24个月', 'GB 4806 系列 食品接触材料国标', '无保质期限制（奶嘴建议2-3个月更换）', '每次使用后清洗消毒，玻璃瓶身避免骤冷骤热磕碰');
INSERT INTO `spcf` VALUES (2095, 1095, '新安怡婴儿奶瓶消毒锅 蒸汽款', '喂养用品', 'PPSU琥珀色瓶身（食品级）、液态硅胶奶嘴、透气阀', '仿母乳多孔奶嘴设计，宽口径易清洗易冲奶', '奶嘴不含BPA与塑化剂，硅胶耐高温无异味', '0-24个月', 'GB 4806 系列 食品接触材料国标', '无保质期限制（奶嘴建议2-3个月更换）', '每次使用后清洗消毒，玻璃瓶身避免骤冷骤热磕碰');
INSERT INTO `spcf` VALUES (2096, 1096, '贝亲辅食研磨碗 手动研磨套装', '喂养用品', '食品级PP主机外壳、304不锈钢蒸篮与搅刀、液态硅胶密封圈、无BPA蒸煮杯体', '蒸煮搅拌一体，保留食材营养，一机完成辅食制作，刀头可拆易清洗', '接触食材部件均为食品级材质，无BPA无塑化剂', '6-24个月', 'GB 4706.1 家用电器安全标准 · GB 4806 食品接触材料国标', '无保质期限制（硅胶密封圈建议12个月检查更换）', '使用后及时清洗干燥，电机部分勿浸水');
INSERT INTO `spcf` VALUES (2097, 1097, '小熊恒温调奶器 1.3L', '喂养用品', 'PPSU琥珀色瓶身（食品级）、液态硅胶奶嘴、透气阀', '仿母乳多孔奶嘴设计，宽口径易清洗易冲奶', '奶嘴不含BPA与塑化剂，硅胶耐高温无异味', '0-36个月', 'GB 4806 系列 食品接触材料国标', '无保质期限制（奶嘴建议2-3个月更换）', '每次使用后清洗消毒，玻璃瓶身避免骤冷骤热磕碰');
INSERT INTO `spcf` VALUES (2098, 1098, 'babycare婴儿硅胶围兜 2只装', '喂养用品', '食品级PP瓶身、硅胶奶嘴、防胀气导气管', '仿母乳多孔奶嘴设计，宽口径易清洗易冲奶', '奶嘴不含BPA与塑化剂，硅胶耐高温无异味', '6-36个月', 'GB 4806 系列 食品接触材料国标', '无保质期限制（奶嘴建议2-3个月更换）', '每次使用后清洗消毒，玻璃瓶身避免骤冷骤热磕碰');
INSERT INTO `spcf` VALUES (2099, 1099, '世喜奶瓶刷 尼龙+海绵组合', '喂养用品', 'PPSU琥珀色瓶身（食品级）、液态硅胶奶嘴、透气阀', '仿母乳多孔奶嘴设计，宽口径易清洗易冲奶', '奶嘴不含BPA与塑化剂，硅胶耐高温无异味', '0-36个月', 'GB 4806 系列 食品接触材料国标', '无保质期限制（奶嘴建议2-3个月更换）', '每次使用后清洗消毒，玻璃瓶身避免骤冷骤热磕碰');
INSERT INTO `spcf` VALUES (2100, 1100, '小熊婴儿辅食机 蒸搅一体', '喂养用品', '食品级PP主机外壳、304不锈钢蒸篮与搅刀、液态硅胶密封圈、无BPA蒸煮杯体', '蒸煮搅拌一体，保留食材营养，一机完成辅食制作，刀头可拆易清洗', '接触食材部件均为食品级材质，无BPA无塑化剂', '6-36个月', 'GB 4706.1 家用电器安全标准 · GB 4806 食品接触材料国标', '无保质期限制（硅胶密封圈建议12个月检查更换）', '使用后及时清洗干燥，电机部分勿浸水');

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
  `synd` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '适用月龄',
  `bqxx` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '标签信息',
  `hdxx` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '促销活动信息',
  `sjzt` tinyint NULL DEFAULT 1 COMMENT '上架状态(1上架/0下架)',
  PRIMARY KEY (`spid`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '商品信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of spxx
-- ----------------------------
INSERT INTO `spxx` VALUES (1001, '金装婴幼儿配方奶粉 3段 800g', 'milkCan', '3段 / 800g', '奶粉辅食', 189.00, 326, 12840, 2360, 842, 265.00, '飞鹤', '中国', '飞鹤官方旗舰店', 25680, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '奶粉辅食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1002, '有机A2蛋白奶粉 3段 700g', 'milkCan2', '3段 / 700g', '奶粉辅食', 268.00, 128, 6420, 1180, 396, 375.00, '帮宝适', '中国', '帮宝适官方旗舰店', 12840, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '奶粉辅食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1003, '原味婴幼儿辅食米粉 400g 高铁配方', 'riceCereal', '400g / 盒', '奶粉辅食', 68.00, 540, 9310, 860, 512, 95.00, '好奇', '中国', '好奇官方旗舰店', 18620, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '奶粉辅食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1004, '混合果蔬果泥 90g×6 无添加糖', 'puree', '90g×6 / 袋', '奶粉辅食', 45.00, 780, 4260, 640, 233, 63.00, '贝亲', '中国', '贝亲官方旗舰店', 8520, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '奶粉辅食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1005, '超薄透气婴儿纸尿裤 L码 68片', 'diaper', 'L码 / 68片', '纸尿裤', 99.00, 1260, 28700, 5120, 1860, 139.00, '花王', '中国', '花王官方旗舰店', 57400, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '纸尿裤节 满399减60', 1);
INSERT INTO `spxx` VALUES (1006, '云柔亲肤拉拉裤 XL码 56片', 'pants', 'XL码 / 56片', '纸尿裤', 118.00, 86, 9640, 1420, 508, 165.00, '合生元', '中国', '合生元官方旗舰店', 19280, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '纸尿裤节 满399减60', 1);
INSERT INTO `spxx` VALUES (1007, '婴儿手口湿巾 80抽×3包', 'wipes', '80抽×3 / 提', '纸尿裤', 29.00, 2100, 15600, 2340, 720, 41.00, '好孩子', '中国', '好孩子官方旗舰店', 31200, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '纸尿裤节 满399减60', 1);
INSERT INTO `spxx` VALUES (1008, '纯棉长袖连体哈衣 66-90码', 'onesie', '80码 / 纯棉', '婴幼服饰', 79.00, 420, 5380, 690, 214, 111.00, '全棉时代', '中国', '全棉时代官方旗舰店', 10760, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '婴幼服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1009, '四季薄款婴儿爬服 新生儿哈衣', 'romper', '73码 / 薄款', '婴幼服饰', 59.00, 310, 3720, 410, 156, 83.00, '飞鹤', '中国', '飞鹤官方旗舰店', 7440, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '婴幼服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1010, '新生儿纯棉睡袋 防踢被四季款', 'sleepBag', '均码 / 纯棉', '婴幼服饰', 129.00, 64, 4410, 720, 268, 181.00, '帮宝适', '中国', '帮宝适官方旗舰店', 8820, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '婴幼服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1011, '安抚睡眠毛绒玩具兔 30cm', 'bunny', '30cm / 米白', '玩具益智', 45.00, 890, 7120, 1080, 476, 63.00, '好奇', '中国', '好奇官方旗舰店', 14240, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1012, '大颗粒启蒙积木 60粒桶装', 'blocks', '60粒 / 桶装', '玩具益智', 129.00, 180, 6240, 830, 302, 181.00, '贝亲', '中国', '贝亲官方旗舰店', 12480, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1013, '多功能早教故事机 蓝牙版', 'storyMachine', '标配 / 蓝牙', '玩具益智', 199.00, 42, 5180, 960, 388, 279.00, '花王', '中国', '花王官方旗舰店', 10360, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1014, '婴儿山茶油润肤乳 120ml', 'lotion', '120ml / 瓶', '洗护用品', 32.00, 1520, 18700, 1640, 604, 45.00, '合生元', '中国', '合生元官方旗舰店', 37400, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1015, '氧化锌护臀膏 50g 红屁屁修护', 'cream', '50g / 支', '洗护用品', 45.00, 760, 8240, 920, 348, 63.00, '好孩子', '中国', '好孩子官方旗舰店', 16480, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1016, '婴儿洗发沐浴二合一 300ml', 'bodywash', '300ml / 瓶', '洗护用品', 56.00, 640, 6910, 700, 265, 78.00, '全棉时代', '中国', '全棉时代官方旗舰店', 13820, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1017, '轻便可折叠高景观婴儿推车', 'stroller', '标准版 / 灰粉', '童车床品', 599.00, 23, 3180, 1240, 512, 839.00, '飞鹤', '中国', '飞鹤官方旗舰店', 6360, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '童车床品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1018, '实木多功能婴儿床 可拼接大床', 'crib', '120×60cm', '童车床品', 899.00, 12, 1960, 480, 176, 1259.00, '帮宝适', '中国', '帮宝适官方旗舰店', 3920, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '童车床品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1019, '电动双边吸奶器 静音便携', 'pump', '双边 / 静音', '妈咪专区', 399.00, 56, 4280, 860, 336, 559.00, '好奇', '中国', '好奇官方旗舰店', 8560, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '妈咪专区节 满399减60', 1);
INSERT INTO `spxx` VALUES (1020, '宽口径玻璃奶瓶 240ml 防胀气', 'bottle', '240ml / 玻璃', '喂养用品', 89.00, 380, 7640, 980, 412, 125.00, '贝亲', '中国', '贝亲官方旗舰店', 15280, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1021, '伊利金领冠珍护婴幼儿奶粉 3段 800g', 'cream', '80码 / 纯棉', '奶粉辅食', 369.00, 200, 4660, 820, 420, 517.00, '花王', '中国', '花王官方旗舰店', 9320, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '奶粉辅食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1022, '君乐宝乐铂婴幼儿奶粉 3段 808g', 'stroller', '60粒 / 桶装', '奶粉辅食', 406.00, 253, 4833, 851, 439, 568.00, '合生元', '中国', '合生元官方旗舰店', 9666, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '奶粉辅食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1023, '美素佳儿金装婴幼儿奶粉 3段 900g', 'pump', '50g / 支', '奶粉辅食', 43.00, 306, 5006, 882, 458, 60.00, '好孩子', '中国', '好孩子官方旗舰店', 10012, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '奶粉辅食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1024, '爱他美卓萃幼儿配方奶粉 3段 900g', 'babycare', '120ml / 瓶', '奶粉辅食', 80.00, 359, 5179, 913, 477, 112.00, '全棉时代', '中国', '全棉时代官方旗舰店', 10358, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '奶粉辅食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1025, 'a2至初婴幼儿奶粉 3段 900g', 'bottle', '标准装', '奶粉辅食', 117.00, 412, 5352, 944, 496, 164.00, '飞鹤', '中国', '飞鹤官方旗舰店', 10704, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '奶粉辅食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1026, '合生元派星婴幼儿奶粉 3段 800g', 'wipes', 'L码 / 68片', '奶粉辅食', 154.00, 465, 5525, 975, 515, 216.00, '帮宝适', '中国', '帮宝适官方旗舰店', 11050, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '奶粉辅食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1027, '嘉宝婴儿营养米粉 原味 218g', 'onesie', '80码 / 纯棉', '奶粉辅食', 191.00, 518, 5698, 1006, 534, 267.00, '好奇', '中国', '好奇官方旗舰店', 11396, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '奶粉辅食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1028, '亨氏婴儿苹果泥 90g×4', 'blocks', '60粒 / 桶装', '奶粉辅食', 228.00, 571, 5871, 1037, 553, 319.00, '贝亲', '中国', '贝亲官方旗舰店', 11742, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '奶粉辅食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1029, '方广婴儿牛肉营养面条 300g', 'cream', '50g / 支', '奶粉辅食', 265.00, 624, 6044, 1068, 572, 371.00, '花王', '中国', '花王官方旗舰店', 12088, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '奶粉辅食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1030, '简爱父爱配方儿童酸奶 100g×8', 'stroller', '120ml / 瓶', '奶粉辅食', 302.00, 677, 6217, 1099, 591, 423.00, '合生元', '中国', '合生元官方旗舰店', 12434, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '奶粉辅食节 满399减60', 1);
INSERT INTO `spxx` VALUES (1031, '花王妙而舒婴儿纸尿裤 L码 54片', 'pump', '标准装', '纸尿裤', 339.00, 730, 6390, 1130, 610, 475.00, '好孩子', '中国', '好孩子官方旗舰店', 12780, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '纸尿裤节 满399减60', 1);
INSERT INTO `spxx` VALUES (1032, '大王天使纸尿裤 L码 52片', 'babycare', 'L码 / 68片', '纸尿裤', 376.00, 783, 6563, 1161, 629, 526.00, '全棉时代', '中国', '全棉时代官方旗舰店', 13126, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '纸尿裤节 满399减60', 1);
INSERT INTO `spxx` VALUES (1033, '尤妮佳极上通气纸尿裤 L码 56片', 'bottle', '80码 / 纯棉', '纸尿裤', 413.00, 836, 6736, 1192, 48, 578.00, '飞鹤', '中国', '飞鹤官方旗舰店', 13472, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '纸尿裤节 满399减60', 1);
INSERT INTO `spxx` VALUES (1034, '好奇金装成长裤 XL码 46片', 'wipes', '60粒 / 桶装', '纸尿裤', 50.00, 889, 6909, 1223, 67, 70.00, '帮宝适', '中国', '帮宝适官方旗舰店', 13818, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '纸尿裤节 满399减60', 1);
INSERT INTO `spxx` VALUES (1035, 'babycare皇室纸尿裤 L码 60片', 'onesie', '50g / 支', '纸尿裤', 87.00, 42, 7082, 1254, 86, 122.00, '好奇', '中国', '好奇官方旗舰店', 14164, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '纸尿裤节 满399减60', 1);
INSERT INTO `spxx` VALUES (1036, '宜婴拉拉裤 XXL码 40片', 'blocks', '120ml / 瓶', '纸尿裤', 124.00, 95, 7255, 1285, 105, 174.00, '贝亲', '中国', '贝亲官方旗舰店', 14510, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '纸尿裤节 满399减60', 1);
INSERT INTO `spxx` VALUES (1037, 'babycare婴儿棉柔巾 100抽×3包', 'cream', '标准装', '纸尿裤', 161.00, 148, 7428, 1316, 124, 225.00, '花王', '中国', '花王官方旗舰店', 14856, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '纸尿裤节 满399减60', 1);
INSERT INTO `spxx` VALUES (1038, '宜婴一次性隔尿垫 45×60cm 30片', 'stroller', 'L码 / 68片', '纸尿裤', 198.00, 201, 7601, 1347, 143, 277.00, '合生元', '中国', '合生元官方旗舰店', 15202, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '纸尿裤节 满399减60', 1);
INSERT INTO `spxx` VALUES (1039, '德佑婴儿湿厕纸 80抽×3包', 'pump', '80码 / 纯棉', '纸尿裤', 235.00, 254, 7774, 1378, 162, 329.00, '好孩子', '中国', '好孩子官方旗舰店', 15548, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '纸尿裤节 满399减60', 1);
INSERT INTO `spxx` VALUES (1040, '宜婴云柔婴儿抽纸 100抽×6包', 'babycare', '60粒 / 桶装', '纸尿裤', 272.00, 307, 7947, 1409, 181, 381.00, '全棉时代', '中国', '全棉时代官方旗舰店', 15894, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '纸尿裤节 满399减60', 1);
INSERT INTO `spxx` VALUES (1041, '童泰婴儿纯棉连体衣 52-59码', 'bottle', '50g / 支', '婴幼服饰', 309.00, 360, 8120, 1440, 200, 433.00, '飞鹤', '中国', '飞鹤官方旗舰店', 16240, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '婴幼服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1042, '英氏婴儿蝴蝶衣 新生儿 3件装', 'wipes', '120ml / 瓶', '婴幼服饰', 346.00, 413, 8293, 1471, 219, 484.00, '帮宝适', '中国', '帮宝适官方旗舰店', 16586, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '婴幼服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1043, '巴拉巴拉婴儿长袖爬服 73-80码', 'onesie', '标准装', '婴幼服饰', 383.00, 466, 8466, 1502, 238, 536.00, '好奇', '中国', '好奇官方旗舰店', 16932, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '婴幼服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1044, '戴维贝拉婴儿连袜地板袜 3双装', 'blocks', 'L码 / 68片', '婴幼服饰', 420.00, 519, 8639, 1533, 257, 588.00, '贝亲', '中国', '贝亲官方旗舰店', 17278, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '婴幼服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1045, '迪士尼婴儿胎帽 新生儿 2顶装', 'cream', '80码 / 纯棉', '婴幼服饰', 57.00, 572, 8812, 1564, 276, 80.00, '花王', '中国', '花王官方旗舰店', 17624, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '婴幼服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1046, 'babycare婴儿围嘴 360度旋转 2只装', 'stroller', '60粒 / 桶装', '婴幼服饰', 94.00, 625, 8985, 1595, 295, 132.00, '合生元', '中国', '合生元官方旗舰店', 17970, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '婴幼服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1047, '江博士婴儿学步鞋 15-18码', 'pump', '50g / 支', '婴幼服饰', 131.00, 678, 9158, 1626, 314, 183.00, '好孩子', '中国', '好孩子官方旗舰店', 18316, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '婴幼服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1048, '好孩子婴儿薄款睡袋 四季款 80码', 'babycare', '120ml / 瓶', '婴幼服饰', 168.00, 731, 9331, 1657, 333, 235.00, '全棉时代', '中国', '全棉时代官方旗舰店', 18662, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '婴幼服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1049, '童泰婴儿纯棉内衣套装 59-66码', 'bottle', '标准装', '婴幼服饰', 205.00, 784, 9504, 1688, 352, 287.00, '飞鹤', '中国', '飞鹤官方旗舰店', 19008, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '婴幼服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1050, '嫚熙孕妇产后月子服 春秋哺乳睡衣', 'wipes', 'L码 / 68片', '婴幼服饰', 242.00, 837, 9677, 1719, 371, 339.00, '帮宝适', '中国', '帮宝适官方旗舰店', 19354, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '婴幼服饰节 满399减60', 1);
INSERT INTO `spxx` VALUES (1051, '费雪婴儿摇铃牙胶手抓球 3只装', 'onesie', '80码 / 纯棉', '玩具益智', 279.00, 890, 9850, 1750, 390, 391.00, '好奇', '中国', '好奇官方旗舰店', 19700, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1052, '世喜婴儿咬咬胶香蕉牙胶', 'blocks', '60粒 / 桶装', '玩具益智', 316.00, 43, 10023, 1781, 409, 442.00, '贝亲', '中国', '贝亲官方旗舰店', 20046, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1053, '曼龙XPE加厚爬行垫 180×200cm', 'cream', '50g / 支', '玩具益智', 353.00, 96, 10196, 1812, 428, 494.00, '花王', '中国', '花王官方旗舰店', 20392, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1054, '小鸡球球绘本成长系列 全6册', 'stroller', '120ml / 瓶', '玩具益智', 390.00, 149, 10369, 1843, 447, 546.00, '合生元', '中国', '合生元官方旗舰店', 20738, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1055, 'B.Duck小黄鸭婴儿洗澡玩具 4件套', 'pump', '标准装', '玩具益智', 427.00, 202, 10542, 1874, 466, 598.00, '好孩子', '中国', '好孩子官方旗舰店', 21084, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1056, '艺启乐磁力片积木 108件套', 'babycare', 'L码 / 68片', '玩具益智', 64.00, 255, 10715, 1905, 485, 90.00, '全棉时代', '中国', '全棉时代官方旗舰店', 21430, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1057, 'TOI图益幼儿大块拼图 3阶', 'bottle', '80码 / 纯棉', '玩具益智', 101.00, 308, 10888, 1936, 504, 141.00, '飞鹤', '中国', '飞鹤官方旗舰店', 21776, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1058, '澳贝音乐健身架 婴儿脚踏钢琴', 'wipes', '60粒 / 桶装', '玩具益智', 138.00, 361, 11061, 1967, 523, 193.00, '帮宝适', '中国', '帮宝适官方旗舰店', 22122, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1059, '汇乐手拍鼓婴儿早教鼓', 'onesie', '50g / 支', '玩具益智', 175.00, 414, 11234, 1998, 542, 245.00, '好奇', '中国', '好奇官方旗舰店', 22468, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1060, '费雪感统训练球 婴儿触觉球 3只装', 'blocks', '120ml / 瓶', '玩具益智', 212.00, 467, 11407, 2029, 561, 297.00, '贝亲', '中国', '贝亲官方旗舰店', 22814, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '玩具益智节 满399减60', 1);
INSERT INTO `spxx` VALUES (1061, '红色小象婴儿山茶油面霜 50g', 'cream', '标准装', '洗护用品', 249.00, 520, 11580, 2060, 580, 349.00, '花王', '中国', '花王官方旗舰店', 23160, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1062, '贝亲婴儿玉米爽身粉 120g', 'stroller', 'L码 / 68片', '洗护用品', 286.00, 573, 11753, 2091, 599, 400.00, '合生元', '中国', '合生元官方旗舰店', 23506, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1063, '艾惟诺婴儿每日倍护润肤乳 227g', 'pump', '80码 / 纯棉', '洗护用品', 323.00, 626, 11926, 2122, 618, 452.00, '好孩子', '中国', '好孩子官方旗舰店', 23852, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1064, '保宁婴儿洗衣液 1.5L', 'babycare', '60粒 / 桶装', '洗护用品', 360.00, 679, 12099, 2153, 637, 504.00, '全棉时代', '中国', '全棉时代官方旗舰店', 24198, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1065, '全棉时代婴儿纱布浴巾 95×95cm', 'bottle', '50g / 支', '洗护用品', 397.00, 732, 12272, 2184, 56, 556.00, '飞鹤', '中国', '飞鹤官方旗舰店', 24544, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1066, '贝亲婴儿洗发沐浴二合一 500ml', 'wipes', '120ml / 瓶', '洗护用品', 34.00, 785, 12445, 2215, 75, 48.00, '帮宝适', '中国', '帮宝适官方旗舰店', 24890, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1067, 'Thinkbaby儿童物理防晒霜 SPF50', 'onesie', '标准装', '洗护用品', 71.00, 838, 12618, 2246, 94, 99.00, '好奇', '中国', '好奇官方旗舰店', 25236, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1068, '贝亲婴儿指甲剪 新生儿专用', 'blocks', 'L码 / 68片', '洗护用品', 108.00, 891, 12791, 2277, 113, 151.00, '贝亲', '中国', '贝亲官方旗舰店', 25582, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1069, '子初婴儿护脐贴 10片装', 'cream', '80码 / 纯棉', '洗护用品', 145.00, 44, 12964, 2308, 132, 203.00, '花王', '中国', '花王官方旗舰店', 25928, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1070, '艾惟诺婴儿湿疹舒缓膏 140g', 'stroller', '60粒 / 桶装', '洗护用品', 182.00, 97, 13137, 2339, 151, 255.00, '合生元', '中国', '合生元官方旗舰店', 26274, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '洗护用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1071, '宝得适儿童安全座椅 0-12岁', 'pump', '50g / 支', '童车床品', 219.00, 150, 13310, 2370, 170, 307.00, '好孩子', '中国', '好孩子官方旗舰店', 26620, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '童车床品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1072, '好孩子婴儿背带腰凳 四合一', 'babycare', '120ml / 瓶', '童车床品', 256.00, 203, 13483, 2401, 189, 358.00, '全棉时代', '中国', '全棉时代官方旗舰店', 26966, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '童车床品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1073, '轿乐宝轻便伞车 可坐可躺', 'bottle', '标准装', '童车床品', 293.00, 256, 13656, 2432, 208, 410.00, '飞鹤', '中国', '飞鹤官方旗舰店', 27312, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '童车床品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1074, '丸丫游戏围栏 婴儿防护栏 12+2', 'wipes', 'L码 / 68片', '童车床品', 330.00, 309, 13829, 2463, 227, 462.00, '帮宝适', '中国', '帮宝适官方旗舰店', 27658, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '童车床品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1075, '棒棒猪床围栏 大床护栏 2米单面', 'onesie', '80码 / 纯棉', '童车床品', 367.00, 362, 14002, 2494, 246, 514.00, '好奇', '中国', '好奇官方旗舰店', 28004, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '童车床品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1076, '可优比婴儿床垫 天然椰棕', 'blocks', '60粒 / 桶装', '童车床品', 404.00, 415, 14175, 2525, 265, 566.00, '贝亲', '中国', '贝亲官方旗舰店', 28350, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '童车床品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1077, 'Nuna leaf婴儿摇摇椅 电动哄睡', 'cream', '50g / 支', '童车床品', 41.00, 468, 14348, 2556, 284, 57.00, '花王', '中国', '花王官方旗舰店', 28696, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '童车床品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1078, '好孩子婴儿蚊帐 全罩式', 'stroller', '120ml / 瓶', '童车床品', 78.00, 521, 14521, 2587, 303, 109.00, '合生元', '中国', '合生元官方旗舰店', 29042, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '童车床品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1079, '小龙哈彼婴儿学步车 多功能', 'pump', '标准装', '童车床品', 115.00, 574, 14694, 2618, 322, 161.00, '好孩子', '中国', '好孩子官方旗舰店', 29388, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '童车床品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1080, '可优比实木婴儿床 环保榉木', 'babycare', 'L码 / 68片', '童车床品', 152.00, 627, 14867, 2649, 341, 213.00, '全棉时代', '中国', '全棉时代官方旗舰店', 29734, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '童车床品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1081, '嫚熙防溢乳垫 一次性 100片', 'bottle', '80码 / 纯棉', '妈咪专区', 189.00, 680, 15040, 2680, 360, 265.00, '飞鹤', '中国', '飞鹤官方旗舰店', 30080, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '妈咪专区节 满399减60', 1);
INSERT INTO `spxx` VALUES (1082, '十月结晶储奶袋 200ml 50片', 'wipes', '60粒 / 桶装', '妈咪专区', 226.00, 733, 15213, 2711, 379, 316.00, '帮宝适', '中国', '帮宝适官方旗舰店', 30426, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '妈咪专区节 满399减60', 1);
INSERT INTO `spxx` VALUES (1083, '飞鹤星蕴孕妇奶粉 0段 800g', 'onesie', '50g / 支', '妈咪专区', 263.00, 786, 15386, 2742, 398, 368.00, '好奇', '中国', '好奇官方旗舰店', 30772, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '妈咪专区节 满399减60', 1);
INSERT INTO `spxx` VALUES (1084, '斯利安叶酸片 0.4mg 93片', 'blocks', '120ml / 瓶', '妈咪专区', 300.00, 839, 15559, 2773, 417, 420.00, '贝亲', '中国', '贝亲官方旗舰店', 31118, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '妈咪专区节 满399减60', 1);
INSERT INTO `spxx` VALUES (1085, '嫚熙月子服 春夏薄款哺乳睡衣', 'cream', '标准装', '妈咪专区', 337.00, 892, 15732, 2804, 436, 472.00, '花王', '中国', '花王官方旗舰店', 31464, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '妈咪专区节 满399减60', 1);
INSERT INTO `spxx` VALUES (1086, '太子贝贝产后束腹带 收腹带', 'stroller', 'L码 / 68片', '妈咪专区', 374.00, 45, 15905, 2835, 455, 524.00, '合生元', '中国', '合生元官方旗舰店', 31810, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '妈咪专区节 满399减60', 1);
INSERT INTO `spxx` VALUES (1087, '十月结晶托腹带 孕妇护腰带', 'pump', '80码 / 纯棉', '妈咪专区', 411.00, 98, 16078, 2866, 474, 575.00, '好孩子', '中国', '好孩子官方旗舰店', 32156, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '妈咪专区节 满399减60', 1);
INSERT INTO `spxx` VALUES (1088, '新安怡电动吸奶器 单边静音', 'babycare', '60粒 / 桶装', '妈咪专区', 48.00, 151, 16251, 2897, 493, 67.00, '全棉时代', '中国', '全棉时代官方旗舰店', 32502, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '妈咪专区节 满399减60', 1);
INSERT INTO `spxx` VALUES (1089, '孕味食足孕期坚果礼盒 30包', 'bottle', '50g / 支', '妈咪专区', 85.00, 204, 16424, 2928, 512, 119.00, '飞鹤', '中国', '飞鹤官方旗舰店', 32848, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '妈咪专区节 满399减60', 1);
INSERT INTO `spxx` VALUES (1090, '子初产妇卫生巾 产后专用 组合装', 'wipes', '120ml / 瓶', '妈咪专区', 122.00, 257, 16597, 2959, 531, 171.00, '帮宝适', '中国', '帮宝适官方旗舰店', 33194, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '妈咪专区节 满399减60', 1);
INSERT INTO `spxx` VALUES (1091, '贝亲婴儿奶嘴 SS号 2只装', 'onesie', '标准装', '喂养用品', 159.00, 310, 16770, 2990, 550, 223.00, '好奇', '中国', '好奇官方旗舰店', 33540, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1092, '格罗咪咪婴儿吸管杯 300ml', 'blocks', 'L码 / 68片', '喂养用品', 196.00, 363, 16943, 3021, 569, 274.00, '贝亲', '中国', '贝亲官方旗舰店', 33886, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1093, 'babycare辅食碗勺套装 注水保温', 'cream', '80码 / 纯棉', '喂养用品', 233.00, 416, 17116, 3052, 588, 326.00, '花王', '中国', '花王官方旗舰店', 34232, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1094, '小白熊温奶器 智能恒温', 'stroller', '60粒 / 桶装', '喂养用品', 270.00, 469, 17289, 3083, 607, 378.00, '合生元', '中国', '合生元官方旗舰店', 34578, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1095, '新安怡婴儿奶瓶消毒锅 蒸汽款', 'pump', '50g / 支', '喂养用品', 307.00, 522, 17462, 3114, 626, 430.00, '好孩子', '中国', '好孩子官方旗舰店', 34924, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1096, '贝亲辅食研磨碗 手动研磨套装', 'babycare', '120ml / 瓶', '喂养用品', 344.00, 575, 17635, 3145, 45, 482.00, '全棉时代', '中国', '全棉时代官方旗舰店', 35270, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1097, '小熊恒温调奶器 1.3L', 'bottle', '标准装', '喂养用品', 381.00, 628, 17808, 3176, 64, 533.00, '飞鹤', '中国', '飞鹤官方旗舰店', 35616, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1098, 'babycare婴儿硅胶围兜 2只装', 'wipes', 'L码 / 68片', '喂养用品', 418.00, 681, 17981, 207, 83, 585.00, '帮宝适', '中国', '帮宝适官方旗舰店', 35962, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1099, '世喜奶瓶刷 尼龙+海绵组合', 'onesie', '80码 / 纯棉', '喂养用品', 55.00, 734, 18154, 238, 102, 77.00, '好奇', '中国', '好奇官方旗舰店', 36308, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);
INSERT INTO `spxx` VALUES (1100, '小熊婴儿辅食机 蒸搅一体', 'blocks', '60粒 / 桶装', '喂养用品', 92.00, 787, 18327, 269, 121, 129.00, '贝亲', '中国', '贝亲官方旗舰店', 36654, 4.8, '婴幼儿', '官方正品,新客立减,7天无理由', '喂养用品节 满399减60', 1);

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
INSERT INTO `sqdt` VALUES ('DT-26002', '果果妈咪', '果果今天自己吃完了一整个苹果！', '🍎', '虽然是切成小块吃的，但自己拿着吃完很棒。', 56, 9, '2026-11-25 10:20', '已发布', '2026-11-25 16:30:57');
INSERT INTO `sqdt` VALUES ('DT-26003', '朵朵妈妈', '新入手的辅食机到了，周末做米糊试试', '🌱', '颜值很高，等周末试机再来反馈使用感。', 24, 4, '2026-11-24 20:15', '待审核', '2026-11-25 16:30:57');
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
INSERT INTO `sqkfzsk` VALUES (9104, '商品咨询', '0到12个月门票段位怎么对照？', '0-6 个月选 1 段，6-12 个月选 2 段，12-36 个月选 3 段。转段可用 7-10 天混合过渡，按罐身标注的克数与水温冲调；早产或特殊体质请先咨询客服。', '门票段位对照,转段过渡天数,冲调比例说明', '启用', '2026-11-30 16:14', '旅行顾问-陈晨');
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
INSERT INTO `sqtzt` VALUES ('TZ-26001', '宝宝半夜总醒？试试这 4 个安抚小方法 🌙', '育儿交流', '果果妈咪', '💬', '调整睡前流程 + 白噪音，亲测有效。关键是固定入睡时间，夜醒后不要立刻抱起来。', 89, 57, '2026-11-24 21:10', '已发布', '2026-11-25 16:30:56');
INSERT INTO `sqtzt` VALUES ('TZ-26002', '今天宝宝第一次自己拿勺子吃饭啦！', '成长记录', '小满成长日记', '🥄', '虽然弄得到处都是，但超感动～记录一下这个瞬间。', 156, 29, '2026-11-24 18:35', '已发布', '2026-11-25 16:30:56');
INSERT INTO `sqtzt` VALUES ('TZ-26003', '秋冬干燥，宝宝润肤乳你们都用哪款？', '好物测评', '朵朵妈妈', '🧼', '求推荐不油腻、敏感肌可用的，最好成分表简单一点。', 63, 112, '2026-11-23 09:42', '已发布', '2026-11-25 16:30:56');
INSERT INTO `sqtzt` VALUES ('TZ-26004', '带娃出行必备清单，短途自驾不手忙脚乱', '育儿交流', '乐乐的衣柜', '🚗', '整理了一份实用好物清单：安全座椅、遮阳帘、保温杯、备用衣物、零食和垃圾袋。', 118, 41, '2026-11-22 13:08', '待审核', '2026-11-25 16:30:56');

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
INSERT INTO `sqwz` VALUES ('WZ-26001', '1 岁宝宝辅食怎么安排？营养师的三餐两点示范', '萌宝育儿研究院', '辅食营养', '🥣', '按宝宝月龄拆解辅食搭配，补铁 + 锻炼咀嚼，附一周食谱参考。', '1 岁宝宝的辅食应从每日 3 餐逐步过渡到三餐两点。早餐可安排强化铁米粉配蛋黄，午餐加入肉泥与深色蔬菜，晚餐以软饭和鱼泥为主；上午、下午各加一次水果或酸奶。食材从单一到多样，每次新增一种观察 2-3 天。', '2.3万', 328, 46, '2026-11-22 10:30', '已发布', '2026-11-30 11:59:38');
INSERT INTO `sqwz` VALUES ('WZ-26002', '换季湿疹反复怎么办？医生整理的护理避坑清单', '儿保医生在线', '健康护理', '🧴', '保湿、水温、衣物材质的关键细节，出现渗液发热要及时就医。', '湿疹护理的核心是保湿与避免刺激。洗澡水温控制在 37℃ 左右，时间不超过 10 分钟，洗后 3 分钟内厚涂保湿霜；衣物选纯棉、避免羊毛化纤。若出现渗液、结痂或发热，应及时就医，不要自行使用激素药膏。', '1.8万', 412, 78, '2026-11-21 15:12', '已发布', '2026-11-30 11:59:38');
INSERT INTO `sqwz` VALUES ('WZ-26003', '冲泡奶粉的 5 个常见误区，很多家长都踩过', '母婴营养师小林', '喂养指导', '🍼', '水温、顺序、摇奶手法，每一步都影响营养吸收。', '常见误区包括：先加粉后加水、用沸水冲泡、上下剧烈摇晃、私自增加浓度、剩奶反复加热。正确做法是先加水至刻度，按说明加入平勺奶粉，水平搓揉混匀，冲好后 1 小时内饮用完。', '9,860', 206, 32, '2026-11-20 09:05', '已发布', '2026-11-30 11:59:38');
INSERT INTO `sqwz` VALUES ('WZ-26004', '宝宝睡眠时间表：不同月龄该怎么安排小睡', '睡眠咨询师安安', '睡眠作息', '😴', '从新生儿到 2 岁，逐步建立规律作息的科学建议。', '新生儿每天睡眠 14-17 小时，3-6 个月约 12-15 小时并逐渐形成 3 次小睡，6-12 个月合并为 2 次小睡，1-2 岁多数宝宝午睡 1 次。固定睡前流程比单纯延后入睡时间更有效。', '1.2万', 175, 29, '2026-11-19 20:40', '已发布', '2026-11-30 11:59:38');
INSERT INTO `sqwz` VALUES ('WZ-26005', '出牙期护理指南：牙胶怎么选、怎么用的安心', '儿保医生在线', '健康护理', '🦷', '区分冷热牙胶材质，配合按摩缓解不适。', '出牙期可使用硅胶牙胶，冷藏而非冷冻后给宝宝啃咬；不可用含液体或可脱落小零件的牙胶。每天用干净纱布按摩牙龈 2-3 次，能缓解不适并提前适应刷牙。', '7,540', 98, 14, '2026-11-24 11:20', '待审核', '2026-11-30 11:59:38');
INSERT INTO `sqwz` VALUES ('WZ-2617447', '1 岁宝宝辅食怎么安排？营养师的三餐两点示范', '萌宝育儿研究院', '辅食营养', '🥣', '按宝宝月龄拆解辅食搭配，补铁 + 锻炼咀嚼，附一周食谱参考。', '1 岁宝宝的辅食应从每日 3 餐逐步过渡到三餐两点。早餐可安排强化铁米粉配蛋黄，午餐加入肉泥与深色蔬菜，晚餐以软饭和鱼泥为主；上午、下午各加一次水果或酸奶。食材从单一到多样，每次新增一种观察 2-3 天。', '2.3万', 328, 46, '2026-11-22 10:30', '已发布', '2026-11-30 11:59:38');
INSERT INTO `sqwz` VALUES ('WZ-2626061', '换季湿疹反复怎么办？医生整理的护理避坑清单', '儿保医生在线', '健康护理', '🧴', '保湿、水温、衣物材质的关键细节，出现渗液发热要及时就医。', '湿疹护理的核心是保湿与避免刺激。洗澡水温控制在 37℃ 左右，时间不超过 10 分钟，洗后 3 分钟内厚涂保湿霜；衣物选纯棉、避免羊毛化纤。若出现渗液、结痂或发热，应及时就医，不要自行使用激素药膏。', '1.8万', 412, 78, '2026-11-21 15:12', '已发布', '2026-11-30 11:59:38');
INSERT INTO `sqwz` VALUES ('WZ-2671084', '冲泡奶粉的 5 个常见误区，很多家长都踩过', '母婴营养师小林', '喂养指导', '🍼', '水温、顺序、摇奶手法，每一步都影响营养吸收。', '常见误区包括：先加粉后加水、用沸水冲泡、上下剧烈摇晃、私自增加浓度、剩奶反复加热。正确做法是先加水至刻度，按说明加入平勺奶粉，水平搓揉混匀，冲好后 1 小时内饮用完。', '9,860', 206, 32, '2026-11-20 09:05', '已发布', '2026-11-30 11:59:38');
INSERT INTO `sqwz` VALUES ('WZ-2689046', '宝宝睡眠时间表：不同月龄该怎么安排小睡', '睡眠咨询师安安', '睡眠作息', '😴', '从新生儿到 2 岁，逐步建立规律作息的科学建议。', '新生儿每天睡眠 14-17 小时，3-6 个月约 12-15 小时并逐渐形成 3 次小睡，6-12 个月合并为 2 次小睡，1-2 岁多数宝宝午睡 1 次。固定睡前流程比单纯延后入睡时间更有效。', '1.2万', 175, 29, '2026-11-19 20:40', '已发布', '2026-11-30 11:59:38');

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
INSERT INTO `sqzc` VALUES ('ZC-26001', '空瓶 3 罐才敢说：飞鹤星飞帆值不值得买', '朵朵妈妈', '飞鹤星飞帆 3 段 900g', '¥268', '🍼', '奶源、配方到宝宝接受度，6 个月真实喂养体验。', '从奶源看是北纬 47° 黄金奶源带，配方主打 OPO 结构脂和乳铁蛋白。我家宝宝从 6 个月开始喝，接受度不错，便便性状稳定。缺点是罐体较大，外出携带不太方便。', 126, 18, '2026-11-23 14:22', '已发布', '2026-11-25 16:30:56', '奶粉辅食');
INSERT INTO `sqzc` VALUES ('ZC-26002', 'L 码纸尿裤横评：吸收力、透气性、性价比一次讲清', '乐乐的衣柜', '帮宝适一级帮 L 码', '¥99', '🩲', '同晚同量测试 5 款热门款，附单片价格与漏尿记录。', '测试条件是每晚 22:00 至次日 7:00，统一更换时间。吸收力看表面干爽度，透气性看背部是否有闷红。综合单片价格与漏尿次数，帮宝适一级帮表现较均衡。', 204, 36, '2026-11-22 16:48', '已发布', '2026-11-25 16:30:56', '洗护用品');
INSERT INTO `sqzc` VALUES ('ZC-26003', '安抚玩偶怎么挑？COMMON TU 与澳贝实测对比', '小满成长日记', 'COMMON TU 安抚玩偶', '¥129', '🧸', '从材质安全、可拆洗、缝线牢固度三个维度测评。', '两款都是短绒面料，COMMON TU 的缝线更密，洗后没有掉毛；澳贝造型更可爱但不可拆洗。建议优先选可机洗、无硬塑料配件的款式。', 88, 12, '2026-11-21 19:30', '已发布', '2026-11-25 16:30:56', '玩具绘本');
INSERT INTO `sqzc` VALUES ('ZC-26004', '辅食工具避坑：这 6 件买回来真的吃灰了', '果果妈咪', '辅食工具套装', '¥68', '🥄', '辅食机、研磨碗、吸盘碗……哪些值得买、哪些没必要。', '真正高频使用的是辅食剪、硅胶勺和吸盘碗；研磨碗用两次就闲置，辅食机清洗麻烦。建议先买基础三件套，等宝宝月龄增长再补。', 167, 25, '2026-11-24 08:15', '待审核', '2026-11-25 16:30:56', '辅食工具');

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
INSERT INTO `sqzq` VALUES ('QZ-26001', '育儿交流', '朵朵妈妈', '育儿经验', '👶', '12.8 万宝妈 · 每日 3,200 条讨论', '12.8万', '3.2万', '2025-03-12', '已发布', '2026-11-25 16:30:56');
INSERT INTO `sqzq` VALUES ('QZ-26002', '辅食食谱', '辅食小林', '辅食营养', '🥣', '6.4 万成员 · 每天一道辅食分享', '6.4万', '1.8万', '2025-04-06', '已发布', '2026-11-25 16:30:56');
INSERT INTO `sqzq` VALUES ('QZ-26003', '好物测评', '乐乐的衣柜', '用品测评', '🧸', '4.9 万成员 · 真实空瓶实测', '4.9万', '9,860', '2025-05-18', '已发布', '2026-11-25 16:30:56');
INSERT INTO `sqzq` VALUES ('QZ-26004', '成长记录', '小满成长日记', '成长记录', '📸', '3.2 万成员 · 记录宝宝每个第一次', '3.2万', '7,420', '2025-06-02', '已发布', '2026-11-25 16:30:56');
INSERT INTO `sqzq` VALUES ('QZ-26005', '孕妈茶馆', '朵朵妈妈', '孕期交流', '🤰', '2.7 万成员 · 孕期困惑一起聊', '2.7万', '6,130', '2025-07-21', '已发布', '2026-11-25 16:30:56');
INSERT INTO `sqzq` VALUES ('QZ-26006', '二手闲置', '果果妈咪', '闲置交易', '🎁', '1.9 万成员 · 母婴好物转闲置', '1.9万', '4,560', '2025-08-09', '已发布', '2026-11-25 16:30:56');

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
INSERT INTO `yezsk` VALUES ('YP-1001', '新生儿期', 'newborn', '0-28天', '喂养', '新生儿期宝宝喂养怎么做才合适？', '新生儿期宝宝「喂养」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，喂养，0-28天', '停用', '2026-11-02', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1002', '新生儿期', 'newborn', '0-28天', '喂养', '新生儿期宝宝喂养需要注意什么？', '新生儿期阶段做「喂养」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，喂养，0-28天', '启用', '2026-11-03', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1003', '新生儿期', 'newborn', '0-28天', '喂养', '新生儿期宝宝喂养常见问题有哪些？', '新生儿期宝宝「喂养」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，喂养，0-28天', '启用', '2026-11-04', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1004', '新生儿期', 'newborn', '0-28天', '拍嗝', '新生儿期宝宝拍嗝怎么做才合适？', '新生儿期宝宝「拍嗝」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，拍嗝，0-28天', '启用', '2026-11-05', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1005', '新生儿期', 'newborn', '0-28天', '拍嗝', '新生儿期宝宝拍嗝需要注意什么？', '新生儿期阶段做「拍嗝」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，拍嗝，0-28天', '启用', '2026-11-06', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1006', '新生儿期', 'newborn', '0-28天', '拍嗝', '新生儿期宝宝拍嗝常见问题有哪些？', '新生儿期宝宝「拍嗝」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，拍嗝，0-28天', '启用', '2026-11-07', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1007', '新生儿期', 'newborn', '0-28天', '睡眠', '新生儿期宝宝睡眠怎么做才合适？', '新生儿期宝宝「睡眠」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，睡眠，0-28天', '启用', '2026-11-08', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1008', '新生儿期', 'newborn', '0-28天', '睡眠', '新生儿期宝宝睡眠需要注意什么？', '新生儿期阶段做「睡眠」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，睡眠，0-28天', '启用', '2026-11-09', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1009', '新生儿期', 'newborn', '0-28天', '睡眠', '新生儿期宝宝睡眠常见问题有哪些？', '新生儿期宝宝「睡眠」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，睡眠，0-28天', '启用', '2026-11-10', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1010', '新生儿期', 'newborn', '0-28天', '脐带护理', '新生儿期宝宝脐带护理怎么做才合适？', '新生儿期宝宝「脐带护理」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，脐带护理，0-28天', '启用', '2026-11-11', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1011', '新生儿期', 'newborn', '0-28天', '脐带护理', '新生儿期宝宝脐带护理需要注意什么？', '新生儿期阶段做「脐带护理」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，脐带护理，0-28天', '启用', '2026-11-12', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1012', '新生儿期', 'newborn', '0-28天', '脐带护理', '新生儿期宝宝脐带护理常见问题有哪些？', '新生儿期宝宝「脐带护理」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，脐带护理，0-28天', '启用', '2026-11-13', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1013', '新生儿期', 'newborn', '0-28天', '洗澡', '新生儿期宝宝洗澡怎么做才合适？', '新生儿期宝宝「洗澡」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，洗澡，0-28天', '启用', '2026-11-14', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1014', '新生儿期', 'newborn', '0-28天', '洗澡', '新生儿期宝宝洗澡需要注意什么？', '新生儿期阶段做「洗澡」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，洗澡，0-28天', '启用', '2026-11-15', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1015', '新生儿期', 'newborn', '0-28天', '洗澡', '新生儿期宝宝洗澡常见问题有哪些？', '新生儿期宝宝「洗澡」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，洗澡，0-28天', '启用', '2026-11-16', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1016', '新生儿期', 'newborn', '0-28天', '换尿布', '新生儿期宝宝换尿布怎么做才合适？', '新生儿期宝宝「换尿布」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，换尿布，0-28天', '启用', '2026-11-17', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1017', '新生儿期', 'newborn', '0-28天', '换尿布', '新生儿期宝宝换尿布需要注意什么？', '新生儿期阶段做「换尿布」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，换尿布，0-28天', '启用', '2026-11-18', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1018', '新生儿期', 'newborn', '0-28天', '换尿布', '新生儿期宝宝换尿布常见问题有哪些？', '新生儿期宝宝「换尿布」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，换尿布，0-28天', '停用', '2026-11-19', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1019', '新生儿期', 'newborn', '0-28天', '黄疸', '新生儿期宝宝黄疸怎么做才合适？', '新生儿期宝宝「黄疸」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，黄疸，0-28天', '启用', '2026-11-20', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1020', '新生儿期', 'newborn', '0-28天', '黄疸', '新生儿期宝宝黄疸需要注意什么？', '新生儿期阶段做「黄疸」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，黄疸，0-28天', '启用', '2026-11-21', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1021', '新生儿期', 'newborn', '0-28天', '黄疸', '新生儿期宝宝黄疸常见问题有哪些？', '新生儿期宝宝「黄疸」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，黄疸，0-28天', '启用', '2026-11-22', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1022', '新生儿期', 'newborn', '0-28天', '体温', '新生儿期宝宝体温怎么做才合适？', '新生儿期宝宝「体温」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，体温，0-28天', '启用', '2026-11-23', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1023', '新生儿期', 'newborn', '0-28天', '体温', '新生儿期宝宝体温需要注意什么？', '新生儿期阶段做「体温」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，体温，0-28天', '启用', '2026-11-24', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1024', '新生儿期', 'newborn', '0-28天', '体温', '新生儿期宝宝体温常见问题有哪些？', '新生儿期宝宝「体温」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，体温，0-28天', '启用', '2026-11-25', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1025', '新生儿期', 'newborn', '0-28天', '安抚', '新生儿期宝宝安抚怎么做才合适？', '新生儿期宝宝「安抚」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，安抚，0-28天', '启用', '2026-11-01', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1026', '新生儿期', 'newborn', '0-28天', '安抚', '新生儿期宝宝安抚需要注意什么？', '新生儿期阶段做「安抚」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，安抚，0-28天', '启用', '2026-11-02', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1027', '新生儿期', 'newborn', '0-28天', '安抚', '新生儿期宝宝安抚常见问题有哪些？', '新生儿期宝宝「安抚」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，安抚，0-28天', '启用', '2026-11-03', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1028', '新生儿期', 'newborn', '0-28天', '母乳喂养', '新生儿期宝宝母乳喂养怎么做才合适？', '新生儿期宝宝「母乳喂养」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，母乳喂养，0-28天', '启用', '2026-11-04', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1029', '新生儿期', 'newborn', '0-28天', '母乳喂养', '新生儿期宝宝母乳喂养需要注意什么？', '新生儿期阶段做「母乳喂养」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，母乳喂养，0-28天', '启用', '2026-11-05', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1030', '新生儿期', 'newborn', '0-28天', '母乳喂养', '新生儿期宝宝母乳喂养常见问题有哪些？', '新生儿期宝宝「母乳喂养」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，母乳喂养，0-28天', '启用', '2026-11-06', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1031', '新生儿期', 'newborn', '0-28天', '配方奶', '新生儿期宝宝配方奶怎么做才合适？', '新生儿期宝宝「配方奶」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，配方奶，0-28天', '启用', '2026-11-07', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1032', '新生儿期', 'newborn', '0-28天', '配方奶', '新生儿期宝宝配方奶需要注意什么？', '新生儿期阶段做「配方奶」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，配方奶，0-28天', '启用', '2026-11-08', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1033', '新生儿期', 'newborn', '0-28天', '配方奶', '新生儿期宝宝配方奶常见问题有哪些？', '新生儿期宝宝「配方奶」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，配方奶，0-28天', '启用', '2026-11-09', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1034', '新生儿期', 'newborn', '0-28天', '维生素D', '新生儿期宝宝维生素D怎么做才合适？', '新生儿期宝宝「维生素D」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，维生素D，0-28天', '启用', '2026-11-10', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1035', '新生儿期', 'newborn', '0-28天', '维生素D', '新生儿期宝宝维生素D需要注意什么？', '新生儿期阶段做「维生素D」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，维生素D，0-28天', '停用', '2026-11-11', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1036', '新生儿期', 'newborn', '0-28天', '维生素D', '新生儿期宝宝维生素D常见问题有哪些？', '新生儿期宝宝「维生素D」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，维生素D，0-28天', '启用', '2026-11-12', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1037', '新生儿期', 'newborn', '0-28天', '疫苗接种', '新生儿期宝宝疫苗接种怎么做才合适？', '新生儿期宝宝「疫苗接种」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，疫苗接种，0-28天', '启用', '2026-11-13', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1038', '新生儿期', 'newborn', '0-28天', '疫苗接种', '新生儿期宝宝疫苗接种需要注意什么？', '新生儿期阶段做「疫苗接种」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，疫苗接种，0-28天', '启用', '2026-11-14', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1039', '新生儿期', 'newborn', '0-28天', '疫苗接种', '新生儿期宝宝疫苗接种常见问题有哪些？', '新生儿期宝宝「疫苗接种」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，疫苗接种，0-28天', '启用', '2026-11-15', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1040', '新生儿期', 'newborn', '0-28天', '新生儿筛查', '新生儿期宝宝新生儿筛查怎么做才合适？', '新生儿期宝宝「新生儿筛查」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，新生儿筛查，0-28天', '启用', '2026-11-16', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1041', '新生儿期', 'newborn', '0-28天', '新生儿筛查', '新生儿期宝宝新生儿筛查需要注意什么？', '新生儿期阶段做「新生儿筛查」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，新生儿筛查，0-28天', '启用', '2026-11-17', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1042', '新生儿期', 'newborn', '0-28天', '新生儿筛查', '新生儿期宝宝新生儿筛查常见问题有哪些？', '新生儿期宝宝「新生儿筛查」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，新生儿筛查，0-28天', '启用', '2026-11-18', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1043', '新生儿期', 'newborn', '0-28天', '抚触', '新生儿期宝宝抚触怎么做才合适？', '新生儿期宝宝「抚触」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，抚触，0-28天', '启用', '2026-11-19', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1044', '新生儿期', 'newborn', '0-28天', '抚触', '新生儿期宝宝抚触需要注意什么？', '新生儿期阶段做「抚触」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，抚触，0-28天', '启用', '2026-11-20', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1045', '新生儿期', 'newborn', '0-28天', '抚触', '新生儿期宝宝抚触常见问题有哪些？', '新生儿期宝宝「抚触」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，抚触，0-28天', '启用', '2026-11-21', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1046', '新生儿期', 'newborn', '0-28天', '衣物选择', '新生儿期宝宝衣物选择怎么做才合适？', '新生儿期宝宝「衣物选择」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，衣物选择，0-28天', '启用', '2026-11-22', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1047', '新生儿期', 'newborn', '0-28天', '衣物选择', '新生儿期宝宝衣物选择需要注意什么？', '新生儿期阶段做「衣物选择」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，衣物选择，0-28天', '启用', '2026-11-23', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1048', '新生儿期', 'newborn', '0-28天', '衣物选择', '新生儿期宝宝衣物选择常见问题有哪些？', '新生儿期宝宝「衣物选择」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，衣物选择，0-28天', '启用', '2026-11-24', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1049', '新生儿期', 'newborn', '0-28天', '包裹方式', '新生儿期宝宝包裹方式怎么做才合适？', '新生儿期宝宝「包裹方式」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，包裹方式，0-28天', '启用', '2026-11-25', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1050', '新生儿期', 'newborn', '0-28天', '包裹方式', '新生儿期宝宝包裹方式需要注意什么？', '新生儿期阶段做「包裹方式」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，包裹方式，0-28天', '启用', '2026-11-01', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1051', '新生儿期', 'newborn', '0-28天', '包裹方式', '新生儿期宝宝包裹方式常见问题有哪些？', '新生儿期宝宝「包裹方式」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，包裹方式，0-28天', '启用', '2026-11-02', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1052', '新生儿期', 'newborn', '0-28天', '哭闹', '新生儿期宝宝哭闹怎么做才合适？', '新生儿期宝宝「哭闹」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，哭闹，0-28天', '停用', '2026-11-03', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1053', '新生儿期', 'newborn', '0-28天', '哭闹', '新生儿期宝宝哭闹需要注意什么？', '新生儿期阶段做「哭闹」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，哭闹，0-28天', '启用', '2026-11-04', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1054', '新生儿期', 'newborn', '0-28天', '哭闹', '新生儿期宝宝哭闹常见问题有哪些？', '新生儿期宝宝「哭闹」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，哭闹，0-28天', '启用', '2026-11-05', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1055', '新生儿期', 'newborn', '0-28天', '吐奶', '新生儿期宝宝吐奶怎么做才合适？', '新生儿期宝宝「吐奶」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，吐奶，0-28天', '启用', '2026-11-06', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1056', '新生儿期', 'newborn', '0-28天', '吐奶', '新生儿期宝宝吐奶需要注意什么？', '新生儿期阶段做「吐奶」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，吐奶，0-28天', '启用', '2026-11-07', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1057', '新生儿期', 'newborn', '0-28天', '吐奶', '新生儿期宝宝吐奶常见问题有哪些？', '新生儿期宝宝「吐奶」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，吐奶，0-28天', '启用', '2026-11-08', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1058', '新生儿期', 'newborn', '0-28天', '大便观察', '新生儿期宝宝大便观察怎么做才合适？', '新生儿期宝宝「大便观察」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，大便观察，0-28天', '启用', '2026-11-09', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1059', '新生儿期', 'newborn', '0-28天', '大便观察', '新生儿期宝宝大便观察需要注意什么？', '新生儿期阶段做「大便观察」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，大便观察，0-28天', '启用', '2026-11-10', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1060', '新生儿期', 'newborn', '0-28天', '大便观察', '新生儿期宝宝大便观察常见问题有哪些？', '新生儿期宝宝「大便观察」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，大便观察，0-28天', '启用', '2026-11-11', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1061', '新生儿期', 'newborn', '0-28天', '湿疹', '新生儿期宝宝湿疹怎么做才合适？', '新生儿期宝宝「湿疹」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，湿疹，0-28天', '启用', '2026-11-12', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1062', '新生儿期', 'newborn', '0-28天', '湿疹', '新生儿期宝宝湿疹需要注意什么？', '新生儿期阶段做「湿疹」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，湿疹，0-28天', '启用', '2026-11-13', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1063', '新生儿期', 'newborn', '0-28天', '湿疹', '新生儿期宝宝湿疹常见问题有哪些？', '新生儿期宝宝「湿疹」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，湿疹，0-28天', '启用', '2026-11-14', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1064', '新生儿期', 'newborn', '0-28天', '鹅口疮', '新生儿期宝宝鹅口疮怎么做才合适？', '新生儿期宝宝「鹅口疮」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，鹅口疮，0-28天', '启用', '2026-11-15', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1065', '新生儿期', 'newborn', '0-28天', '鹅口疮', '新生儿期宝宝鹅口疮需要注意什么？', '新生儿期阶段做「鹅口疮」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，鹅口疮，0-28天', '启用', '2026-11-16', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1066', '新生儿期', 'newborn', '0-28天', '鹅口疮', '新生儿期宝宝鹅口疮常见问题有哪些？', '新生儿期宝宝「鹅口疮」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，鹅口疮，0-28天', '启用', '2026-11-17', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1067', '新生儿期', 'newborn', '0-28天', '头皮垢', '新生儿期宝宝头皮垢怎么做才合适？', '新生儿期宝宝「头皮垢」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，头皮垢，0-28天', '启用', '2026-11-18', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1068', '新生儿期', 'newborn', '0-28天', '头皮垢', '新生儿期宝宝头皮垢需要注意什么？', '新生儿期阶段做「头皮垢」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，头皮垢，0-28天', '启用', '2026-11-19', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1069', '新生儿期', 'newborn', '0-28天', '头皮垢', '新生儿期宝宝头皮垢常见问题有哪些？', '新生儿期宝宝「头皮垢」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，头皮垢，0-28天', '停用', '2026-11-20', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1070', '新生儿期', 'newborn', '0-28天', '指甲护理', '新生儿期宝宝指甲护理怎么做才合适？', '新生儿期宝宝「指甲护理」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，指甲护理，0-28天', '启用', '2026-11-21', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1071', '新生儿期', 'newborn', '0-28天', '指甲护理', '新生儿期宝宝指甲护理需要注意什么？', '新生儿期阶段做「指甲护理」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，指甲护理，0-28天', '启用', '2026-11-22', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1072', '新生儿期', 'newborn', '0-28天', '指甲护理', '新生儿期宝宝指甲护理常见问题有哪些？', '新生儿期宝宝「指甲护理」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，指甲护理，0-28天', '启用', '2026-11-23', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1073', '新生儿期', 'newborn', '0-28天', '外出', '新生儿期宝宝外出怎么做才合适？', '新生儿期宝宝「外出」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，外出，0-28天', '启用', '2026-11-24', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1074', '新生儿期', 'newborn', '0-28天', '外出', '新生儿期宝宝外出需要注意什么？', '新生儿期阶段做「外出」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，外出，0-28天', '启用', '2026-11-25', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1075', '新生儿期', 'newborn', '0-28天', '外出', '新生儿期宝宝外出常见问题有哪些？', '新生儿期宝宝「外出」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，外出，0-28天', '启用', '2026-11-01', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1076', '新生儿期', 'newborn', '0-28天', '访客', '新生儿期宝宝访客怎么做才合适？', '新生儿期宝宝「访客」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，访客，0-28天', '启用', '2026-11-02', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1077', '新生儿期', 'newborn', '0-28天', '访客', '新生儿期宝宝访客需要注意什么？', '新生儿期阶段做「访客」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，访客，0-28天', '启用', '2026-11-03', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1078', '新生儿期', 'newborn', '0-28天', '访客', '新生儿期宝宝访客常见问题有哪些？', '新生儿期宝宝「访客」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，访客，0-28天', '启用', '2026-11-04', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1079', '新生儿期', 'newborn', '0-28天', '记录', '新生儿期宝宝记录怎么做才合适？', '新生儿期宝宝「记录」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，记录，0-28天', '启用', '2026-11-05', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1080', '新生儿期', 'newborn', '0-28天', '记录', '新生儿期宝宝记录需要注意什么？', '新生儿期阶段做「记录」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，记录，0-28天', '启用', '2026-11-06', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1081', '新生儿期', 'newborn', '0-28天', '记录', '新生儿期宝宝记录常见问题有哪些？', '新生儿期宝宝「记录」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，记录，0-28天', '启用', '2026-11-07', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1082', '新生儿期', 'newborn', '0-28天', '就医信号', '新生儿期宝宝就医信号怎么做才合适？', '新生儿期宝宝「就医信号」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '新生儿期，就医信号，0-28天', '启用', '2026-11-08', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1083', '新生儿期', 'newborn', '0-28天', '就医信号', '新生儿期宝宝就医信号需要注意什么？', '新生儿期阶段做「就医信号」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '新生儿期，就医信号，0-28天', '启用', '2026-11-09', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-1084', '新生儿期', 'newborn', '0-28天', '就医信号', '新生儿期宝宝就医信号常见问题有哪些？', '新生儿期宝宝「就医信号」常见疑问集中在频率、方式和异常信号三点；按适用月龄（0-28天）逐步尝试，持续异常应就医。', '新生儿期，就医信号，0-28天', '启用', '2026-11-10', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2001', '婴儿期', 'infant', '1-12月', '辅食添加', '婴儿期宝宝辅食添加怎么做才合适？', '婴儿期宝宝「辅食添加」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，辅食添加，1-12月', '启用', '2026-11-02', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2002', '婴儿期', 'infant', '1-12月', '辅食添加', '婴儿期宝宝辅食添加需要注意什么？', '婴儿期阶段做「辅食添加」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，辅食添加，1-12月', '停用', '2026-11-03', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2003', '婴儿期', 'infant', '1-12月', '辅食添加', '婴儿期宝宝辅食添加常见问题有哪些？', '婴儿期宝宝「辅食添加」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，辅食添加，1-12月', '启用', '2026-11-04', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2004', '婴儿期', 'infant', '1-12月', '补铁', '婴儿期宝宝补铁怎么做才合适？', '婴儿期宝宝「补铁」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，补铁，1-12月', '启用', '2026-11-05', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2005', '婴儿期', 'infant', '1-12月', '补铁', '婴儿期宝宝补铁需要注意什么？', '婴儿期阶段做「补铁」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，补铁，1-12月', '启用', '2026-11-06', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2006', '婴儿期', 'infant', '1-12月', '补铁', '婴儿期宝宝补铁常见问题有哪些？', '婴儿期宝宝「补铁」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，补铁，1-12月', '启用', '2026-11-07', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2007', '婴儿期', 'infant', '1-12月', '奶量', '婴儿期宝宝奶量怎么做才合适？', '婴儿期宝宝「奶量」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，奶量，1-12月', '启用', '2026-11-08', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2008', '婴儿期', 'infant', '1-12月', '奶量', '婴儿期宝宝奶量需要注意什么？', '婴儿期阶段做「奶量」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，奶量，1-12月', '启用', '2026-11-09', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2009', '婴儿期', 'infant', '1-12月', '奶量', '婴儿期宝宝奶量常见问题有哪些？', '婴儿期宝宝「奶量」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，奶量，1-12月', '启用', '2026-11-10', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2010', '婴儿期', 'infant', '1-12月', '夜醒', '婴儿期宝宝夜醒怎么做才合适？', '婴儿期宝宝「夜醒」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，夜醒，1-12月', '启用', '2026-11-11', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2011', '婴儿期', 'infant', '1-12月', '夜醒', '婴儿期宝宝夜醒需要注意什么？', '婴儿期阶段做「夜醒」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，夜醒，1-12月', '启用', '2026-11-12', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2012', '婴儿期', 'infant', '1-12月', '夜醒', '婴儿期宝宝夜醒常见问题有哪些？', '婴儿期宝宝「夜醒」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，夜醒，1-12月', '启用', '2026-11-13', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2013', '婴儿期', 'infant', '1-12月', '翻身', '婴儿期宝宝翻身怎么做才合适？', '婴儿期宝宝「翻身」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，翻身，1-12月', '启用', '2026-11-14', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2014', '婴儿期', 'infant', '1-12月', '翻身', '婴儿期宝宝翻身需要注意什么？', '婴儿期阶段做「翻身」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，翻身，1-12月', '启用', '2026-11-15', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2015', '婴儿期', 'infant', '1-12月', '翻身', '婴儿期宝宝翻身常见问题有哪些？', '婴儿期宝宝「翻身」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，翻身，1-12月', '启用', '2026-11-16', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2016', '婴儿期', 'infant', '1-12月', '独坐', '婴儿期宝宝独坐怎么做才合适？', '婴儿期宝宝「独坐」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，独坐，1-12月', '启用', '2026-11-17', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2017', '婴儿期', 'infant', '1-12月', '独坐', '婴儿期宝宝独坐需要注意什么？', '婴儿期阶段做「独坐」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，独坐，1-12月', '启用', '2026-11-18', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2018', '婴儿期', 'infant', '1-12月', '独坐', '婴儿期宝宝独坐常见问题有哪些？', '婴儿期宝宝「独坐」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，独坐，1-12月', '启用', '2026-11-19', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2019', '婴儿期', 'infant', '1-12月', '爬行', '婴儿期宝宝爬行怎么做才合适？', '婴儿期宝宝「爬行」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，爬行，1-12月', '停用', '2026-11-20', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2020', '婴儿期', 'infant', '1-12月', '爬行', '婴儿期宝宝爬行需要注意什么？', '婴儿期阶段做「爬行」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，爬行，1-12月', '启用', '2026-11-21', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2021', '婴儿期', 'infant', '1-12月', '爬行', '婴儿期宝宝爬行常见问题有哪些？', '婴儿期宝宝「爬行」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，爬行，1-12月', '启用', '2026-11-22', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2022', '婴儿期', 'infant', '1-12月', '出牙', '婴儿期宝宝出牙怎么做才合适？', '婴儿期宝宝「出牙」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，出牙，1-12月', '启用', '2026-11-23', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2023', '婴儿期', 'infant', '1-12月', '出牙', '婴儿期宝宝出牙需要注意什么？', '婴儿期阶段做「出牙」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，出牙，1-12月', '启用', '2026-11-24', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2024', '婴儿期', 'infant', '1-12月', '出牙', '婴儿期宝宝出牙常见问题有哪些？', '婴儿期宝宝「出牙」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，出牙，1-12月', '启用', '2026-11-25', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2025', '婴儿期', 'infant', '1-12月', '牙胶', '婴儿期宝宝牙胶怎么做才合适？', '婴儿期宝宝「牙胶」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，牙胶，1-12月', '启用', '2026-11-01', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2026', '婴儿期', 'infant', '1-12月', '牙胶', '婴儿期宝宝牙胶需要注意什么？', '婴儿期阶段做「牙胶」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，牙胶，1-12月', '启用', '2026-11-02', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2027', '婴儿期', 'infant', '1-12月', '牙胶', '婴儿期宝宝牙胶常见问题有哪些？', '婴儿期宝宝「牙胶」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，牙胶，1-12月', '启用', '2026-11-03', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2028', '婴儿期', 'infant', '1-12月', '绘本', '婴儿期宝宝绘本怎么做才合适？', '婴儿期宝宝「绘本」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，绘本，1-12月', '启用', '2026-11-04', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2029', '婴儿期', 'infant', '1-12月', '绘本', '婴儿期宝宝绘本需要注意什么？', '婴儿期阶段做「绘本」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，绘本，1-12月', '启用', '2026-11-05', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2030', '婴儿期', 'infant', '1-12月', '绘本', '婴儿期宝宝绘本常见问题有哪些？', '婴儿期宝宝「绘本」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，绘本，1-12月', '启用', '2026-11-06', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2031', '婴儿期', 'infant', '1-12月', '亲子游戏', '婴儿期宝宝亲子游戏怎么做才合适？', '婴儿期宝宝「亲子游戏」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，亲子游戏，1-12月', '启用', '2026-11-07', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2032', '婴儿期', 'infant', '1-12月', '亲子游戏', '婴儿期宝宝亲子游戏需要注意什么？', '婴儿期阶段做「亲子游戏」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，亲子游戏，1-12月', '启用', '2026-11-08', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2033', '婴儿期', 'infant', '1-12月', '亲子游戏', '婴儿期宝宝亲子游戏常见问题有哪些？', '婴儿期宝宝「亲子游戏」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，亲子游戏，1-12月', '启用', '2026-11-09', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2034', '婴儿期', 'infant', '1-12月', '语言启蒙', '婴儿期宝宝语言启蒙怎么做才合适？', '婴儿期宝宝「语言启蒙」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，语言启蒙，1-12月', '启用', '2026-11-10', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2035', '婴儿期', 'infant', '1-12月', '语言启蒙', '婴儿期宝宝语言启蒙需要注意什么？', '婴儿期阶段做「语言启蒙」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，语言启蒙，1-12月', '启用', '2026-11-11', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2036', '婴儿期', 'infant', '1-12月', '语言启蒙', '婴儿期宝宝语言启蒙常见问题有哪些？', '婴儿期宝宝「语言启蒙」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，语言启蒙，1-12月', '停用', '2026-11-12', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2037', '婴儿期', 'infant', '1-12月', '安全座椅', '婴儿期宝宝安全座椅怎么做才合适？', '婴儿期宝宝「安全座椅」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，安全座椅，1-12月', '启用', '2026-11-13', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2038', '婴儿期', 'infant', '1-12月', '安全座椅', '婴儿期宝宝安全座椅需要注意什么？', '婴儿期阶段做「安全座椅」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，安全座椅，1-12月', '启用', '2026-11-14', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2039', '婴儿期', 'infant', '1-12月', '安全座椅', '婴儿期宝宝安全座椅常见问题有哪些？', '婴儿期宝宝「安全座椅」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，安全座椅，1-12月', '启用', '2026-11-15', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2040', '婴儿期', 'infant', '1-12月', '防摔', '婴儿期宝宝防摔怎么做才合适？', '婴儿期宝宝「防摔」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，防摔，1-12月', '启用', '2026-11-16', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2041', '婴儿期', 'infant', '1-12月', '防摔', '婴儿期宝宝防摔需要注意什么？', '婴儿期阶段做「防摔」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，防摔，1-12月', '启用', '2026-11-17', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2042', '婴儿期', 'infant', '1-12月', '防摔', '婴儿期宝宝防摔常见问题有哪些？', '婴儿期宝宝「防摔」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，防摔，1-12月', '启用', '2026-11-18', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2043', '婴儿期', 'infant', '1-12月', '溺水防护', '婴儿期宝宝溺水防护怎么做才合适？', '婴儿期宝宝「溺水防护」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，溺水防护，1-12月', '启用', '2026-11-19', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2044', '婴儿期', 'infant', '1-12月', '溺水防护', '婴儿期宝宝溺水防护需要注意什么？', '婴儿期阶段做「溺水防护」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，溺水防护，1-12月', '启用', '2026-11-20', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2045', '婴儿期', 'infant', '1-12月', '溺水防护', '婴儿期宝宝溺水防护常见问题有哪些？', '婴儿期宝宝「溺水防护」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，溺水防护，1-12月', '启用', '2026-11-21', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2046', '婴儿期', 'infant', '1-12月', '烫伤防护', '婴儿期宝宝烫伤防护怎么做才合适？', '婴儿期宝宝「烫伤防护」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，烫伤防护，1-12月', '启用', '2026-11-22', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2047', '婴儿期', 'infant', '1-12月', '烫伤防护', '婴儿期宝宝烫伤防护需要注意什么？', '婴儿期阶段做「烫伤防护」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，烫伤防护，1-12月', '启用', '2026-11-23', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2048', '婴儿期', 'infant', '1-12月', '烫伤防护', '婴儿期宝宝烫伤防护常见问题有哪些？', '婴儿期宝宝「烫伤防护」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，烫伤防护，1-12月', '启用', '2026-11-24', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2049', '婴儿期', 'infant', '1-12月', '过敏排查', '婴儿期宝宝过敏排查怎么做才合适？', '婴儿期宝宝「过敏排查」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，过敏排查，1-12月', '启用', '2026-11-25', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2050', '婴儿期', 'infant', '1-12月', '过敏排查', '婴儿期宝宝过敏排查需要注意什么？', '婴儿期阶段做「过敏排查」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，过敏排查，1-12月', '启用', '2026-11-01', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2051', '婴儿期', 'infant', '1-12月', '过敏排查', '婴儿期宝宝过敏排查常见问题有哪些？', '婴儿期宝宝「过敏排查」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，过敏排查，1-12月', '启用', '2026-11-02', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2052', '婴儿期', 'infant', '1-12月', '湿疹护理', '婴儿期宝宝湿疹护理怎么做才合适？', '婴儿期宝宝「湿疹护理」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，湿疹护理，1-12月', '启用', '2026-11-03', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2053', '婴儿期', 'infant', '1-12月', '湿疹护理', '婴儿期宝宝湿疹护理需要注意什么？', '婴儿期阶段做「湿疹护理」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，湿疹护理，1-12月', '停用', '2026-11-04', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2054', '婴儿期', 'infant', '1-12月', '湿疹护理', '婴儿期宝宝湿疹护理常见问题有哪些？', '婴儿期宝宝「湿疹护理」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，湿疹护理，1-12月', '启用', '2026-11-05', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2055', '婴儿期', 'infant', '1-12月', '便秘', '婴儿期宝宝便秘怎么做才合适？', '婴儿期宝宝「便秘」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，便秘，1-12月', '启用', '2026-11-06', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2056', '婴儿期', 'infant', '1-12月', '便秘', '婴儿期宝宝便秘需要注意什么？', '婴儿期阶段做「便秘」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，便秘，1-12月', '启用', '2026-11-07', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2057', '婴儿期', 'infant', '1-12月', '便秘', '婴儿期宝宝便秘常见问题有哪些？', '婴儿期宝宝「便秘」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，便秘，1-12月', '启用', '2026-11-08', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2058', '婴儿期', 'infant', '1-12月', '腹泻', '婴儿期宝宝腹泻怎么做才合适？', '婴儿期宝宝「腹泻」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，腹泻，1-12月', '启用', '2026-11-09', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2059', '婴儿期', 'infant', '1-12月', '腹泻', '婴儿期宝宝腹泻需要注意什么？', '婴儿期阶段做「腹泻」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，腹泻，1-12月', '启用', '2026-11-10', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2060', '婴儿期', 'infant', '1-12月', '腹泻', '婴儿期宝宝腹泻常见问题有哪些？', '婴儿期宝宝「腹泻」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，腹泻，1-12月', '启用', '2026-11-11', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2061', '婴儿期', 'infant', '1-12月', '疫苗', '婴儿期宝宝疫苗怎么做才合适？', '婴儿期宝宝「疫苗」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，疫苗，1-12月', '启用', '2026-11-12', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2062', '婴儿期', 'infant', '1-12月', '疫苗', '婴儿期宝宝疫苗需要注意什么？', '婴儿期阶段做「疫苗」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，疫苗，1-12月', '启用', '2026-11-13', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2063', '婴儿期', 'infant', '1-12月', '疫苗', '婴儿期宝宝疫苗常见问题有哪些？', '婴儿期宝宝「疫苗」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，疫苗，1-12月', '启用', '2026-11-14', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2064', '婴儿期', 'infant', '1-12月', '体检', '婴儿期宝宝体检怎么做才合适？', '婴儿期宝宝「体检」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，体检，1-12月', '启用', '2026-11-15', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2065', '婴儿期', 'infant', '1-12月', '体检', '婴儿期宝宝体检需要注意什么？', '婴儿期阶段做「体检」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，体检，1-12月', '启用', '2026-11-16', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2066', '婴儿期', 'infant', '1-12月', '体检', '婴儿期宝宝体检常见问题有哪些？', '婴儿期宝宝「体检」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，体检，1-12月', '启用', '2026-11-17', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2067', '婴儿期', 'infant', '1-12月', '身高体重', '婴儿期宝宝身高体重怎么做才合适？', '婴儿期宝宝「身高体重」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，身高体重，1-12月', '启用', '2026-11-18', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2068', '婴儿期', 'infant', '1-12月', '身高体重', '婴儿期宝宝身高体重需要注意什么？', '婴儿期阶段做「身高体重」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，身高体重，1-12月', '启用', '2026-11-19', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2069', '婴儿期', 'infant', '1-12月', '身高体重', '婴儿期宝宝身高体重常见问题有哪些？', '婴儿期宝宝「身高体重」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，身高体重，1-12月', '启用', '2026-11-20', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2070', '婴儿期', 'infant', '1-12月', '视力', '婴儿期宝宝视力怎么做才合适？', '婴儿期宝宝「视力」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，视力，1-12月', '停用', '2026-11-21', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2071', '婴儿期', 'infant', '1-12月', '视力', '婴儿期宝宝视力需要注意什么？', '婴儿期阶段做「视力」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，视力，1-12月', '启用', '2026-11-22', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2072', '婴儿期', 'infant', '1-12月', '视力', '婴儿期宝宝视力常见问题有哪些？', '婴儿期宝宝「视力」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，视力，1-12月', '启用', '2026-11-23', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2073', '婴儿期', 'infant', '1-12月', '听力', '婴儿期宝宝听力怎么做才合适？', '婴儿期宝宝「听力」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，听力，1-12月', '启用', '2026-11-24', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2074', '婴儿期', 'infant', '1-12月', '听力', '婴儿期宝宝听力需要注意什么？', '婴儿期阶段做「听力」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，听力，1-12月', '启用', '2026-11-25', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2075', '婴儿期', 'infant', '1-12月', '听力', '婴儿期宝宝听力常见问题有哪些？', '婴儿期宝宝「听力」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，听力，1-12月', '启用', '2026-11-01', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2076', '婴儿期', 'infant', '1-12月', '户外', '婴儿期宝宝户外怎么做才合适？', '婴儿期宝宝「户外」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，户外，1-12月', '启用', '2026-11-02', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2077', '婴儿期', 'infant', '1-12月', '户外', '婴儿期宝宝户外需要注意什么？', '婴儿期阶段做「户外」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，户外，1-12月', '启用', '2026-11-03', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2078', '婴儿期', 'infant', '1-12月', '户外', '婴儿期宝宝户外常见问题有哪些？', '婴儿期宝宝「户外」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，户外，1-12月', '启用', '2026-11-04', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2079', '婴儿期', 'infant', '1-12月', '日照', '婴儿期宝宝日照怎么做才合适？', '婴儿期宝宝「日照」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，日照，1-12月', '启用', '2026-11-05', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2080', '婴儿期', 'infant', '1-12月', '日照', '婴儿期宝宝日照需要注意什么？', '婴儿期阶段做「日照」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，日照，1-12月', '启用', '2026-11-06', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2081', '婴儿期', 'infant', '1-12月', '日照', '婴儿期宝宝日照常见问题有哪些？', '婴儿期宝宝「日照」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，日照，1-12月', '启用', '2026-11-07', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2082', '婴儿期', 'infant', '1-12月', '辅食工具', '婴儿期宝宝辅食工具怎么做才合适？', '婴儿期宝宝「辅食工具」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '婴儿期，辅食工具，1-12月', '启用', '2026-11-08', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2083', '婴儿期', 'infant', '1-12月', '辅食工具', '婴儿期宝宝辅食工具需要注意什么？', '婴儿期阶段做「辅食工具」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '婴儿期，辅食工具，1-12月', '启用', '2026-11-09', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-2084', '婴儿期', 'infant', '1-12月', '辅食工具', '婴儿期宝宝辅食工具常见问题有哪些？', '婴儿期宝宝「辅食工具」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-12月）逐步尝试，持续异常应就医。', '婴儿期，辅食工具，1-12月', '启用', '2026-11-10', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3001', '幼儿期', 'toddler', '1-3岁', '独立进食', '幼儿期宝宝独立进食怎么做才合适？', '幼儿期宝宝「独立进食」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，独立进食，1-3岁', '启用', '2026-11-02', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3002', '幼儿期', 'toddler', '1-3岁', '独立进食', '幼儿期宝宝独立进食需要注意什么？', '幼儿期阶段做「独立进食」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，独立进食，1-3岁', '启用', '2026-11-03', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3003', '幼儿期', 'toddler', '1-3岁', '独立进食', '幼儿期宝宝独立进食常见问题有哪些？', '幼儿期宝宝「独立进食」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，独立进食，1-3岁', '停用', '2026-11-04', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3004', '幼儿期', 'toddler', '1-3岁', '断奶', '幼儿期宝宝断奶怎么做才合适？', '幼儿期宝宝「断奶」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，断奶，1-3岁', '启用', '2026-11-05', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3005', '幼儿期', 'toddler', '1-3岁', '断奶', '幼儿期宝宝断奶需要注意什么？', '幼儿期阶段做「断奶」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，断奶，1-3岁', '启用', '2026-11-06', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3006', '幼儿期', 'toddler', '1-3岁', '断奶', '幼儿期宝宝断奶常见问题有哪些？', '幼儿期宝宝「断奶」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，断奶，1-3岁', '启用', '2026-11-07', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3007', '幼儿期', 'toddler', '1-3岁', '三餐两点', '幼儿期宝宝三餐两点怎么做才合适？', '幼儿期宝宝「三餐两点」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，三餐两点，1-3岁', '启用', '2026-11-08', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3008', '幼儿期', 'toddler', '1-3岁', '三餐两点', '幼儿期宝宝三餐两点需要注意什么？', '幼儿期阶段做「三餐两点」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，三餐两点，1-3岁', '启用', '2026-11-09', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3009', '幼儿期', 'toddler', '1-3岁', '三餐两点', '幼儿期宝宝三餐两点常见问题有哪些？', '幼儿期宝宝「三餐两点」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，三餐两点，1-3岁', '启用', '2026-11-10', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3010', '幼儿期', 'toddler', '1-3岁', '挑食', '幼儿期宝宝挑食怎么做才合适？', '幼儿期宝宝「挑食」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，挑食，1-3岁', '启用', '2026-11-11', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3011', '幼儿期', 'toddler', '1-3岁', '挑食', '幼儿期宝宝挑食需要注意什么？', '幼儿期阶段做「挑食」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，挑食，1-3岁', '启用', '2026-11-12', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3012', '幼儿期', 'toddler', '1-3岁', '挑食', '幼儿期宝宝挑食常见问题有哪些？', '幼儿期宝宝「挑食」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，挑食，1-3岁', '启用', '2026-11-13', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3013', '幼儿期', 'toddler', '1-3岁', '如厕训练', '幼儿期宝宝如厕训练怎么做才合适？', '幼儿期宝宝「如厕训练」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，如厕训练，1-3岁', '启用', '2026-11-14', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3014', '幼儿期', 'toddler', '1-3岁', '如厕训练', '幼儿期宝宝如厕训练需要注意什么？', '幼儿期阶段做「如厕训练」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，如厕训练，1-3岁', '启用', '2026-11-15', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3015', '幼儿期', 'toddler', '1-3岁', '如厕训练', '幼儿期宝宝如厕训练常见问题有哪些？', '幼儿期宝宝「如厕训练」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，如厕训练，1-3岁', '启用', '2026-11-16', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3016', '幼儿期', 'toddler', '1-3岁', '午睡', '幼儿期宝宝午睡怎么做才合适？', '幼儿期宝宝「午睡」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，午睡，1-3岁', '启用', '2026-11-17', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3017', '幼儿期', 'toddler', '1-3岁', '午睡', '幼儿期宝宝午睡需要注意什么？', '幼儿期阶段做「午睡」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，午睡，1-3岁', '启用', '2026-11-18', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3018', '幼儿期', 'toddler', '1-3岁', '午睡', '幼儿期宝宝午睡常见问题有哪些？', '幼儿期宝宝「午睡」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，午睡，1-3岁', '启用', '2026-11-19', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3019', '幼儿期', 'toddler', '1-3岁', '作息', '幼儿期宝宝作息怎么做才合适？', '幼儿期宝宝「作息」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，作息，1-3岁', '启用', '2026-11-20', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3020', '幼儿期', 'toddler', '1-3岁', '作息', '幼儿期宝宝作息需要注意什么？', '幼儿期阶段做「作息」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，作息，1-3岁', '停用', '2026-11-21', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3021', '幼儿期', 'toddler', '1-3岁', '作息', '幼儿期宝宝作息常见问题有哪些？', '幼儿期宝宝「作息」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，作息，1-3岁', '启用', '2026-11-22', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3022', '幼儿期', 'toddler', '1-3岁', '立规矩', '幼儿期宝宝立规矩怎么做才合适？', '幼儿期宝宝「立规矩」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，立规矩，1-3岁', '启用', '2026-11-23', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3023', '幼儿期', 'toddler', '1-3岁', '立规矩', '幼儿期宝宝立规矩需要注意什么？', '幼儿期阶段做「立规矩」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，立规矩，1-3岁', '启用', '2026-11-24', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3024', '幼儿期', 'toddler', '1-3岁', '立规矩', '幼儿期宝宝立规矩常见问题有哪些？', '幼儿期宝宝「立规矩」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，立规矩，1-3岁', '启用', '2026-11-25', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3025', '幼儿期', 'toddler', '1-3岁', '情绪管理', '幼儿期宝宝情绪管理怎么做才合适？', '幼儿期宝宝「情绪管理」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，情绪管理，1-3岁', '启用', '2026-11-01', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3026', '幼儿期', 'toddler', '1-3岁', '情绪管理', '幼儿期宝宝情绪管理需要注意什么？', '幼儿期阶段做「情绪管理」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，情绪管理，1-3岁', '启用', '2026-11-02', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3027', '幼儿期', 'toddler', '1-3岁', '情绪管理', '幼儿期宝宝情绪管理常见问题有哪些？', '幼儿期宝宝「情绪管理」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，情绪管理，1-3岁', '启用', '2026-11-03', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3028', '幼儿期', 'toddler', '1-3岁', '分享', '幼儿期宝宝分享怎么做才合适？', '幼儿期宝宝「分享」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，分享，1-3岁', '启用', '2026-11-04', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3029', '幼儿期', 'toddler', '1-3岁', '分享', '幼儿期宝宝分享需要注意什么？', '幼儿期阶段做「分享」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，分享，1-3岁', '启用', '2026-11-05', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3030', '幼儿期', 'toddler', '1-3岁', '分享', '幼儿期宝宝分享常见问题有哪些？', '幼儿期宝宝「分享」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，分享，1-3岁', '启用', '2026-11-06', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3031', '幼儿期', 'toddler', '1-3岁', '语言爆发', '幼儿期宝宝语言爆发怎么做才合适？', '幼儿期宝宝「语言爆发」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，语言爆发，1-3岁', '启用', '2026-11-07', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3032', '幼儿期', 'toddler', '1-3岁', '语言爆发', '幼儿期宝宝语言爆发需要注意什么？', '幼儿期阶段做「语言爆发」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，语言爆发，1-3岁', '启用', '2026-11-08', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3033', '幼儿期', 'toddler', '1-3岁', '语言爆发', '幼儿期宝宝语言爆发常见问题有哪些？', '幼儿期宝宝「语言爆发」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，语言爆发，1-3岁', '启用', '2026-11-09', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3034', '幼儿期', 'toddler', '1-3岁', '亲子阅读', '幼儿期宝宝亲子阅读怎么做才合适？', '幼儿期宝宝「亲子阅读」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，亲子阅读，1-3岁', '启用', '2026-11-10', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3035', '幼儿期', 'toddler', '1-3岁', '亲子阅读', '幼儿期宝宝亲子阅读需要注意什么？', '幼儿期阶段做「亲子阅读」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，亲子阅读，1-3岁', '启用', '2026-11-11', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3036', '幼儿期', 'toddler', '1-3岁', '亲子阅读', '幼儿期宝宝亲子阅读常见问题有哪些？', '幼儿期宝宝「亲子阅读」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，亲子阅读，1-3岁', '启用', '2026-11-12', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3037', '幼儿期', 'toddler', '1-3岁', '运动', '幼儿期宝宝运动怎么做才合适？', '幼儿期宝宝「运动」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，运动，1-3岁', '停用', '2026-11-13', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3038', '幼儿期', 'toddler', '1-3岁', '运动', '幼儿期宝宝运动需要注意什么？', '幼儿期阶段做「运动」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，运动，1-3岁', '启用', '2026-11-14', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3039', '幼儿期', 'toddler', '1-3岁', '运动', '幼儿期宝宝运动常见问题有哪些？', '幼儿期宝宝「运动」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，运动，1-3岁', '启用', '2026-11-15', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3040', '幼儿期', 'toddler', '1-3岁', '平衡车', '幼儿期宝宝平衡车怎么做才合适？', '幼儿期宝宝「平衡车」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，平衡车，1-3岁', '启用', '2026-11-16', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3041', '幼儿期', 'toddler', '1-3岁', '平衡车', '幼儿期宝宝平衡车需要注意什么？', '幼儿期阶段做「平衡车」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，平衡车，1-3岁', '启用', '2026-11-17', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3042', '幼儿期', 'toddler', '1-3岁', '平衡车', '幼儿期宝宝平衡车常见问题有哪些？', '幼儿期宝宝「平衡车」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，平衡车，1-3岁', '启用', '2026-11-18', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3043', '幼儿期', 'toddler', '1-3岁', '社交', '幼儿期宝宝社交怎么做才合适？', '幼儿期宝宝「社交」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，社交，1-3岁', '启用', '2026-11-19', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3044', '幼儿期', 'toddler', '1-3岁', '社交', '幼儿期宝宝社交需要注意什么？', '幼儿期阶段做「社交」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，社交，1-3岁', '启用', '2026-11-20', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3045', '幼儿期', 'toddler', '1-3岁', '社交', '幼儿期宝宝社交常见问题有哪些？', '幼儿期宝宝「社交」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，社交，1-3岁', '启用', '2026-11-21', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3046', '幼儿期', 'toddler', '1-3岁', '入园准备', '幼儿期宝宝入园准备怎么做才合适？', '幼儿期宝宝「入园准备」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，入园准备，1-3岁', '启用', '2026-11-22', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3047', '幼儿期', 'toddler', '1-3岁', '入园准备', '幼儿期宝宝入园准备需要注意什么？', '幼儿期阶段做「入园准备」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，入园准备，1-3岁', '启用', '2026-11-23', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3048', '幼儿期', 'toddler', '1-3岁', '入园准备', '幼儿期宝宝入园准备常见问题有哪些？', '幼儿期宝宝「入园准备」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，入园准备，1-3岁', '启用', '2026-11-24', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3049', '幼儿期', 'toddler', '1-3岁', '分离焦虑', '幼儿期宝宝分离焦虑怎么做才合适？', '幼儿期宝宝「分离焦虑」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，分离焦虑，1-3岁', '启用', '2026-11-25', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3050', '幼儿期', 'toddler', '1-3岁', '分离焦虑', '幼儿期宝宝分离焦虑需要注意什么？', '幼儿期阶段做「分离焦虑」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，分离焦虑，1-3岁', '启用', '2026-11-01', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3051', '幼儿期', 'toddler', '1-3岁', '分离焦虑', '幼儿期宝宝分离焦虑常见问题有哪些？', '幼儿期宝宝「分离焦虑」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，分离焦虑，1-3岁', '启用', '2026-11-02', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3052', '幼儿期', 'toddler', '1-3岁', '刷牙', '幼儿期宝宝刷牙怎么做才合适？', '幼儿期宝宝「刷牙」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，刷牙，1-3岁', '启用', '2026-11-03', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3053', '幼儿期', 'toddler', '1-3岁', '刷牙', '幼儿期宝宝刷牙需要注意什么？', '幼儿期阶段做「刷牙」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，刷牙，1-3岁', '启用', '2026-11-04', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3054', '幼儿期', 'toddler', '1-3岁', '刷牙', '幼儿期宝宝刷牙常见问题有哪些？', '幼儿期宝宝「刷牙」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，刷牙，1-3岁', '停用', '2026-11-05', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3055', '幼儿期', 'toddler', '1-3岁', '洗手', '幼儿期宝宝洗手怎么做才合适？', '幼儿期宝宝「洗手」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，洗手，1-3岁', '启用', '2026-11-06', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3056', '幼儿期', 'toddler', '1-3岁', '洗手', '幼儿期宝宝洗手需要注意什么？', '幼儿期阶段做「洗手」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，洗手，1-3岁', '启用', '2026-11-07', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3057', '幼儿期', 'toddler', '1-3岁', '洗手', '幼儿期宝宝洗手常见问题有哪些？', '幼儿期宝宝「洗手」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，洗手，1-3岁', '启用', '2026-11-08', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3058', '幼儿期', 'toddler', '1-3岁', '屏幕时间', '幼儿期宝宝屏幕时间怎么做才合适？', '幼儿期宝宝「屏幕时间」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，屏幕时间，1-3岁', '启用', '2026-11-09', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3059', '幼儿期', 'toddler', '1-3岁', '屏幕时间', '幼儿期宝宝屏幕时间需要注意什么？', '幼儿期阶段做「屏幕时间」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，屏幕时间，1-3岁', '启用', '2026-11-10', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3060', '幼儿期', 'toddler', '1-3岁', '屏幕时间', '幼儿期宝宝屏幕时间常见问题有哪些？', '幼儿期宝宝「屏幕时间」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，屏幕时间，1-3岁', '启用', '2026-11-11', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3061', '幼儿期', 'toddler', '1-3岁', '安全防护', '幼儿期宝宝安全防护怎么做才合适？', '幼儿期宝宝「安全防护」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，安全防护，1-3岁', '启用', '2026-11-12', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3062', '幼儿期', 'toddler', '1-3岁', '安全防护', '幼儿期宝宝安全防护需要注意什么？', '幼儿期阶段做「安全防护」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，安全防护，1-3岁', '启用', '2026-11-13', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3063', '幼儿期', 'toddler', '1-3岁', '安全防护', '幼儿期宝宝安全防护常见问题有哪些？', '幼儿期宝宝「安全防护」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，安全防护，1-3岁', '启用', '2026-11-14', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3064', '幼儿期', 'toddler', '1-3岁', '烫伤', '幼儿期宝宝烫伤怎么做才合适？', '幼儿期宝宝「烫伤」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，烫伤，1-3岁', '启用', '2026-11-15', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3065', '幼儿期', 'toddler', '1-3岁', '烫伤', '幼儿期宝宝烫伤需要注意什么？', '幼儿期阶段做「烫伤」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，烫伤，1-3岁', '启用', '2026-11-16', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3066', '幼儿期', 'toddler', '1-3岁', '烫伤', '幼儿期宝宝烫伤常见问题有哪些？', '幼儿期宝宝「烫伤」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，烫伤，1-3岁', '启用', '2026-11-17', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3067', '幼儿期', 'toddler', '1-3岁', '走失预防', '幼儿期宝宝走失预防怎么做才合适？', '幼儿期宝宝「走失预防」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，走失预防，1-3岁', '启用', '2026-11-18', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3068', '幼儿期', 'toddler', '1-3岁', '走失预防', '幼儿期宝宝走失预防需要注意什么？', '幼儿期阶段做「走失预防」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，走失预防，1-3岁', '启用', '2026-11-19', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3069', '幼儿期', 'toddler', '1-3岁', '走失预防', '幼儿期宝宝走失预防常见问题有哪些？', '幼儿期宝宝「走失预防」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，走失预防，1-3岁', '启用', '2026-11-20', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3070', '幼儿期', 'toddler', '1-3岁', '过敏', '幼儿期宝宝过敏怎么做才合适？', '幼儿期宝宝「过敏」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，过敏，1-3岁', '启用', '2026-11-21', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3071', '幼儿期', 'toddler', '1-3岁', '过敏', '幼儿期宝宝过敏需要注意什么？', '幼儿期阶段做「过敏」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，过敏，1-3岁', '停用', '2026-11-22', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3072', '幼儿期', 'toddler', '1-3岁', '过敏', '幼儿期宝宝过敏常见问题有哪些？', '幼儿期宝宝「过敏」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，过敏，1-3岁', '启用', '2026-11-23', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3073', '幼儿期', 'toddler', '1-3岁', '咳嗽', '幼儿期宝宝咳嗽怎么做才合适？', '幼儿期宝宝「咳嗽」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，咳嗽，1-3岁', '启用', '2026-11-24', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3074', '幼儿期', 'toddler', '1-3岁', '咳嗽', '幼儿期宝宝咳嗽需要注意什么？', '幼儿期阶段做「咳嗽」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，咳嗽，1-3岁', '启用', '2026-11-25', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3075', '幼儿期', 'toddler', '1-3岁', '咳嗽', '幼儿期宝宝咳嗽常见问题有哪些？', '幼儿期宝宝「咳嗽」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，咳嗽，1-3岁', '启用', '2026-11-01', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3076', '幼儿期', 'toddler', '1-3岁', '发热', '幼儿期宝宝发热怎么做才合适？', '幼儿期宝宝「发热」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，发热，1-3岁', '启用', '2026-11-02', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3077', '幼儿期', 'toddler', '1-3岁', '发热', '幼儿期宝宝发热需要注意什么？', '幼儿期阶段做「发热」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，发热，1-3岁', '启用', '2026-11-03', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3078', '幼儿期', 'toddler', '1-3岁', '发热', '幼儿期宝宝发热常见问题有哪些？', '幼儿期宝宝「发热」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，发热，1-3岁', '启用', '2026-11-04', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3079', '幼儿期', 'toddler', '1-3岁', '用药安全', '幼儿期宝宝用药安全怎么做才合适？', '幼儿期宝宝「用药安全」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，用药安全，1-3岁', '启用', '2026-11-05', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3080', '幼儿期', 'toddler', '1-3岁', '用药安全', '幼儿期宝宝用药安全需要注意什么？', '幼儿期阶段做「用药安全」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，用药安全，1-3岁', '启用', '2026-11-06', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3081', '幼儿期', 'toddler', '1-3岁', '用药安全', '幼儿期宝宝用药安全常见问题有哪些？', '幼儿期宝宝「用药安全」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，用药安全，1-3岁', '启用', '2026-11-07', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3082', '幼儿期', 'toddler', '1-3岁', '体检', '幼儿期宝宝体检怎么做才合适？', '幼儿期宝宝「体检」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '幼儿期，体检，1-3岁', '启用', '2026-11-08', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3083', '幼儿期', 'toddler', '1-3岁', '体检', '幼儿期宝宝体检需要注意什么？', '幼儿期阶段做「体检」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '幼儿期，体检，1-3岁', '启用', '2026-11-09', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-3084', '幼儿期', 'toddler', '1-3岁', '体检', '幼儿期宝宝体检常见问题有哪些？', '幼儿期宝宝「体检」常见疑问集中在频率、方式和异常信号三点；按适用月龄（1-3岁）逐步尝试，持续异常应就医。', '幼儿期，体检，1-3岁', '启用', '2026-11-10', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4001', '学前期', 'preschool', '3-6岁', '幼小衔接', '学前期宝宝幼小衔接怎么做才合适？', '学前期宝宝「幼小衔接」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，幼小衔接，3-6岁', '启用', '2026-11-02', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4002', '学前期', 'preschool', '3-6岁', '幼小衔接', '学前期宝宝幼小衔接需要注意什么？', '学前期阶段做「幼小衔接」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，幼小衔接，3-6岁', '启用', '2026-11-03', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4003', '学前期', 'preschool', '3-6岁', '幼小衔接', '学前期宝宝幼小衔接常见问题有哪些？', '学前期宝宝「幼小衔接」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，幼小衔接，3-6岁', '启用', '2026-11-04', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4004', '学前期', 'preschool', '3-6岁', '规则意识', '学前期宝宝规则意识怎么做才合适？', '学前期宝宝「规则意识」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，规则意识，3-6岁', '停用', '2026-11-05', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4005', '学前期', 'preschool', '3-6岁', '规则意识', '学前期宝宝规则意识需要注意什么？', '学前期阶段做「规则意识」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，规则意识，3-6岁', '启用', '2026-11-06', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4006', '学前期', 'preschool', '3-6岁', '规则意识', '学前期宝宝规则意识常见问题有哪些？', '学前期宝宝「规则意识」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，规则意识，3-6岁', '启用', '2026-11-07', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4007', '学前期', 'preschool', '3-6岁', '情绪表达', '学前期宝宝情绪表达怎么做才合适？', '学前期宝宝「情绪表达」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，情绪表达，3-6岁', '启用', '2026-11-08', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4008', '学前期', 'preschool', '3-6岁', '情绪表达', '学前期宝宝情绪表达需要注意什么？', '学前期阶段做「情绪表达」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，情绪表达，3-6岁', '启用', '2026-11-09', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4009', '学前期', 'preschool', '3-6岁', '情绪表达', '学前期宝宝情绪表达常见问题有哪些？', '学前期宝宝「情绪表达」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，情绪表达，3-6岁', '启用', '2026-11-10', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4010', '学前期', 'preschool', '3-6岁', '同伴冲突', '学前期宝宝同伴冲突怎么做才合适？', '学前期宝宝「同伴冲突」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，同伴冲突，3-6岁', '启用', '2026-11-11', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4011', '学前期', 'preschool', '3-6岁', '同伴冲突', '学前期宝宝同伴冲突需要注意什么？', '学前期阶段做「同伴冲突」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，同伴冲突，3-6岁', '启用', '2026-11-12', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4012', '学前期', 'preschool', '3-6岁', '同伴冲突', '学前期宝宝同伴冲突常见问题有哪些？', '学前期宝宝「同伴冲突」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，同伴冲突，3-6岁', '启用', '2026-11-13', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4013', '学前期', 'preschool', '3-6岁', '专注力', '学前期宝宝专注力怎么做才合适？', '学前期宝宝「专注力」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，专注力，3-6岁', '启用', '2026-11-14', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4014', '学前期', 'preschool', '3-6岁', '专注力', '学前期宝宝专注力需要注意什么？', '学前期阶段做「专注力」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，专注力，3-6岁', '启用', '2026-11-15', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4015', '学前期', 'preschool', '3-6岁', '专注力', '学前期宝宝专注力常见问题有哪些？', '学前期宝宝「专注力」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，专注力，3-6岁', '启用', '2026-11-16', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4016', '学前期', 'preschool', '3-6岁', '阅读习惯', '学前期宝宝阅读习惯怎么做才合适？', '学前期宝宝「阅读习惯」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，阅读习惯，3-6岁', '启用', '2026-11-17', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4017', '学前期', 'preschool', '3-6岁', '阅读习惯', '学前期宝宝阅读习惯需要注意什么？', '学前期阶段做「阅读习惯」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，阅读习惯，3-6岁', '启用', '2026-11-18', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4018', '学前期', 'preschool', '3-6岁', '阅读习惯', '学前期宝宝阅读习惯常见问题有哪些？', '学前期宝宝「阅读习惯」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，阅读习惯，3-6岁', '启用', '2026-11-19', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4019', '学前期', 'preschool', '3-6岁', '数学启蒙', '学前期宝宝数学启蒙怎么做才合适？', '学前期宝宝「数学启蒙」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，数学启蒙，3-6岁', '启用', '2026-11-20', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4020', '学前期', 'preschool', '3-6岁', '数学启蒙', '学前期宝宝数学启蒙需要注意什么？', '学前期阶段做「数学启蒙」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，数学启蒙，3-6岁', '启用', '2026-11-21', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4021', '学前期', 'preschool', '3-6岁', '数学启蒙', '学前期宝宝数学启蒙常见问题有哪些？', '学前期宝宝「数学启蒙」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，数学启蒙，3-6岁', '停用', '2026-11-22', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4022', '学前期', 'preschool', '3-6岁', '科学探索', '学前期宝宝科学探索怎么做才合适？', '学前期宝宝「科学探索」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，科学探索，3-6岁', '启用', '2026-11-23', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4023', '学前期', 'preschool', '3-6岁', '科学探索', '学前期宝宝科学探索需要注意什么？', '学前期阶段做「科学探索」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，科学探索，3-6岁', '启用', '2026-11-24', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4024', '学前期', 'preschool', '3-6岁', '科学探索', '学前期宝宝科学探索常见问题有哪些？', '学前期宝宝「科学探索」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，科学探索，3-6岁', '启用', '2026-11-25', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4025', '学前期', 'preschool', '3-6岁', '艺术启蒙', '学前期宝宝艺术启蒙怎么做才合适？', '学前期宝宝「艺术启蒙」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，艺术启蒙，3-6岁', '启用', '2026-11-01', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4026', '学前期', 'preschool', '3-6岁', '艺术启蒙', '学前期宝宝艺术启蒙需要注意什么？', '学前期阶段做「艺术启蒙」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，艺术启蒙，3-6岁', '启用', '2026-11-02', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4027', '学前期', 'preschool', '3-6岁', '艺术启蒙', '学前期宝宝艺术启蒙常见问题有哪些？', '学前期宝宝「艺术启蒙」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，艺术启蒙，3-6岁', '启用', '2026-11-03', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4028', '学前期', 'preschool', '3-6岁', '运动习惯', '学前期宝宝运动习惯怎么做才合适？', '学前期宝宝「运动习惯」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，运动习惯，3-6岁', '启用', '2026-11-04', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4029', '学前期', 'preschool', '3-6岁', '运动习惯', '学前期宝宝运动习惯需要注意什么？', '学前期阶段做「运动习惯」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，运动习惯，3-6岁', '启用', '2026-11-05', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4030', '学前期', 'preschool', '3-6岁', '运动习惯', '学前期宝宝运动习惯常见问题有哪些？', '学前期宝宝「运动习惯」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，运动习惯，3-6岁', '启用', '2026-11-06', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4031', '学前期', 'preschool', '3-6岁', '自理能力', '学前期宝宝自理能力怎么做才合适？', '学前期宝宝「自理能力」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，自理能力，3-6岁', '启用', '2026-11-07', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4032', '学前期', 'preschool', '3-6岁', '自理能力', '学前期宝宝自理能力需要注意什么？', '学前期阶段做「自理能力」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，自理能力，3-6岁', '启用', '2026-11-08', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4033', '学前期', 'preschool', '3-6岁', '自理能力', '学前期宝宝自理能力常见问题有哪些？', '学前期宝宝「自理能力」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，自理能力，3-6岁', '启用', '2026-11-09', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4034', '学前期', 'preschool', '3-6岁', '家务参与', '学前期宝宝家务参与怎么做才合适？', '学前期宝宝「家务参与」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，家务参与，3-6岁', '启用', '2026-11-10', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4035', '学前期', 'preschool', '3-6岁', '家务参与', '学前期宝宝家务参与需要注意什么？', '学前期阶段做「家务参与」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，家务参与，3-6岁', '启用', '2026-11-11', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4036', '学前期', 'preschool', '3-6岁', '家务参与', '学前期宝宝家务参与常见问题有哪些？', '学前期宝宝「家务参与」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，家务参与，3-6岁', '启用', '2026-11-12', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4037', '学前期', 'preschool', '3-6岁', '睡眠习惯', '学前期宝宝睡眠习惯怎么做才合适？', '学前期宝宝「睡眠习惯」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，睡眠习惯，3-6岁', '启用', '2026-11-13', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4038', '学前期', 'preschool', '3-6岁', '睡眠习惯', '学前期宝宝睡眠习惯需要注意什么？', '学前期阶段做「睡眠习惯」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，睡眠习惯，3-6岁', '停用', '2026-11-14', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4039', '学前期', 'preschool', '3-6岁', '睡眠习惯', '学前期宝宝睡眠习惯常见问题有哪些？', '学前期宝宝「睡眠习惯」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，睡眠习惯，3-6岁', '启用', '2026-11-15', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4040', '学前期', 'preschool', '3-6岁', '饮食习惯', '学前期宝宝饮食习惯怎么做才合适？', '学前期宝宝「饮食习惯」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，饮食习惯，3-6岁', '启用', '2026-11-16', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4041', '学前期', 'preschool', '3-6岁', '饮食习惯', '学前期宝宝饮食习惯需要注意什么？', '学前期阶段做「饮食习惯」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，饮食习惯，3-6岁', '启用', '2026-11-17', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4042', '学前期', 'preschool', '3-6岁', '饮食习惯', '学前期宝宝饮食习惯常见问题有哪些？', '学前期宝宝「饮食习惯」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，饮食习惯，3-6岁', '启用', '2026-11-18', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4043', '学前期', 'preschool', '3-6岁', '屏幕管理', '学前期宝宝屏幕管理怎么做才合适？', '学前期宝宝「屏幕管理」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，屏幕管理，3-6岁', '启用', '2026-11-19', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4044', '学前期', 'preschool', '3-6岁', '屏幕管理', '学前期宝宝屏幕管理需要注意什么？', '学前期阶段做「屏幕管理」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，屏幕管理，3-6岁', '启用', '2026-11-20', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4045', '学前期', 'preschool', '3-6岁', '屏幕管理', '学前期宝宝屏幕管理常见问题有哪些？', '学前期宝宝「屏幕管理」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，屏幕管理，3-6岁', '启用', '2026-11-21', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4046', '学前期', 'preschool', '3-6岁', '安全意识', '学前期宝宝安全意识怎么做才合适？', '学前期宝宝「安全意识」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，安全意识，3-6岁', '启用', '2026-11-22', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4047', '学前期', 'preschool', '3-6岁', '安全意识', '学前期宝宝安全意识需要注意什么？', '学前期阶段做「安全意识」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，安全意识，3-6岁', '启用', '2026-11-23', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4048', '学前期', 'preschool', '3-6岁', '安全意识', '学前期宝宝安全意识常见问题有哪些？', '学前期宝宝「安全意识」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，安全意识，3-6岁', '启用', '2026-11-24', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4049', '学前期', 'preschool', '3-6岁', '交通安全', '学前期宝宝交通安全怎么做才合适？', '学前期宝宝「交通安全」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，交通安全，3-6岁', '启用', '2026-11-25', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4050', '学前期', 'preschool', '3-6岁', '交通安全', '学前期宝宝交通安全需要注意什么？', '学前期阶段做「交通安全」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，交通安全，3-6岁', '启用', '2026-11-01', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4051', '学前期', 'preschool', '3-6岁', '交通安全', '学前期宝宝交通安全常见问题有哪些？', '学前期宝宝「交通安全」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，交通安全，3-6岁', '启用', '2026-11-02', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4052', '学前期', 'preschool', '3-6岁', '防拐', '学前期宝宝防拐怎么做才合适？', '学前期宝宝「防拐」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，防拐，3-6岁', '启用', '2026-11-03', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4053', '学前期', 'preschool', '3-6岁', '防拐', '学前期宝宝防拐需要注意什么？', '学前期阶段做「防拐」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，防拐，3-6岁', '启用', '2026-11-04', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4054', '学前期', 'preschool', '3-6岁', '防拐', '学前期宝宝防拐常见问题有哪些？', '学前期宝宝「防拐」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，防拐，3-6岁', '启用', '2026-11-05', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4055', '学前期', 'preschool', '3-6岁', '身体隐私', '学前期宝宝身体隐私怎么做才合适？', '学前期宝宝「身体隐私」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，身体隐私，3-6岁', '停用', '2026-11-06', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4056', '学前期', 'preschool', '3-6岁', '身体隐私', '学前期宝宝身体隐私需要注意什么？', '学前期阶段做「身体隐私」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，身体隐私，3-6岁', '启用', '2026-11-07', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4057', '学前期', 'preschool', '3-6岁', '身体隐私', '学前期宝宝身体隐私常见问题有哪些？', '学前期宝宝「身体隐私」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，身体隐私，3-6岁', '启用', '2026-11-08', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4058', '学前期', 'preschool', '3-6岁', '刷牙护眼', '学前期宝宝刷牙护眼怎么做才合适？', '学前期宝宝「刷牙护眼」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，刷牙护眼，3-6岁', '启用', '2026-11-09', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4059', '学前期', 'preschool', '3-6岁', '刷牙护眼', '学前期宝宝刷牙护眼需要注意什么？', '学前期阶段做「刷牙护眼」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，刷牙护眼，3-6岁', '启用', '2026-11-10', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4060', '学前期', 'preschool', '3-6岁', '刷牙护眼', '学前期宝宝刷牙护眼常见问题有哪些？', '学前期宝宝「刷牙护眼」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，刷牙护眼，3-6岁', '启用', '2026-11-11', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4061', '学前期', 'preschool', '3-6岁', '体检', '学前期宝宝体检怎么做才合适？', '学前期宝宝「体检」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，体检，3-6岁', '启用', '2026-11-12', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4062', '学前期', 'preschool', '3-6岁', '体检', '学前期宝宝体检需要注意什么？', '学前期阶段做「体检」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，体检，3-6岁', '启用', '2026-11-13', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4063', '学前期', 'preschool', '3-6岁', '体检', '学前期宝宝体检常见问题有哪些？', '学前期宝宝「体检」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，体检，3-6岁', '启用', '2026-11-14', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4064', '学前期', 'preschool', '3-6岁', '疫苗', '学前期宝宝疫苗怎么做才合适？', '学前期宝宝「疫苗」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，疫苗，3-6岁', '启用', '2026-11-15', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4065', '学前期', 'preschool', '3-6岁', '疫苗', '学前期宝宝疫苗需要注意什么？', '学前期阶段做「疫苗」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，疫苗，3-6岁', '启用', '2026-11-16', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4066', '学前期', 'preschool', '3-6岁', '疫苗', '学前期宝宝疫苗常见问题有哪些？', '学前期宝宝「疫苗」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，疫苗，3-6岁', '启用', '2026-11-17', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4067', '学前期', 'preschool', '3-6岁', '过敏', '学前期宝宝过敏怎么做才合适？', '学前期宝宝「过敏」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，过敏，3-6岁', '启用', '2026-11-18', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4068', '学前期', 'preschool', '3-6岁', '过敏', '学前期宝宝过敏需要注意什么？', '学前期阶段做「过敏」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，过敏，3-6岁', '启用', '2026-11-19', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4069', '学前期', 'preschool', '3-6岁', '过敏', '学前期宝宝过敏常见问题有哪些？', '学前期宝宝「过敏」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，过敏，3-6岁', '启用', '2026-11-20', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4070', '学前期', 'preschool', '3-6岁', '咳嗽', '学前期宝宝咳嗽怎么做才合适？', '学前期宝宝「咳嗽」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，咳嗽，3-6岁', '启用', '2026-11-21', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4071', '学前期', 'preschool', '3-6岁', '咳嗽', '学前期宝宝咳嗽需要注意什么？', '学前期阶段做「咳嗽」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，咳嗽，3-6岁', '启用', '2026-11-22', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4072', '学前期', 'preschool', '3-6岁', '咳嗽', '学前期宝宝咳嗽常见问题有哪些？', '学前期宝宝「咳嗽」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，咳嗽，3-6岁', '停用', '2026-11-23', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4073', '学前期', 'preschool', '3-6岁', '发热', '学前期宝宝发热怎么做才合适？', '学前期宝宝「发热」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，发热，3-6岁', '启用', '2026-11-24', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4074', '学前期', 'preschool', '3-6岁', '发热', '学前期宝宝发热需要注意什么？', '学前期阶段做「发热」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，发热，3-6岁', '启用', '2026-11-25', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4075', '学前期', 'preschool', '3-6岁', '发热', '学前期宝宝发热常见问题有哪些？', '学前期宝宝「发热」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，发热，3-6岁', '启用', '2026-11-01', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4076', '学前期', 'preschool', '3-6岁', '入园适应', '学前期宝宝入园适应怎么做才合适？', '学前期宝宝「入园适应」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，入园适应，3-6岁', '启用', '2026-11-02', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4077', '学前期', 'preschool', '3-6岁', '入园适应', '学前期宝宝入园适应需要注意什么？', '学前期阶段做「入园适应」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，入园适应，3-6岁', '启用', '2026-11-03', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4078', '学前期', 'preschool', '3-6岁', '入园适应', '学前期宝宝入园适应常见问题有哪些？', '学前期宝宝「入园适应」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，入园适应，3-6岁', '启用', '2026-11-04', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4079', '学前期', 'preschool', '3-6岁', '亲子沟通', '学前期宝宝亲子沟通怎么做才合适？', '学前期宝宝「亲子沟通」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，亲子沟通，3-6岁', '启用', '2026-11-05', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4080', '学前期', 'preschool', '3-6岁', '亲子沟通', '学前期宝宝亲子沟通需要注意什么？', '学前期阶段做「亲子沟通」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，亲子沟通，3-6岁', '启用', '2026-11-06', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4081', '学前期', 'preschool', '3-6岁', '亲子沟通', '学前期宝宝亲子沟通常见问题有哪些？', '学前期宝宝「亲子沟通」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，亲子沟通，3-6岁', '启用', '2026-11-07', '育儿知识组', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4082', '学前期', 'preschool', '3-6岁', '表扬与批评', '学前期宝宝表扬与批评怎么做才合适？', '学前期宝宝「表扬与批评」：建议结合月龄和实际情况处理，优先保证安全与舒适；如出现异常或持续不适，请及时咨询儿科医生。', '学前期，表扬与批评，3-6岁', '启用', '2026-11-08', '儿保医生', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4083', '学前期', 'preschool', '3-6岁', '表扬与批评', '学前期宝宝表扬与批评需要注意什么？', '学前期阶段做「表扬与批评」时，重点是观察宝宝反应并循序渐进，不要急于求成；记录变化有助于体检时和医生沟通。', '学前期，表扬与批评，3-6岁', '启用', '2026-11-09', '营养师小林', '2026-11-26 10:27:15');
INSERT INTO `yezsk` VALUES ('YP-4084', '学前期', 'preschool', '3-6岁', '表扬与批评', '学前期宝宝表扬与批评常见问题有哪些？', '学前期宝宝「表扬与批评」常见疑问集中在频率、方式和异常信号三点；按适用月龄（3-6岁）逐步尝试，持续异常应就医。', '学前期，表扬与批评，3-6岁', '启用', '2026-11-10', '育儿知识组', '2026-11-26 10:27:15');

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
