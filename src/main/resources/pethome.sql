/*
Navicat MySQL Data Transfer

Source Server         : jack
Source Server Version : 50717
Source Host           : localhost:3306
Source Database       : pethome

Target Server Type    : MYSQL
Target Server Version : 50717
File Encoding         : 65001

Date: 2022-06-17 23:56:31
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for `t_department`
-- ----------------------------
DROP TABLE IF EXISTS `t_department`;

CREATE TABLE `t_department` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `sn` varchar(255) DEFAULT NULL COMMENT '部门编号',
  `name` varchar(255) DEFAULT NULL COMMENT '部门名称',
  `dirPath` varchar(255) DEFAULT NULL COMMENT '部门的上级分类层级id',
  `state` int(20) DEFAULT NULL COMMENT '部门状态 - 1启用，0禁用',
  `manager_id` bigint(20) DEFAULT NULL COMMENT '部门管理员，关联Employee表id',
  `parent_id` bigint(20) DEFAULT NULL COMMENT '上级部门',
  PRIMARY KEY (`id`),
  KEY `manager_id` (`manager_id`) USING BTREE,
  KEY `parent_id` (`parent_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_department
-- ----------------------------
INSERT INTO `t_department` VALUES ('1', 'dept1', '部门1', '/1', '1', '324', null);
INSERT INTO `t_department` VALUES ('2', 'dept2', '部门2', '/2', '1', '325', null);
INSERT INTO `t_department` VALUES ('3', 'dept3', '部门3', '/3', '0', '351', null);
INSERT INTO `t_department` VALUES ('4', 'dept4', '部门4', '/4', '1', '326', null);
INSERT INTO `t_department` VALUES ('5', 'dept5', '部门5', '/2/5', '1', '327', '2');
INSERT INTO `t_department` VALUES ('6', 'dept6', '部门6', '/2/5/6', '1', '327', '5');
INSERT INTO `t_department` VALUES ('7', 'dept7', '部门7', '/2/7', '1', '324', '2');
INSERT INTO `t_department` VALUES ('8', 'dept8', '部门8', '/3/8', '1', '326', '3');
INSERT INTO `t_department` VALUES ('9', 'dept9', '部门9', '/3/9', '1', '325', '3');
INSERT INTO `t_department` VALUES ('10', 'dept10', '部门10', '/2/5/10', '0', '324', '5');
INSERT INTO `t_department` VALUES ('11', 'dept11', '部门11', '/3/9/11', '1', '351', '9');
INSERT INTO `t_department` VALUES ('12', 'dept12', '部门12', '/3/9/12', '1', '326', '9');
INSERT INTO `t_department` VALUES ('13', 'dept13', '部门13', '/1/13', '1', '327', '1');
INSERT INTO `t_department` VALUES ('14', 'dept14', '部门14', '/1/14', '0', '326', '1');
INSERT INTO `t_department` VALUES ('15', 'dept15', '部门15', '/4/15', '1', '326', '4');
INSERT INTO `t_department` VALUES ('16', 'dept16', '部门16', '/4/16', '0', '324', '4');
INSERT INTO `t_department` VALUES ('17', 'dept17', '部门17', '/2/7/17', '1', '324', '7');
INSERT INTO `t_department` VALUES ('18', 'dept18', '部门18', '/2/7/18', '0', '325', '7');
INSERT INTO `t_department` VALUES ('19', 'dept19', '部门19', '/3/8/19', '1', '327', '8');
INSERT INTO `t_department` VALUES ('20', 'dept20', '部门20', '/3/8/20', '1', '326', '8');
INSERT INTO `t_department` VALUES ('21', 'dept21', '部门21', '/3/8/20/21', '1', '327', '20');
INSERT INTO `t_department` VALUES ('22', 'dept22', '部门22', '/3/8/20/22', '1', '326', '20');
INSERT INTO `t_department` VALUES ('23', 'dept23', '部门23', '/2/7/18/23', '1', '326', '18');

-- ----------------------------
-- Table structure for `t_employee`
-- ----------------------------
DROP TABLE IF EXISTS `t_employee`;
CREATE TABLE `t_employee` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '员工ID',
  `username` varchar(255) DEFAULT NULL COMMENT '员工名称',
  `phone` varchar(255) DEFAULT NULL COMMENT '员工电话',
  `email` varchar(255) DEFAULT NULL COMMENT '员工邮箱',
  `salt` varchar(255) DEFAULT NULL COMMENT '盐值',
  `password` varchar(255) DEFAULT NULL COMMENT '密码',
  `age` int(11) DEFAULT NULL COMMENT '年龄',
  `state` int(1) DEFAULT NULL COMMENT '员工状态 - 1启用，0禁用',
  `department_id` bigint(20) DEFAULT NULL COMMENT '所属部门ID',
  `logininfo_id` bigint(20) DEFAULT NULL COMMENT '登录信息ID',
  `shop_id` bigint(20) DEFAULT NULL COMMENT '店铺ID',
  PRIMARY KEY (`id`),
  KEY `FK4AFD4ACE851EFECF` (`department_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=354 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_employee
-- ----------------------------
INSERT INTO `t_employee` VALUES ('324', '东邪', '18708146211', 'dx@qq.com', 'RaVhRTiPfy2i1uZq7rMHEXsZYAWzu3VA', 'fac938f68a80b192d29716aa341eee19', '50', '1', '1', '347', '27');
INSERT INTO `t_employee` VALUES ('325', '西毒', '18708146222', 'xd@qq.com', 'RaVhRTiPfy2i1uZq7rMHEXsZYAWzu3VA', 'fac938f68a80b192d29716aa341eee19', '51', '1', '2', '348', null);
INSERT INTO `t_employee` VALUES ('326', '南帝', '18708146233', 'nd@qq.com', 'RaVhRTiPfy2i1uZq7rMHEXsZYAWzu3VA', 'fac938f68a80b192d29716aa341eee19', '52', '1', '10', '349', '35');
INSERT INTO `t_employee` VALUES ('327', '北丐', '18708146244', 'bg@qq..com', 'RaVhRTiPfy2i1uZq7rMHEXsZYAWzu3VA', 'fac938f68a80b192d29716aa341eee19', '53', '1', '7', '350', null);
INSERT INTO `t_employee` VALUES ('351', 'tom', '18708146255', 'tom@qq.com', 'RwDBZolEP0c2fUimoAcf4E8KJ2wtWRtl', '024f60668ac075fc99f3ef0f10e06cc1', '20', '1', '12', '356', '41');

-- ----------------------------
-- Table structure for `t_employee_role`
-- ----------------------------
DROP TABLE IF EXISTS `t_employee_role`;
CREATE TABLE `t_employee_role` (
  `employee_id` bigint(20) NOT NULL,
  `role_id` bigint(20) NOT NULL,
  PRIMARY KEY (`employee_id`,`role_id`),
  KEY `FK87184F674D26E00F` (`role_id`),
  KEY `FK87184F6710B1828F` (`employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_employee_role
-- ----------------------------
INSERT INTO `t_employee_role` VALUES ('324', '14');
INSERT INTO `t_employee_role` VALUES ('325', '14');
INSERT INTO `t_employee_role` VALUES ('353', '14');
INSERT INTO `t_employee_role` VALUES ('351', '17');
INSERT INTO `t_employee_role` VALUES ('352', '17');
INSERT INTO `t_employee_role` VALUES ('326', '18');
INSERT INTO `t_employee_role` VALUES ('327', '19');

-- ----------------------------
-- Table structure for `t_logininfo`
-- ----------------------------
DROP TABLE IF EXISTS `t_logininfo`;
CREATE TABLE `t_logininfo` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `username` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `salt` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `type` int(11) DEFAULT NULL COMMENT '类型 - 0管理员，1用户',
  `disable` bit(1) DEFAULT NULL COMMENT '启用状态：true可用，false禁用',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=359 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_logininfo
-- ----------------------------
INSERT INTO `t_logininfo` VALUES ('343', '张三', '18708146266', '1104829966@qq.com', 'SQcFEMjSKiMZ1F9WTgTduiy6Ah7PIhun', '8523779e335d2935478f48e81ef64bb2', '1', '');
INSERT INTO `t_logininfo` VALUES ('344', '李四', '18708146277', '1104829977@qq.com', 'SQcFEMjSKiMZ1F9WTgTduiy6Ah7PIhun', '8523779e335d2935478f48e81ef64bb2', '1', '');
INSERT INTO `t_logininfo` VALUES ('345', '王五', '18708146288', '1104829988@qq.com', 'VuMGbbIwKbsBm2dfSMcJHn5pMwy2QF76', '32463ca83fedbac8b058c204e68f19d7', '1', '');
INSERT INTO `t_logininfo` VALUES ('346', 'rose', '18708146299', '1104829999@qq.com', 'b46dd6b0-7f99-4e83-908a-4782b81c0d01', 'b8fab35b5a97f6d99c7fa93bd8c5c712', '1', '');
INSERT INTO `t_logininfo` VALUES ('347', '东邪', '18708146211', 'dx@qq.com', 'RaVhRTiPfy2i1uZq7rMHEXsZYAWzu3VA', 'fac938f68a80b192d29716aa341eee19', '0', '');
INSERT INTO `t_logininfo` VALUES ('348', '西毒', '18708146222', 'xd@qq.com', 'RaVhRTiPfy2i1uZq7rMHEXsZYAWzu3VA', 'fac938f68a80b192d29716aa341eee19', '0', '');
INSERT INTO `t_logininfo` VALUES ('349', '南帝', '18708146233', 'nd@qq.com', 'RaVhRTiPfy2i1uZq7rMHEXsZYAWzu3VA', 'fac938f68a80b192d29716aa341eee19', '0', '');
INSERT INTO `t_logininfo` VALUES ('350', '北丐', '13658081244', 'bg@qq..com', 'RaVhRTiPfy2i1uZq7rMHEXsZYAWzu3VA', 'fac938f68a80b192d29716aa341eee19', '0', '');
INSERT INTO `t_logininfo` VALUES ('356', 'tom', '18708146255', 'tom@qq.com', 'RwDBZolEP0c2fUimoAcf4E8KJ2wtWRtl', '024f60668ac075fc99f3ef0f10e06cc1', '0', '');
INSERT INTO `t_logininfo` VALUES ('357', '11', '11', '11', 'MqI9mKuJfxlr5X09CnDxteTF9Khdfihc', '9943ed0879359491e1f51d68f429fbbb', '0', '');
INSERT INTO `t_logininfo` VALUES ('358', '22', '22', '22', 'SDXvmUQWeVBT5QJPFLzedwTQ7tcaLBYi', 'b6351352f78ef8356948844ee9371d86', '0', '');

-- ----------------------------
-- Table structure for `t_menu`
-- ----------------------------
DROP TABLE IF EXISTS `t_menu`;
CREATE TABLE `t_menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `component` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `index` int(11) DEFAULT NULL,
  `parent_id` bigint(20) DEFAULT NULL,
  `intro` varchar(255) DEFAULT NULL,
  `state` bit(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK24897F76799044` (`parent_id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_menu
-- ----------------------------
INSERT INTO `t_menu` VALUES ('22', '组织机构管理', null, null, null, '1', null, null, '');
INSERT INTO `t_menu` VALUES ('23', '部门管理', 'org/Department', '/department', null, '1', '22', null, '');
INSERT INTO `t_menu` VALUES ('24', '员工管理', 'org/Employee', '/employee', null, '2', '22', null, '');
INSERT INTO `t_menu` VALUES ('25', '店鋪管理', 'org/Shop', '/shop', null, '3', '22', null, '');
INSERT INTO `t_menu` VALUES ('26', '寻主消息', null, null, null, '2', null, null, '');
INSERT INTO `t_menu` VALUES ('27', '待审核', 'searchMsg/SearchMasterMsgToAudit', '/toAudit', null, '1', '26', null, '');
INSERT INTO `t_menu` VALUES ('28', '待处理', 'searchMsg/SearchMasterMsgTohandle', '/tohandle', null, '2', '26', null, '');
INSERT INTO `t_menu` VALUES ('29', '寻主池', 'searchMsg/SearchMasterMsgPool', '/pool', null, '3', '26', null, '');
INSERT INTO `t_menu` VALUES ('30', '已完成', 'searchMsg/SearchMasterMsgFinish', '/finish', null, '4', '26', null, '');
INSERT INTO `t_menu` VALUES ('31', '宠物管理', null, null, null, '3', null, null, '');
INSERT INTO `t_menu` VALUES ('32', '宠物类型', 'pet/Pet', '/petType', null, '1', '31', null, '');
INSERT INTO `t_menu` VALUES ('33', '宠物管理', 'pet/Pet', '/pet', null, '2', '31', null, '');
INSERT INTO `t_menu` VALUES ('34', '宠物上架审核日志', 'pet/Pet', '/petOnsaleAuditLog', null, '3', '31', null, '');
INSERT INTO `t_menu` VALUES ('35', '订单管理', null, null, null, '4', null, null, '');
INSERT INTO `t_menu` VALUES ('36', '收购订单', 'order/AcquisitionOrder', '/acquisitionOrder', null, '1', '35', null, '');
INSERT INTO `t_menu` VALUES ('37', '领养订单', 'order/AdoptOrder', '/adoptOrder', null, '2', '35', null, '');
INSERT INTO `t_menu` VALUES ('38', '服务订单', 'order/AdoptOrder', '/productOrder', null, '3', '35', null, '');
INSERT INTO `t_menu` VALUES ('39', '商品订单', 'order/AdoptOrder', '/goodsOrder', null, '4', '35', null, '');
INSERT INTO `t_menu` VALUES ('40', '充值订单', 'order/AdoptOrder', '/rechargeOrder', null, '5', '35', null, '');
INSERT INTO `t_menu` VALUES ('41', '系统管理', null, null, null, '5', null, null, '');
INSERT INTO `t_menu` VALUES ('42', '菜单管理', 'system/Menu', '/menu', null, '1', '41', null, '');
INSERT INTO `t_menu` VALUES ('43', '权限管理', 'system/Permission', '/permission', '', '2', '41', null, '');
INSERT INTO `t_menu` VALUES ('44', '角色管理', 'system/Role', '/role', null, '3', '41', null, '');

-- ----------------------------
-- Table structure for `t_order_address`
-- ----------------------------
DROP TABLE IF EXISTS `t_order_address`;
CREATE TABLE `t_order_address` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `createTime` datetime DEFAULT NULL,
  `updateTime` datetime DEFAULT NULL,
  `order_id` bigint(20) DEFAULT NULL COMMENT '订单id',
  `orderSn` varchar(255) DEFAULT NULL COMMENT '订单唯一标识',
  `contacts` varchar(200) DEFAULT NULL COMMENT '收货人',
  `areaCode` varchar(200) NOT NULL COMMENT '区域',
  `address` varchar(200) DEFAULT NULL COMMENT '详细地址',
  `fullAddress` varchar(200) DEFAULT NULL COMMENT '全地址',
  `phone` char(11) NOT NULL COMMENT '手机号码',
  `phoneBack` varchar(11) DEFAULT NULL COMMENT '备用手机号',
  `tel` varchar(11) DEFAULT NULL COMMENT '固定电话',
  `postCode` varchar(6) DEFAULT NULL COMMENT '邮编',
  `email` varchar(30) DEFAULT NULL COMMENT '电子邮件',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8 COMMENT='订单地址';

-- ----------------------------
-- Records of t_order_address
-- ----------------------------
INSERT INTO `t_order_address` VALUES ('50', '2020-06-12 15:05:31', null, '38', '0802133135', '艾迪 ', '湖北省 武汉市 洪山区', '雄楚大道666号(中南财经政法大学)', '成都市高新区府城大道西段399号天府新谷1号楼6F', '15888888888', '15888888888', null, '637500', 'yhptest@itsource.cn');
INSERT INTO `t_order_address` VALUES ('51', '2020-06-12 15:05:31', null, '39', '0802127655', '艾迪 ', '湖北省 武汉市 洪山区', '雄楚大道666号(中南财经政法大学)', '成都市高新区府城大道西段399号天府新谷1号楼6F', '15888888888', '15888888888', null, '637500', 'yhptest@itsource.cn');

-- ----------------------------
-- Table structure for `t_order_adopt`
-- ----------------------------
DROP TABLE IF EXISTS `t_order_adopt`;
CREATE TABLE `t_order_adopt` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `digest` varchar(255) DEFAULT NULL COMMENT '摘要',
  `state` int(11) DEFAULT NULL COMMENT '待支付 待确认 完成 取消',
  `price` decimal(10,0) DEFAULT NULL,
  `orderSn` varchar(255) DEFAULT NULL,
  `paySn` varchar(255) DEFAULT NULL,
  `lastPayTime` datetime DEFAULT NULL,
  `lastConfirmTime` datetime DEFAULT NULL,
  `pet_id` bigint(20) DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `shop_id` bigint(20) DEFAULT NULL,
  `service_method` int(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_order_adopt
-- ----------------------------
INSERT INTO `t_order_adopt` VALUES ('38', '对宠物10号的领养订单！', '-1', '1', '0802133135', '210802021614935', '2021-08-02 14:18:22', null, '179', '41', '39', '0');
INSERT INTO `t_order_adopt` VALUES ('39', '对宠物10号的领养订单！', '1', '1', '0802127655', '210802022014684', '2021-08-02 14:22:20', null, '179', '41', '39', '0');

-- ----------------------------
-- Table structure for `t_order_goods`
-- ----------------------------
DROP TABLE IF EXISTS `t_order_goods`;
CREATE TABLE `t_order_goods` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `digest` varchar(255) DEFAULT NULL COMMENT '摘要',
  `state` int(11) DEFAULT NULL COMMENT '待支付 已完成',
  `price` decimal(10,0) DEFAULT NULL,
  `orderSn` varchar(255) DEFAULT NULL,
  `paySn` varchar(255) DEFAULT NULL,
  `lastPayTime` datetime DEFAULT NULL,
  `lastConfirmTime` datetime DEFAULT NULL,
  `goods_id` bigint(20) DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `shop_id` bigint(20) DEFAULT NULL,
  `address_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_order_goods
-- ----------------------------
INSERT INTO `t_order_goods` VALUES ('18', '基础版洗澡', '0', '1', '20201589006361776', null, null, null, '8', '25', null, null);
INSERT INTO `t_order_goods` VALUES ('19', '基础版洗澡', '0', '1', '20201589006565438', null, null, null, '8', '24', null, null);
INSERT INTO `t_order_goods` VALUES ('20', '基础版洗澡', '0', '20', '20201589008910966', null, null, null, '8', '0', null, null);
INSERT INTO `t_order_goods` VALUES ('24', '基础版洗澡', '0', '30', '20201589251196292', null, null, null, '8', '23', null, null);
INSERT INTO `t_order_goods` VALUES ('25', '基础版洗澡', '2', '30', '20201589251468624', null, null, null, '8', '24', null, null);
INSERT INTO `t_order_goods` VALUES ('26', '基础版洗澡', '2', '30', '20201589255035118', null, null, null, '8', '24', null, null);
INSERT INTO `t_order_goods` VALUES ('27', '高级洗澡', '2', '1000', '20201589255052276', null, null, null, '12', '25', null, null);

-- ----------------------------
-- Table structure for `t_order_goods_detail`
-- ----------------------------
DROP TABLE IF EXISTS `t_order_goods_detail`;
CREATE TABLE `t_order_goods_detail` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `digest` varchar(255) DEFAULT NULL COMMENT '摘要',
  `state` int(11) DEFAULT NULL COMMENT '待支付 已完成',
  `price` decimal(10,0) DEFAULT NULL,
  `orderSn` varchar(255) DEFAULT NULL,
  `paySn` varchar(255) DEFAULT NULL,
  `lastPayTime` datetime DEFAULT NULL,
  `lastConfirmTime` datetime DEFAULT NULL,
  `order_id` bigint(20) DEFAULT NULL,
  `goods_id` bigint(20) DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_order_goods_detail
-- ----------------------------
INSERT INTO `t_order_goods_detail` VALUES ('18', '基础版洗澡', '0', '1', '20201589006361776', null, null, null, null, '8', '25');
INSERT INTO `t_order_goods_detail` VALUES ('19', '基础版洗澡', '0', '1', '20201589006565438', null, null, null, null, '8', '24');
INSERT INTO `t_order_goods_detail` VALUES ('20', '基础版洗澡', '0', '20', '20201589008910966', null, null, null, null, '8', '0');
INSERT INTO `t_order_goods_detail` VALUES ('24', '基础版洗澡', '0', '30', '20201589251196292', null, null, null, null, '8', '23');
INSERT INTO `t_order_goods_detail` VALUES ('25', '基础版洗澡', '2', '30', '20201589251468624', null, null, null, null, '8', '24');
INSERT INTO `t_order_goods_detail` VALUES ('26', '基础版洗澡', '2', '30', '20201589255035118', null, null, null, null, '8', '24');
INSERT INTO `t_order_goods_detail` VALUES ('27', '高级洗澡', '2', '1000', '20201589255052276', null, null, null, null, '12', '25');

-- ----------------------------
-- Table structure for `t_order_pet_acquisition`
-- ----------------------------
DROP TABLE IF EXISTS `t_order_pet_acquisition`;
CREATE TABLE `t_order_pet_acquisition` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `orderSn` varchar(255) DEFAULT NULL COMMENT '订单唯一编号',
  `digest` varchar(255) DEFAULT NULL COMMENT '摘要',
  `lastcomfirmtime` datetime DEFAULT NULL,
  `state` int(11) DEFAULT NULL COMMENT '待处理 完成 取消',
  `price` decimal(10,0) DEFAULT NULL,
  `paytype` int(11) DEFAULT '0' COMMENT '0垫付 1余额 2银行转账',
  `pet_id` bigint(20) DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `shop_id` bigint(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL COMMENT '收购宠物的地址',
  `emp_id` bigint(20) DEFAULT NULL COMMENT '店员id',
  `search_master_msg_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_order_pet_acquisition
-- ----------------------------
INSERT INTO `t_order_pet_acquisition` VALUES ('35', '0799101953', '波斯猫1号的收购订单', '2021-08-01 10:25:12', '-1', '100', '1', '272', '41', '39', '成都市武侯区天府新谷-8号楼', '333', '321');
INSERT INTO `t_order_pet_acquisition` VALUES ('36', '0809114215', '波斯猫2号的收购订单', '2021-08-05 09:21:06', '1', '100', '1', '273', '41', '39', '甘肃省天水市天水市', '333', '322');

-- ----------------------------
-- Table structure for `t_order_product`
-- ----------------------------
DROP TABLE IF EXISTS `t_order_product`;
CREATE TABLE `t_order_product` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `digest` varchar(255) DEFAULT NULL COMMENT '摘要',
  `state` int(11) DEFAULT NULL COMMENT '待支付0  完成1 取消-1',
  `price` decimal(10,0) DEFAULT NULL,
  `orderSn` varchar(255) DEFAULT NULL,
  `paySn` varchar(255) DEFAULT NULL,
  `lastPayTime` datetime DEFAULT NULL,
  `num` int(11) DEFAULT NULL COMMENT '购买次数',
  `product_id` bigint(20) DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `shop_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_order_product
-- ----------------------------
INSERT INTO `t_order_product` VALUES ('70', '[服务订单]购买1次精品洗澡折扣套餐服务！', '1', '99', '9042496634', null, '2020-09-18 17:17:46', null, '66', '39', '27');
INSERT INTO `t_order_product` VALUES ('71', '[服务订单]购买1次基础版洗澡服务！', '1', '30', '9047509741', '200920033110839', '2020-09-20 16:01:52', null, '8', '39', '27');
INSERT INTO `t_order_product` VALUES ('72', '[服务订单]购买1次基础版洗澡服务！', '-1', '30', '9047507727', '200920033915963', '2020-09-20 15:42:36', null, '8', '39', '27');

-- ----------------------------
-- Table structure for `t_order_product_detail`
-- ----------------------------
DROP TABLE IF EXISTS `t_order_product_detail`;
CREATE TABLE `t_order_product_detail` (
  `id` bigint(2) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL COMMENT '服务名称',
  `resources` varchar(255) DEFAULT NULL COMMENT '存放fastdfs地址，多个资源使用，分割',
  `saleprice` decimal(19,2) DEFAULT NULL,
  `offsaletime` datetime DEFAULT NULL,
  `onsaletime` datetime DEFAULT NULL,
  `state` bigint(2) DEFAULT NULL COMMENT '状态：0下架 1上架',
  `costprice` varchar(255) DEFAULT NULL,
  `createtime` datetime DEFAULT NULL,
  `salecount` bigint(20) DEFAULT NULL,
  `product_id` bigint(20) DEFAULT NULL,
  `order_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=207 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_order_product_detail
-- ----------------------------
INSERT INTO `t_order_product_detail` VALUES ('204', '精品洗澡折扣套餐', '/group1/M00/00/0C/rBEABV9bOveACZIYAABxhrXPkn0151.jpg,/group1/M00/00/0C/rBEABV9bOv2AIU4kAAD2Tqb_qxw712.jpg,/group1/M00/00/0C/rBEABV9bOwKAKXUHAAEBcx0BWYs849.jpg', '99.00', '2020-09-11 00:00:00', '2020-09-11 00:00:00', '1', '199', '2020-05-18 00:00:00', '10', '66', '70');
INSERT INTO `t_order_product_detail` VALUES ('205', '基础版洗澡', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '30.00', '2020-09-11 00:00:00', '2020-09-11 00:00:00', '1', '50', '2020-05-05 00:00:00', '10', '8', '71');
INSERT INTO `t_order_product_detail` VALUES ('206', '基础版洗澡', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '30.00', '2020-09-11 00:00:00', '2020-09-11 00:00:00', '1', '50', '2020-05-05 00:00:00', '10', '8', '72');

-- ----------------------------
-- Table structure for `t_order_recharge`
-- ----------------------------
DROP TABLE IF EXISTS `t_order_recharge`;
CREATE TABLE `t_order_recharge` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `digest` varchar(255) DEFAULT NULL COMMENT '摘要',
  `state` int(11) DEFAULT NULL COMMENT '待支付 已完成 取消',
  `money` decimal(10,0) DEFAULT NULL,
  `orderSn` varchar(255) DEFAULT NULL,
  `paySn` varchar(255) DEFAULT NULL,
  `lastPayTime` datetime DEFAULT NULL,
  `lastConfirmTime` datetime DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_order_recharge
-- ----------------------------
INSERT INTO `t_order_recharge` VALUES ('18', '基础版洗澡', '0', '1', '20201589006361776', null, null, null, '25');
INSERT INTO `t_order_recharge` VALUES ('19', '基础版洗澡', '0', '1', '20201589006565438', null, null, null, '24');
INSERT INTO `t_order_recharge` VALUES ('20', '基础版洗澡', '0', '20', '20201589008910966', null, null, null, '0');
INSERT INTO `t_order_recharge` VALUES ('24', '基础版洗澡', '0', '30', '20201589251196292', null, null, null, '23');
INSERT INTO `t_order_recharge` VALUES ('25', '基础版洗澡', '2', '30', '20201589251468624', null, null, null, '24');
INSERT INTO `t_order_recharge` VALUES ('26', '基础版洗澡', '2', '30', '20201589255035118', null, null, null, '24');
INSERT INTO `t_order_recharge` VALUES ('27', '高级洗澡', '2', '1000', '20201589255052276', null, null, null, '25');

-- ----------------------------
-- Table structure for `t_pay_account`
-- ----------------------------
DROP TABLE IF EXISTS `t_pay_account`;
CREATE TABLE `t_pay_account` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `createTime` datetime DEFAULT NULL,
  `updateTime` datetime DEFAULT NULL,
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `useableBalance` int(11) NOT NULL DEFAULT '0' COMMENT '可用金额',
  `frozenBalance` int(11) NOT NULL DEFAULT '0' COMMENT '冻结金额',
  `creditBalance` int(11) NOT NULL DEFAULT '0' COMMENT '积分',
  `salt` varchar(255) DEFAULT NULL,
  `payPassword` varchar(32) NOT NULL COMMENT '支付密码 md5加密+加盐',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='用户账户';

-- ----------------------------
-- Records of t_pay_account
-- ----------------------------

-- ----------------------------
-- Table structure for `t_pay_account_flow`
-- ----------------------------
DROP TABLE IF EXISTS `t_pay_account_flow`;
CREATE TABLE `t_pay_account_flow` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `createTime` bigint(20) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `nickName` varchar(20) DEFAULT NULL COMMENT '用户姓名',
  `money` decimal(11,2) NOT NULL COMMENT '金额',
  `type` tinyint(4) NOT NULL COMMENT '支付方式',
  `businessType` varchar(4) NOT NULL COMMENT '业务类型',
  `businessName` varchar(20) NOT NULL COMMENT '业务名',
  `businessKey` bigint(20) NOT NULL COMMENT '关联业务键',
  `payChannel` tinyint(4) NOT NULL,
  `payChannelName` varchar(20) NOT NULL,
  `note` varchar(50) DEFAULT NULL COMMENT '备注',
  `digest` varchar(100) DEFAULT NULL,
  `unionPaySeq` char(15) DEFAULT NULL COMMENT '统一支付单号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='用户支付流水';

-- ----------------------------
-- Records of t_pay_account_flow
-- ----------------------------

-- ----------------------------
-- Table structure for `t_pay_alipay_info`
-- ----------------------------
DROP TABLE IF EXISTS `t_pay_alipay_info`;
CREATE TABLE `t_pay_alipay_info` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `shop_id` bigint(20) DEFAULT NULL,
  `shopName` varchar(255) DEFAULT NULL,
  `appid` varchar(255) DEFAULT NULL COMMENT '应用id',
  `merchant_private_key` varchar(2500) DEFAULT NULL COMMENT '商家私钥',
  `alipay_public_key` varchar(2500) DEFAULT NULL COMMENT '支付宝公钥',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_pay_alipay_info
-- ----------------------------
INSERT INTO `t_pay_alipay_info` VALUES ('1', '39', 'dbl公司', '2016082100302609', 'MIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCmMXUrHlZX77S6MbWLt/pRnps4aHKjVj6YA8IKlqax5x+qjQeLAeXafzXGGB6oymRppiHhwxoLVP+uCTmSHKvaicE2z6ZgJrPVu+ltY476JkxkXHTO3X34X+uhGxY4nmsALbUefrYe4WSitM6x1g7dJjM+wQaT9v5tuEF2wrrxjRAijuSJQC8kisoXDobI3kJPrSvIKfCyVldKhdb9KXBGTrFx2r6uiTnnrglltBJkov4mxIqJ94r1e0xZoO+A0+jBsYICTGyMwD50EZ8YNtr9Tw5HPqQ1X5dudmmIYgmwwNPuTITJq3+Rq+S1O7KvkB2yMAZJ6yr7Q9w1SZJN7q0lAgMBAAECggEAfEz3fpWFLOY7PRva1jJ3hb5kCA+O1n21+UquQe8lpF/iflRW9PApc3+7v3rgy4v9CEvagZnEC/+57/g0WAUbwCtSGOW8YaPw04Zlc4yILq6galwAfYyKIE/V07yHpTdPfmWxVqqdGoGoHE2xXq9klKFyqJgEjHyrFXM/e0zwN6L6j4JYhAk00GX5I6KV6c7w9gXVl/IPTIlD0j/7BxBcT6PxgqX8ROy42+qVVUzS+vWQ9AHqpygq8Jr8/JD9nhWSCYwvTivF2eWeBH7qd2Jt43W81FLPq9bX2aEZaYfkZXeliRv+nL1rr50RveJ+kWPk+RxEjpNu2zX9KRXec5k/rQKBgQDyGUaLBBOUWlZM6FvLddDoajUUykA0460sVI/ylykiQ7Pt9y7WOdWQNpVEPDvN1S71xvXuUhYgUsFJTs5O00muTqBcI7q4KHEfyU9nuXepHdmoPA8xLVlZ5imnIZi6pWcVK2gfdCctIF2qtrIyOESGFoshwL6R1eJrvHhqvJIaLwKBgQCvvGkXLK7BKwzd8JYXyjVTpR8eR1R735RP0dtwGCpkb7R4BNMNbCWozPPEJOjaA346U392Wn397pjJjv+YDLTkSP3vOQEwFQ1vQ0bgsr0OrDCD5BcbQXCXZC9vD1jBVeYax+s5LCcxukHY0O/Kc3hJNy9E8SsQ01agX7t6RuSc6wKBgGVfdAxtzo0GLrDRcu6FDM7k+gkUj0IWO8MePZBE/3JbixIPuMr3OJfEY0hJOHl91MYRY5VBRgaO4GSD3Rtgma+lOLycMWk/de7rapZyMMrdtvAdBfd/l7RvDe3vwXYWIE3a+SSCjIz2yoHbMk6ZBQholCW0AZgrST33kyyOfVb9AoGAQ6B5wJVNWsC6Xt4qpFUIWHv+kaRZeqH7bQwRKf3ismvaQyV4In4vr9nPJPgfM2aMuN1Q+7avLX0YBtiku1qIciE0t050ipBPbzWwnN+rqW3R7a9kxPRV46yGJHL/cMchmcS9XG8FVjmbBVjCLmJpM6Os6Rb1v6/Ucjrk5pVJfKkCgYEA0m9uIYGulP6Sy8fnom+TAtmn1xvIhqxwAtwwLAPwZs2xmnlyI62WRxy5SQeGmxSBvnBokrVaSo7/Kvl3aOF9y9A07fX3m0SjKxDRPVbEYDNHGyoInk+B1hMTrnu28WbHiD/gQHMcNRVVDqiFiNFbCbeqSv7GpIyHrrcbQE5bN3g=', 'MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAyGZj7CFzHOkv0JIYADbGmHyNY4KoehGPmDF+YqosUcKr+AZ/VezF1fhKXQJ7pkVDb3T7ZbDGf6iLxoNAft/FLlmpKxyt5uq1kqzQ4PSAdk4ogqKYtawJQx3lfv1Gz+/0OFTbOHyLm/MieXF7I2MvkWUAq7cECDmpcDLHB9x71BaLyQ8hbPqiq95d7EIWFBdKC9bsWC5k8HXd4kafrlfMhSeMwo9Oe/QQIjauBBMRUPMGwsVG0+HtLG2h1+GzU6gItmQDaoXcIkY0z3+3BXilPnx9AWVAujNNU4Xi8aNNHmR/LeedCmXTwEEBKe0dzzqd4NbeG+bl8TTMiyapJDtHLwIDAQAB');

-- ----------------------------
-- Table structure for `t_pay_bank_info`
-- ----------------------------
DROP TABLE IF EXISTS `t_pay_bank_info`;
CREATE TABLE `t_pay_bank_info` (
  `merchant_private_key` varchar(2500) DEFAULT NULL,
  `appid` varchar(255) DEFAULT NULL,
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `alipay_public_key` varchar(2500) DEFAULT NULL,
  `shop_id` bigint(20) DEFAULT NULL,
  `shopName` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_pay_bank_info
-- ----------------------------
INSERT INTO `t_pay_bank_info` VALUES ('MIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQC2n7vVzFsIzAhS1hFM6f3UlQOAvkdKYfQgi1nNi73GWFHo6cWq+woivrZ30JPbwIRdhuo/oCHS4Ip6hFMpDoLaVX0dq1mYR7UNcQQz2nGFH4KTTmOMOaTv1Jmw1xh+p1cUesTLm266kQp+YApykhmrhl6cUV/ghEN160qN+Qx+KLPuuRDGIqfIPi7zo784ARp4LswujW/XV7w1OOu+1M7Mx5DbVdmTXlCrxjSjg4vjyK8xHxA3nqjJgeuc+nrIhmkWCSNcmCfee/fqDcNOOa3gv2gBy+Bh9Xa7Uew8z/5j502Wx9vVLgykANgid+H8bgZExs1qEtZRiANKLQi1ur91AgMBAAECggEAC/zkSZ6Gg0dRbI6cyB28Cc5WUocrCtjvO4uqM3Hu3SxDBDUEQrsD6U/3jlnkutIiXjlS+yY50ivnKy+wfct0D3z5H4917CcY3W8DxZubRA/TdHP62OOXzh54kEEuXHIDp1Z/wJXNaPXIaI9JYEfy422InF5DGuvTudPeKv+kMEvDMpInPsOb+4CIxCDsYm3rbjJb7V7no97+zkAPD492SMbIRWG10AukgGxUqwKRQAyaLwwuiWUxGhApzd7RLCn8dFlj1SqeKgtfmN0CGWUKGCFSEOuUoVrFlnyboy4+o4cNl5mJmsmR59SxtN+pkH2FyNDPGuuuaY5MdZXdhUwpgQKBgQDs5BoDBLuh92jvWcYdww8A6fW822t+SKr/MtUmIka3q6n4Ol3gR1kMbhB7wlOZGY90IliJEgoZRwLVS0uzZWkiDdYcqThIU5I+LJpZ4Beu2r6JkzTlQEeUzD8I1oqPZupHLK3A0a3fX3TH6o/s2kgNqWDVFdbxW6fdCyyZTvQiZQKBgQDFWv6iHKK5OS2KimmPpKcClC+mfTbUeL0Axf972GNfmE35BUyFoSX2hU6XPN+3mmN3ibIVCYJSYXRDx9O684dmyfbLR4VIl8tHeNzNI+tHq/G+C7W2pIL7NYTHFi55eZ1jzUry4vCarXttyhfk8DdzK/csHcwt9jC4pAaO3v/P0QKBgGKXnOvcsGr8mcPkTTxdzoTG2uu7NsXcYK7N7UBty5jt7VPOlvudNkaiGGIpwrlZlgbztH138JQMpfU33U3QyyzNLWvIUhBoF9mgnq0BQ1oW2G5RwhYX5rLbPvDiudBtONxekAJMQl1RUT1TNouRXaOx9wc4i7jwOLEa0XkNDzaxAoGAK82gira0X0wTkZZbC6jN8MKXOOq9yrbprExGAmTq2YLie4zziQ1Vcbvwz5yRQx0fSp7jScwMguBif9DQa8Q1n1jgUAoVySD322s2BsocJJJDW50ZveoRsFQWnmGL+yZFCqu8IODB6nLq3FloqEWw6P0vJTmP4fusoK63Teqs+KECgYBMx6wLaDzzC5wC7dpVjBpKh7AptoIf+F3lji+b720Hs9BuZmkYME7EUg2ImK+B42PBm84qIWvzf68Et0DA5wb8dn+SGPh+8pzIEcKH7DEEnKHCljpOJEEcCq3EMrsePzCtSZq1VtQv8pSWggpZA0a2qdkGKejdPD0EF87/pkWSog==', '2016102800775134', '1', 'MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAyGZj7CFzHOkv0JIYADbGmHyNY4KoehGPmDF+YqosUcKr+AZ/VezF1fhKXQJ7pkVDb3T7ZbDGf6iLxoNAft/FLlmpKxyt5uq1kqzQ4PSAdk4ogqKYtawJQx3lfv1Gz+/0OFTbOHyLm/MieXF7I2MvkWUAq7cECDmpcDLHB9x71BaLyQ8hbPqiq95d7EIWFBdKC9bsWC5k8HXd4kafrlfMhSeMwo9Oe/QQIjauBBMRUPMGwsVG0+HtLG2h1+GzU6gItmQDaoXcIkY0z3+3BXilPnx9AWVAujNNU4Xi8aNNHmR/LeedCmXTwEEBKe0dzzqd4NbeGMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAjvfo55mGqxaitkXSi2tO/eB6cyCf62hpg15g55GIdQ3kHf7RxLtbyppHF8VMMKGV8vQO9vEImEaHevIjNBcawv2wfUA/etXWSpwThozibrclTfAjR7vs0kuS0KeGHxTwLzIJvsTxUxr3NLV2WF0NmmShSUoTpwq1qrOKByhH8dA15StjNtLtsRIl+gfkqaciyXSfPAlOamL7+ba/WsHGXK+Dtq7e3HV6h8zMpGfqnXgOvxlDFxD0va4WCpOzsDs3f9Ejn9JUnP2vMZNyl1dsVYRiLwWo5p91yzmqWFEQdnaPxvMgbLrTgbWKw6xLN033R+nTXNtabAGJsR3WKMsm1QIDAQAB', '27', 'dbl公司');

-- ----------------------------
-- Table structure for `t_pay_bill`
-- ----------------------------
DROP TABLE IF EXISTS `t_pay_bill`;
CREATE TABLE `t_pay_bill` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `digest` varchar(100) DEFAULT NULL COMMENT '交易摘要',
  `money` decimal(11,2) NOT NULL COMMENT '金额',
  `state` tinyint(4) NOT NULL DEFAULT '0' COMMENT '支付状态 0待支付1 已支付-1 取消',
  `lastPayTime` datetime DEFAULT NULL,
  `payChannel` tinyint(4) NOT NULL COMMENT '支付方式 余额 三方支付（支付宝，微信，银联）',
  `createTime` datetime DEFAULT NULL,
  `updateTime` datetime DEFAULT NULL,
  `unionPaySn` char(15) DEFAULT NULL COMMENT '统一支付单号',
  `businessType` varchar(255) NOT NULL COMMENT '业务类型',
  `businessKey` bigint(20) NOT NULL COMMENT '关联业务键',
  `user_id` bigint(20) DEFAULT NULL,
  `nickName` varchar(255) DEFAULT '',
  `shopName` varchar(255) DEFAULT NULL,
  `shop_id` bigint(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8 COMMENT='支付单';

-- ----------------------------
-- Records of t_pay_bill
-- ----------------------------
INSERT INTO `t_pay_bill` VALUES ('38', '对宠物10号的领养订单！', '1.00', '-1', '2021-08-02 14:18:22', '1', '2021-08-02 14:16:22', null, '210802021614935', 'business_key_adopt_order', '38', '41', 'ad330dcb-7a8f-4a4f-bc95-17667fe99a58', null, '39');
INSERT INTO `t_pay_bill` VALUES ('39', '对宠物10号的领养订单！', '1.00', '1', '2021-08-02 14:22:20', '1', '2021-08-02 14:20:20', null, '210802022014684', 'business_key_adopt_order', '39', '41', 'ad330dcb-7a8f-4a4f-bc95-17667fe99a58', null, '39');

-- ----------------------------
-- Table structure for `t_pay_recharge_record`
-- ----------------------------
DROP TABLE IF EXISTS `t_pay_recharge_record`;
CREATE TABLE `t_pay_recharge_record` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_pay_recharge_record
-- ----------------------------

-- ----------------------------
-- Table structure for `t_pay_recharge_record_audit_log`
-- ----------------------------
DROP TABLE IF EXISTS `t_pay_recharge_record_audit_log`;
CREATE TABLE `t_pay_recharge_record_audit_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_pay_recharge_record_audit_log
-- ----------------------------

-- ----------------------------
-- Table structure for `t_pay_wechat_info`
-- ----------------------------
DROP TABLE IF EXISTS `t_pay_wechat_info`;
CREATE TABLE `t_pay_wechat_info` (
  `merchant_private_key` varchar(2500) DEFAULT NULL,
  `appid` varchar(255) DEFAULT NULL,
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `alipay_public_key` varchar(2500) DEFAULT NULL,
  `shop_id` bigint(20) DEFAULT NULL,
  `shopName` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_pay_wechat_info
-- ----------------------------
INSERT INTO `t_pay_wechat_info` VALUES ('MIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQC2n7vVzFsIzAhS1hFM6f3UlQOAvkdKYfQgi1nNi73GWFHo6cWq+woivrZ30JPbwIRdhuo/oCHS4Ip6hFMpDoLaVX0dq1mYR7UNcQQz2nGFH4KTTmOMOaTv1Jmw1xh+p1cUesTLm266kQp+YApykhmrhl6cUV/ghEN160qN+Qx+KLPuuRDGIqfIPi7zo784ARp4LswujW/XV7w1OOu+1M7Mx5DbVdmTXlCrxjSjg4vjyK8xHxA3nqjJgeuc+nrIhmkWCSNcmCfee/fqDcNOOa3gv2gBy+Bh9Xa7Uew8z/5j502Wx9vVLgykANgid+H8bgZExs1qEtZRiANKLQi1ur91AgMBAAECggEAC/zkSZ6Gg0dRbI6cyB28Cc5WUocrCtjvO4uqM3Hu3SxDBDUEQrsD6U/3jlnkutIiXjlS+yY50ivnKy+wfct0D3z5H4917CcY3W8DxZubRA/TdHP62OOXzh54kEEuXHIDp1Z/wJXNaPXIaI9JYEfy422InF5DGuvTudPeKv+kMEvDMpInPsOb+4CIxCDsYm3rbjJb7V7no97+zkAPD492SMbIRWG10AukgGxUqwKRQAyaLwwuiWUxGhApzd7RLCn8dFlj1SqeKgtfmN0CGWUKGCFSEOuUoVrFlnyboy4+o4cNl5mJmsmR59SxtN+pkH2FyNDPGuuuaY5MdZXdhUwpgQKBgQDs5BoDBLuh92jvWcYdww8A6fW822t+SKr/MtUmIka3q6n4Ol3gR1kMbhB7wlOZGY90IliJEgoZRwLVS0uzZWkiDdYcqThIU5I+LJpZ4Beu2r6JkzTlQEeUzD8I1oqPZupHLK3A0a3fX3TH6o/s2kgNqWDVFdbxW6fdCyyZTvQiZQKBgQDFWv6iHKK5OS2KimmPpKcClC+mfTbUeL0Axf972GNfmE35BUyFoSX2hU6XPN+3mmN3ibIVCYJSYXRDx9O684dmyfbLR4VIl8tHeNzNI+tHq/G+C7W2pIL7NYTHFi55eZ1jzUry4vCarXttyhfk8DdzK/csHcwt9jC4pAaO3v/P0QKBgGKXnOvcsGr8mcPkTTxdzoTG2uu7NsXcYK7N7UBty5jt7VPOlvudNkaiGGIpwrlZlgbztH138JQMpfU33U3QyyzNLWvIUhBoF9mgnq0BQ1oW2G5RwhYX5rLbPvDiudBtONxekAJMQl1RUT1TNouRXaOx9wc4i7jwOLEa0XkNDzaxAoGAK82gira0X0wTkZZbC6jN8MKXOOq9yrbprExGAmTq2YLie4zziQ1Vcbvwz5yRQx0fSp7jScwMguBif9DQa8Q1n1jgUAoVySD322s2BsocJJJDW50ZveoRsFQWnmGL+yZFCqu8IODB6nLq3FloqEWw6P0vJTmP4fusoK63Teqs+KECgYBMx6wLaDzzC5wC7dpVjBpKh7AptoIf+F3lji+b720Hs9BuZmkYME7EUg2ImK+B42PBm84qIWvzf68Et0DA5wb8dn+SGPh+8pzIEcKH7DEEnKHCljpOJEEcCq3EMrsePzCtSZq1VtQv8pSWggpZA0a2qdkGKejdPD0EF87/pkWSog==', '2016102800775134', '1', 'MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAyGZj7CFzHOkv0JIYADbGmHyNY4KoehGPmDF+YqosUcKr+AZ/VezF1fhKXQJ7pkVDb3T7ZbDGf6iLxoNAft/FLlmpKxyt5uq1kqzQ4PSAdk4ogqKYtawJQx3lfv1Gz+/0OFTbOHyLm/MieXF7I2MvkWUAq7cECDmpcDLHB9x71BaLyQ8hbPqiq95d7EIWFBdKC9bsWC5k8HXd4kafrlfMhSeMwo9Oe/QQIjauBBMRUPMGwsVG0+HtLG2h1+GzU6gItmQDaoXcIkY0z3+3BXilPnx9AWVAujNNU4Xi8aNNHmR/LeedCmXTwEEBKe0dzzqd4NbeGMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAjvfo55mGqxaitkXSi2tO/eB6cyCf62hpg15g55GIdQ3kHf7RxLtbyppHF8VMMKGV8vQO9vEImEaHevIjNBcawv2wfUA/etXWSpwThozibrclTfAjR7vs0kuS0KeGHxTwLzIJvsTxUxr3NLV2WF0NmmShSUoTpwq1qrOKByhH8dA15StjNtLtsRIl+gfkqaciyXSfPAlOamL7+ba/WsHGXK+Dtq7e3HV6h8zMpGfqnXgOvxlDFxD0va4WCpOzsDs3f9Ejn9JUnP2vMZNyl1dsVYRiLwWo5p91yzmqWFEQdnaPxvMgbLrTgbWKw6xLN033R+nTXNtabAGJsR3WKMsm1QIDAQAB', '27', 'dbl公司');

-- ----------------------------
-- Table structure for `t_pay_withdrawal_record`
-- ----------------------------
DROP TABLE IF EXISTS `t_pay_withdrawal_record`;
CREATE TABLE `t_pay_withdrawal_record` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_pay_withdrawal_record
-- ----------------------------

-- ----------------------------
-- Table structure for `t_pay_withdrawal_record_audit_log`
-- ----------------------------
DROP TABLE IF EXISTS `t_pay_withdrawal_record_audit_log`;
CREATE TABLE `t_pay_withdrawal_record_audit_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_pay_withdrawal_record_audit_log
-- ----------------------------

-- ----------------------------
-- Table structure for `t_permission`
-- ----------------------------
DROP TABLE IF EXISTS `t_permission`;
CREATE TABLE `t_permission` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `descs` varchar(255) DEFAULT NULL,
  `sn` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=385 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_permission
-- ----------------------------
INSERT INTO `t_permission` VALUES ('366', '删除角色', '/role/{id}', null, 'role:delete');
INSERT INTO `t_permission` VALUES ('367', '保存角色', '/role', null, 'role:save');
INSERT INTO `t_permission` VALUES ('368', '列表角色', '/role', null, 'role:list');
INSERT INTO `t_permission` VALUES ('369', '删除数据字典明细', '/systemDictionaryItem/{id}', null, 'systemDictionaryItem:delete');
INSERT INTO `t_permission` VALUES ('370', '保存数据字典明细', '/systemDictionaryItem', null, 'systemDictionaryItem:save');
INSERT INTO `t_permission` VALUES ('371', '列表数据字典明细', '/systemDictionaryItem', null, 'systemDictionaryItem:list');
INSERT INTO `t_permission` VALUES ('372', '删除数据字典类型', '/systemDictionary/{id}', null, 'systemDictionary:delete');
INSERT INTO `t_permission` VALUES ('373', '保存数据字典类型', '/systemDictionary', null, 'systemDictionary:save');
INSERT INTO `t_permission` VALUES ('374', '列表数据字典类型', '/systemDictionary', null, 'systemDictionary:list');
INSERT INTO `t_permission` VALUES ('375', '获取权限', '/permission/{id}', null, 'permission:get');
INSERT INTO `t_permission` VALUES ('376', '删除权限', '/permission/{id}', null, 'permission:delete');
INSERT INTO `t_permission` VALUES ('377', '权限保存', '/permission', null, 'permission:save');
INSERT INTO `t_permission` VALUES ('378', '获取所有权限', '/permission', null, 'permission:getAll');
INSERT INTO `t_permission` VALUES ('379', '分页列表权限', '/permission', null, 'permission:list');
INSERT INTO `t_permission` VALUES ('381', '部门列表', '/department', null, 'department:list');
INSERT INTO `t_permission` VALUES ('382', '列表菜单', '/menu', null, 'menu:list');
INSERT INTO `t_permission` VALUES ('383', '删除菜单', '/menu/{id}', null, 'menu:delete');
INSERT INTO `t_permission` VALUES ('384', '保存菜单', '/menu', null, 'menu:save');

-- ----------------------------
-- Table structure for `t_pet`
-- ----------------------------
DROP TABLE IF EXISTS `t_pet`;
CREATE TABLE `t_pet` (
  `id` bigint(2) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `costprice` decimal(10,0) DEFAULT NULL,
  `saleprice` decimal(10,2) DEFAULT NULL,
  `type_id` bigint(20) DEFAULT NULL COMMENT '类型id',
  `resources` varchar(255) DEFAULT NULL,
  `state` int(11) DEFAULT NULL COMMENT '状态：0下架 1上架',
  `offsaletime` datetime DEFAULT NULL,
  `onsaletime` datetime DEFAULT NULL,
  `createtime` datetime DEFAULT NULL,
  `shop_id` bigint(20) DEFAULT NULL COMMENT '店铺Id 如果被领养店铺id为null',
  `user_id` bigint(20) DEFAULT NULL COMMENT '如果被领养为领养用户id',
  `search_master_msg_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_pet
-- ----------------------------
INSERT INTO `t_pet` VALUES ('1', '团团1号', '10', '20.00', '5', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 00:00:00', '2021-05-27 00:00:00', '35', null, null);
INSERT INTO `t_pet` VALUES ('2', '园园2号', '10', '20.00', '6', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '35', null, null);
INSERT INTO `t_pet` VALUES ('3', '豆豆1号', '10', '20.00', '7', '/group1/M00/00/0C/CgAIC2KrU4qAAy6HAAF5fdD2FCI828.jpg,/group1/M00/00/0C/CgAIC2KrU5WAaJgOAAEOPRGnl30862.jpg', '0', '2021-07-29 00:00:00', '2021-06-29 00:00:00', '2021-05-27 00:00:00', '35', '55', null);
INSERT INTO `t_pet` VALUES ('4', '奶茶1号', '10', '20.00', '8', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '36', null, null);
INSERT INTO `t_pet` VALUES ('5', '菲菲1号', '10', '20.00', '9', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '35', null, null);
INSERT INTO `t_pet` VALUES ('6', '小胖', '10', '20.00', '10', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '36', null, null);
INSERT INTO `t_pet` VALUES ('7', '大白1号', '10', '20.00', '11', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '0', '2021-07-29 10:19:44', '2021-06-29 09:22:55', '2021-05-27 16:22:45', '35', '60', null);
INSERT INTO `t_pet` VALUES ('8', '园园2号', '10', '20.00', '11', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '35', null, null);
INSERT INTO `t_pet` VALUES ('9', '团团2号', '10', '20.00', '10', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '36', null, null);
INSERT INTO `t_pet` VALUES ('10', '豆豆2号', '10', '20.00', '9', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '36', null, null);
INSERT INTO `t_pet` VALUES ('11', '大胖', '10', '20.00', '8', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '0', '2021-07-29 10:19:44', '2021-06-29 09:22:55', '2021-05-27 16:22:45', '35', '60', null);
INSERT INTO `t_pet` VALUES ('12', '奶茶2号', '10', '20.00', '7', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '27', null, null);
INSERT INTO `t_pet` VALUES ('13', '小七', '10', '20.00', '6', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '27', null, null);
INSERT INTO `t_pet` VALUES ('14', '园园3号', '10', '20.00', '5', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '0', '2021-07-29 10:19:44', '2021-06-29 09:22:55', '2021-05-27 16:22:45', '36', '57', null);
INSERT INTO `t_pet` VALUES ('15', '团团3号', '10', '20.00', '6', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '27', null, null);
INSERT INTO `t_pet` VALUES ('16', '豆豆3号', '10', '20.00', '7', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '27', null, null);
INSERT INTO `t_pet` VALUES ('17', '七七', '10', '20.00', '8', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '36', null, null);
INSERT INTO `t_pet` VALUES ('18', '菲菲2号', '10', '20.00', '9', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '27', null, null);
INSERT INTO `t_pet` VALUES ('19', '园园4号', '10', '20.00', '10', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '0', '2021-07-29 10:19:44', '2021-06-29 09:22:55', '2021-05-27 16:22:45', '27', '56', null);
INSERT INTO `t_pet` VALUES ('20', '团团4号', '10', '20.00', '11', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '36', null, null);
INSERT INTO `t_pet` VALUES ('21', '豆豆4号', '10', '20.00', '10', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '27', null, null);
INSERT INTO `t_pet` VALUES ('22', '花花', '10', '20.00', '9', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '0', '2021-07-29 10:19:44', '2021-06-29 09:22:55', '2021-05-27 16:22:45', '35', '60', null);
INSERT INTO `t_pet` VALUES ('23', '豆豆5号', '10', '20.00', '8', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '36', null, null);
INSERT INTO `t_pet` VALUES ('24', '园园1号', '10', '20.00', '7', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '35', null, null);
INSERT INTO `t_pet` VALUES ('25', '团团5号', '10', '20.00', '6', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '0', '2021-07-29 10:19:44', '2021-06-29 09:22:55', '2021-05-27 16:22:45', '35', '57', null);
INSERT INTO `t_pet` VALUES ('26', '毛豆1号', '10', '20.00', '14', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '36', null, null);
INSERT INTO `t_pet` VALUES ('27', '可乐1号', '10', '20.00', '15', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '35', null, null);
INSERT INTO `t_pet` VALUES ('28', '曲奇1号', '10', '20.00', '16', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '35', null, null);
INSERT INTO `t_pet` VALUES ('29', '嘟嘟1号', '10', '20.00', '17', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '0', '2021-07-29 10:19:44', '2021-06-29 09:22:55', '2021-05-27 16:22:45', '35', '56', null);
INSERT INTO `t_pet` VALUES ('30', '元宝1号', '10', '20.00', '18', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '36', null, null);
INSERT INTO `t_pet` VALUES ('31', '泡泡1号', '10', '20.00', '19', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 00:00:00', '2021-05-27 00:00:00', '35', null, null);
INSERT INTO `t_pet` VALUES ('32', '乖乖1号', '10', '20.00', '14', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '0', '2021-07-29 10:19:44', '2021-06-29 09:22:55', '2021-05-27 16:22:45', '35', '60', null);
INSERT INTO `t_pet` VALUES ('33', '旺财1号', '10', '20.00', '15', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', '2021-07-29 10:19:44', '2021-06-29 09:22:55', '2021-05-27 16:22:45', '27', '60', null);
INSERT INTO `t_pet` VALUES ('34', '鲁卡1号', '10', '20.00', '16', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '27', null, null);
INSERT INTO `t_pet` VALUES ('35', '多多1号', '10', '20.00', '17', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '36', null, null);
INSERT INTO `t_pet` VALUES ('36', '来福1号', '10', '20.00', '18', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '0', '2021-07-29 10:19:44', '2021-06-29 09:22:55', '2021-05-27 16:22:45', '27', '55', null);
INSERT INTO `t_pet` VALUES ('37', '小白1号', '10', '20.00', '19', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '27', null, null);
INSERT INTO `t_pet` VALUES ('38', '狗蛋', '10', '20.00', '14', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '36', null, null);
INSERT INTO `t_pet` VALUES ('39', '大壮', '10', '20.00', '15', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '27', null, null);
INSERT INTO `t_pet` VALUES ('40', '皮蛋', '10', '20.00', '16', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '0', '2021-07-29 10:19:44', '2021-06-29 09:22:55', '2021-05-27 16:22:45', '27', '57', null);
INSERT INTO `t_pet` VALUES ('41', '毛豆2号', '10', '20.00', '17', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '35', null, null);
INSERT INTO `t_pet` VALUES ('42', '可乐2号', '10', '20.00', '18', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '36', null, null);
INSERT INTO `t_pet` VALUES ('43', '曲奇2号', '10', '20.00', '19', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '0', '2021-07-29 10:19:44', '2021-06-29 09:22:55', '2021-05-27 16:22:45', '35', '56', null);
INSERT INTO `t_pet` VALUES ('44', '嘟嘟2号', '10', '20.00', '14', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '35', null, null);
INSERT INTO `t_pet` VALUES ('45', '元宝2号', '10', '20.00', '15', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '0', '2021-07-29 10:19:44', '2021-06-29 09:22:55', '2021-05-27 16:22:45', '36', '55', null);
INSERT INTO `t_pet` VALUES ('46', '泡泡2号', '10', '20.00', '16', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '35', null, null);
INSERT INTO `t_pet` VALUES ('47', '乖乖2号', '10', '20.00', '17', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '0', '2021-07-29 10:19:44', '2021-06-29 09:22:55', '2021-05-27 16:22:45', '27', '57', null);
INSERT INTO `t_pet` VALUES ('48', '旺财2号', '10', '20.00', '18', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '0', '2021-07-29 10:19:44', '2021-06-29 09:22:55', '2021-05-27 16:22:45', '36', '57', null);
INSERT INTO `t_pet` VALUES ('49', '鲁卡2号', '10', '20.00', '19', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '27', null, null);
INSERT INTO `t_pet` VALUES ('50', '多多2号', '10', '20.00', '14', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '27', null, null);
INSERT INTO `t_pet` VALUES ('51', '来福2号', '10', '20.00', '15', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '0', '2021-07-29 10:19:44', '2021-06-29 09:22:55', '2021-05-27 16:22:45', '36', '55', null);
INSERT INTO `t_pet` VALUES ('52', '小白2号', '10', '20.00', '16', '/group1/M00/00/02/CgAIC2KevEeAX2T4AAEUusLjqqk161.png', '1', null, '2021-06-29 09:22:55', '2021-05-27 16:22:45', '27', null, null);
INSERT INTO `t_pet` VALUES ('53', '哮天犬', '10', '20.00', '17', '/group1/M00/00/0C/CgAIC2KrUzGALjMYAAC6ud6Q2Qw332.jpg,/group1/M00/00/0C/CgAIC2KrVEeAGfmcAANWFOj__-8399.jpg', '1', null, '2021-06-29 00:00:00', '2021-05-27 00:00:00', '27', null, null);
INSERT INTO `t_pet` VALUES ('54', 'AK', '10', '20.00', '18', '/group1/M00/00/0C/CgAIC2KrUkSAFo7yAACabDprSz4179.jpg,/group1/M00/00/0C/CgAIC2KrUlOAIs67AAGEtFuvO70631.jpg,/group1/M00/00/0C/CgAIC2KrUx2AboFvAAF1RtkFjd8379.jpg', '0', '2022-06-07 00:00:00', '2022-06-07 00:00:00', '2021-05-27 00:00:00', '27', '56', null);
INSERT INTO `t_pet` VALUES ('55', '仔仔', '10', '20.00', '19', '/group1/M00/00/0C/CgAIC2KrUU-ARA8EAAH2I5Y672k716.jpg,/group1/M00/00/0C/CgAIC2KrUYaAaR-6AADnxcxs4eA746.jpg,/group1/M00/00/0C/CgAIC2KrUYqAbjaZAAMbwtByyoU105.jpg,/group1/M00/00/0C/CgAIC2KrUY-AQcYWAAF5fdD2FCI302.jpg', '0', '2022-06-07 00:00:00', '2022-06-07 00:00:00', '2021-05-27 00:00:00', '35', '57', '322');

-- ----------------------------
-- Table structure for `t_pet_detail`
-- ----------------------------
DROP TABLE IF EXISTS `t_pet_detail`;
CREATE TABLE `t_pet_detail` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `pet_id` bigint(20) DEFAULT NULL,
  `adoptNotice` text COMMENT '领养须知',
  `intro` text COMMENT '简介',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_pet_detail
-- ----------------------------
INSERT INTO `t_pet_detail` VALUES ('1', '1', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('2', '2', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('3', '3', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('4', '4', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('5', '5', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('6', '6', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('7', '7', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('8', '8', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('9', '9', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('10', '10', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('11', '11', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('12', '12', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('13', '13', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('14', '14', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('15', '15', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('16', '16', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('17', '17', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('18', '18', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('19', '19', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('20', '20', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('21', '21', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('22', '22', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('23', '23', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('24', '24', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('25', '25', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('26', '26', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('27', '27', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('28', '28', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('29', '29', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('30', '30', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('31', '31', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('32', '32', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('33', '33', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('34', '34', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('35', '35', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('36', '36', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('37', '37', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('38', '38', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('39', '39', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('40', '40', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('41', '41', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('42', '42', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('43', '43', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('44', '44', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('45', '45', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('46', '46', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('47', '47', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('48', '48', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('49', '49', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('50', '50', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('51', '51', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('52', '52', '<p>2<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevHyAZgPYAAG6d-I2Ns8013.jpg\"></p>', '<p>1<img src=\"http://123.207.27.208/group1/M00/00/02/CgAIC2KevF6ASpTtAAEUusLjqqk718.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('53', '53', '<p>2</p><p><img src=\"http://123.207.27.208/group1/M00/00/0C/CgAIC2KrVG6AUNu0AAAG2VuSoEM833.png\"></p>', '<p>1</p><p><img src=\"http://123.207.27.208/group1/M00/00/0C/CgAIC2KrVFuAJ8zhAAAHkfF4y8g063.png\"></p>');
INSERT INTO `t_pet_detail` VALUES ('54', '54', '<p>2</p><p><img src=\"http://123.207.27.208/group1/M00/00/0C/CgAIC2KrUmqAF-drAAgFDuhQH8Q571.gif\"></p>', '<p>1</p><p><img src=\"http://123.207.27.208/group1/M00/00/0C/CgAIC2KrUmKAHY36AAbMJ5YTJ1w118.gif\"></p>');
INSERT INTO `t_pet_detail` VALUES ('55', '55', '<p>2</p><p><img src=\"http://123.207.27.208/group1/M00/00/0C/CgAIC2KrUXiAe5bhAAeKAEYH148411.gif\"></p>', '<p>1</p><p><img src=\"http://123.207.27.208/group1/M00/00/0C/CgAIC2KrUWuAYYbbAAk1mWsbjb4196.gif\"></p>');

-- ----------------------------
-- Table structure for `t_pet_online_audit_log`
-- ----------------------------
DROP TABLE IF EXISTS `t_pet_online_audit_log`;
CREATE TABLE `t_pet_online_audit_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `pet_id` bigint(20) DEFAULT NULL COMMENT '消息id',
  `state` tinyint(10) DEFAULT NULL COMMENT '状态 0失败 1成功',
  `audit_id` bigint(20) DEFAULT NULL COMMENT '审核人 如果为null系统审核',
  `audit_time` datetime DEFAULT NULL COMMENT '审核时间',
  `note` text COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_pet_online_audit_log
-- ----------------------------
INSERT INTO `t_pet_online_audit_log` VALUES ('1', '1', '1', null, '2021-07-27 18:38:29', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('2', '2', '0', null, '2021-07-27 18:40:43', '审核失败！非法汉子！dbl');
INSERT INTO `t_pet_online_audit_log` VALUES ('3', '3', '0', null, '2021-07-27 18:45:14', '审核失败！非法汉子！dbl');
INSERT INTO `t_pet_online_audit_log` VALUES ('4', '4', '1', null, '2021-07-27 18:45:44', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('5', '5', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('6', '6', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('7', '7', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('8', '8', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('9', '9', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('10', '10', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('11', '11', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('12', '12', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('13', '13', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('14', '14', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('15', '15', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('16', '16', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('17', '17', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('18', '18', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('19', '19', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('20', '20', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('21', '21', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('22', '22', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('23', '23', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('24', '24', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('25', '25', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('26', '26', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('27', '27', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('28', '28', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('29', '29', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('30', '30', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('31', '31', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('32', '32', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('33', '33', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('34', '34', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('35', '35', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('36', '36', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('37', '37', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('38', '38', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('39', '39', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('40', '40', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('41', '41', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('42', '42', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('43', '43', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('44', '44', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('45', '45', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('46', '46', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('47', '47', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('48', '48', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('49', '49', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('50', '50', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('51', '51', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('52', '52', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('53', '53', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('54', '54', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('55', '55', '1', null, '2021-07-29 10:19:40', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('56', '2', '1', null, '2021-07-29 10:19:40', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('57', '3', '1', null, '2021-07-29 10:19:40', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('58', '55', '1', '324', '2022-06-07 13:21:00', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('59', '55', '1', '324', '2022-06-07 13:39:40', '审核成功！');
INSERT INTO `t_pet_online_audit_log` VALUES ('60', '54', '1', '324', '2022-06-07 13:39:42', '审核成功！');

-- ----------------------------
-- Table structure for `t_pet_type`
-- ----------------------------
DROP TABLE IF EXISTS `t_pet_type`;
CREATE TABLE `t_pet_type` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `description` text,
  `dirPath` varchar(50) DEFAULT NULL,
  `pid` bigint(20) DEFAULT NULL COMMENT '父类型id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_pet_type
-- ----------------------------
INSERT INTO `t_pet_type` VALUES ('1', '狗', '所有狗类型', '/1', null);
INSERT INTO `t_pet_type` VALUES ('2', '猫', '所有猫类型', '/2', null);
INSERT INTO `t_pet_type` VALUES ('3', '宠物猫', '宠物', '/2/3', '2');
INSERT INTO `t_pet_type` VALUES ('4', '中国田园猫', '家猫，捉老鼠', '/2/4', '2');
INSERT INTO `t_pet_type` VALUES ('5', '波斯猫', '宠物', '/2/3/5', '3');
INSERT INTO `t_pet_type` VALUES ('6', '银渐层', '宠物', '/2/3/6', '3');
INSERT INTO `t_pet_type` VALUES ('7', '蓝猫', '宠物', '/2/3/7', '3');
INSERT INTO `t_pet_type` VALUES ('8', '英短', '宠物', '/2/3/8', '3');
INSERT INTO `t_pet_type` VALUES ('9', '布偶猫', '宠物', '/2/3/9', '3');
INSERT INTO `t_pet_type` VALUES ('10', '狸花猫', '家猫，捉老鼠', '/2/4/10', '4');
INSERT INTO `t_pet_type` VALUES ('11', '橘猫', '家猫，捉老鼠', '/2/4/11', '4');
INSERT INTO `t_pet_type` VALUES ('12', '宠物狗', '宠物', '/1/12', '1');
INSERT INTO `t_pet_type` VALUES ('13', '中华田园犬', '可以看门，忠诚', '/1/13', '1');
INSERT INTO `t_pet_type` VALUES ('14', '柯基', '宠物', '/1/12/14', '12');
INSERT INTO `t_pet_type` VALUES ('15', '泰迪', '宠物', '/1/12/15', '12');
INSERT INTO `t_pet_type` VALUES ('16', '秋田犬', '可以看门，忠诚', '/1/13/16', '13');
INSERT INTO `t_pet_type` VALUES ('17', '牧羊犬', '边境放羊', '/1/13/17', '13');
INSERT INTO `t_pet_type` VALUES ('18', '雪拉瑞', '宠物', '/1/12/18', '12');
INSERT INTO `t_pet_type` VALUES ('19', '金毛', '宠物', '/1/12/19', '12');
INSERT INTO `t_pet_type` VALUES ('20', '鸟', '需要一个笼子', '/20', null);
INSERT INTO `t_pet_type` VALUES ('21', '鱼', '水缸中养', '/21', null);

-- ----------------------------
-- Table structure for `t_product`
-- ----------------------------
DROP TABLE IF EXISTS `t_product`;
CREATE TABLE `t_product` (
  `id` bigint(2) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL COMMENT '服务名称',
  `costprice` decimal(10,0) DEFAULT NULL COMMENT '成本价',
  `saleprice` decimal(10,2) DEFAULT NULL COMMENT '售价',
  `resources` varchar(255) DEFAULT NULL COMMENT '存放fastdfs地址，多个资源使用，分割',
  `salecount` bigint(20) DEFAULT NULL COMMENT '销售数量',
  `state` bigint(2) DEFAULT NULL COMMENT '状态：0下架 1上架',
  `offsaletime` datetime DEFAULT NULL COMMENT '下架时间',
  `onsaletime` datetime DEFAULT NULL COMMENT '上架时间',
  `createtime` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=169 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_product
-- ----------------------------
INSERT INTO `t_product` VALUES ('8', '基础版洗澡', '50', '30.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-09-11 00:00:00', '2020-09-11 00:00:00', '2020-05-05 00:00:00');
INSERT INTO `t_product` VALUES ('16', '高级洗澡0', '1000', '1000.00', '', '10', '1', '2020-09-11 00:00:00', '2020-09-11 10:44:28', '2020-05-08 00:00:00');
INSERT INTO `t_product` VALUES ('66', '精品洗澡折扣套餐', '199', '99.00', '/group1/M00/00/0C/rBEABV9bOveACZIYAABxhrXPkn0151.jpg,/group1/M00/00/0C/rBEABV9bOv2AIU4kAAD2Tqb_qxw712.jpg,/group1/M00/00/0C/rBEABV9bOwKAKXUHAAEBcx0BWYs849.jpg', '10', '1', '2020-09-11 00:00:00', '2020-09-11 00:00:00', '2020-05-18 00:00:00');
INSERT INTO `t_product` VALUES ('67', '精华版洗澡', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-09-11 10:25:42', '2020-09-11 10:44:28', null);
INSERT INTO `t_product` VALUES ('68', '精华版洗澡0', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-09-11 10:25:42', '2020-09-11 10:44:28', null);
INSERT INTO `t_product` VALUES ('69', '精华版洗澡1', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-09-11 10:25:42', '2020-09-11 10:44:28', null);
INSERT INTO `t_product` VALUES ('70', '精华版洗澡2', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-09-11 10:25:42', '2020-09-11 10:44:28', null);
INSERT INTO `t_product` VALUES ('71', '精华版洗澡3', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-09-11 10:25:42', '2020-09-11 10:44:28', null);
INSERT INTO `t_product` VALUES ('72', '精华版洗澡4', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-09-11 10:25:42', '2020-09-11 10:44:28', null);
INSERT INTO `t_product` VALUES ('73', '精华版洗澡5', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-09-11 10:25:42', '2020-09-11 10:44:28', null);
INSERT INTO `t_product` VALUES ('74', '精华版洗澡6', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('75', '精华版洗澡7', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('76', '精华版洗澡8', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('77', '精华版洗澡9', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('78', '精华版洗澡10', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('79', '精华版洗澡11', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('80', '精华版洗澡12', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('81', '精华版洗澡13', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('82', '精华版洗澡14', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('83', '精华版洗澡15', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('84', '精华版洗澡16', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('85', '精华版洗澡17', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('86', '精华版洗澡18', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('87', '精华版洗澡19', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('88', '精华版洗澡20', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('89', '精华版洗澡21', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('90', '精华版洗澡22', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('91', '精华版洗澡23', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('92', '精华版洗澡24', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('93', '精华版洗澡25', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('94', '精华版洗澡26', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('95', '精华版洗澡27', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('96', '精华版洗澡28', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('97', '精华版洗澡29', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('98', '精华版洗澡30', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('99', '精华版洗澡31', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('100', '精华版洗澡32', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('101', '精华版洗澡33', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('102', '精华版洗澡34', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('103', '精华版洗澡35', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('104', '精华版洗澡36', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('105', '精华版洗澡37', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('106', '精华版洗澡38', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('107', '精华版洗澡39', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('108', '精华版洗澡40', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('109', '精华版洗澡41', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('110', '精华版洗澡42', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('111', '精华版洗澡43', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('112', '精华版洗澡44', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('113', '精华版洗澡45', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('114', '精华版洗澡46', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('115', '精华版洗澡47', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('116', '精华版洗澡48', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('117', '精华版洗澡49', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('118', '精华版洗澡50', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('119', '精华版洗澡51', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('120', '精华版洗澡52', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('121', '精华版洗澡53', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('122', '精华版洗澡54', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('123', '精华版洗澡55', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('124', '精华版洗澡56', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('125', '精华版洗澡57', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('126', '精华版洗澡58', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('127', '精华版洗澡59', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('128', '精华版洗澡60', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('129', '精华版洗澡61', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('130', '精华版洗澡62', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('131', '精华版洗澡63', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('132', '精华版洗澡64', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('133', '精华版洗澡65', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('134', '精华版洗澡66', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('135', '精华版洗澡67', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('136', '精华版洗澡68', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('137', '精华版洗澡69', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('138', '精华版洗澡70', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('139', '精华版洗澡71', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('140', '精华版洗澡72', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('141', '精华版洗澡73', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('142', '精华版洗澡74', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('143', '精华版洗澡75', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('144', '精华版洗澡76', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('145', '精华版洗澡77', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('146', '精华版洗澡78', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('147', '精华版洗澡79', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('148', '精华版洗澡80', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('149', '精华版洗澡81', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('150', '精华版洗澡82', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('151', '精华版洗澡83', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('152', '精华版洗澡84', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('153', '精华版洗澡85', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('154', '精华版洗澡86', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('155', '精华版洗澡87', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('156', '精华版洗澡88', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('157', '精华版洗澡89', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('158', '精华版洗澡90', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('159', '精华版洗澡91', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('160', '精华版洗澡92', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('161', '精华版洗澡93', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('162', '精华版洗澡94', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('163', '精华版洗澡95', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('164', '精华版洗澡96', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('165', '精华版洗澡97', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('166', '精华版洗澡98', '1000', '1000.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '1', '2020-06-06 16:30:51', '2020-06-06 16:30:59', null);
INSERT INTO `t_product` VALUES ('168', '2', '2', '2.00', '/group1/M00/00/09/rBEABV9a40eAP_DeAAEBcx0BWYs661.jpg,/group1/M00/00/09/rBEABV9a40mATlmDAABxhrXPkn0117.jpg', '10', '0', null, null, '2020-09-10 00:00:00');

-- ----------------------------
-- Table structure for `t_product_comment`
-- ----------------------------
DROP TABLE IF EXISTS `t_product_comment`;
CREATE TABLE `t_product_comment` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `createTime` bigint(20) DEFAULT NULL,
  `updateTime` bigint(20) DEFAULT NULL,
  `orderId` bigint(20) NOT NULL COMMENT '订单',
  `productId` bigint(20) NOT NULL COMMENT '产品ID',
  `score` int(11) NOT NULL DEFAULT '10' COMMENT '得分',
  `comment` varchar(100) DEFAULT NULL COMMENT '评论',
  `level` tinyint(4) NOT NULL COMMENT '等级',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='产品评价';

-- ----------------------------
-- Records of t_product_comment
-- ----------------------------

-- ----------------------------
-- Table structure for `t_product_coupons`
-- ----------------------------
DROP TABLE IF EXISTS `t_product_coupons`;
CREATE TABLE `t_product_coupons` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `sn` varchar(255) DEFAULT NULL,
  `product_id` bigint(20) DEFAULT NULL,
  `productName` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `shop_id` bigint(20) DEFAULT NULL,
  `shopName` varchar(255) DEFAULT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_product_coupons
-- ----------------------------

-- ----------------------------
-- Table structure for `t_product_detail`
-- ----------------------------
DROP TABLE IF EXISTS `t_product_detail`;
CREATE TABLE `t_product_detail` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `product_id` bigint(20) DEFAULT NULL,
  `orderNotice` text COMMENT '预约须知',
  `intro` text COMMENT '简介',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=160 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_product_detail
-- ----------------------------
INSERT INTO `t_product_detail` VALUES ('2', '12', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('6', '16', '<p>2</p><p><img src=\"http://122.51.119.246:8888//group1/M00/00/09/rBEABV9a45qAc3mxAAEBcx0BWYs807.jpg\"></p>', '<p><img src=\"http://122.51.119.246:8888//group1/M00/00/09/rBEABV9a44uAED8VAABxhrXPkn0562.jpg\"></p>');
INSERT INTO `t_product_detail` VALUES ('7', '17', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('8', '18', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('9', '19', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('10', '20', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('11', '21', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('12', '22', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('13', '23', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('14', '24', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('15', '25', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('16', '26', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('17', '27', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('18', '28', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('19', '29', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('20', '30', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('21', '31', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('22', '32', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('23', '33', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('24', '34', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('25', '35', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('26', '36', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('27', '37', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('28', '38', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('29', '39', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('30', '40', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('31', '41', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('32', '42', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('33', '43', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('34', '44', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('35', '45', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('36', '46', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('37', '47', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('38', '48', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('39', '49', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('40', '50', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('41', '51', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('42', '52', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('43', '53', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('44', '54', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('45', '55', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('46', '56', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('47', '57', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('48', '58', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('49', '59', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('50', '60', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('51', '61', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('52', '62', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('53', '63', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('54', '64', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('55', '65', '<p>2</p><p><img src=\"http://122.51.119.246//group1/M00/00/00/rBEABV6zp8yAWLW7AAB412tWQ-s121.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('56', '66', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKXSAPI24AAL5x3kjuBU074.png\"></p>', '<p><img src=\"http://121.37.194.36//group1/M00/00/00/wKgABF7CKWWADQa9AAN9vCLUELI544.png\"></p>');
INSERT INTO `t_product_detail` VALUES ('57', '67', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('58', '68', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('59', '69', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('60', '70', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('61', '71', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('62', '72', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('63', '73', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('64', '74', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('65', '75', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('66', '76', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('67', '77', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('68', '78', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('69', '79', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('70', '80', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('71', '81', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('72', '82', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('73', '83', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('74', '84', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('75', '85', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('76', '86', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('77', '87', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('78', '88', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('79', '89', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('80', '90', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('81', '91', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('82', '92', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('83', '93', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('84', '94', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('85', '95', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('86', '96', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('87', '97', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('88', '98', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('89', '99', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('90', '100', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('91', '101', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('92', '102', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('93', '103', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('94', '104', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('95', '105', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('96', '106', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('97', '107', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('98', '108', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('99', '109', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('100', '110', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('101', '111', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('102', '112', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('103', '113', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('104', '114', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('105', '115', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('106', '116', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('107', '117', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('108', '118', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('109', '119', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('110', '120', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('111', '121', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('112', '122', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('113', '123', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('114', '124', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('115', '125', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('116', '126', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('117', '127', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('118', '128', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('119', '129', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('120', '130', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('121', '131', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('122', '132', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('123', '133', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('124', '134', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('125', '135', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('126', '136', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('127', '137', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('128', '138', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('129', '139', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('130', '140', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('131', '141', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('132', '142', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('133', '143', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('134', '144', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('135', '145', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('136', '146', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('137', '147', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('138', '148', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('139', '149', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('140', '150', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('141', '151', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('142', '152', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('143', '153', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('144', '154', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('145', '155', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('146', '156', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('147', '157', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('148', '158', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('149', '159', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('150', '160', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('151', '161', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('152', '162', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('153', '163', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('154', '164', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('155', '165', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('156', '166', '<p><span style=\"color: rgb(194, 133, 255);\">3</span></p>', '<p><strong style=\"color: rgb(230, 0, 0);\"><img src=\"http://121.37.194.36//group1/M00/00/07/wKgABF7bRxWAXOXaAABMYp1lVaA989.jpg\">3</strong></p>');
INSERT INTO `t_product_detail` VALUES ('158', '168', '<h1><strong class=\"ql-size-large\" style=\"color: rgb(230, 0, 0);\">2</strong></h1><p><img src=\"http://122.51.119.246:8888//group1/M00/00/09/rBEABV9a09iAXeuEAADiO1OJvRQ655.jpg\"></p>', '<p><span style=\"color: rgb(230, 0, 0);\">2</span></p><p><br></p><p><br></p><p><span style=\"color: rgb(230, 0, 0);\"><span class=\"ql-cursor\">﻿</span></span><img src=\"http://122.51.119.246:8888//group1/M00/00/09/rBEABV9a09GAELnJAABRUHzlp9Y947.jpg\"></p>');
INSERT INTO `t_product_detail` VALUES ('159', '8', '<p><span style=\"color: rgb(230, 0, 0);\">2</span></p><p><img src=\"http://122.51.119.246:8888//group1/M00/00/09/rBEABV9a42GAWfsvAABRUHzlp9Y735.jpg\"></p>', '<p><span style=\"color: rgb(230, 0, 0);\">1</span></p><p><span style=\"color: rgb(230, 0, 0);\">﻿</span><img src=\"http://122.51.119.246:8888//group1/M00/00/09/rBEABV9a41mAIy6wAABRUHzlp9Y135.jpg\"></p>');

-- ----------------------------
-- Table structure for `t_product_online_audit_log`
-- ----------------------------
DROP TABLE IF EXISTS `t_product_online_audit_log`;
CREATE TABLE `t_product_online_audit_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `product_id` bigint(20) DEFAULT NULL COMMENT '消息id',
  `state` tinyint(10) DEFAULT NULL COMMENT '状态 0失败 1成功',
  `audit_id` bigint(20) DEFAULT NULL COMMENT '审核人 如果为null系统审核',
  `audit_time` datetime DEFAULT NULL COMMENT '审核时间',
  `note` text COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=88 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_product_online_audit_log
-- ----------------------------
INSERT INTO `t_product_online_audit_log` VALUES ('3', '170', '1', null, '2021-07-27 18:38:29', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('4', '170', '0', null, '2021-07-27 18:40:43', '审核失败！非法汉子！dbl');
INSERT INTO `t_product_online_audit_log` VALUES ('5', '170', '0', null, '2021-07-27 18:45:14', '审核失败！非法汉子！dbl');
INSERT INTO `t_product_online_audit_log` VALUES ('6', '170', '1', null, '2021-07-27 18:45:44', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('7', '170', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('8', '171', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('9', '172', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('10', '173', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('11', '174', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('12', '175', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('13', '176', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('14', '177', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('15', '178', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('16', '179', '1', null, '2021-07-29 09:22:49', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('17', '180', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('18', '181', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('19', '182', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('20', '183', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('21', '184', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('22', '185', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('23', '186', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('24', '187', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('25', '188', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('26', '189', '1', null, '2021-07-29 09:22:55', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('27', '190', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('28', '191', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('29', '192', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('30', '193', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('31', '194', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('32', '195', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('33', '196', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('34', '197', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('35', '198', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('36', '199', '1', null, '2021-07-29 09:23:02', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('37', '200', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('38', '201', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('39', '202', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('40', '203', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('41', '204', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('42', '205', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('43', '206', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('44', '207', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('45', '208', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('46', '209', '1', null, '2021-07-29 09:23:24', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('47', '210', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('48', '211', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('49', '212', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('50', '213', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('51', '214', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('52', '215', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('53', '216', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('54', '217', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('55', '218', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('56', '219', '1', null, '2021-07-29 09:23:29', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('57', '220', '1', null, '2021-07-29 10:19:40', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('58', '221', '1', null, '2021-07-29 10:19:40', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('59', '222', '1', null, '2021-07-29 10:19:40', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('60', '223', '1', null, '2021-07-29 10:19:40', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('61', '224', '1', null, '2021-07-29 10:19:40', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('62', '225', '1', null, '2021-07-29 10:19:40', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('63', '226', '1', null, '2021-07-29 10:19:40', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('64', '227', '1', null, '2021-07-29 10:19:40', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('65', '228', '1', null, '2021-07-29 10:19:40', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('66', '229', '1', null, '2021-07-29 10:19:40', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('67', '230', '1', null, '2021-07-29 10:19:50', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('68', '231', '1', null, '2021-07-29 10:19:50', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('69', '232', '1', null, '2021-07-29 10:19:50', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('70', '233', '1', null, '2021-07-29 10:19:50', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('71', '234', '1', null, '2021-07-29 10:19:50', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('72', '235', '1', null, '2021-07-29 10:19:50', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('73', '236', '1', null, '2021-07-29 10:19:50', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('74', '237', '1', null, '2021-07-29 10:19:50', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('75', '238', '1', null, '2021-07-29 10:19:50', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('76', '239', '1', null, '2021-07-29 10:19:50', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('77', '240', '1', null, '2021-07-29 10:19:56', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('78', '241', '1', null, '2021-07-29 10:19:56', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('79', '242', '1', null, '2021-07-29 10:19:56', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('80', '243', '1', null, '2021-07-29 10:19:56', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('81', '244', '1', null, '2021-07-29 10:19:56', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('82', '245', '1', null, '2021-07-29 10:19:56', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('83', '246', '1', null, '2021-07-29 10:19:56', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('84', '247', '1', null, '2021-07-29 10:19:56', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('85', '248', '1', null, '2021-07-29 10:19:56', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('86', '249', '1', null, '2021-07-29 10:19:56', '审核成功！');
INSERT INTO `t_product_online_audit_log` VALUES ('87', '272', '1', null, '2021-07-30 19:20:27', '审核成功！');

-- ----------------------------
-- Table structure for `t_role`
-- ----------------------------
DROP TABLE IF EXISTS `t_role`;
CREATE TABLE `t_role` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `sn` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_role
-- ----------------------------
INSERT INTO `t_role` VALUES ('14', '超级管理员', 'admin');
INSERT INTO `t_role` VALUES ('17', '人事', 'hr');
INSERT INTO `t_role` VALUES ('18', '研发部Leader', 'IT-Leader');
INSERT INTO `t_role` VALUES ('19', '测试部', 'ceshi');

-- ----------------------------
-- Table structure for `t_role_menu`
-- ----------------------------
DROP TABLE IF EXISTS `t_role_menu`;
CREATE TABLE `t_role_menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `role_id` bigint(20) DEFAULT NULL,
  `menu_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_role_menu
-- ----------------------------
INSERT INTO `t_role_menu` VALUES ('1', '14', '23');
INSERT INTO `t_role_menu` VALUES ('2', '14', '24');
INSERT INTO `t_role_menu` VALUES ('3', '14', '25');
INSERT INTO `t_role_menu` VALUES ('4', '14', '27');
INSERT INTO `t_role_menu` VALUES ('5', '14', '28');
INSERT INTO `t_role_menu` VALUES ('6', '14', '29');
INSERT INTO `t_role_menu` VALUES ('7', '14', '30');
INSERT INTO `t_role_menu` VALUES ('8', '14', '32');
INSERT INTO `t_role_menu` VALUES ('9', '14', '33');
INSERT INTO `t_role_menu` VALUES ('10', '14', '34');
INSERT INTO `t_role_menu` VALUES ('11', '14', '36');
INSERT INTO `t_role_menu` VALUES ('12', '14', '37');
INSERT INTO `t_role_menu` VALUES ('13', '14', '38');
INSERT INTO `t_role_menu` VALUES ('14', '14', '39');
INSERT INTO `t_role_menu` VALUES ('15', '14', '40');
INSERT INTO `t_role_menu` VALUES ('16', '14', '42');
INSERT INTO `t_role_menu` VALUES ('17', '14', '43');
INSERT INTO `t_role_menu` VALUES ('18', '14', '44');
INSERT INTO `t_role_menu` VALUES ('33', '18', '36');
INSERT INTO `t_role_menu` VALUES ('34', '18', '37');
INSERT INTO `t_role_menu` VALUES ('35', '18', '38');
INSERT INTO `t_role_menu` VALUES ('36', '18', '39');
INSERT INTO `t_role_menu` VALUES ('37', '18', '40');
INSERT INTO `t_role_menu` VALUES ('38', '17', '42');
INSERT INTO `t_role_menu` VALUES ('39', '17', '43');
INSERT INTO `t_role_menu` VALUES ('40', '19', '32');
INSERT INTO `t_role_menu` VALUES ('41', '19', '33');
INSERT INTO `t_role_menu` VALUES ('42', '19', '34');
INSERT INTO `t_role_menu` VALUES ('43', '19', '36');
INSERT INTO `t_role_menu` VALUES ('44', '19', '37');
INSERT INTO `t_role_menu` VALUES ('45', '19', '38');
INSERT INTO `t_role_menu` VALUES ('46', '19', '39');
INSERT INTO `t_role_menu` VALUES ('47', '19', '40');

-- ----------------------------
-- Table structure for `t_role_permission`
-- ----------------------------
DROP TABLE IF EXISTS `t_role_permission`;
CREATE TABLE `t_role_permission` (
  `role_id` bigint(20) NOT NULL,
  `permission_id` bigint(20) NOT NULL,
  PRIMARY KEY (`role_id`,`permission_id`),
  KEY `FKAEE599B74D26E00F` (`role_id`),
  KEY `FKAEE599B7C854068F` (`permission_id`),
  CONSTRAINT `FKAEE599B74D26E00F` FOREIGN KEY (`role_id`) REFERENCES `t_role` (`id`),
  CONSTRAINT `FKAEE599B7C854068F` FOREIGN KEY (`permission_id`) REFERENCES `t_permission` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_role_permission
-- ----------------------------
INSERT INTO `t_role_permission` VALUES ('14', '366');
INSERT INTO `t_role_permission` VALUES ('14', '367');
INSERT INTO `t_role_permission` VALUES ('14', '368');
INSERT INTO `t_role_permission` VALUES ('14', '369');
INSERT INTO `t_role_permission` VALUES ('14', '370');
INSERT INTO `t_role_permission` VALUES ('14', '371');
INSERT INTO `t_role_permission` VALUES ('14', '372');
INSERT INTO `t_role_permission` VALUES ('14', '373');
INSERT INTO `t_role_permission` VALUES ('14', '374');
INSERT INTO `t_role_permission` VALUES ('14', '375');
INSERT INTO `t_role_permission` VALUES ('14', '376');
INSERT INTO `t_role_permission` VALUES ('14', '377');
INSERT INTO `t_role_permission` VALUES ('14', '378');
INSERT INTO `t_role_permission` VALUES ('14', '379');
INSERT INTO `t_role_permission` VALUES ('14', '381');
INSERT INTO `t_role_permission` VALUES ('14', '382');
INSERT INTO `t_role_permission` VALUES ('17', '369');
INSERT INTO `t_role_permission` VALUES ('18', '381');
INSERT INTO `t_role_permission` VALUES ('18', '382');
INSERT INTO `t_role_permission` VALUES ('18', '383');
INSERT INTO `t_role_permission` VALUES ('18', '384');
INSERT INTO `t_role_permission` VALUES ('19', '381');

-- ----------------------------
-- Table structure for `t_search_master_msg`
-- ----------------------------
DROP TABLE IF EXISTS `t_search_master_msg`;
CREATE TABLE `t_search_master_msg` (
  `id` bigint(10) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `state` int(11) DEFAULT '0' COMMENT '0 待审核 1 审核通过 -1 驳回',
  `name` varchar(255) DEFAULT NULL COMMENT '宠物名称',
  `age` int(10) DEFAULT NULL,
  `gender` tinyint(1) DEFAULT NULL,
  `coat_color` varchar(255) DEFAULT NULL COMMENT '毛色',
  `resources` varchar(255) DEFAULT NULL COMMENT 'fastdfs地址1,fastdfs地址1',
  `pet_type` bigint(255) DEFAULT NULL COMMENT '类型',
  `price` decimal(10,3) DEFAULT NULL,
  `address` varchar(255) DEFAULT '',
  `user_id` bigint(255) DEFAULT NULL,
  `shop_id` bigint(20) DEFAULT NULL COMMENT '店铺id 消息分配的店铺',
  `note` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=325 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_search_master_msg
-- ----------------------------
INSERT INTO `t_search_master_msg` VALUES ('321', '波斯猫1号，免费送啦！', '1', '波斯猫1号', '1', '0', '棕色', '/group1/M00/00/B9/rBE3kWD_wkOAaFwvAACXYPQIc7Q684.jpg,/group1/M00/00/B9/rBE3kWD_wkWAXMXvAAD0n5RxVWo41.jpeg,/group1/M00/00/B9/rBE3kWD_wkiAAqOkAAC_qvrkkU4230.jpg', '9', '100.000', '成都市武侯区天府新谷-8号楼', '55', '27', null);
INSERT INTO `t_search_master_msg` VALUES ('322', '波斯猫2号', '2', '波斯猫2号', '0', '1', '棕色', '/group1/M00/00/B9/rBE3kWD_wkOAaFwvAACXYPQIc7Q684.jpg,/group1/M00/00/B9/rBE3kWD_wkWAXMXvAAD0n5RxVWo41.jpeg,/group1/M00/00/B9/rBE3kWD_wkiAAqOkAAC_qvrkkU4230.jpg', '8', '100.000', '甘肃省天水市天水市', '56', '35', '审核通过！happy得很！');
INSERT INTO `t_search_master_msg` VALUES ('323', '来领养宠物了', '1', '柯基1号', '1', '1', '棕色', '', '7', '100.000', '成都市双流区四川天府新区', '57', '35', '审核通过！happy得很！');
INSERT INTO `t_search_master_msg` VALUES ('324', '小七寻主', '1', '小七', '4', '1', '黑色', null, '10', '0.000', '成都市双流区戛纳湾·滨江', '60', '27', '审核通过！');

-- ----------------------------
-- Table structure for `t_search_master_msg_audit_log`
-- ----------------------------
DROP TABLE IF EXISTS `t_search_master_msg_audit_log`;
CREATE TABLE `t_search_master_msg_audit_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `msg_id` bigint(20) DEFAULT NULL COMMENT '消息id',
  `state` tinyint(10) DEFAULT NULL COMMENT '状态 0失败 1成功',
  `audit_id` bigint(20) DEFAULT NULL COMMENT '审核人 如果为null系统审核',
  `audit_time` datetime DEFAULT NULL COMMENT '审核时间',
  `note` text COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_search_master_msg_audit_log
-- ----------------------------
INSERT INTO `t_search_master_msg_audit_log` VALUES ('4', '321', '1', null, '2021-07-27 10:45:37', '审核通过！');
INSERT INTO `t_search_master_msg_audit_log` VALUES ('5', '322', '1', null, '2021-08-03 09:19:42', '审核通过！');
INSERT INTO `t_search_master_msg_audit_log` VALUES ('6', '323', '1', null, '2021-10-27 11:27:27', '审核通过！');
INSERT INTO `t_search_master_msg_audit_log` VALUES ('7', '324', '1', null, null, '审核通过！');

-- ----------------------------
-- Table structure for `t_shop`
-- ----------------------------
DROP TABLE IF EXISTS `t_shop`;
CREATE TABLE `t_shop` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL COMMENT '店铺名称',
  `tel` varchar(255) DEFAULT NULL COMMENT '店铺座机',
  `registerTime` date DEFAULT NULL COMMENT '入驻时间',
  `state` int(1) DEFAULT NULL COMMENT '店铺状态：1待审核，2审核通过待激活，3激活成功，4驳回',
  `address` varchar(255) DEFAULT NULL COMMENT '店铺地址',
  `logo` varchar(255) DEFAULT NULL COMMENT '店铺logo',
  `admin_id` bigint(20) DEFAULT NULL COMMENT '店铺管理员ID',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_shop
-- ----------------------------
INSERT INTO `t_shop` VALUES ('27', '刁爆了公司', '13656786578', '2021-03-01', '1', '成都市武侯区天府新谷-5号楼', '/group1/M00/00/02/CgAIC2KexHmAQ8bGAAAq0keWETw061.jpg', '324');
INSERT INTO `t_shop` VALUES ('35', '屌丝科技', '13882128212', '2021-03-24', '1', '成都市青羊区天府广场', '/group1/M00/00/02/CgAIC2KexFKAbhMZAAA_0FxIDZM512.jpg', '326');
INSERT INTO `t_shop` VALUES ('36', '平台店铺', '028-65400772', '2021-11-10', '4', '成都市金牛区西线阳光', '/group1/M00/00/02/CgAIC2Kew82AZFT4AAAKWMAohgE854.jpg', '351');

-- ----------------------------
-- Table structure for `t_shop_audit_log`
-- ----------------------------
DROP TABLE IF EXISTS `t_shop_audit_log`;
CREATE TABLE `t_shop_audit_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `state` int(11) DEFAULT NULL,
  `shop_id` bigint(20) DEFAULT NULL,
  `audit_id` bigint(20) DEFAULT NULL,
  `audit_time` datetime DEFAULT NULL,
  `note` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_shop_audit_log
-- ----------------------------
INSERT INTO `t_shop_audit_log` VALUES ('9', '2', '36', '1', '2022-05-12 19:54:56', 'oko');
INSERT INTO `t_shop_audit_log` VALUES ('10', '4', '36', '1', '2022-05-12 19:56:17', 'fuck');

-- ----------------------------
-- Table structure for `t_systemdictionarydetail`
-- ----------------------------
DROP TABLE IF EXISTS `t_systemdictionarydetail`;
CREATE TABLE `t_systemdictionarydetail` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `types_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK81BC50F6718C93B5` (`types_id`),
  CONSTRAINT `FK81BC50F6718C93B5` FOREIGN KEY (`types_id`) REFERENCES `t_systemdictionarytype` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_systemdictionarydetail
-- ----------------------------
INSERT INTO `t_systemdictionarydetail` VALUES ('1', '七匹狼', '1');
INSERT INTO `t_systemdictionarydetail` VALUES ('2', '耐克', '1');
INSERT INTO `t_systemdictionarydetail` VALUES ('3', '条', '2');
INSERT INTO `t_systemdictionarydetail` VALUES ('4', '斤', '2');

-- ----------------------------
-- Table structure for `t_systemdictionarytype`
-- ----------------------------
DROP TABLE IF EXISTS `t_systemdictionarytype`;
CREATE TABLE `t_systemdictionarytype` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `sn` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sn` (`sn`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_systemdictionarytype
-- ----------------------------
INSERT INTO `t_systemdictionarytype` VALUES ('1', 'productBrand', '产品品牌');
INSERT INTO `t_systemdictionarytype` VALUES ('2', 'productUnit', '产品单位');

-- ----------------------------
-- Table structure for `t_sys_config`
-- ----------------------------
DROP TABLE IF EXISTS `t_sys_config`;
CREATE TABLE `t_sys_config` (
  `id` int(5) NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `name` varchar(100) DEFAULT '' COMMENT '参数名称',
  `key` varchar(100) DEFAULT '' COMMENT '参数键名',
  `value` varchar(500) DEFAULT '' COMMENT '参数键值',
  `type` char(1) DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8 ROW_FORMAT=COMPACT COMMENT='参数配置表';

-- ----------------------------
-- Records of t_sys_config
-- ----------------------------
INSERT INTO `t_sys_config` VALUES ('10', 'fastdfs的tracker的地址', 'tracker.server', '47.95.117.210:22122', 'Y', 'admin', '2021-10-19 11:34:53', '', null, 'fastdfs的tracker的地址');

-- ----------------------------
-- Table structure for `t_user`
-- ----------------------------
DROP TABLE IF EXISTS `t_user`;
CREATE TABLE `t_user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `username` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `salt` varchar(255) DEFAULT NULL COMMENT '盐值',
  `password` varchar(255) DEFAULT NULL COMMENT '密码，md5加密加盐',
  `state` int(11) DEFAULT NULL COMMENT '员工状态 - 1启用，0禁用',
  `age` int(2) DEFAULT NULL,
  `createtime` datetime DEFAULT NULL,
  `headImg` varchar(255) DEFAULT NULL,
  `logininfo_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_user
-- ----------------------------
INSERT INTO `t_user` VALUES ('55', '张三', '18708146266', '1104829966@qq.com', 'SQcFEMjSKiMZ1F9WTgTduiy6Ah7PIhun', '8523779e335d2935478f48e81ef64bb2', '1', '25', '2021-03-24 21:37:41', null, '343');
INSERT INTO `t_user` VALUES ('56', '李四', '18708146277', '1104829977@qq.com', 'SQcFEMjSKiMZ1F9WTgTduiy6Ah7PIhun', '8523779e335d2935478f48e81ef64bb2', '1', '30', '2021-03-24 21:40:23', null, '344');
INSERT INTO `t_user` VALUES ('57', '王五', '18708146288', '1104829988@qq.com', 'VuMGbbIwKbsBm2dfSMcJHn5pMwy2QF76', '32463ca83fedbac8b058c204e68f19d7', '1', '18', '2021-11-08 23:58:44', null, '345');
INSERT INTO `t_user` VALUES ('60', 'rose', '18708146299', '1104829999@qq.com', 'b46dd6b0-7f99-4e83-908a-4782b81c0d01', 'b8fab35b5a97f6d99c7fa93bd8c5c712', '1', '20', '2021-11-12 21:46:17', null, '346');

-- ----------------------------
-- Table structure for `t_user_address`
-- ----------------------------
DROP TABLE IF EXISTS `t_user_address`;
CREATE TABLE `t_user_address` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `createTime` datetime DEFAULT NULL,
  `updateTime` datetime DEFAULT NULL,
  `contacts` varchar(15) NOT NULL COMMENT '联系人-就是姓名',
  `areaCode` varchar(200) NOT NULL COMMENT '区域-定位到街道',
  `address` varchar(30) DEFAULT NULL COMMENT '详细地址',
  `fullAddress` varchar(200) DEFAULT NULL COMMENT '全地址 areaCode+address',
  `phone` char(11) NOT NULL COMMENT '手机号码',
  `phoneBack` varchar(11) DEFAULT NULL COMMENT '备用手机号',
  `tel` varchar(11) DEFAULT NULL COMMENT '固定电话',
  `postCode` varchar(6) DEFAULT NULL COMMENT '邮编',
  `email` varchar(30) DEFAULT NULL COMMENT '电子邮件',
  `user_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COMMENT='订单地址';

-- ----------------------------
-- Records of t_user_address
-- ----------------------------
INSERT INTO `t_user_address` VALUES ('1', '2020-06-12 15:05:31', null, '艾迪 ', '湖北省 武汉市 洪山区', '雄楚大道666号(中南财经政法大学)', '成都市高新区府城大道西段399号天府新谷1号楼6F', '15888888888', '15888888888', null, '637500', 'yhptest@itsource.cn', '26');
INSERT INTO `t_user_address` VALUES ('2', '2020-06-12 15:05:31', null, '艾迪 ', '湖北省 武汉市 洪山区', '雄楚大道666号(中南财经政法大学)', '成都市高新区府城大道西段399号天府新谷1号楼6F', '15888888888', '15888888888', null, '637500', 'yhptest@itsource.cn', '26');

-- ----------------------------
-- Table structure for `t_user_product`
-- ----------------------------
DROP TABLE IF EXISTS `t_user_product`;
CREATE TABLE `t_user_product` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `order_product_detail_id` bigint(20) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `product_id` bigint(20) DEFAULT NULL,
  `productName` varchar(255) DEFAULT NULL,
  `buynum` int(11) DEFAULT NULL,
  `balancenum` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_user_product
-- ----------------------------

-- ----------------------------
-- Table structure for `t_user_product_consum_log`
-- ----------------------------
DROP TABLE IF EXISTS `t_user_product_consum_log`;
CREATE TABLE `t_user_product_consum_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `order_product_detail_id` bigint(20) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `shopName` varchar(255) DEFAULT NULL,
  `shop_id` bigint(20) DEFAULT NULL,
  `consumtime` datetime DEFAULT NULL,
  `productName` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_user_product_consum_log
-- ----------------------------

-- ----------------------------
-- Table structure for `t_wxuser`
-- ----------------------------
DROP TABLE IF EXISTS `t_wxuser`;
CREATE TABLE `t_wxuser` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `openid` varchar(255) DEFAULT NULL,
  `nickname` varchar(255) DEFAULT NULL,
  `sex` int(11) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `headimgurl` varchar(255) DEFAULT NULL,
  `unionid` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of t_wxuser
-- ----------------------------
INSERT INTO `t_wxuser` VALUES ('12', 'oa9wA05UIjciLE9WSARcyltLYAZs', '奋斗ゝ', '0', null, 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTLsDKdicDhnFuVjEyaEODAJzMDbqiaOLPia3S6URkItIY0RPxw7QgT83BDMsMG2UwaEWdGk8kHXsvmBQ/132', 'ovnCWw6cRxutLOhTtGya2qHP-W8E', '60');
