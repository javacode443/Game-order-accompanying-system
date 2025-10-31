-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl98999115
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl98999115`
--

/*!40000 DROP DATABASE IF EXISTS `cl98999115`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl98999115` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl98999115`;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/swiperPicture2.jpg'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leixing`
--

DROP TABLE IF EXISTS `leixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `leixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `leixing` varchar(200) DEFAULT NULL COMMENT '类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8 COMMENT='类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leixing`
--

LOCK TABLES `leixing` WRITE;
/*!40000 ALTER TABLE `leixing` DISABLE KEYS */;
INSERT INTO `leixing` VALUES (51,'2024-03-27 15:05:47','类型1'),(52,'2024-03-27 15:05:47','类型2'),(53,'2024-03-27 15:05:47','类型3'),(54,'2024-03-27 15:05:47','类型4'),(55,'2024-03-27 15:05:47','类型5'),(56,'2024-03-27 15:05:47','类型6'),(57,'2024-03-27 15:23:08','1');
/*!40000 ALTER TABLE `leixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2024-03-27 15:05:47','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-medal\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"}],\"fontClass\":\"icon-common41\",\"menu\":\"轮播图管理\",\"unicode\":\"&#xeede;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"menu\":\"陪玩用户\",\"menuJump\":\"列表\",\"tableName\":\"peiwanyonghu\"}],\"fontClass\":\"icon-user4\",\"menu\":\"陪玩用户管理\",\"unicode\":\"&#xef9a;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"陪玩预约订单\",\"menuJump\":\"列表\",\"tableName\":\"peiwanyuyuedingdan\"}],\"fontClass\":\"icon-common40\",\"menu\":\"陪玩预约管理\",\"unicode\":\"&#xeebb;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"}],\"fontClass\":\"icon-common28\",\"menu\":\"管理员管理\",\"unicode\":\"&#xee2d;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"类型\",\"menuJump\":\"列表\",\"tableName\":\"leixing\"}],\"fontClass\":\"icon-common50\",\"menu\":\"类型管理\",\"unicode\":\"&#xef96;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"用户\",\"menuJump\":\"列表\",\"tableName\":\"yonghu\"}],\"fontClass\":\"icon-user6\",\"menu\":\"用户管理\",\"unicode\":\"&#xef9c;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"游戏列表\",\"menuJump\":\"列表\",\"tableName\":\"youxiliebiao\"}],\"fontClass\":\"icon-common41\",\"menu\":\"游戏列表管理\",\"unicode\":\"&#xeede;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"查看\"],\"menu\":\"陪玩用户\",\"menuJump\":\"列表\",\"tableName\":\"peiwanyonghu\"}],\"menu\":\"陪玩用户管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\",\"预约陪玩\"],\"menu\":\"游戏列表\",\"menuJump\":\"列表\",\"tableName\":\"youxiliebiao\"}],\"menu\":\"游戏列表管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"查看\",\"删除\",\"支付\"],\"menu\":\"陪玩预约订单\",\"menuJump\":\"列表\",\"tableName\":\"peiwanyuyuedingdan\"}],\"fontClass\":\"icon-common40\",\"menu\":\"陪玩预约管理\",\"unicode\":\"&#xeebb;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"查看\"],\"menu\":\"陪玩用户\",\"menuJump\":\"列表\",\"tableName\":\"peiwanyonghu\"}],\"menu\":\"陪玩用户管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\",\"预约陪玩\"],\"menu\":\"游戏列表\",\"menuJump\":\"列表\",\"tableName\":\"youxiliebiao\"}],\"menu\":\"游戏列表管理\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"用户\",\"tableName\":\"yonghu\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"查看\",\"删除\",\"修改\"],\"menu\":\"陪玩用户\",\"menuJump\":\"列表\",\"tableName\":\"peiwanyonghu\"}],\"fontClass\":\"icon-user4\",\"menu\":\"陪玩用户管理\",\"unicode\":\"&#xef9a;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\"],\"menu\":\"游戏列表\",\"menuJump\":\"列表\",\"tableName\":\"youxiliebiao\"}],\"fontClass\":\"icon-common41\",\"menu\":\"游戏列表管理\",\"unicode\":\"&#xeede;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"查看\",\"审核\"],\"menu\":\"陪玩预约订单\",\"menuJump\":\"列表\",\"tableName\":\"peiwanyuyuedingdan\"}],\"fontClass\":\"icon-common40\",\"menu\":\"陪玩预约管理\",\"unicode\":\"&#xeebb;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-flashlightopen\",\"buttons\":[\"查看\"],\"menu\":\"陪玩用户\",\"menuJump\":\"列表\",\"tableName\":\"peiwanyonghu\"}],\"menu\":\"陪玩用户管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\",\"预约陪玩\"],\"menu\":\"游戏列表\",\"menuJump\":\"列表\",\"tableName\":\"youxiliebiao\"}],\"menu\":\"游戏列表管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"是\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"陪玩用户\",\"tableName\":\"peiwanyonghu\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `peiwanyonghu`
--

