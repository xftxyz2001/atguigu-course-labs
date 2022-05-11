/*
 Navicat Premium Data Transfer

 Source Server         : wzq
 Source Server Type    : MySQL
 Source Server Version : 50736
 Source Host           : localhost:3307
 Source Schema         : yygh_order

 Target Server Type    : MySQL
 Target Server Version : 50736
 File Encoding         : 65001

 Date: 11/05/2022 20:46:54
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for order_info
-- ----------------------------
DROP TABLE IF EXISTS `order_info`;
CREATE TABLE `order_info`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint(20) NULL DEFAULT NULL,
  `out_trade_no` varchar(300) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '订单交易号',
  `hoscode` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '医院编号',
  `hosname` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '医院名称',
  `depcode` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '科室编号',
  `depname` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '科室名称',
  `title` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '医生职称',
  `schedule_id` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '排班编号（医院自己的排班主键）',
  `reserve_date` date NULL DEFAULT NULL COMMENT '安排日期',
  `reserve_time` tinyint(3) NULL DEFAULT 0 COMMENT '安排时间（0：上午 1：下午）',
  `patient_id` bigint(20) NULL DEFAULT NULL COMMENT '就诊人id',
  `patient_name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '就诊人名称',
  `patient_phone` varchar(11) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '就诊人手机',
  `hos_record_id` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '预约记录唯一标识（医院预约记录主键）',
  `number` int(11) NULL DEFAULT NULL COMMENT '预约号序',
  `fetch_time` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '建议取号时间',
  `fetch_address` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '取号地点',
  `amount` decimal(10, 0) NULL DEFAULT NULL COMMENT '医事服务费',
  `quit_time` datetime(0) NULL DEFAULT NULL COMMENT '退号时间',
  `order_status` tinyint(3) NULL DEFAULT NULL COMMENT '订单状态',
  `create_time` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP(0) COMMENT '更新时间',
  `is_deleted` tinyint(3) NOT NULL DEFAULT 0 COMMENT '逻辑删除(1:已删除，0:未删除)',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_out_trade_no`(`out_trade_no`) USING BTREE,
  INDEX `idx_user_id`(`user_id`) USING BTREE,
  INDEX `idx_hoscode`(`hoscode`) USING BTREE,
  INDEX `idx_hos_schedule_id`(`schedule_id`) USING BTREE,
  INDEX `idx_hos_record_id`(`hos_record_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '订单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of order_info
-- ----------------------------
INSERT INTO `order_info` VALUES (1, 1, '164938661005845', '1000_0', '北京协和医院', '200040878', '多发性硬化专科门诊', '副主任医师', '624ede8e194ca6103607a703', '2022-04-12', 1, 1, '张四', '18811111112', '1', 18, '2022-04-0909:00前', '一层114窗口', 100, '2022-04-11 15:30:00', 0, '2022-04-08 10:56:50', '2022-04-08 13:29:23', 0);
INSERT INTO `order_info` VALUES (2, 1, '164938678618641', '1000_0', '北京协和医院', '200040878', '多发性硬化专科门诊', '副主任医师', '624ede8f194ca6103607a705', '2022-04-14', 0, 1, '张四', '18811111112', '2', 18, '2022-04-0909:00前', '一层114窗口', 100, '2022-04-13 15:30:00', -1, '2022-04-08 10:59:46', '2022-04-08 13:29:25', 0);
INSERT INTO `order_info` VALUES (3, 1, '164938703917126', '1000_0', '北京协和医院', '200040878', '多发性硬化专科门诊', '副主任医师', '624ede8f194ca6103607a705', '2022-04-14', 0, 2, '张武', '18811111113', '3', 18, '2022-04-0909:00前', '一层114窗口', 100, '2022-04-13 15:30:00', 0, '2022-04-08 11:03:59', '2022-04-08 13:29:27', 0);
INSERT INTO `order_info` VALUES (4, 1, '164938756186726', '1000_0', '北京协和医院', '200040878', '多发性硬化专科门诊', '副主任医师', '624ede8f194ca6103607a708', '2022-04-17', 0, 1, '张四', '18811111112', '4', 18, '2022-04-0909:00前', '一层114窗口', 100, '2022-04-16 15:30:00', 0, '2022-04-08 11:12:42', '2022-04-08 13:29:19', 0);
INSERT INTO `order_info` VALUES (5, 1, '164938778345126', '1000_0', '北京协和医院', '200040878', '多发性硬化专科门诊', '副主任医师', '624ede8e194ca6103607a700', '2022-04-09', 1, 1, '张四', '18811111112', '5', 18, '2022-04-0909:00前', '一层114窗口', 100, '2022-04-08 15:30:00', 0, '2022-04-08 11:16:23', '2022-04-08 11:16:23', 0);
INSERT INTO `order_info` VALUES (6, 1, '164940912699542', '1000_0', '北京协和医院', '200040878', '多发性硬化专科门诊', '副主任医师', '624ede8e194ca6103607a700', '2022-04-09', 1, 2, '张武', '18811111113', '6', 19, '2022-04-0909:00前', '一层114窗口', 100, '2022-04-08 15:30:00', -1, '2022-04-08 17:12:07', '2022-04-08 17:12:07', 0);

-- ----------------------------
-- Table structure for payment_info
-- ----------------------------
DROP TABLE IF EXISTS `payment_info`;
CREATE TABLE `payment_info`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `out_trade_no` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '对外业务编号',
  `order_id` bigint(20) NULL DEFAULT NULL COMMENT '订单id',
  `payment_type` tinyint(1) NULL DEFAULT NULL COMMENT '支付类型（微信 支付宝）',
  `trade_no` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '交易编号',
  `total_amount` decimal(10, 2) NULL DEFAULT NULL COMMENT '支付金额',
  `subject` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '交易内容',
  `payment_status` tinyint(3) NULL DEFAULT NULL COMMENT '支付状态',
  `callback_time` datetime(0) NULL DEFAULT NULL COMMENT '回调时间',
  `callback_content` varchar(1000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '回调信息',
  `create_time` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP(0) COMMENT '更新时间',
  `is_deleted` tinyint(3) NOT NULL DEFAULT 0 COMMENT '逻辑删除(1:已删除，0:未删除)',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_out_trade_no`(`out_trade_no`) USING BTREE,
  INDEX `idx_order_id`(`order_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '支付信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of payment_info
-- ----------------------------
INSERT INTO `payment_info` VALUES (1, '164934115535851', 54, 2, NULL, 100.00, '2022-04-10|北京协和医院|多发性硬化专科门诊|医师', 1, NULL, NULL, '2022-04-07 22:19:56', '2022-04-07 22:19:56', 0);
INSERT INTO `payment_info` VALUES (2, '164938778345126', 5, 2, NULL, 100.00, '2022-04-09|北京协和医院|多发性硬化专科门诊|副主任医师', 1, NULL, NULL, '2022-04-08 11:21:05', '2022-04-08 11:21:04', 0);
INSERT INTO `payment_info` VALUES (3, '164938703917126', 3, 2, NULL, 100.00, '2022-04-14|北京协和医院|多发性硬化专科门诊|副主任医师', 1, NULL, NULL, '2022-04-08 11:57:55', '2022-04-08 11:57:55', 0);
INSERT INTO `payment_info` VALUES (4, '164938703917126', 3, 2, NULL, 100.00, '2022-04-14|北京协和医院|多发性硬化专科门诊|副主任医师', 1, NULL, NULL, '2022-04-08 11:57:55', '2022-04-08 11:57:55', 0);
INSERT INTO `payment_info` VALUES (5, '164938703917126', 3, 2, NULL, 100.00, '2022-04-14|北京协和医院|多发性硬化专科门诊|副主任医师', 1, NULL, NULL, '2022-04-08 11:57:55', '2022-04-08 11:57:55', 0);
INSERT INTO `payment_info` VALUES (6, '164938703917126', 3, 2, NULL, 100.00, '2022-04-14|北京协和医院|多发性硬化专科门诊|副主任医师', 1, NULL, NULL, '2022-04-08 11:57:55', '2022-04-08 11:57:55', 0);
INSERT INTO `payment_info` VALUES (7, '164938703917126', 3, 2, NULL, 100.00, '2022-04-14|北京协和医院|多发性硬化专科门诊|副主任医师', 1, NULL, NULL, '2022-04-08 11:57:55', '2022-04-08 11:57:55', 0);
INSERT INTO `payment_info` VALUES (8, '164938678618641', 2, 2, NULL, 100.00, '2022-04-14|北京协和医院|多发性硬化专科门诊|副主任医师', 1, NULL, NULL, '2022-04-08 12:10:41', '2022-04-08 12:10:41', 0);
INSERT INTO `payment_info` VALUES (9, '164940912699542', 6, 2, NULL, 100.00, '2022-04-09|北京协和医院|多发性硬化专科门诊|副主任医师', 1, NULL, NULL, '2022-04-08 17:12:19', '2022-04-08 17:12:19', 0);

-- ----------------------------
-- Table structure for refund_info
-- ----------------------------
DROP TABLE IF EXISTS `refund_info`;
CREATE TABLE `refund_info`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `out_trade_no` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '对外业务编号',
  `order_id` bigint(20) NULL DEFAULT NULL COMMENT '订单编号',
  `payment_type` tinyint(3) NULL DEFAULT NULL COMMENT '支付类型（微信 支付宝）',
  `trade_no` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '交易编号',
  `total_amount` decimal(10, 2) NULL DEFAULT NULL COMMENT '退款金额',
  `subject` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '交易内容',
  `refund_status` tinyint(3) NULL DEFAULT NULL COMMENT '退款状态',
  `callback_content` varchar(1000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '回调信息',
  `callback_time` datetime(0) NULL DEFAULT NULL,
  `create_time` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP(0) COMMENT '更新时间',
  `is_deleted` tinyint(3) NOT NULL DEFAULT 0 COMMENT '逻辑删除(1:已删除，0:未删除)',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_out_trade_no`(`out_trade_no`) USING BTREE,
  INDEX `idx_order_id`(`order_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '退款信息表' ROW_FORMAT = Dynamic;

SET FOREIGN_KEY_CHECKS = 1;
