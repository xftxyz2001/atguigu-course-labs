/*
 Navicat Premium Data Transfer

 Source Server         : wzq
 Source Server Type    : MySQL
 Source Server Version : 50736
 Source Host           : localhost:3307
 Source Schema         : yygh_manage

 Target Server Type    : MySQL
 Target Server Version : 50736
 File Encoding         : 65001

 Date: 11/05/2022 20:46:48
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for hospital_set
-- ----------------------------
DROP TABLE IF EXISTS `hospital_set`;
CREATE TABLE `hospital_set`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `hoscode` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '医院编号',
  `sign_key` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '签名秘钥',
  `api_url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '统一挂号平台api地址',
  `create_time` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP(0) COMMENT '更新时间',
  `is_deleted` tinyint(3) NOT NULL DEFAULT 0 COMMENT '逻辑删除(1:已删除，0:未删除)',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '医院设置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of hospital_set
-- ----------------------------
INSERT INTO `hospital_set` VALUES (1, '1000_0', '674c4139707728439a6510eaeea9', 'http://localhost:8201', '2022-04-04 19:43:46', '2022-04-05 00:06:44', 0);

-- ----------------------------
-- Table structure for order_info
-- ----------------------------
DROP TABLE IF EXISTS `order_info`;
CREATE TABLE `order_info`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `schedule_id` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '排班id',
  `patient_id` bigint(20) NULL DEFAULT NULL COMMENT '就诊人id',
  `number` int(11) NULL DEFAULT NULL COMMENT '预约号序',
  `fetch_time` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '建议取号时间',
  `fetch_address` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '取号地点',
  `amount` decimal(10, 0) NULL DEFAULT NULL COMMENT '医事服务费',
  `pay_time` datetime(0) NULL DEFAULT NULL COMMENT '支付时间',
  `quit_time` datetime(0) NULL DEFAULT NULL COMMENT '退号时间',
  `order_status` tinyint(3) NULL DEFAULT NULL COMMENT '订单状态',
  `create_time` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP(0) COMMENT '更新时间',
  `is_deleted` tinyint(3) NOT NULL DEFAULT 0 COMMENT '逻辑删除(1:已删除，0:未删除)',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '订单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of order_info
-- ----------------------------
INSERT INTO `order_info` VALUES (1, '12', 1, 19, '1 14:00前', '一楼9号窗口', 100, NULL, NULL, 0, '2022-04-08 10:57:10', '2022-04-08 10:57:10', 0);
INSERT INTO `order_info` VALUES (2, '14', 1, 35, '1 14:00前', '一楼9号窗口', 100, NULL, NULL, 0, '2022-04-08 11:05:57', '2022-04-08 13:29:53', 0);
INSERT INTO `order_info` VALUES (3, '14', 1, 35, '1 14:00前', '一楼9号窗口', 100, NULL, NULL, 0, '2022-04-08 11:05:58', '2022-04-08 13:29:59', 0);
INSERT INTO `order_info` VALUES (4, '17', 1, 35, '1 14:00前', '一楼9号窗口', 100, NULL, NULL, 0, '2022-04-08 11:13:52', '2022-04-08 13:30:06', 0);
INSERT INTO `order_info` VALUES (5, '9', 1, 18, '1 14:00前', '一楼9号窗口', 100, NULL, NULL, 0, '2022-04-08 11:16:23', '2022-04-08 11:16:23', 0);
INSERT INTO `order_info` VALUES (6, '9', 1, 19, '1 14:00前', '一楼9号窗口', 100, NULL, NULL, 0, '2022-04-08 17:12:07', '2022-04-08 17:12:07', 0);

-- ----------------------------
-- Table structure for schedule
-- ----------------------------
DROP TABLE IF EXISTS `schedule`;
CREATE TABLE `schedule`  (
  `id` bigint(20) NOT NULL DEFAULT 0 COMMENT '编号',
  `hoscode` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '医院编号',
  `depcode` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '科室编号',
  `title` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '职称',
  `docname` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '医生名称',
  `skill` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '擅长技能',
  `work_date` date NULL DEFAULT NULL COMMENT '安排日期',
  `work_time` tinyint(3) NULL DEFAULT 0 COMMENT '安排时间（0：上午 1：下午）',
  `reserved_number` int(11) NULL DEFAULT 0 COMMENT '可预约数',
  `available_number` int(11) NULL DEFAULT 0 COMMENT '剩余预约数',
  `amount` decimal(10, 0) NULL DEFAULT NULL COMMENT '挂号费',
  `status` tinyint(3) NULL DEFAULT NULL COMMENT '排班状态（-1：停诊 0：停约 1：可约）',
  `create_time` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP(0) COMMENT '更新时间',
  `is_deleted` tinyint(3) NOT NULL DEFAULT 0 COMMENT '逻辑删除(1:已删除，0:未删除)',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '医生日程安排表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of schedule
-- ----------------------------
INSERT INTO `schedule` VALUES (1, '1000_0', '200040878', '医师', '李明', '内分泌科常见病。', '2022-04-01', 0, 33, 22, 100, 1, '2022-04-07 20:51:52', '2022-04-07 20:51:52', 0);
INSERT INTO `schedule` VALUES (2, '1000_0', '200040878', '副主任医师', '裴育', '骨质疏松和骨代谢疾病、糖尿病、甲状腺疾病。', '2022-04-02', 0, 40, 6, 100, 1, '2022-04-07 20:52:29', '2022-04-07 20:52:29', 0);
INSERT INTO `schedule` VALUES (3, '1000_0', '200040878', '副主任医师', '邵迎红', '内分泌与代谢性疾病。', '2022-04-03', 1, 27, 10, 100, 1, '2022-04-07 20:52:29', '2022-04-07 20:52:29', 0);
INSERT INTO `schedule` VALUES (4, '1000_0', '200040878', '医师', '李明', '内分泌科常见病。', '2022-04-04', 0, 33, 22, 100, 1, '2022-04-07 20:52:29', '2022-04-07 20:52:29', 0);
INSERT INTO `schedule` VALUES (5, '1000_0', '200040878', '副主任医师', '裴育', '骨质疏松和骨代谢疾病、糖尿病、甲状腺疾病。', '2022-04-05', 0, 40, 6, 100, 1, '2022-04-07 20:52:29', '2022-04-07 20:52:29', 0);
INSERT INTO `schedule` VALUES (6, '1000_0', '200040878', '副主任医师', '邵迎红', '内分泌与代谢性疾病。', '2022-04-06', 1, 27, 10, 100, 1, '2022-04-07 20:52:29', '2022-04-07 20:52:29', 0);
INSERT INTO `schedule` VALUES (7, '1000_0', '200040878', '医师', '李明', '内分泌科常见病。', '2022-04-07', 0, 33, 22, 100, 1, '2022-04-07 20:52:29', '2022-04-07 20:52:29', 0);
INSERT INTO `schedule` VALUES (8, '1000_0', '200040878', '副主任医师', '裴育', '骨质疏松和骨代谢疾病、糖尿病、甲状腺疾病。', '2022-04-08', 0, 40, 6, 100, 1, '2022-04-07 20:52:30', '2022-04-07 20:52:30', 0);
INSERT INTO `schedule` VALUES (9, '1000_0', '200040878', '副主任医师', '邵迎红', '内分泌与代谢性疾病。', '2022-04-09', 1, 27, 8, 100, 1, '2022-04-07 20:52:30', '2022-04-07 20:52:30', 0);
INSERT INTO `schedule` VALUES (10, '1000_0', '200040878', '医师', '李明', '内分泌科常见病。', '2022-04-10', 0, 33, 18, 100, 1, '2022-04-07 20:52:30', '2022-04-07 20:52:30', 0);
INSERT INTO `schedule` VALUES (11, '1000_0', '200040878', '副主任医师', '裴育', '骨质疏松和骨代谢疾病、糖尿病、甲状腺疾病。', '2022-04-11', 0, 40, 6, 100, 1, '2022-04-07 20:52:30', '2022-04-07 20:52:30', 0);
INSERT INTO `schedule` VALUES (12, '1000_0', '200040878', '副主任医师', '邵迎红', '内分泌与代谢性疾病。', '2022-04-12', 1, 27, 8, 100, 1, '2022-04-07 20:52:30', '2022-04-07 20:52:30', 0);
INSERT INTO `schedule` VALUES (13, '1000_0', '200040878', '医师', '李明', '内分泌科常见病。', '2022-04-13', 0, 33, 22, 100, 1, '2022-04-07 20:52:30', '2022-04-07 20:52:30', 0);
INSERT INTO `schedule` VALUES (14, '1000_0', '200040878', '副主任医师', '裴育', '骨质疏松和骨代谢疾病、糖尿病、甲状腺疾病。', '2022-04-14', 0, 40, 5, 100, 1, '2022-04-07 20:52:30', '2022-04-07 20:52:30', 0);
INSERT INTO `schedule` VALUES (15, '1000_0', '200040878', '副主任医师', '邵迎红', '内分泌与代谢性疾病。', '2022-04-15', 1, 27, 10, 100, 1, '2022-04-07 20:52:31', '2022-04-07 20:52:31', 0);
INSERT INTO `schedule` VALUES (16, '1000_0', '200040878', '医师', '李明', '内分泌科常见病。', '2022-04-16', 0, 33, 22, 100, 1, '2022-04-07 20:52:31', '2022-04-07 20:52:31', 0);
INSERT INTO `schedule` VALUES (17, '1000_0', '200040878', '副主任医师', '裴育', '骨质疏松和骨代谢疾病、糖尿病、甲状腺疾病。', '2022-04-17', 0, 40, 5, 100, 1, '2022-04-07 20:52:31', '2022-04-07 20:52:31', 0);
INSERT INTO `schedule` VALUES (18, '1000_0', '200040878', '副主任医师', '邵迎红', '内分泌与代谢性疾病。', '2022-04-18', 1, 27, 10, 100, 1, '2022-04-07 20:52:31', '2022-04-07 20:52:31', 0);
INSERT INTO `schedule` VALUES (19, '1000_0', '200040878', '医师', '李明', '内分泌科常见病。', '2022-04-19', 0, 33, 22, 100, 1, '2022-04-07 20:52:31', '2022-04-07 20:52:31', 0);
INSERT INTO `schedule` VALUES (20, '1000_0', '200040878', '副主任医师', '裴育', '骨质疏松和骨代谢疾病、糖尿病、甲状腺疾病。', '2022-04-20', 0, 40, 6, 100, 1, '2022-04-07 20:52:31', '2022-04-07 20:52:31', 0);
INSERT INTO `schedule` VALUES (21, '1000_0', '200040878', '副主任医师', '邵迎红', '内分泌与代谢性疾病。', '2022-04-21', 1, 27, 10, 100, 1, '2022-04-07 20:52:31', '2022-04-07 20:52:31', 0);
INSERT INTO `schedule` VALUES (22, '1000_0', '200040878', '医师', '李明', '内分泌科常见病。', '2022-04-22', 0, 33, 22, 100, 1, '2022-04-07 20:52:31', '2022-04-07 20:52:31', 0);
INSERT INTO `schedule` VALUES (23, '1000_0', '200040878', '副主任医师', '裴育', '骨质疏松和骨代谢疾病、糖尿病、甲状腺疾病。', '2022-04-23', 0, 40, 6, 100, 1, '2022-04-07 20:52:32', '2022-04-07 20:52:32', 0);
INSERT INTO `schedule` VALUES (24, '1000_0', '200040878', '副主任医师', '邵迎红', '内分泌与代谢性疾病。', '2022-04-24', 1, 27, 10, 100, 1, '2022-04-07 20:52:32', '2022-04-07 20:52:32', 0);
INSERT INTO `schedule` VALUES (25, '1000_0', '200040878', '医师', '李明', '内分泌科常见病。', '2022-04-25', 0, 33, 22, 100, 1, '2022-04-07 20:52:32', '2022-04-07 20:52:32', 0);
INSERT INTO `schedule` VALUES (26, '1000_0', '200040878', '副主任医师', '裴育', '骨质疏松和骨代谢疾病、糖尿病、甲状腺疾病。', '2022-04-26', 0, 40, 6, 100, 1, '2022-04-07 20:52:32', '2022-04-07 20:52:32', 0);
INSERT INTO `schedule` VALUES (27, '1000_0', '200040878', '副主任医师', '邵迎红', '内分泌与代谢性疾病。', '2022-04-27', 1, 27, 10, 100, 1, '2022-04-07 20:52:32', '2022-04-07 20:52:32', 0);

SET FOREIGN_KEY_CHECKS = 1;