DROP TABLE IF EXISTS `peiwanyonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `peiwanyonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `peiwanzhanghao` varchar(200) NOT NULL COMMENT '陪玩账号',
  `peiwanmima` varchar(200) NOT NULL COMMENT '陪玩密码',
  `peiwanxingming` varchar(200) NOT NULL COMMENT '陪玩姓名',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `tupian` longtext COMMENT '图片',
  `shangxianshashijian` datetime DEFAULT NULL COMMENT '上线啥时间',
  `xiaxianshijian` datetime DEFAULT NULL COMMENT '下线时间',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`),
  UNIQUE KEY `peiwanzhanghao` (`peiwanzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8 COMMENT='陪玩用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `peiwanyonghu`
--

LOCK TABLES `peiwanyonghu` WRITE;
/*!40000 ALTER TABLE `peiwanyonghu` DISABLE KEYS */;
INSERT INTO `peiwanyonghu` VALUES (41,'2024-03-27 15:05:47','陪玩账号1','123456','陪玩姓名1','男','19819881111','file/peiwanyonghuTupian1.jpg','2024-03-27 23:05:47','2024-03-27 23:05:47','是',''),(42,'2024-03-27 15:05:47','陪玩账号2','123456','陪玩姓名2','男','19819881112','file/peiwanyonghuTupian2.jpg','2024-03-27 23:05:47','2024-03-27 23:05:47','是',''),(43,'2024-03-27 15:05:47','陪玩账号3','123456','陪玩姓名3','男','19819881113','file/peiwanyonghuTupian3.jpg','2024-03-27 23:05:47','2024-03-27 23:05:47','是',''),(44,'2024-03-27 15:05:47','陪玩账号4','123456','陪玩姓名4','男','19819881114','file/peiwanyonghuTupian4.jpg','2024-03-27 23:05:47','2024-03-27 23:05:47','是',''),(45,'2024-03-27 15:05:47','陪玩账号5','123456','陪玩姓名5','男','19819881115','file/peiwanyonghuTupian5.jpg','2024-03-27 23:05:47','2024-03-27 23:05:47','是',''),(46,'2024-03-27 15:05:47','陪玩账号6','123456','陪玩姓名6','男','19819881116','file/peiwanyonghuTupian6.jpg','2024-03-27 23:05:47','2024-03-27 23:05:47','是',''),(47,'2024-03-27 15:23:59','11','11','李阳','男','13212121212','file/3c670571f22cbab3-9822be28522b0bdc-48344f9cf0e055337e3f2eb3bc19e854-1711553014973.jpg','2024-03-27 00:00:00','2024-03-28 14:00:00','是','通过');
/*!40000 ALTER TABLE `peiwanyonghu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `peiwanyuyuedingdan`
--

DROP TABLE IF EXISTS `peiwanyuyuedingdan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `peiwanyuyuedingdan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `youximingcheng` varchar(200) DEFAULT NULL COMMENT '游戏名称',
  `leixing` varchar(200) DEFAULT NULL COMMENT '类型',
  `jiage` double DEFAULT NULL COMMENT '价格',
  `peiwanzhanghao` varchar(200) DEFAULT NULL COMMENT '陪玩账号',
  `peiwanxingming` varchar(200) DEFAULT NULL COMMENT '陪玩姓名',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `yuyueshijian` datetime DEFAULT NULL COMMENT '预约时间',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  `ispay` varchar(200) DEFAULT NULL COMMENT '是否支付',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=78 DEFAULT CHARSET=utf8 COMMENT='陪玩预约订单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `peiwanyuyuedingdan`
--

LOCK TABLES `peiwanyuyuedingdan` WRITE;
/*!40000 ALTER TABLE `peiwanyuyuedingdan` DISABLE KEYS */;
INSERT INTO `peiwanyuyuedingdan` VALUES (71,'2024-03-27 15:05:47','游戏名称1','类型1',1,'陪玩账号1','陪玩姓名1','用户账号1','用户姓名1','2024-03-27 23:05:47','是','','未支付'),(72,'2024-03-27 15:05:47','游戏名称2','类型2',2,'陪玩账号2','陪玩姓名2','用户账号2','用户姓名2','2024-03-27 23:05:47','是','','未支付'),(73,'2024-03-27 15:05:47','游戏名称3','类型3',3,'陪玩账号3','陪玩姓名3','用户账号3','用户姓名3','2024-03-27 23:05:47','是','','未支付'),(74,'2024-03-27 15:05:47','游戏名称4','类型4',4,'陪玩账号4','陪玩姓名4','用户账号4','用户姓名4','2024-03-27 23:05:47','是','','未支付'),(75,'2024-03-27 15:05:47','游戏名称5','类型5',5,'陪玩账号5','陪玩姓名5','用户账号5','用户姓名5','2024-03-27 23:05:47','是','','未支付'),(76,'2024-03-27 15:05:47','游戏名称6','类型6',6,'陪玩账号6','陪玩姓名6','用户账号6','用户姓名6','2024-03-27 23:05:47','是','','未支付'),(77,'2024-03-27 15:25:12','游戏名称2','类型2',2,'11','李阳','111','流域','2024-03-27 15:25:11','是','预约成功','已支付');
/*!40000 ALTER TABLE `peiwanyuyuedingdan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2024-03-27 15:05:47','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(200) NOT NULL COMMENT '用户账号',
  `yonghumima` varchar(200) NOT NULL COMMENT '用户密码',
  `yonghuxingming` varchar(200) NOT NULL COMMENT '用户姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8 COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (31,'2024-03-27 15:05:47','用户账号1','123456','用户姓名1','file/yonghuTouxiang1.jpg','男','19819881111'),(32,'2024-03-27 15:05:47','用户账号2','123456','用户姓名2','file/yonghuTouxiang2.jpg','男','19819881112'),(33,'2024-03-27 15:05:47','用户账号3','123456','用户姓名3','file/yonghuTouxiang3.jpg','男','19819881113'),(34,'2024-03-27 15:05:47','用户账号4','123456','用户姓名4','file/yonghuTouxiang4.jpg','男','19819881114'),(35,'2024-03-27 15:05:47','用户账号5','123456','用户姓名5','file/yonghuTouxiang5.jpg','男','19819881115'),(36,'2024-03-27 15:05:47','用户账号6','123456','用户姓名6','file/yonghuTouxiang6.jpg','男','19819881116'),(37,'2024-03-27 15:24:39','111','111','流域','file/0117825857a100a801219c778d2554.jpg@1280w_1l_2o_100sh-1711553076907.jpg','男','13121212211');
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `youxiliebiao`
--

DROP TABLE IF EXISTS `youxiliebiao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `youxiliebiao` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `youximingcheng` varchar(200) DEFAULT NULL COMMENT '游戏名称',
  `leixing` varchar(200) DEFAULT NULL COMMENT '类型',
  `jiage` double DEFAULT NULL COMMENT '价格',
  `tupian` longtext COMMENT '图片',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8 COMMENT='游戏列表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `youxiliebiao`
--

LOCK TABLES `youxiliebiao` WRITE;
/*!40000 ALTER TABLE `youxiliebiao` DISABLE KEYS */;
INSERT INTO `youxiliebiao` VALUES (61,'2024-03-27 15:05:47','游戏名称1','类型1',1,'file/youxiliebiaoTupian1.jpg,file/youxiliebiaoTupian2.jpg,file/youxiliebiaoTupian3.jpg'),(62,'2024-03-27 15:05:47','游戏名称2','类型2',2,'file/youxiliebiaoTupian2.jpg,file/youxiliebiaoTupian3.jpg,file/youxiliebiaoTupian4.jpg'),(63,'2024-03-27 15:05:47','游戏名称3','类型3',3,'file/youxiliebiaoTupian3.jpg,file/youxiliebiaoTupian4.jpg,file/youxiliebiaoTupian5.jpg'),(64,'2024-03-27 15:05:47','游戏名称4','类型4',4,'file/youxiliebiaoTupian4.jpg,file/youxiliebiaoTupian5.jpg,file/youxiliebiaoTupian6.jpg'),(65,'2024-03-27 15:05:47','游戏名称5','类型5',5,'file/youxiliebiaoTupian5.jpg,file/youxiliebiaoTupian6.jpg,file/youxiliebiaoTupian7.jpg'),(66,'2024-03-27 15:05:47','游戏名称6','类型6',6,'file/youxiliebiaoTupian6.jpg,file/youxiliebiaoTupian7.jpg,file/youxiliebiaoTupian8.jpg'),(67,'2024-03-27 15:23:01','王者','类型1',300,'file/d800ae51a8af9790-4c57e396a75b7c1f-079698542511ea90bb1450ebbbd0492d-1711552980645.jpg');
/*!40000 ALTER TABLE `youxiliebiao` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-03-28 10:35:03
