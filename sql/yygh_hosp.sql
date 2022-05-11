/*
 Navicat Premium Data Transfer

 Source Server         : wzq
 Source Server Type    : MySQL
 Source Server Version : 50736
 Source Host           : localhost:3307
 Source Schema         : yygh_hosp

 Target Server Type    : MySQL
 Target Server Version : 50736
 File Encoding         : 65001

 Date: 11/05/2022 20:46:42
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for hospital_set
-- ----------------------------
DROP TABLE IF EXISTS `hospital_set`;
CREATE TABLE `hospital_set`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `hosname` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '医院名称',
  `hoscode` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '医院编号',
  `api_url` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'api基础路径',
  `sign_key` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '签名秘钥',
  `contacts_name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系人',
  `contacts_phone` varchar(11) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系人手机',
  `status` tinyint(3) NOT NULL DEFAULT 0 COMMENT '状态',
  `create_time` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP(0) COMMENT '更新时间',
  `is_deleted` tinyint(3) NOT NULL DEFAULT 0 COMMENT '逻辑删除(1:已删除，0:未删除)',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_hoscode`(`hoscode`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '医院设置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of hospital_set
-- ----------------------------
INSERT INTO `hospital_set` VALUES (1, '北京协和医院', '1000_0', 'http://localhost:8201', '674c4139707728439a6510eaeea9', '22', '22', 1, '2022-04-03 20:04:36', '2022-04-05 12:25:36', 0);
INSERT INTO `hospital_set` VALUES (3, '北京中医医院', '1000_1', 'http://localhost:8202', '674c4139707728439a6510eaeea8', '22', '22', 1, '2022-04-03 20:04:36', '2022-04-05 12:25:36', 0);
INSERT INTO `hospital_set` VALUES (4, '北京人民医院', '1000_2', 'http://localhost:8203', '674c4139707728439a6510eaeea7', '22', '22', 1, '2022-04-03 20:04:36', '2022-04-05 12:25:36', 0);
INSERT INTO `hospital_set` VALUES (5, '北京骨伤医院', '1000_3', 'http://localhost:8204', '674c4139707728439a6510eaeea6', '22', '22', 1, '2022-04-03 20:04:36', '2022-04-05 12:25:36', 0);
INSERT INTO `hospital_set` VALUES (6, '北京脑瘤医院', '1000_4', 'http://localhost:8205', '674c4139707728439a6510eaeea5', '22', '22', 1, '2022-04-03 20:04:36', '2022-04-05 12:25:36', 0);
INSERT INTO `hospital_set` VALUES (7, '北京外科医院', '1000_5', 'http://localhost:8206', '674c4139707728439a6510eaeea4', '22', '22', 1, '2022-04-03 20:04:36', '2022-04-05 12:25:36', 0);
INSERT INTO `hospital_set` VALUES (8, '北京内科医院', '1000_6', 'http://localhost:8207', '674c4139707728439a6510eaeea3', '22', '22', 1, '2022-04-03 20:04:36', '2022-04-05 12:25:36', 0);
INSERT INTO `hospital_set` VALUES (9, '北京妇科医院', '1000_7', 'http://localhost:8208', '674c4139707728439a6510eaeea2', '22', '22', 1, '2022-04-03 20:04:36', '2022-04-05 12:25:36', 0);
INSERT INTO `hospital_set` VALUES (10, '北京男科医院', '1000_8', 'http://localhost:8209', '674c4139707728439a6510eaeea1', '22', '22', 1, '2022-04-03 20:04:36', '2022-04-05 12:25:36', 0);
INSERT INTO `hospital_set` VALUES (11, '北京儿童医院', '1000_9', 'http://localhost:8210', '674c4139707728439a6510eaeea0', '22', '22', 1, '2022-04-03 20:04:36', '2022-04-05 12:25:36', 0);

SET FOREIGN_KEY_CHECKS = 1;
