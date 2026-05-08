-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: localhost    Database: pig
-- ------------------------------------------------------
-- Server version	8.4.9

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `demo`
--

DROP TABLE IF EXISTS `demo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `demo` (
  `id` bigint NOT NULL COMMENT '主键',
  `username` varchar(255) DEFAULT NULL COMMENT '用户名',
  `nicename` varchar(255) DEFAULT NULL COMMENT '昵称',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(64) DEFAULT NULL COMMENT '创建人',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  `update_by` varchar(64) DEFAULT NULL COMMENT '更新人',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='demo 表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `demo`
--

LOCK TABLES `demo` WRITE;
/*!40000 ALTER TABLE `demo` DISABLE KEYS */;
INSERT INTO `demo` VALUES (2052888252249993217,'颤三',NULL,'2026-05-09 07:07:55','admin','2026-05-09 07:07:55','admin');
/*!40000 ALTER TABLE `demo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gen_datasource_conf`
--

DROP TABLE IF EXISTS `gen_datasource_conf`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gen_datasource_conf` (
  `id` bigint NOT NULL COMMENT '主键',
  `name` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '别名',
  `url` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'jdbcurl',
  `username` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '用户名',
  `password` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '密码',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标记',
  `ds_type` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '数据库类型',
  `conf_type` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '配置类型',
  `ds_name` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '数据库名称',
  `instance` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '实例',
  `port` int DEFAULT NULL COMMENT '端口',
  `host` varchar(128) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '主机',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='数据源表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gen_datasource_conf`
--

LOCK TABLES `gen_datasource_conf` WRITE;
/*!40000 ALTER TABLE `gen_datasource_conf` DISABLE KEYS */;
INSERT INTO `gen_datasource_conf` VALUES (2052882010186108930,'root_1','jdbc:mysql://127.0.0.1:3306/pig_demo?characterEncoding=utf8&zeroDateTimeBehavior=convertToNull&useSSL=false&useJDBCCompliantTimezoneShift=true&useLegacyDatetimeCode=false&allowMultiQueries=true&allowPublicKeyRetrieval=true','root','gd+gkiBmrd2pahAdEbmKEE/Lo6cU614r','2026-05-09 06:43:07','2026-05-09 06:51:16','0','mysql','0','pig_demo',NULL,3306,'127.0.0.1');
/*!40000 ALTER TABLE `gen_datasource_conf` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gen_field_type`
--

DROP TABLE IF EXISTS `gen_field_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gen_field_type` (
  `id` bigint NOT NULL COMMENT '主键',
  `column_type` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '字段类型',
  `attr_type` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '属性类型',
  `package_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '属性包名',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建人',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '修改人',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标记',
  PRIMARY KEY (`id`),
  UNIQUE KEY `column_type` (`column_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='字段类型管理';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gen_field_type`
--

LOCK TABLES `gen_field_type` WRITE;
/*!40000 ALTER TABLE `gen_field_type` DISABLE KEYS */;
INSERT INTO `gen_field_type` VALUES (1,'datetime','LocalDateTime','java.time.LocalDateTime','2023-02-06 08:45:10',NULL,NULL,NULL,'0'),(2,'date','LocalDate','java.time.LocalDate','2023-02-06 08:45:10',NULL,NULL,NULL,'0'),(3,'tinyint','Integer',NULL,'2023-02-06 08:45:11',NULL,NULL,NULL,'0'),(4,'smallint','Integer',NULL,'2023-02-06 08:45:11',NULL,NULL,NULL,'0'),(5,'mediumint','Integer',NULL,'2023-02-06 08:45:11',NULL,NULL,NULL,'0'),(6,'int','Integer',NULL,'2023-02-06 08:45:11',NULL,NULL,NULL,'0'),(7,'integer','Integer',NULL,'2023-02-06 08:45:11',NULL,NULL,NULL,'0'),(8,'bigint','Long',NULL,'2023-02-06 08:45:11',NULL,NULL,NULL,'0'),(9,'float','Float',NULL,'2023-02-06 08:45:11',NULL,NULL,NULL,'0'),(10,'double','Double',NULL,'2023-02-06 08:45:11',NULL,NULL,NULL,'0'),(11,'decimal','BigDecimal','java.math.BigDecimal','2023-02-06 08:45:11',NULL,NULL,NULL,'0'),(12,'bit','Boolean',NULL,'2023-02-06 08:45:11',NULL,NULL,NULL,'0'),(13,'char','String',NULL,'2023-02-06 08:45:11',NULL,NULL,NULL,'0'),(14,'varchar','String',NULL,'2023-02-06 08:45:11',NULL,NULL,NULL,'0'),(15,'tinytext','String',NULL,'2023-02-06 08:45:11',NULL,NULL,NULL,'0'),(16,'text','String',NULL,'2023-02-06 08:45:11',NULL,NULL,NULL,'0'),(17,'mediumtext','String',NULL,'2023-02-06 08:45:11',NULL,NULL,NULL,'0'),(18,'longtext','String',NULL,'2023-02-06 08:45:11',NULL,NULL,NULL,'0'),(19,'timestamp','LocalDateTime','java.time.LocalDateTime','2023-02-06 08:45:11',NULL,NULL,NULL,'0'),(20,'NUMBER','Integer',NULL,'2023-02-06 08:45:11',NULL,NULL,NULL,'0'),(21,'BINARY_INTEGER','Integer',NULL,'2023-02-06 08:45:12',NULL,NULL,NULL,'0'),(22,'BINARY_FLOAT','Float',NULL,'2023-02-06 08:45:12',NULL,NULL,NULL,'0'),(23,'BINARY_DOUBLE','Double',NULL,'2023-02-06 08:45:12',NULL,NULL,NULL,'0'),(24,'VARCHAR2','String',NULL,'2023-02-06 08:45:12',NULL,NULL,NULL,'0'),(25,'NVARCHAR','String',NULL,'2023-02-06 08:45:12',NULL,NULL,NULL,'0'),(26,'NVARCHAR2','String',NULL,'2023-02-06 08:45:12',NULL,NULL,NULL,'0'),(27,'CLOB','String',NULL,'2023-02-06 08:45:12',NULL,NULL,NULL,'0'),(28,'int8','Long',NULL,'2023-02-06 08:45:12',NULL,NULL,NULL,'0'),(29,'int4','Integer',NULL,'2023-02-06 08:45:12',NULL,NULL,NULL,'0'),(30,'int2','Integer',NULL,'2023-02-06 08:45:12',NULL,NULL,NULL,'0'),(31,'numeric','BigDecimal','java.math.BigDecimal','2023-02-06 08:45:12',NULL,NULL,NULL,'0'),(32,'json','String',NULL,'2023-02-06 08:45:12',NULL,NULL,NULL,'0');
/*!40000 ALTER TABLE `gen_field_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gen_group`
--

DROP TABLE IF EXISTS `gen_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gen_group` (
  `id` bigint NOT NULL,
  `group_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '分组名称',
  `group_desc` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '分组描述',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建人',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '修改人',
  `create_time` datetime DEFAULT NULL COMMENT '创建人',
  `update_time` datetime DEFAULT NULL COMMENT '修改人',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标记',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='模板分组';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gen_group`
--

LOCK TABLES `gen_group` WRITE;
/*!40000 ALTER TABLE `gen_group` DISABLE KEYS */;
INSERT INTO `gen_group` VALUES (2052882158966460417,'单表增删改查V2025001\n',NULL,'admin',NULL,'2026-05-09 06:43:42',NULL,'0');
/*!40000 ALTER TABLE `gen_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gen_table`
--

DROP TABLE IF EXISTS `gen_table`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gen_table` (
  `id` bigint NOT NULL,
  `table_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '表名',
  `class_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '类名',
  `db_type` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '数据库类型',
  `table_comment` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '说明',
  `author` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '作者',
  `email` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '邮箱',
  `package_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '项目包名',
  `version` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '项目版本号',
  `i18n` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '是否生成带有i18n 0 不带有 1带有',
  `style` bigint DEFAULT NULL COMMENT '代码风格',
  `child_table_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '子表名称',
  `main_field` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '主表关联键',
  `child_field` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '子表关联键',
  `generator_type` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '生成方式  0：zip压缩包   1：自定义目录',
  `backend_path` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '后端生成路径',
  `frontend_path` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '前端生成路径',
  `module_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '模块名',
  `function_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '功能名',
  `form_layout` tinyint DEFAULT NULL COMMENT '表单布局  1：一列   2：两列',
  `ds_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '数据源ID',
  `baseclass_id` bigint DEFAULT NULL COMMENT '基类ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `table_name` (`table_name`,`ds_name`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='代码生成表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gen_table`
--

LOCK TABLES `gen_table` WRITE;
/*!40000 ALTER TABLE `gen_table` DISABLE KEYS */;
INSERT INTO `gen_table` VALUES (2052882922191376386,'gen_group','GenGroup','NONE','模板分组','pig','sw@pigx.vip','com.pig4cloud.pig','1.0.0','0',2052882158966460417,NULL,NULL,NULL,'0','pig','pig-ui','admin','genGroup',2,'root_1',NULL,'2026-05-09 06:46:44'),(2052884080779776001,'demo','Demo','NONE','demo 表','pig','sw@pigx.vip','com.pig4cloud.pig','1.0.0','0',2052882158966460417,NULL,NULL,NULL,'1','D:\\gitee\\pig\\pig-upms\\pig-upms-biz','D:\\gitee\\pig-ui','admin','demo',2,'root_1',NULL,'2026-05-09 06:51:20');
/*!40000 ALTER TABLE `gen_table` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gen_table_column`
--

DROP TABLE IF EXISTS `gen_table_column`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gen_table_column` (
  `id` bigint NOT NULL,
  `ds_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '数据源名称',
  `table_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '表名称',
  `field_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '字段名称',
  `field_type` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '字段类型',
  `field_comment` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '字段说明',
  `attr_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '属性名',
  `attr_type` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '属性类型',
  `package_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '属性包名',
  `sort` int DEFAULT NULL COMMENT '排序',
  `auto_fill` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '自动填充  DEFAULT、INSERT、UPDATE、INSERT_UPDATE',
  `primary_pk` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '主键 0：否  1：是',
  `base_field` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '基类字段 0：否  1：是',
  `form_item` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '表单项 0：否  1：是',
  `form_required` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '表单必填 0：否  1：是',
  `form_type` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '表单类型',
  `form_validator` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '表单效验',
  `grid_item` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '列表项 0：否  1：是',
  `grid_sort` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '列表排序 0：否  1：是',
  `query_item` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '查询项 0：否  1：是',
  `query_type` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '查询方式',
  `query_form_type` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '查询表单类型',
  `field_dict` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '字典类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='代码生成表字段';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gen_table_column`
--

LOCK TABLES `gen_table_column` WRITE;
/*!40000 ALTER TABLE `gen_table_column` DISABLE KEYS */;
INSERT INTO `gen_table_column` VALUES (2052882922384314370,'root_1','gen_group','id','BIGINT',NULL,'id','Long',NULL,0,'DEFAULT','1','0','1','0','text',NULL,'1','0','0','=','text',NULL),(2052882922384314371,'root_1','gen_group','group_name','VARCHAR','分组名称','groupName','String',NULL,1,'DEFAULT','0','0','1','0','text',NULL,'1','0','0','=','text',NULL),(2052882922384314372,'root_1','gen_group','group_desc','VARCHAR','分组描述','groupDesc','String',NULL,2,'DEFAULT','0','0','1','0','text',NULL,'1','0','0','=','text',NULL),(2052882922384314373,'root_1','gen_group','create_by','VARCHAR','创建人','createBy','String',NULL,3,'INSERT','0','0','1','0','text',NULL,'0','0','0','=','text',NULL),(2052882922451423233,'root_1','gen_group','update_by','VARCHAR','修改人','updateBy','String',NULL,5,'INSERT_UPDATE','0','0','1','0','text',NULL,'0','0','0','=','text',NULL),(2052882922451423234,'root_1','gen_group','create_time','DATETIME','创建人','createTime','LocalDateTime','java.time.LocalDateTime',4,'INSERT','0','0','1','0','text',NULL,'0','0','0','=','text',NULL),(2052882922451423235,'root_1','gen_group','update_time','DATETIME','修改人','updateTime','LocalDateTime','java.time.LocalDateTime',6,'INSERT_UPDATE','0','0','1','0','text',NULL,'0','0','0','=','text',NULL),(2052882922451423236,'root_1','gen_group','del_flag','CHAR','删除标记','delFlag','String',NULL,7,'DEFAULT','0','0','1','0','text',NULL,'0','0','0','=','text',NULL),(2052884080846884865,'root_1','demo','id','BIGINT','主键','id','Long',NULL,0,'DEFAULT','1','0','1','0','text',NULL,'1','0','0','=','text',NULL),(2052884080846884866,'root_1','demo','username','VARCHAR','用户名','username','String',NULL,1,'DEFAULT','0','0','1','1','text','chinese','1','0','0','=','text',NULL),(2052884080846884867,'root_1','demo','nicename','VARCHAR','昵称','nicename','String',NULL,2,'DEFAULT','0','0','1','0','text',NULL,'1','0','0','=','text',NULL),(2052884080846884868,'root_1','demo','create_time','DATETIME','创建时间','createTime','LocalDateTime','java.time.LocalDateTime',4,'INSERT','0','0','1','0','text',NULL,'1','0','0','like','datetime',NULL),(2052884080846884869,'root_1','demo','create_by','VARCHAR','创建人','createBy','String',NULL,3,'INSERT','0','0','1','0','text',NULL,'0','0','0','=','text',NULL),(2052884080846884870,'root_1','demo','update_time','DATETIME','修改时间','updateTime','LocalDateTime','java.time.LocalDateTime',6,'INSERT_UPDATE','0','0','1','0','text',NULL,'0','0','0','=','text',NULL),(2052884080846884871,'root_1','demo','update_by','VARCHAR','更新人','updateBy','String',NULL,5,'INSERT_UPDATE','0','0','1','0','text',NULL,'0','0','0','=','text',NULL);
/*!40000 ALTER TABLE `gen_table_column` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gen_template`
--

DROP TABLE IF EXISTS `gen_template`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gen_template` (
  `id` bigint NOT NULL COMMENT '主键',
  `template_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL COMMENT '模板名称',
  `generator_path` varchar(255) COLLATE utf8mb4_general_ci NOT NULL COMMENT '模板路径',
  `template_desc` varchar(255) COLLATE utf8mb4_general_ci NOT NULL COMMENT '模板描述',
  `template_code` text COLLATE utf8mb4_general_ci NOT NULL COMMENT '模板代码',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新',
  `del_flag` char(1) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '删除标记',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建人',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='模板';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gen_template`
--

LOCK TABLES `gen_template` WRITE;
/*!40000 ALTER TABLE `gen_template` DISABLE KEYS */;
INSERT INTO `gen_template` VALUES (2052882159222312961,'ControllerV2025001\n','${backendPath}/src/main/java/${packagePath}/${moduleName}/controller/${ClassName}Controller.java','ControllerV2025001\n','package ${package}.${moduleName}.controller;\n\n#if($queryList)\nimport cn.hutool.core.util.StrUtil;\n#end\nimport cn.hutool.core.util.ArrayUtil;\nimport cn.hutool.core.collection.CollUtil;\nimport com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;\nimport com.baomidou.mybatisplus.core.toolkit.Wrappers;\nimport com.baomidou.mybatisplus.extension.plugins.pagination.Page;\nimport ${package}.common.core.util.R;\nimport ${package}.common.log.annotation.SysLog;\n#if($opensource)\nimport com.pig4cloud.plugin.excel.annotation.ResponseExcel;\nimport com.pig4cloud.plugin.excel.annotation.RequestExcel;\n#else\nimport ${package}.common.excel.annotation.ResponseExcel;\nimport ${package}.common.excel.annotation.RequestExcel;\n#end\nimport ${package}.${moduleName}.entity.${ClassName}Entity;\nimport ${package}.${moduleName}.service.${ClassName}Service;\n\nimport io.swagger.v3.oas.annotations.security.SecurityRequirement;\n#if($isSpringBoot3)\nimport ${package}.common.security.annotation.HasPermission;\nimport org.springdoc.core.annotations.ParameterObject;\n#else\nimport org.springframework.security.access.prepost.PreAuthorize;\nimport org.springdoc.api.annotations.ParameterObject;\n#end\nimport org.springframework.http.HttpHeaders;\nimport io.swagger.v3.oas.annotations.tags.Tag;\nimport io.swagger.v3.oas.annotations.Operation;\nimport lombok.RequiredArgsConstructor;\nimport org.springframework.validation.BindingResult;\nimport org.springframework.web.bind.annotation.*;\n\nimport java.util.List;\nimport java.util.Objects;\n\n/**\n * ${tableComment}\n *\n * @author ${author}\n * @date ${datetime}\n */\n@RestController\n@RequiredArgsConstructor\n@RequestMapping(\"/${functionName}\" )\n@Tag(description = \"${functionName}\" , name = \"${tableComment}管理\" )\n@SecurityRequirement(name = HttpHeaders.AUTHORIZATION)\npublic class ${ClassName}Controller {\n\n    private final  ${ClassName}Service ${className}Service;\n\n    /**\n     * 分页查询\n     * @param page 分页对象\n     * @param ${className} ${tableComment}\n     * @return\n     */\n    @Operation(summary = \"分页查询\" , description = \"分页查询\" )\n    @GetMapping(\"/page\" )\n    #if($isSpringBoot3)\n    @HasPermission(\"${moduleName}_${functionName}_view\")\n    #else\n    @PreAuthorize(\"@pms.hasPermission(\'${moduleName}_${functionName}_view\')\" )\n    #end\n    public R get${ClassName}Page(@ParameterObject Page page, @ParameterObject ${ClassName}Entity ${className}) {\n        LambdaQueryWrapper<${ClassName}Entity> wrapper = Wrappers.lambdaQuery();\n#foreach ($field in $queryList)\n#set($getAttrName=$str.getProperty($field.attrName))\n#set($var=\"${className}.$getAttrName()\")\n#if($field.attrType == \'String\')\n#set($expression=\"StrUtil.isNotBlank\")\n#else\n#set($expression=\"Objects.nonNull\")\n#end\n#if($field.queryType == \'=\')\n		wrapper.eq($expression($var),${ClassName}Entity::$getAttrName,$var);\n#elseif( $field.queryType == \'like\' )\n		wrapper.like($expression($var),${ClassName}Entity::$getAttrName,$var);\n#elseif( $field.queryType == \'!-\' )\n		wrapper.ne($expression($var),${ClassName}Entity::$getAttrName,$var);\n#elseif( $field.queryType == \'>\' )\n		wrapper.gt($expression($var),${ClassName}Entity::$getAttrName,$var);\n#elseif( $field.queryType == \'<\' )\n		wrapper.lt($expression($var),${ClassName}Entity::$getAttrName,$var);\n#elseif( $field.queryType == \'>=\' )\n		wrapper.ge($expression($var),${ClassName}Entity::$getAttrName,$var);\n#elseif( $field.queryType == \'<=\' )\n		wrapper.le($expression($var),${ClassName}Entity::$getAttrName,$var);\n#elseif( $field.queryType == \'left like\' )\n		wrapper.likeLeft($expression($var),${ClassName}Entity::$getAttrName,$var);\n#elseif( $field.queryType == \'right like\' )\n		wrapper.likeRight($expression($var),${ClassName}Entity::$getAttrName,$var);\n#end\n#end\n        return R.ok(${className}Service.page(page, wrapper));\n    }\n\n\n    /**\n     * 通过条件查询${tableComment}\n     * @param ${className} 查询条件\n     * @return R  对象列表\n     */\n    @Operation(summary = \"通过条件查询\" , description = \"通过条件查询对象\" )\n    @GetMapping(\"/details\" )\n    #if($isSpringBoot3)\n    @HasPermission(\"${moduleName}_${functionName}_view\")\n    #else\n    @PreAuthorize(\"@pms.hasPermission(\'${moduleName}_${functionName}_view\')\" )\n    #end\n    public R getDetails(@ParameterObject ${ClassName}Entity ${className}) {\n        return R.ok(${className}Service.list(Wrappers.query(${className})));\n    }\n\n    /**\n     * 新增${tableComment}\n     * @param ${className} ${tableComment}\n     * @return R\n     */\n    @Operation(summary = \"新增${tableComment}\" , description = \"新增${tableComment}\" )\n    @SysLog(\"新增${tableComment}\" )\n    @PostMapping\n    #if($isSpringBoot3)\n    @HasPermission(\"${moduleName}_${functionName}_add\")\n    #else\n    @PreAuthorize(\"@pms.hasPermission(\'${moduleName}_${functionName}_add\')\" )\n    #end\n    public R save(@RequestBody ${ClassName}Entity ${className}) {\n        return R.ok(${className}Service.save(${className}));\n    }\n\n    /**\n     * 修改${tableComment}\n     * @param ${className} ${tableComment}\n     * @return R\n     */\n    @Operation(summary = \"修改${tableComment}\" , description = \"修改${tableComment}\" )\n    @SysLog(\"修改${tableComment}\" )\n    @PutMapping\n    #if($isSpringBoot3)\n    @HasPermission(\"${moduleName}_${functionName}_edit\")\n    #else\n    @PreAuthorize(\"@pms.hasPermission(\'${moduleName}_${functionName}_edit\')\" )\n    #end\n    public R updateById(@RequestBody ${ClassName}Entity ${className}) {\n        return R.ok(${className}Service.updateById(${className}));\n    }\n\n    /**\n     * 通过id删除${tableComment}\n     * @param ids ${pk.attrName}列表\n     * @return R\n     */\n    @Operation(summary = \"通过id删除${tableComment}\" , description = \"通过id删除${tableComment}\" )\n    @SysLog(\"通过id删除${tableComment}\" )\n    @DeleteMapping\n    #if($isSpringBoot3)\n    @HasPermission(\"${moduleName}_${functionName}_del\")\n    #else\n    @PreAuthorize(\"@pms.hasPermission(\'${moduleName}_${functionName}_del\')\" )\n    #end\n    public R removeById(@RequestBody ${pk.attrType}[] ids) {\n        return R.ok(${className}Service.removeBatchByIds(CollUtil.toList(ids)));\n    }\n\n\n    /**\n     * 导出excel 表格\n     * @param ${className} 查询条件\n   	 * @param ids 导出指定ID\n     * @return excel 文件流\n     */\n    @ResponseExcel\n    @GetMapping(\"/export\")\n    #if($isSpringBoot3)\n    @HasPermission(\"${moduleName}_${functionName}_export\")\n    #else\n    @PreAuthorize(\"@pms.hasPermission(\'${moduleName}_${functionName}_export\')\" )\n    #end\n    public List<${ClassName}Entity> exportExcel(${ClassName}Entity ${className},${pk.attrType}[] ids) {\n        return ${className}Service.list(Wrappers.lambdaQuery(${className}).in(ArrayUtil.isNotEmpty(ids), ${ClassName}Entity::$str.getProperty($pk.attrName), ids));\n    }\n\n    /**\n     * 导入excel 表\n     * @param ${className}List 对象实体列表\n     * @param bindingResult 错误信息列表\n     * @return ok fail\n     */\n    @PostMapping(\"/import\")\n    #if($isSpringBoot3)\n    @HasPermission(\"${moduleName}_${functionName}_export\")\n    #else\n    @PreAuthorize(\"@pms.hasPermission(\'${moduleName}_${functionName}_export\')\" )\n    #end\n    public R importExcel(@RequestExcel List<${ClassName}Entity> ${className}List, BindingResult bindingResult) {\n        return R.ok(${className}Service.saveBatch(${className}List));\n    }\n}\n','2026-05-09 06:43:42','2026-05-09 06:43:42','0','admin',NULL),(2052882159415250946,'ServiceV2025001\n','${backendPath}/src/main/java/${packagePath}/${moduleName}/service/${ClassName}Service.java','ServiceV2025001\n','package ${package}.${moduleName}.service;\n\nimport com.baomidou.mybatisplus.extension.service.IService;\nimport ${package}.${moduleName}.entity.${ClassName}Entity;\n\npublic interface ${ClassName}Service extends IService<${ClassName}Entity> {\n\n}\n','2026-05-09 06:43:42','2026-05-09 06:43:42','0','admin',NULL),(2052882159545274369,'ServiceImplV2025001\n','${backendPath}/src/main/java/${packagePath}/${moduleName}/service/impl/${ClassName}ServiceImpl.java','ServiceImplV2025001\n','package ${package}.${moduleName}.service.impl;\n\nimport com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;\nimport ${package}.${moduleName}.entity.${ClassName}Entity;\nimport ${package}.${moduleName}.mapper.${ClassName}Mapper;\nimport ${package}.${moduleName}.service.${ClassName}Service;\nimport org.springframework.stereotype.Service;\n\n/**\n * ${tableComment}\n *\n * @author ${author}\n * @date ${datetime}\n */\n@Service\npublic class ${ClassName}ServiceImpl extends ServiceImpl<${ClassName}Mapper, ${ClassName}Entity> implements ${ClassName}Service {\n\n}\n','2026-05-09 06:43:42','2026-05-09 06:43:42','0','admin',NULL),(2052882159738212353,'实体V2025001\n','${backendPath}/src/main/java/${packagePath}/${moduleName}/entity/${ClassName}Entity.java','实体V2025001\n','package ${package}.${moduleName}.entity;\n\nimport com.baomidou.mybatisplus.annotation.*;\nimport com.baomidou.mybatisplus.extension.activerecord.Model;\nimport io.swagger.v3.oas.annotations.media.Schema;\nimport lombok.Data;\nimport lombok.EqualsAndHashCode;\n#if($isTenant)\nimport ${package}.common.core.util.TenantTable;\n#end\n#foreach($import in $importList)\nimport $import;\n#end\n\n/**\n * ${tableComment}\n *\n * @author ${author}\n * @date ${datetime}\n */\n@Data\n#if($isTenant)\n@TenantTable\n#end\n@TableName(\"${tableName}\")\n@EqualsAndHashCode(callSuper = true)\n@Schema(description = \"${tableComment}\")\npublic class ${ClassName}Entity extends Model<${ClassName}Entity> {\n\n#foreach ($field in $fieldList)\n#if(${field.fieldComment})#set($comment=${field.fieldComment})#else #set($comment=${field.attrName})#end\n\n	/**\n	* $comment\n	*/\n#if($field.primaryPk == \'1\')\n    @TableId(type = IdType.ASSIGN_ID)\n#end\n#if($field.autoFill == \'INSERT\')\n	@TableField(fill = FieldFill.INSERT)\n#elseif($field.autoFill == \'INSERT_UPDATE\')\n	@TableField(fill = FieldFill.INSERT_UPDATE)\n#elseif($field.autoFill == \'UPDATE\')\n	@TableField(fill = FieldFill.UPDATE)\n#end\n#if($field.fieldName == \'del_flag\')\n    @TableLogic\n	@TableField(fill = FieldFill.INSERT)\n#end\n    @Schema(description=\"$comment\"#if($field.hidden),hidden=$field.hidden#end)\n#if($field.formType == \'checkbox\')\n    private ${field.attrType}[] $field.attrName;\n#else\n    private $field.attrType $field.attrName;\n#end    \n#end\n}\n','2026-05-09 06:43:42','2026-05-09 06:43:42','0','admin',NULL),(2052882159868235778,'MapperV2025001\n','${backendPath}/src/main/java/${packagePath}/${moduleName}/mapper/${ClassName}Mapper.java','MapperV2025001\n','package ${package}.${moduleName}.mapper;\n\n\nimport com.baomidou.mybatisplus.core.mapper.BaseMapper;\nimport ${package}.${moduleName}.entity.${ClassName}Entity;\nimport org.apache.ibatis.annotations.Mapper;\n\n@Mapper\npublic interface ${ClassName}Mapper extends BaseMapper<${ClassName}Entity> {\n\n}\n','2026-05-09 06:43:42','2026-05-09 06:43:42','0','admin',NULL),(2052882159998259202,'Mapper.xmlV2025001\n','${backendPath}/src/main/resources/mapper/${ClassName}Mapper.xml','Mapper.xmlV2025001\n','<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<!DOCTYPE mapper PUBLIC \"-//mybatis.org//DTD Mapper 3.0//EN\" \"http://mybatis.org/dtd/mybatis-3-mapper.dtd\">\n\n<mapper namespace=\"${package}.${moduleName}.mapper.${ClassName}Mapper\">\n\n  <resultMap id=\"${className}Map\" type=\"${package}.${moduleName}.entity.${ClassName}Entity\">\n#foreach ($field in $fieldList)\n	    #if($field.primaryPk == \'1\')\n        <id property=\"$field.attrName\" column=\"$field.fieldName\"/>\n      #else\n        <result property=\"$field.attrName\" column=\"$field.fieldName\"/>\n      #end\n#end\n  </resultMap>\n</mapper>\n','2026-05-09 06:43:42','2026-05-09 06:43:42','0','admin',NULL),(2052882160132476929,'权限菜单V2025001\n','${backendPath}/menu/${functionName}_menu.sql','权限菜单V2025001\n','-- 该脚本不要直接执行， 注意维护菜单的父节点ID 默认 父节点-1 , #if(!$opensource)默认租户 1#end\n#set($menuId=${dateTool.getSystemTime()})\n\n-- 菜单SQL\ninsert into sys_menu ( menu_id,parent_id, path, permission, menu_type, icon, del_flag, create_time, sort_order, update_time, name#if(!$opensource), tenant_id#end)\nvalues (${menuId}, \'-1\', \'/${moduleName}/${functionName}/index\', \'\', \'0\', \'icon-bangzhushouji\', \'0\', null , \'8\', null , \'${tableComment}管理\'#if(!$opensource), 1#end);\n\n-- 菜单对应按钮SQL\ninsert into sys_menu ( menu_id,parent_id, permission, menu_type, path, icon, del_flag, create_time, sort_order, update_time, name#if(!$opensource), tenant_id#end)\nvalues (${math.add($menuId,1)},${menuId}, \'${moduleName}_${functionName}_view\', \'1\', null, \'1\',  \'0\', null, \'0\', null, \'${tableComment}查看\'#if(!$opensource), 1#end);\n\ninsert into sys_menu ( menu_id,parent_id, permission, menu_type, path, icon, del_flag, create_time, sort_order, update_time, name#if(!$opensource), tenant_id#end)\nvalues (${math.add($menuId,2)},${menuId}, \'${moduleName}_${functionName}_add\', \'1\', null, \'1\',  \'0\', null, \'1\', null, \'${tableComment}新增\'#if(!$opensource), 1#end);\n\ninsert into sys_menu (menu_id, parent_id, permission, menu_type, path, icon,  del_flag, create_time, sort_order, update_time, name#if(!$opensource), tenant_id#end)\nvalues (${math.add($menuId,3)},${menuId}, \'${moduleName}_${functionName}_edit\', \'1\', null, \'1\',  \'0\', null, \'2\', null, \'${tableComment}修改\'#if(!$opensource), 1#end);\n\ninsert into sys_menu (menu_id, parent_id, permission, menu_type, path, icon, del_flag, create_time, sort_order, update_time, name#if(!$opensource), tenant_id#end)\nvalues (${math.add($menuId,4)},${menuId}, \'${moduleName}_${functionName}_del\', \'1\', null, \'1\',  \'0\', null, \'3\', null, \'${tableComment}删除\'#if(!$opensource), 1#end);\n\ninsert into sys_menu ( menu_id,parent_id, permission, menu_type, path, icon, del_flag, create_time, sort_order, update_time, name#if(!$opensource), tenant_id#end)\nvalues (${math.add($menuId,5)},${menuId}, \'${moduleName}_${functionName}_export\', \'1\', null, \'1\',  \'0\', null, \'3\', null, \'导入导出\'#if(!$opensource), 1#end);','2026-05-09 06:43:42','2026-05-09 06:43:42','0','admin',NULL),(2052882160325414913,'api.tsV2025001\n','${frontendPath}/src/api/${moduleName}/${functionName}.ts','api.tsV2025001\n','import request from \"/@/utils/request\"\n\n// ========== 基础CRUD接口 ==========\n\n/**\n * 分页查询列表数据\n * @param query - 查询参数对象\n * @returns Promise<分页数据>\n */\nexport function fetchList(query?: Object) {\n  return request({\n    url: \'/${moduleName}/${functionName}/page\',\n    method: \'get\',\n    params: query\n  })\n}\n\n/**\n * 新增数据\n * @param obj - 要新增的数据对象\n * @returns Promise<boolean> - 操作结果\n */\nexport function addObj(obj?: Object) {\n  return request({\n    url: \'/${moduleName}/${functionName}\',\n    method: \'post\',\n    data: obj\n  })\n}\n\n/**\n * 获取详情数据\n * @param obj - 查询参数对象（包含ID等）\n * @returns Promise<数据详情>\n */\nexport function getObj(obj?: Object) {\n  return request({\n    url: \'/${moduleName}/${functionName}/details\',\n    method: \'get\',\n    params: obj\n  })\n}\n\n/**\n * 批量删除数据\n * @param ids - 要删除的ID数组\n * @returns Promise<操作结果>\n */\nexport function delObjs(ids?: Object) {\n  return request({\n    url: \'/${moduleName}/${functionName}\',\n    method: \'delete\',\n    data: ids\n  })\n}\n\n/**\n * 更新数据\n * @param obj - 要更新的数据对象\n * @returns Promise<操作结果>\n */\nexport function putObj(obj?: Object) {\n  return request({\n    url: \'/${moduleName}/${functionName}\',\n    method: \'put\',\n    data: obj\n  })\n}\n\n// ========== 工具函数 ==========\n\n/**\n * 验证字段值唯一性\n * @param rule - 验证规则对象\n * @param value - 要验证的值\n * @param callback - 验证回调函数\n * @param isEdit - 是否为编辑模式\n * \n * @example\n * // 在表单验证规则中使用\n * fieldName: [\n *   {\n *     validator: (rule, value, callback) => {\n *       validateExist(rule, value, callback, form.${pk.attrName} !== \'\');\n *     },\n *     trigger: \'blur\',\n *   },\n * ]\n */\nexport function validateExist(rule: any, value: any, callback: any, isEdit: boolean) {\n  // 编辑模式下跳过验证\n  if (isEdit) {\n    return callback();\n  }\n\n  // 查询是否存在相同值\n  getObj({ [rule.field]: value }).then((response) => {\n    const result = response.data;\n    if (result !== null && result.length > 0) {\n      callback(new Error(\'数据已经存在\'));\n    } else {\n      callback();\n    }\n  });\n}\n\n#if($ChildClassName)\n// ========== 子表相关接口 ==========\n\n/**\n * 删除子表数据\n * @param ids - 要删除的子表数据ID数组\n * @returns Promise<操作结果>\n */\nexport function delChildObj(ids?: Object) {\n  return request({\n    url: \'/${moduleName}/${functionName}/child\',\n    method: \'delete\',\n    data: ids\n  })\n}\n#end\n','2026-05-09 06:43:42','2026-05-09 06:43:42','0','admin',NULL),(2052882160451244034,'表格V2025001\n','${frontendPath}/src/views/${moduleName}/${functionName}/index.vue','表格V2025001\n','<template>\n  <div class=\"layout-padding\">\n    <div class=\"layout-padding-auto layout-padding-view\">\n#if($queryList)\n      <!-- 查询表单区域 -->\n      <el-row v-show=\"showSearch\">\n        <el-form :model=\"state.queryForm\" ref=\"queryRef\" :inline=\"true\" @keyup.enter=\"getDataList\">\n#foreach($field in $queryList)\n#if($field.queryFormType == \'select\')\n          <el-form-item label=\"#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" prop=\"${field.attrName}\">\n            <el-select v-model=\"state.queryForm.${field.attrName}\" placeholder=\"请选择#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\">\n#if($field.fieldDict)\n              <el-option \n                :label=\"item.label\" \n                :value=\"item.value\" \n                v-for=\"(item, index) in ${field.fieldDict}\" \n                :key=\"index\"\n              />\n#else\n              <el-option label=\"请选择\" value=\"0\" />\n#end\n            </el-select>\n          </el-form-item>\n#elseif($field.queryFormType == \'date\')\n          <el-form-item label=\"#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" prop=\"${field.attrName}\">\n            <el-date-picker \n              type=\"date\" \n              placeholder=\"请输入#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" \n              v-model=\"state.queryForm.${field.attrName}\"\n              :value-format=\"dateStr\"\n            />\n          </el-form-item>\n#elseif($field.queryFormType == \'datetime\')\n          <el-form-item label=\"#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" prop=\"${field.attrName}\">\n            <el-date-picker \n              type=\"datetime\" \n              placeholder=\"请输入#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" \n              v-model=\"state.queryForm.${field.attrName}\"\n              :value-format=\"dateTimeStr\"\n            />\n          </el-form-item>\n#elseif($field.formType == \'radio\')\n          <el-form-item label=\"#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" prop=\"${field.attrName}\">\n            <el-radio-group v-model=\"state.queryForm.${field.attrName}\">\n#if($field.fieldDict)\n              <el-radio \n                :label=\"item.value\" \n                v-for=\"(item, index) in ${field.fieldDict}\" \n                border \n                :key=\"index\"\n              >\n                {{ item.label }}\n              </el-radio>\n#else\n              <el-radio label=\"${field.fieldComment}\" border>\n                ${field.fieldComment}\n              </el-radio>\n#end\n            </el-radio-group>\n          </el-form-item>\n#else\n          <el-form-item label=\"#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" prop=\"${field.attrName}\">\n            <el-input \n              placeholder=\"请输入#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" \n              v-model=\"state.queryForm.${field.attrName}\" \n            />\n          </el-form-item>\n#end\n#end\n          <el-form-item>\n            <el-button icon=\"search\" type=\"primary\" @click=\"getDataList\">\n              查询\n            </el-button>\n            <el-button icon=\"Refresh\" @click=\"resetQuery\">重置</el-button>\n          </el-form-item>\n        </el-form>\n      </el-row>\n#end\n\n      <!-- 操作按钮区域 -->\n      <el-row>\n        <div class=\"mb8\" style=\"width: 100%\">\n          <el-button \n            icon=\"folder-add\" \n            type=\"primary\" \n            class=\"ml10\" \n            @click=\"formDialogRef.openDialog()\"\n            v-auth=\"\'${moduleName}_${functionName}_add\'\"\n          >\n            新增\n          </el-button>\n          <el-button \n            plain \n            icon=\"upload-filled\" \n            type=\"primary\" \n            class=\"ml10\" \n            @click=\"excelUploadRef.show()\" \n            v-auth=\"\'${moduleName}_${functionName}_add\'\"\n          >\n            导入\n          </el-button>\n          <el-button \n            plain \n            :disabled=\"multiple\" \n            icon=\"Delete\" \n            type=\"primary\"\n            v-auth=\"\'${moduleName}_${functionName}_del\'\" \n            @click=\"handleDelete(selectObjs.value)\"\n          >\n            删除\n          </el-button>\n          <right-toolbar \n            v-model:showSearch=\"showSearch\" \n            :export=\"\'${moduleName}_${functionName}_export\'\"\n            @exportExcel=\"exportExcel\" \n            class=\"ml10 mr20\" \n            style=\"float: right;\"\n            @queryTable=\"getDataList\"\n          />\n        </div>\n      </el-row>\n\n      <!-- 数据表格区域 -->\n      <el-table \n        :data=\"state.dataList\" \n        v-loading=\"state.loading\" \n        border \n        :cell-style=\"tableStyle.cellStyle\" \n        :header-cell-style=\"tableStyle.headerCellStyle\"\n        @selection-change=\"selectionChangHandle\"\n        @sort-change=\"sortChangeHandle\"\n      >\n        <el-table-column type=\"selection\" width=\"40\" align=\"center\" />\n        <el-table-column type=\"index\" label=\"#\" width=\"40\" />\n#foreach($field in $gridList)\n#if($field.fieldDict)\n        <el-table-column prop=\"${field.attrName}\" label=\"#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" show-overflow-tooltip>\n          <template #default=\"scope\">\n            <dict-tag :options=\"$field.fieldDict\" :value=\"scope.row.${field.attrName}\" />\n          </template>\n        </el-table-column>\n#else\n        <el-table-column \n          prop=\"${field.attrName}\" \n          label=\"#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" \n#if(${field.gridSort} == \'1\')\n          sortable=\"custom\" \n#end\n          show-overflow-tooltip\n        />\n#end\n#end\n        <el-table-column label=\"操作\" width=\"150\">\n          <template #default=\"scope\">\n            <el-button \n              icon=\"edit-pen\" \n              text \n              type=\"primary\" \n              v-auth=\"\'${moduleName}_${functionName}_edit\'\"\n              @click=\"formDialogRef.openDialog(scope.row.${pk.attrName})\"\n            >\n              编辑\n            </el-button>\n            <el-button \n              icon=\"delete\" \n              text \n              type=\"primary\" \n              v-auth=\"\'${moduleName}_${functionName}_del\'\" \n              @click=\"handleDelete([scope.row.${pk.attrName}])\"\n            >\n              删除\n            </el-button>\n          </template>\n        </el-table-column>\n      </el-table>\n\n      <!-- 分页组件 -->\n      <pagination \n        @size-change=\"sizeChangeHandle\" \n        @current-change=\"currentChangeHandle\" \n        v-bind=\"state.pagination\" \n      />\n    </div>\n\n    <!-- 编辑、新增弹窗 -->\n    <form-dialog ref=\"formDialogRef\" @refresh=\"getDataList(false)\" />\n\n    <!-- 导入excel弹窗 (需要在 upms-biz/resources/file 下维护模板) -->\n    <upload-excel\n      ref=\"excelUploadRef\"\n      title=\"导入\"\n      url=\"/${moduleName}/${functionName}/import\"\n      temp-url=\"/admin/sys-file/local/file/${functionName}.xlsx\"\n      @refreshDataList=\"getDataList\"\n    />\n  </div>\n</template>\n\n<script setup lang=\"ts\" name=\"system${ClassName}\">\n// ========== 导入声明 ==========\nimport { BasicTableProps, useTable } from \"/@/hooks/table\";\nimport { fetchList, delObjs } from \"/@/api/${moduleName}/${functionName}\";\nimport { useMessage, useMessageBox } from \"/@/hooks/message\";\nimport { useDict } from \'/@/hooks/dict\';\n\n// ========== 组件声明 ==========\n// 异步加载表单弹窗组件\nconst FormDialog = defineAsyncComponent(() => import(\'./form.vue\'));\n\n// ========== 字典数据 ==========\n#set($fieldDict=[])\n#foreach($field in $queryList)\n#if($field.fieldDict)\n#set($void=$fieldDict.add($field.fieldDict))\n#end\n#end\n#foreach($field in $gridList)\n#if($field.fieldDict)\n#set($void=$fieldDict.add($field.fieldDict))\n#end\n#end\n#if($fieldDict)\n// 加载字典数据\nconst { $dict.format($fieldDict) } = useDict($dict.quotation($fieldDict));\n#end\n\n// ========== 组件引用 ==========\nconst formDialogRef = ref();          // 表单弹窗引用\nconst excelUploadRef = ref();         // Excel上传弹窗引用\nconst queryRef = ref();               // 查询表单引用\n\n// ========== 响应式数据 ==========\nconst showSearch = ref(true);         // 是否显示搜索区域\nconst selectObjs = ref([]) as any;    // 表格多选数据\nconst multiple = ref(true);           // 是否多选\n\n// ========== 表格状态 ==========\nconst state: BasicTableProps = reactive<BasicTableProps>({\n  queryForm: {},    // 查询参数\n  pageList: fetchList // 分页查询方法\n});\n\n// ========== Hook引用 ==========\n// 表格相关Hook\nconst {\n  getDataList,\n  currentChangeHandle,\n  sizeChangeHandle,\n  sortChangeHandle,\n  downBlobFile,\n  tableStyle\n} = useTable(state);\n\n// ========== 方法定义 ==========\n/**\n * 重置查询条件\n */\nconst resetQuery = () => {\n  // 清空搜索条件\n  queryRef.value?.resetFields();\n  // 清空多选\n  selectObjs.value = [];\n  // 重新查询\n  getDataList();\n};\n\n/**\n * 导出Excel文件\n */\nconst exportExcel = () => {\n  downBlobFile(\n    \'/${moduleName}/${functionName}/export\',\n    { ...state.queryForm, ids: selectObjs.value },\n    \'${functionName}.xlsx\'\n  );\n};\n\n/**\n * 表格多选事件处理\n * @param objs 选中的数据行\n */\nconst selectionChangHandle = (objs: { $pk.attrName: string }[]) => {\n  selectObjs.value = objs.map(({ $pk.attrName }) => $pk.attrName);\n  multiple.value = !objs.length;\n};\n\n/**\n * 删除数据处理\n * @param ids 要删除的数据ID数组\n */\nconst handleDelete = async (ids: string[]) => {\n  try {\n    await useMessageBox().confirm(\'此操作将永久删除\');\n  } catch {\n    return;\n  }\n\n  try {\n    await delObjs(ids);\n    getDataList();\n    useMessage().success(\'删除成功\');\n  } catch (err: any) {\n    useMessage().error(err.msg);\n  }\n};\n</script>\n','2026-05-09 06:43:42','2026-05-09 06:43:42','0','admin',NULL),(2052882160677736449,'表单V2025001\n','${frontendPath}/src/views/${moduleName}/${functionName}/form.vue','表单V2025001\n','<template>\n  <el-dialog :title=\"form.${pk.attrName} ? \'编辑\' : \'新增\'\" v-model=\"visible\"\n    :close-on-click-modal=\"false\" draggable>\n    <el-form ref=\"dataFormRef\" :model=\"form\" :rules=\"dataRules\" formDialogRef label-width=\"90px\" v-loading=\"loading\">\n      <el-row :gutter=\"24\">\n#foreach($field in $formList)\n#if($field.attrName != ${pk.attrName})\n#if($formLayout == 1)\n        <el-col :span=\"24\" class=\"mb20\">\n#elseif($formLayout == 2)\n        <el-col :span=\"12\" class=\"mb20\">\n#end\n#if($field.formType == \'text\')\n          <el-form-item label=\"#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" prop=\"${field.attrName}\">\n            <el-input v-model=\"form.${field.attrName}\" placeholder=\"请输入#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\"/>\n          </el-form-item>\n        </el-col>\n#elseif($field.formType == \'textarea\')\n          <el-form-item label=\"#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" prop=\"${field.attrName}\">\n            <el-input type=\"textarea\" v-model=\"form.${field.attrName}\" placeholder=\"请输入#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\"/>\n          </el-form-item>\n        </el-col>\n#elseif($field.formType == \'select\')\n          <el-form-item label=\"#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" prop=\"${field.attrName}\">\n            <el-select v-model=\"form.${field.attrName}\" placeholder=\"请选择#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\">\n#if($field.fieldDict)\n              <el-option :value=\"item.value\" :label=\"item.label\" v-for=\"(item, index) in ${field.fieldDict}\" :key=\"index\"></el-option>\n#else\n              <el-option label=\"请选择\" value=\"0\"></el-option>\n#end\n            </el-select>\n          </el-form-item>\n        </el-col>\n#elseif($field.formType == \'radio\')\n          <el-form-item label=\"#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" prop=\"${field.attrName}\">\n            <el-radio-group v-model=\"form.${field.attrName}\">\n#if($field.fieldDict)\n              <el-radio :label=\"item.value\" v-for=\"(item, index) in ${field.fieldDict}\" border :key=\"index\">{{ item.label }}</el-radio>\n#else\n              <el-radio label=\"${field.fieldComment}\" border>${field.fieldComment}</el-radio>\n#end\n            </el-radio-group>\n          </el-form-item>\n        </el-col>\n#elseif($field.formType == \'checkbox\')\n          <el-form-item label=\"#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" prop=\"${field.attrName}\">\n            <el-checkbox-group v-model=\"form.${field.attrName}\">\n#if($field.fieldDict)\n              <el-checkbox :label=\"item.value\" v-for=\"(item, index) in ${field.fieldDict}\" :key=\"index\">{{ item.label }}</el-checkbox>\n#else\n              <el-checkbox label=\"启用\" name=\"type\"></el-checkbox>\n              <el-checkbox label=\"禁用\" name=\"type\"></el-checkbox>\n#end\n            </el-checkbox-group>\n          </el-form-item>\n        </el-col>\n#elseif($field.formType == \'date\')\n          <el-form-item label=\"#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" prop=\"${field.attrName}\">\n            <el-date-picker type=\"date\" placeholder=\"请选择#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" v-model=\"form.${field.attrName}\" :value-format=\"dateStr\"></el-date-picker>\n          </el-form-item>\n        </el-col>\n#elseif($field.formType == \'datetime\')\n          <el-form-item label=\"#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" prop=\"${field.attrName}\">\n            <el-date-picker type=\"datetime\" placeholder=\"请选择#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" v-model=\"form.${field.attrName}\" :value-format=\"dateTimeStr\"></el-date-picker>\n          </el-form-item>\n        </el-col>\n#elseif($field.formType == \'number\')\n          <el-form-item label=\"#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" prop=\"${field.attrName}\">\n            <el-input-number :min=\"1\" :max=\"1000\" v-model=\"form.${field.attrName}\" placeholder=\"请输入#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\"></el-input-number>\n          </el-form-item>\n        </el-col>\n#elseif($field.formType == \'upload-file\')\n          <el-form-item label=\"#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" prop=\"${field.attrName}\">\n            <upload-file v-model=\"form.${field.attrName}\"></upload-file>\n          </el-form-item>\n        </el-col>\n#elseif($field.formType == \'upload-img\')\n          <el-form-item label=\"#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" prop=\"${field.attrName}\">\n            <upload-img v-model:imageUrl=\"form.${field.attrName}\"></upload-img>\n          </el-form-item>\n        </el-col>\n#elseif($field.formType == \'editor\')\n          <el-form-item label=\"#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" prop=\"${field.attrName}\">\n            <editor v-if=\"visible\" v-model:get-html=\"form.${field.attrName}\" placeholder=\"请输入#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\"></editor>\n          </el-form-item>\n        </el-col>\n#else\n          <el-form-item label=\"#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\" prop=\"${field.attrName}\">\n            <el-input v-model=\"form.${field.attrName}\" placeholder=\"请输入#if(${field.fieldComment})${field.fieldComment}#else${field.attrName}#end\"/>\n          </el-form-item>\n        </el-col>\n#end\n#end\n#end\n      </el-row>\n    </el-form>\n    <template #footer>\n      <span class=\"dialog-footer\">\n        <el-button @click=\"visible = false\">取 消</el-button>\n        <el-button type=\"primary\" @click=\"onSubmit\" :disabled=\"loading\">确 认</el-button>\n      </span>\n    </template>\n  </el-dialog>\n</template>\n\n<script setup lang=\"ts\" name=\"${ClassName}Dialog\">\n// ========== 1. 导入语句 ==========\nimport { useDict } from \'/@/hooks/dict\';\nimport { rule } from \'/@/utils/validate\';\nimport { useMessage } from \"/@/hooks/message\";\nimport { getObj, addObj, putObj, validateExist } from \'/@/api/${moduleName}/${functionName}\';\n\n// ========== 2. 组件定义 ==========\n// 定义组件事件\nconst emit = defineEmits([\'refresh\']);\n\n// ========== 3. 响应式数据定义 ==========\n// 基础响应式变量\nconst dataFormRef = ref(); // 表单引用\nconst visible = ref(false); // 弹窗显示状态\nconst loading = ref(false); // 加载状态\n\n// 表单数据对象\nconst form = reactive({\n#if(!$formList.contains(${pk.attrName}))\n  ${pk.attrName}: \'\', // 主键\n#end\n#foreach($field in $formList)\n#if($field.formType == \'number\')\n  ${field.attrName}: 0, // ${field.fieldComment}\n#elseif($field.formType == \'checkbox\')\n  ${field.attrName}: [], // ${field.fieldComment}\n#else\n  ${field.attrName}: \'\', // ${field.fieldComment}\n#end\n#end\n});\n\n// ========== 4. 字典数据处理 ==========\n#set($fieldDict=[])\n#foreach($field in $gridList)\n#if($field.fieldDict)\n#set($void=$fieldDict.add($field.fieldDict))\n#end\n#end\n#if($fieldDict && $fieldDict.size() > 0)\n// 加载字典数据\nconst { $dict.format($fieldDict) } = useDict($dict.quotation($fieldDict));\n#end\n\n// ========== 5. 表单校验规则 ==========\nconst dataRules = ref({\n#foreach($field in $formList)\n#if($field.formRequired == \'1\' && $field.formValidator == \'duplicate\')\n  ${field.attrName}: [\n    { required: true, message: \'${field.fieldComment}不能为空\', trigger: \'blur\' },\n    {\n      validator: (rule: any, value: any, callback: any) => {\n        // 重复性校验（编辑时跳过）\n        validateExist(rule, value, callback, form.${pk.attrName} !== \'\');\n      },\n      trigger: \'blur\',\n    }\n  ],\n#elseif($field.formRequired == \'1\' && $field.formValidator)\n  ${field.attrName}: [\n    { required: true, message: \'${field.fieldComment}不能为空\', trigger: \'blur\' },\n    { validator: rule.${field.formValidator}, trigger: \'blur\' }\n  ],\n#elseif($field.formRequired == \'1\')\n  ${field.attrName}: [\n    { required: true, message: \'${field.fieldComment}不能为空\', trigger: \'blur\' }\n  ],\n#elseif($field.formValidator)\n  ${field.attrName}: [\n    { validator: rule.${field.formValidator}, trigger: \'blur\' }\n  ],\n#end\n#end\n});\n\n// ========== 6. 方法定义 ==========\n// 获取详情数据\nconst get${ClassName}Data = async (id: string) => {\n  try {\n    loading.value = true;\n    const { data } = await getObj({ ${pk.attrName}: id });\n    // 直接将第一条数据赋值给表单\n    Object.assign(form, data[0]);\n  } catch (error) {\n    useMessage().error(\'获取数据失败\');\n  } finally {\n    loading.value = false;\n  }\n};\n\n// 打开弹窗方法\nconst openDialog = (id: string) => {\n  visible.value = true;\n  form.${pk.attrName} = \'\';\n\n  // 重置表单数据\n  nextTick(() => {\n    dataFormRef.value?.resetFields();\n  });\n\n  // 获取${ClassName}信息\n  if (id) {\n    form.${pk.attrName} = id;\n    get${ClassName}Data(id);\n  }\n};\n\n// 提交表单方法\nconst onSubmit = async () => {\n  loading.value = true; // 防止重复提交\n  \n  // 表单校验\n  const valid = await dataFormRef.value.validate().catch(() => {});\n  if (!valid) {\n    loading.value = false;\n    return false;\n  }\n\n  try {\n    // 根据是否有ID判断是新增还是修改\n    form.${pk.attrName} ? await putObj(form) : await addObj(form);\n    useMessage().success(form.${pk.attrName} ? \'修改成功\' : \'添加成功\');\n    visible.value = false;\n    emit(\'refresh\'); // 通知父组件刷新列表\n  } catch (err: any) {\n    useMessage().error(err.msg);\n  } finally {\n    loading.value = false;\n  }\n};\n\n// ========== 7. 对外暴露 ==========\n// 暴露方法给父组件\ndefineExpose({\n  openDialog\n});\n</script> ','2026-05-09 06:43:42','2026-05-09 06:43:42','0','admin',NULL);
/*!40000 ALTER TABLE `gen_template` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gen_template_group`
--

DROP TABLE IF EXISTS `gen_template_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gen_template_group` (
  `group_id` bigint NOT NULL COMMENT '分组id',
  `template_id` bigint NOT NULL COMMENT '模板id',
  PRIMARY KEY (`group_id`,`template_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='模板分组关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gen_template_group`
--

LOCK TABLES `gen_template_group` WRITE;
/*!40000 ALTER TABLE `gen_template_group` DISABLE KEYS */;
INSERT INTO `gen_template_group` VALUES (2052882158966460417,2052882159222312961),(2052882158966460417,2052882159415250946),(2052882158966460417,2052882159545274369),(2052882158966460417,2052882159738212353),(2052882158966460417,2052882159868235778),(2052882158966460417,2052882159998259202),(2052882158966460417,2052882160132476929),(2052882158966460417,2052882160325414913),(2052882158966460417,2052882160451244034),(2052882158966460417,2052882160677736449);
/*!40000 ALTER TABLE `gen_template_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_BLOB_TRIGGERS`
--

DROP TABLE IF EXISTS `QRTZ_BLOB_TRIGGERS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_BLOB_TRIGGERS` (
  `SCHED_NAME` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  `TRIGGER_NAME` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `TRIGGER_GROUP` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `BLOB_DATA` blob,
  PRIMARY KEY (`SCHED_NAME`,`TRIGGER_NAME`,`TRIGGER_GROUP`),
  CONSTRAINT `qrtz_blob_triggers_ibfk_1` FOREIGN KEY (`SCHED_NAME`, `TRIGGER_NAME`, `TRIGGER_GROUP`) REFERENCES `QRTZ_TRIGGERS` (`SCHED_NAME`, `TRIGGER_NAME`, `TRIGGER_GROUP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_BLOB_TRIGGERS`
--

LOCK TABLES `QRTZ_BLOB_TRIGGERS` WRITE;
/*!40000 ALTER TABLE `QRTZ_BLOB_TRIGGERS` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_BLOB_TRIGGERS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_CALENDARS`
--

DROP TABLE IF EXISTS `QRTZ_CALENDARS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_CALENDARS` (
  `SCHED_NAME` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  `CALENDAR_NAME` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `CALENDAR` blob NOT NULL,
  PRIMARY KEY (`SCHED_NAME`,`CALENDAR_NAME`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_CALENDARS`
--

LOCK TABLES `QRTZ_CALENDARS` WRITE;
/*!40000 ALTER TABLE `QRTZ_CALENDARS` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_CALENDARS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_CRON_TRIGGERS`
--

DROP TABLE IF EXISTS `QRTZ_CRON_TRIGGERS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_CRON_TRIGGERS` (
  `SCHED_NAME` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  `TRIGGER_NAME` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `TRIGGER_GROUP` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `CRON_EXPRESSION` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `TIME_ZONE_ID` varchar(80) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`SCHED_NAME`,`TRIGGER_NAME`,`TRIGGER_GROUP`),
  CONSTRAINT `qrtz_cron_triggers_ibfk_1` FOREIGN KEY (`SCHED_NAME`, `TRIGGER_NAME`, `TRIGGER_GROUP`) REFERENCES `QRTZ_TRIGGERS` (`SCHED_NAME`, `TRIGGER_NAME`, `TRIGGER_GROUP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_CRON_TRIGGERS`
--

LOCK TABLES `QRTZ_CRON_TRIGGERS` WRITE;
/*!40000 ALTER TABLE `QRTZ_CRON_TRIGGERS` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_CRON_TRIGGERS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_FIRED_TRIGGERS`
--

DROP TABLE IF EXISTS `QRTZ_FIRED_TRIGGERS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_FIRED_TRIGGERS` (
  `SCHED_NAME` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  `ENTRY_ID` varchar(95) COLLATE utf8mb4_general_ci NOT NULL,
  `TRIGGER_NAME` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `TRIGGER_GROUP` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `INSTANCE_NAME` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `FIRED_TIME` bigint NOT NULL,
  `SCHED_TIME` bigint NOT NULL,
  `PRIORITY` int NOT NULL,
  `STATE` varchar(16) COLLATE utf8mb4_general_ci NOT NULL,
  `JOB_NAME` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `JOB_GROUP` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `IS_NONCONCURRENT` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `REQUESTS_RECOVERY` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`SCHED_NAME`,`ENTRY_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_FIRED_TRIGGERS`
--

LOCK TABLES `QRTZ_FIRED_TRIGGERS` WRITE;
/*!40000 ALTER TABLE `QRTZ_FIRED_TRIGGERS` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_FIRED_TRIGGERS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_JOB_DETAILS`
--

DROP TABLE IF EXISTS `QRTZ_JOB_DETAILS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_JOB_DETAILS` (
  `SCHED_NAME` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  `JOB_NAME` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `JOB_GROUP` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `DESCRIPTION` varchar(250) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `JOB_CLASS_NAME` varchar(250) COLLATE utf8mb4_general_ci NOT NULL,
  `IS_DURABLE` varchar(1) COLLATE utf8mb4_general_ci NOT NULL,
  `IS_NONCONCURRENT` varchar(1) COLLATE utf8mb4_general_ci NOT NULL,
  `IS_UPDATE_DATA` varchar(1) COLLATE utf8mb4_general_ci NOT NULL,
  `REQUESTS_RECOVERY` varchar(1) COLLATE utf8mb4_general_ci NOT NULL,
  `JOB_DATA` blob,
  PRIMARY KEY (`SCHED_NAME`,`JOB_NAME`,`JOB_GROUP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_JOB_DETAILS`
--

LOCK TABLES `QRTZ_JOB_DETAILS` WRITE;
/*!40000 ALTER TABLE `QRTZ_JOB_DETAILS` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_JOB_DETAILS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_LOCKS`
--

DROP TABLE IF EXISTS `QRTZ_LOCKS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_LOCKS` (
  `SCHED_NAME` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  `LOCK_NAME` varchar(40) COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`SCHED_NAME`,`LOCK_NAME`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_LOCKS`
--

LOCK TABLES `QRTZ_LOCKS` WRITE;
/*!40000 ALTER TABLE `QRTZ_LOCKS` DISABLE KEYS */;
INSERT INTO `QRTZ_LOCKS` VALUES ('clusteredScheduler','STATE_ACCESS'),('clusteredScheduler','TRIGGER_ACCESS');
/*!40000 ALTER TABLE `QRTZ_LOCKS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_PAUSED_TRIGGER_GRPS`
--

DROP TABLE IF EXISTS `QRTZ_PAUSED_TRIGGER_GRPS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_PAUSED_TRIGGER_GRPS` (
  `SCHED_NAME` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  `TRIGGER_GROUP` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`SCHED_NAME`,`TRIGGER_GROUP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_PAUSED_TRIGGER_GRPS`
--

LOCK TABLES `QRTZ_PAUSED_TRIGGER_GRPS` WRITE;
/*!40000 ALTER TABLE `QRTZ_PAUSED_TRIGGER_GRPS` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_PAUSED_TRIGGER_GRPS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_SCHEDULER_STATE`
--

DROP TABLE IF EXISTS `QRTZ_SCHEDULER_STATE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_SCHEDULER_STATE` (
  `SCHED_NAME` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  `INSTANCE_NAME` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `LAST_CHECKIN_TIME` bigint NOT NULL,
  `CHECKIN_INTERVAL` bigint NOT NULL,
  PRIMARY KEY (`SCHED_NAME`,`INSTANCE_NAME`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_SCHEDULER_STATE`
--

LOCK TABLES `QRTZ_SCHEDULER_STATE` WRITE;
/*!40000 ALTER TABLE `QRTZ_SCHEDULER_STATE` DISABLE KEYS */;
INSERT INTO `QRTZ_SCHEDULER_STATE` VALUES ('clusteredScheduler','LAPTOP-MVT7703J1778281489343',1778281767233,30000);
/*!40000 ALTER TABLE `QRTZ_SCHEDULER_STATE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_SIMPLE_TRIGGERS`
--

DROP TABLE IF EXISTS `QRTZ_SIMPLE_TRIGGERS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_SIMPLE_TRIGGERS` (
  `SCHED_NAME` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  `TRIGGER_NAME` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `TRIGGER_GROUP` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `REPEAT_COUNT` bigint NOT NULL,
  `REPEAT_INTERVAL` bigint NOT NULL,
  `TIMES_TRIGGERED` bigint NOT NULL,
  PRIMARY KEY (`SCHED_NAME`,`TRIGGER_NAME`,`TRIGGER_GROUP`),
  CONSTRAINT `qrtz_simple_triggers_ibfk_1` FOREIGN KEY (`SCHED_NAME`, `TRIGGER_NAME`, `TRIGGER_GROUP`) REFERENCES `QRTZ_TRIGGERS` (`SCHED_NAME`, `TRIGGER_NAME`, `TRIGGER_GROUP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_SIMPLE_TRIGGERS`
--

LOCK TABLES `QRTZ_SIMPLE_TRIGGERS` WRITE;
/*!40000 ALTER TABLE `QRTZ_SIMPLE_TRIGGERS` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_SIMPLE_TRIGGERS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_SIMPROP_TRIGGERS`
--

DROP TABLE IF EXISTS `QRTZ_SIMPROP_TRIGGERS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_SIMPROP_TRIGGERS` (
  `SCHED_NAME` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  `TRIGGER_NAME` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `TRIGGER_GROUP` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `STR_PROP_1` varchar(512) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `STR_PROP_2` varchar(512) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `STR_PROP_3` varchar(512) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `INT_PROP_1` int DEFAULT NULL,
  `INT_PROP_2` int DEFAULT NULL,
  `LONG_PROP_1` bigint DEFAULT NULL,
  `LONG_PROP_2` bigint DEFAULT NULL,
  `DEC_PROP_1` decimal(13,4) DEFAULT NULL,
  `DEC_PROP_2` decimal(13,4) DEFAULT NULL,
  `BOOL_PROP_1` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `BOOL_PROP_2` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`SCHED_NAME`,`TRIGGER_NAME`,`TRIGGER_GROUP`),
  CONSTRAINT `qrtz_simprop_triggers_ibfk_1` FOREIGN KEY (`SCHED_NAME`, `TRIGGER_NAME`, `TRIGGER_GROUP`) REFERENCES `QRTZ_TRIGGERS` (`SCHED_NAME`, `TRIGGER_NAME`, `TRIGGER_GROUP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_SIMPROP_TRIGGERS`
--

LOCK TABLES `QRTZ_SIMPROP_TRIGGERS` WRITE;
/*!40000 ALTER TABLE `QRTZ_SIMPROP_TRIGGERS` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_SIMPROP_TRIGGERS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `QRTZ_TRIGGERS`
--

DROP TABLE IF EXISTS `QRTZ_TRIGGERS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QRTZ_TRIGGERS` (
  `SCHED_NAME` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  `TRIGGER_NAME` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `TRIGGER_GROUP` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `JOB_NAME` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `JOB_GROUP` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `DESCRIPTION` varchar(250) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `NEXT_FIRE_TIME` bigint DEFAULT NULL,
  `PREV_FIRE_TIME` bigint DEFAULT NULL,
  `PRIORITY` int DEFAULT NULL,
  `TRIGGER_STATE` varchar(16) COLLATE utf8mb4_general_ci NOT NULL,
  `TRIGGER_TYPE` varchar(8) COLLATE utf8mb4_general_ci NOT NULL,
  `START_TIME` bigint NOT NULL,
  `END_TIME` bigint DEFAULT NULL,
  `CALENDAR_NAME` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `MISFIRE_INSTR` smallint DEFAULT NULL,
  `JOB_DATA` blob,
  PRIMARY KEY (`SCHED_NAME`,`TRIGGER_NAME`,`TRIGGER_GROUP`),
  KEY `SCHED_NAME` (`SCHED_NAME`,`JOB_NAME`,`JOB_GROUP`),
  CONSTRAINT `qrtz_triggers_ibfk_1` FOREIGN KEY (`SCHED_NAME`, `JOB_NAME`, `JOB_GROUP`) REFERENCES `QRTZ_JOB_DETAILS` (`SCHED_NAME`, `JOB_NAME`, `JOB_GROUP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `QRTZ_TRIGGERS`
--

LOCK TABLES `QRTZ_TRIGGERS` WRITE;
/*!40000 ALTER TABLE `QRTZ_TRIGGERS` DISABLE KEYS */;
/*!40000 ALTER TABLE `QRTZ_TRIGGERS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_dept`
--

DROP TABLE IF EXISTS `sys_dept`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dept` (
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  `name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '部门名称',
  `sort_order` int NOT NULL DEFAULT '0' COMMENT '排序',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建人',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '修改人',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '修改时间',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标志',
  `parent_id` bigint DEFAULT NULL COMMENT '父级部门ID',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='部门管理';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dept`
--

LOCK TABLES `sys_dept` WRITE;
/*!40000 ALTER TABLE `sys_dept` DISABLE KEYS */;
INSERT INTO `sys_dept` VALUES (1,'总裁办',1,'admin','admin','2023-04-03 13:04:47','2023-04-03 13:07:49','0',0),(2,'技术部',2,'admin','admin','2023-04-03 13:04:47','2023-04-03 13:04:47','0',1),(3,'市场部',3,'admin','admin','2023-04-03 13:04:47','2023-04-03 13:04:47','0',1),(4,'销售部',4,'admin','admin','2023-04-03 13:04:47','2023-04-03 13:04:47','0',1),(5,'财务部',5,'admin','admin','2023-04-03 13:04:47','2023-04-03 13:04:47','0',1),(6,'人事行政部',6,'admin','admin','2023-04-03 13:04:47','2023-04-03 13:53:36','1',1),(7,'研发部',7,'admin','admin','2023-04-03 13:04:47','2023-04-03 13:04:47','0',2),(8,'UI设计部',11,'admin','admin','2023-04-03 13:04:47','2023-04-03 13:04:47','0',7),(9,'产品部',12,'admin','admin','2023-04-03 13:04:47','2023-04-03 13:04:47','0',2),(10,'渠道部',13,'admin','admin','2023-04-03 13:04:47','2023-04-03 13:04:47','0',3),(11,'推广部',14,'admin','admin','2023-04-03 13:04:47','2023-04-03 13:04:47','0',3),(12,'客服部',15,'admin','admin','2023-04-03 13:04:47','2023-04-03 13:04:47','0',4),(13,'财务会计部',16,'admin','admin','2023-04-03 13:04:47','2023-04-03 13:04:47','0',5),(14,'审计风控部',17,'admin','admin','2023-04-03 13:04:47','2023-04-03 14:06:57','0',5);
/*!40000 ALTER TABLE `sys_dept` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_dict`
--

DROP TABLE IF EXISTS `sys_dict`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dict` (
  `id` bigint NOT NULL COMMENT '编号',
  `dict_type` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '字典类型',
  `description` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '描述',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建人',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '修改人',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remarks` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注信息',
  `system_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '系统标志',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标志',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `sys_dict_del_flag` (`del_flag`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='字典表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dict`
--

LOCK TABLES `sys_dict` WRITE;
/*!40000 ALTER TABLE `sys_dict` DISABLE KEYS */;
INSERT INTO `sys_dict` VALUES (1,'log_type','日志类型',' ',' ','2019-03-19 11:06:44','2019-03-19 11:06:44','异常、正常','1','0'),(2,'social_type','社交登录',' ',' ','2019-03-19 11:09:44','2019-03-19 11:09:44','微信、QQ','1','0'),(3,'job_type','定时任务类型',' ',' ','2019-03-19 11:22:21','2019-03-19 11:22:21','quartz','1','0'),(4,'job_status','定时任务状态',' ',' ','2019-03-19 11:24:57','2019-03-19 11:24:57','发布状态、运行状态','1','0'),(5,'job_execute_status','定时任务执行状态',' ',' ','2019-03-19 11:26:15','2019-03-19 11:26:15','正常、异常','1','0'),(6,'misfire_policy','定时任务错失执行策略',' ',' ','2019-03-19 11:27:19','2019-03-19 11:27:19','周期','1','0'),(7,'gender','性别',' ',' ','2019-03-27 13:44:06','2019-03-27 13:44:06','微信用户性别','1','0'),(8,'subscribe','订阅状态',' ',' ','2019-03-27 13:48:33','2019-03-27 13:48:33','公众号订阅状态','1','0'),(9,'response_type','回复',' ',' ','2019-03-28 21:29:21','2019-03-28 21:29:21','微信消息是否已回复','1','0'),(10,'param_type','参数配置',' ',' ','2019-04-29 18:20:47','2019-04-29 18:20:47','检索、原文、报表、安全、文档、消息、其他','1','0'),(11,'status_type','租户状态',' ',' ','2019-05-15 16:31:08','2019-05-15 16:31:08','租户状态','1','0'),(12,'dict_type','字典类型',' ',' ','2019-05-16 14:16:20','2019-05-16 14:20:16','系统类不能修改','1','0'),(13,'channel_type','支付类型',' ',' ','2019-05-16 14:16:20','2019-05-16 14:20:16','系统类不能修改','1','0'),(14,'grant_types','授权类型',' ',' ','2019-08-13 07:34:10','2019-08-13 07:34:10',NULL,'1','0'),(15,'style_type','前端风格',' ',' ','2020-02-07 03:49:28','2020-02-07 03:50:40','0-Avue 1-element','1','0'),(16,'captcha_flag_types','验证码开关',' ',' ','2020-11-18 06:53:25','2020-11-18 06:53:25','是否校验验证码','1','0'),(17,'enc_flag_types','前端密码加密',' ',' ','2020-11-18 06:54:44','2020-11-18 06:54:44','前端密码是否加密传输','1','0'),(18,'lock_flag','用户状态','admin',' ','2023-02-01 16:55:31',NULL,NULL,'1','0'),(19,'ds_config_type','数据连接类型','admin',' ','2023-02-06 18:36:59',NULL,NULL,'1','0'),(20,'common_status','通用状态','admin',' ','2023-02-09 11:02:08',NULL,NULL,'1','0'),(21,'app_social_type','app社交登录','admin',' ','2023-02-10 11:11:06',NULL,'app社交登录','1','0'),(22,'yes_no_type','是否','admin',' ','2023-02-20 23:25:04',NULL,NULL,'1','0'),(23,'repType','微信消息类型','admin',' ','2023-02-24 15:08:25',NULL,NULL,'0','0'),(24,'leave_status','请假状态','admin',' ','2023-03-02 22:50:15',NULL,NULL,'0','0'),(25,'schedule_type','日程类型','admin',' ','2023-03-06 14:49:18',NULL,NULL,'0','0'),(26,'schedule_status','日程状态','admin',' ','2023-03-06 14:52:57',NULL,NULL,'0','0'),(27,'ds_type','代码生成器支持的数据库类型','admin',' ','2023-03-12 09:57:59',NULL,NULL,'1','0');
/*!40000 ALTER TABLE `sys_dict` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_dict_item`
--

DROP TABLE IF EXISTS `sys_dict_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dict_item` (
  `id` bigint NOT NULL COMMENT '编号',
  `dict_id` bigint NOT NULL COMMENT '字典ID',
  `item_value` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '字典项值',
  `label` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '字典项名称',
  `dict_type` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '字典类型',
  `description` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '字典项描述',
  `sort_order` int NOT NULL DEFAULT '0' COMMENT '排序（升序）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建人',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '修改人',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remarks` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注信息',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标志',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `sys_dict_value` (`item_value`) USING BTREE,
  KEY `sys_dict_label` (`label`) USING BTREE,
  KEY `sys_dict_item_del_flag` (`del_flag`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='字典项';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dict_item`
--

LOCK TABLES `sys_dict_item` WRITE;
/*!40000 ALTER TABLE `sys_dict_item` DISABLE KEYS */;
INSERT INTO `sys_dict_item` VALUES (1,1,'9','异常','log_type','日志异常',1,' ',' ','2019-03-19 11:08:59','2019-03-25 12:49:13','','0'),(2,1,'0','正常','log_type','日志正常',0,' ',' ','2019-03-19 11:09:17','2019-03-25 12:49:18','','0'),(3,2,'WX','微信','social_type','微信登录',0,' ',' ','2019-03-19 11:10:02','2019-03-25 12:49:36','','0'),(4,2,'QQ','QQ','social_type','QQ登录',1,' ',' ','2019-03-19 11:10:14','2019-03-25 12:49:36','','0'),(5,3,'1','java类','job_type','java类',1,' ',' ','2019-03-19 11:22:37','2019-03-25 12:49:36','','0'),(6,3,'2','spring bean','job_type','spring bean容器实例',2,' ',' ','2019-03-19 11:23:05','2019-03-25 12:49:36','','0'),(7,3,'9','其他','job_type','其他类型',9,' ',' ','2019-03-19 11:23:31','2019-03-25 12:49:36','','0'),(8,3,'3','Rest 调用','job_type','Rest 调用',3,' ',' ','2019-03-19 11:23:57','2019-03-25 12:49:36','','0'),(9,3,'4','jar','job_type','jar类型',4,' ',' ','2019-03-19 11:24:20','2019-03-25 12:49:36','','0'),(10,4,'1','未发布','job_status','未发布',1,' ',' ','2019-03-19 11:25:18','2019-03-25 12:49:36','','0'),(11,4,'2','运行中','job_status','运行中',2,' ',' ','2019-03-19 11:25:31','2019-03-25 12:49:36','','0'),(12,4,'3','暂停','job_status','暂停',3,' ',' ','2019-03-19 11:25:42','2019-03-25 12:49:36','','0'),(13,5,'0','正常','job_execute_status','正常',0,' ',' ','2019-03-19 11:26:27','2019-03-25 12:49:36','','0'),(14,5,'1','异常','job_execute_status','异常',1,' ',' ','2019-03-19 11:26:41','2019-03-25 12:49:36','','0'),(15,6,'1','错失周期立即执行','misfire_policy','错失周期立即执行',1,' ',' ','2019-03-19 11:27:45','2019-03-25 12:49:36','','0'),(16,6,'2','错失周期执行一次','misfire_policy','错失周期执行一次',2,' ',' ','2019-03-19 11:27:57','2019-03-25 12:49:36','','0'),(17,6,'3','下周期执行','misfire_policy','下周期执行',3,' ',' ','2019-03-19 11:28:08','2019-03-25 12:49:36','','0'),(18,7,'1','男','gender','微信-男',0,' ',' ','2019-03-27 13:45:13','2019-03-27 13:45:13','微信-男','0'),(19,7,'2','女','gender','女-微信',1,' ',' ','2019-03-27 13:45:34','2019-03-27 13:45:34','女-微信','0'),(20,7,'0','未知','gender','x性别未知',3,' ',' ','2019-03-27 13:45:57','2019-03-27 13:45:57','x性别未知','0'),(21,8,'0','未关注','subscribe','公众号-未关注',0,' ',' ','2019-03-27 13:49:07','2019-03-27 13:49:07','公众号-未关注','0'),(22,8,'1','已关注','subscribe','公众号-已关注',1,' ',' ','2019-03-27 13:49:26','2019-03-27 13:49:26','公众号-已关注','0'),(23,9,'0','未回复','response_type','微信消息-未回复',0,' ',' ','2019-03-28 21:29:47','2019-03-28 21:29:47','微信消息-未回复','0'),(24,9,'1','已回复','response_type','微信消息-已回复',1,' ',' ','2019-03-28 21:30:08','2019-03-28 21:30:08','微信消息-已回复','0'),(25,10,'1','检索','param_type','检索',0,' ',' ','2019-04-29 18:22:17','2019-04-29 18:22:17','检索','0'),(26,10,'2','原文','param_type','原文',0,' ',' ','2019-04-29 18:22:27','2019-04-29 18:22:27','原文','0'),(27,10,'3','报表','param_type','报表',0,' ',' ','2019-04-29 18:22:36','2019-04-29 18:22:36','报表','0'),(28,10,'4','安全','param_type','安全',0,' ',' ','2019-04-29 18:22:46','2019-04-29 18:22:46','安全','0'),(29,10,'5','文档','param_type','文档',0,' ',' ','2019-04-29 18:22:56','2019-04-29 18:22:56','文档','0'),(30,10,'6','消息','param_type','消息',0,' ',' ','2019-04-29 18:23:05','2019-04-29 18:23:05','消息','0'),(31,10,'9','其他','param_type','其他',0,' ',' ','2019-04-29 18:23:16','2019-04-29 18:23:16','其他','0'),(32,10,'0','默认','param_type','默认',0,' ',' ','2019-04-29 18:23:30','2019-04-29 18:23:30','默认','0'),(33,11,'0','正常','status_type','状态正常',0,' ',' ','2019-05-15 16:31:34','2019-05-16 22:30:46','状态正常','0'),(34,11,'9','冻结','status_type','状态冻结',1,' ',' ','2019-05-15 16:31:56','2019-05-16 22:30:50','状态冻结','0'),(35,12,'1','系统类','dict_type','系统类字典',0,' ',' ','2019-05-16 14:20:40','2019-05-16 14:20:40','不能修改删除','0'),(36,12,'0','业务类','dict_type','业务类字典',0,' ',' ','2019-05-16 14:20:59','2019-05-16 14:20:59','可以修改','0'),(37,2,'GITEE','码云','social_type','码云',2,' ',' ','2019-06-28 09:59:12','2019-06-28 09:59:12','码云','0'),(38,2,'OSC','开源中国','social_type','开源中国登录',2,' ',' ','2019-06-28 10:04:32','2019-06-28 10:04:32','','0'),(39,14,'password','密码模式','grant_types','支持oauth密码模式',0,' ',' ','2019-08-13 07:35:28','2019-08-13 07:35:28',NULL,'0'),(40,14,'authorization_code','授权码模式','grant_types','oauth2 授权码模式',1,' ',' ','2019-08-13 07:36:07','2019-08-13 07:36:07',NULL,'0'),(41,14,'client_credentials','客户端模式','grant_types','oauth2 客户端模式',2,' ',' ','2019-08-13 07:36:30','2019-08-13 07:36:30',NULL,'0'),(42,14,'refresh_token','刷新模式','grant_types','oauth2 刷新token',3,' ',' ','2019-08-13 07:36:54','2019-08-13 07:36:54',NULL,'0'),(43,14,'implicit','简化模式','grant_types','oauth2 简化模式',4,' ',' ','2019-08-13 07:39:32','2019-08-13 07:39:32',NULL,'0'),(44,15,'0','Avue','style_type','Avue风格',0,' ',' ','2020-02-07 03:52:52','2020-02-07 03:52:52','','0'),(45,15,'1','element','style_type','element-ui',1,' ',' ','2020-02-07 03:53:12','2020-02-07 03:53:12','','0'),(46,16,'0','关','captcha_flag_types','不校验验证码',0,' ',' ','2020-11-18 06:53:58','2020-11-18 06:53:58','不校验验证码 -0','0'),(47,16,'1','开','captcha_flag_types','校验验证码',1,' ',' ','2020-11-18 06:54:15','2020-11-18 06:54:15','不校验验证码-1','0'),(48,17,'0','否','enc_flag_types','不加密',0,' ',' ','2020-11-18 06:55:31','2020-11-18 06:55:31','不加密-0','0'),(49,17,'1','是','enc_flag_types','加密',1,' ',' ','2020-11-18 06:55:51','2020-11-18 06:55:51','加密-1','0'),(50,13,'MERGE_PAY','聚合支付','channel_type','聚合支付',1,' ',' ','2019-05-30 19:08:08','2019-06-18 13:51:53','聚合支付','0'),(51,2,'CAS','CAS登录','social_type','CAS 单点登录系统',3,' ',' ','2022-02-18 13:56:25','2022-02-18 13:56:28',NULL,'0'),(52,2,'DINGTALK','钉钉','social_type','钉钉',3,' ',' ','2022-02-18 13:56:25','2022-02-18 13:56:28',NULL,'0'),(53,2,'WEIXIN_CP','企业微信','social_type','企业微信',3,' ',' ','2022-02-18 13:56:25','2022-02-18 13:56:28',NULL,'0'),(54,15,'2','APP','style_type','uview风格',1,' ',' ','2020-02-07 03:53:12','2020-02-07 03:53:12','','0'),(55,13,'ALIPAY_WAP','支付宝支付','channel_type','支付宝支付',1,' ',' ','2019-05-30 19:08:08','2019-06-18 13:51:53','聚合支付','0'),(56,13,'WEIXIN_MP','微信支付','channel_type','微信支付',1,' ',' ','2019-05-30 19:08:08','2019-06-18 13:51:53','聚合支付','0'),(57,14,'mobile','mobile','grant_types','移动端登录',5,'admin',' ','2023-01-29 17:21:42',NULL,NULL,'0'),(58,18,'0','有效','lock_flag','有效',0,'admin',' ','2023-02-01 16:56:00',NULL,NULL,'0'),(59,18,'9','禁用','lock_flag','禁用',1,'admin',' ','2023-02-01 16:56:09',NULL,NULL,'0'),(60,15,'4','vue3','style_type','element-plus',4,'admin',' ','2023-02-06 13:52:43',NULL,NULL,'0'),(61,19,'0','主机','ds_config_type','主机',0,'admin',' ','2023-02-06 18:37:23',NULL,NULL,'0'),(62,19,'1','JDBC','ds_config_type','jdbc',2,'admin',' ','2023-02-06 18:37:34',NULL,NULL,'0'),(63,20,'false','否','common_status','否',1,'admin',' ','2023-02-09 11:02:39',NULL,NULL,'0'),(64,20,'true','是','common_status','是',2,'admin',' ','2023-02-09 11:02:52',NULL,NULL,'0'),(65,21,'MINI','小程序','app_social_type','小程序登录',0,'admin',' ','2023-02-10 11:11:41',NULL,NULL,'0'),(66,22,'0','否','yes_no_type','0',0,'admin',' ','2023-02-20 23:35:23',NULL,'0','0'),(67,22,'1','是','yes_no_type','1',0,'admin',' ','2023-02-20 23:35:37',NULL,'1','0'),(69,23,'text','文本','repType','文本',0,'admin',' ','2023-02-24 15:08:45',NULL,NULL,'0'),(70,23,'image','图片','repType','图片',0,'admin',' ','2023-02-24 15:08:56',NULL,NULL,'0'),(71,23,'voice','语音','repType','语音',0,'admin',' ','2023-02-24 15:09:08',NULL,NULL,'0'),(72,23,'video','视频','repType','视频',0,'admin',' ','2023-02-24 15:09:18',NULL,NULL,'0'),(73,23,'shortvideo','小视频','repType','小视频',0,'admin',' ','2023-02-24 15:09:29',NULL,NULL,'0'),(74,23,'location','地理位置','repType','地理位置',0,'admin',' ','2023-02-24 15:09:41',NULL,NULL,'0'),(75,23,'link','链接消息','repType','链接消息',0,'admin',' ','2023-02-24 15:09:49',NULL,NULL,'0'),(76,23,'event','事件推送','repType','事件推送',0,'admin',' ','2023-02-24 15:09:57',NULL,NULL,'0'),(77,24,'0','未提交','leave_status','未提交',0,'admin',' ','2023-03-02 22:50:45',NULL,'未提交','0'),(78,24,'1','审批中','leave_status','审批中',0,'admin',' ','2023-03-02 22:50:57',NULL,'审批中','0'),(79,24,'2','完成','leave_status','完成',0,'admin',' ','2023-03-02 22:51:06',NULL,'完成','0'),(80,24,'9','驳回','leave_status','驳回',0,'admin',' ','2023-03-02 22:51:20',NULL,NULL,'0'),(81,25,'record','日程记录','schedule_type','日程记录',0,'admin',' ','2023-03-06 14:50:01',NULL,NULL,'0'),(82,25,'plan','计划','schedule_type','计划类型',0,'admin',' ','2023-03-06 14:50:29',NULL,NULL,'0'),(83,26,'0','计划中','schedule_status','日程状态',0,'admin',' ','2023-03-06 14:53:18',NULL,NULL,'0'),(84,26,'1','已开始','schedule_status','已开始',0,'admin',' ','2023-03-06 14:53:33',NULL,NULL,'0'),(85,26,'3','已结束','schedule_status','已结束',0,'admin',' ','2023-03-06 14:53:41',NULL,NULL,'0'),(86,27,'mysql','mysql','ds_type','mysql',0,'admin',' ','2023-03-12 09:58:11',NULL,NULL,'0');
/*!40000 ALTER TABLE `sys_dict_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_file`
--

DROP TABLE IF EXISTS `sys_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_file` (
  `id` bigint NOT NULL COMMENT '编号',
  `file_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '文件名',
  `bucket_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '文件存储桶名称',
  `original` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '原始文件名',
  `type` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '文件类型',
  `file_size` bigint DEFAULT NULL COMMENT '文件大小',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建人',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '修改人',
  `create_time` datetime DEFAULT NULL COMMENT '上传时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标志',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='文件管理表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_file`
--

LOCK TABLES `sys_file` WRITE;
/*!40000 ALTER TABLE `sys_file` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_file` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_job`
--

DROP TABLE IF EXISTS `sys_job`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_job` (
  `job_id` bigint NOT NULL COMMENT '任务id',
  `job_name` varchar(64) COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
  `job_order` char(1) COLLATE utf8mb4_general_ci DEFAULT '1' COMMENT '组内执行顺利，值越大执行优先级越高，最大值9，最小值1',
  `job_type` char(1) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '1' COMMENT '1、java类;2、spring bean名称;3、rest调用;4、jar调用;9其他',
  `execute_path` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'job_type=3时，rest调用地址，仅支持rest get协议,需要增加String返回值，0成功，1失败;job_type=4时，jar路径;其它值为空',
  `class_name` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'job_type=1时，类完整路径;job_type=2时，spring bean名称;其它值为空',
  `method_name` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '任务方法',
  `method_params_value` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '参数值',
  `cron_expression` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) COLLATE utf8mb4_general_ci DEFAULT '3' COMMENT '错失执行策略（1错失周期立即执行 2错失周期执行一次 3下周期执行）',
  `job_tenant_type` char(1) COLLATE utf8mb4_general_ci DEFAULT '1' COMMENT '1、多租户任务;2、非多租户任务',
  `job_status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '状态（1、未发布;2、运行中;3、暂停;4、删除;）',
  `job_execute_status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '状态（0正常 1异常）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `start_time` timestamp NULL DEFAULT NULL COMMENT '初次执行时间',
  `previous_time` timestamp NULL DEFAULT NULL COMMENT '上次执行时间',
  `next_time` timestamp NULL DEFAULT NULL COMMENT '下次执行时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`) USING BTREE,
  UNIQUE KEY `job_name_group_idx` (`job_name`,`job_group`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='定时任务调度表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_job`
--

LOCK TABLES `sys_job` WRITE;
/*!40000 ALTER TABLE `sys_job` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_job` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_job_log`
--

DROP TABLE IF EXISTS `sys_job_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_job_log` (
  `job_log_id` bigint NOT NULL COMMENT '任务日志ID',
  `job_id` bigint NOT NULL COMMENT '任务id',
  `job_name` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '任务名称',
  `job_group` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '任务组名',
  `job_order` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '组内执行顺利，值越大执行优先级越高，最大值9，最小值1',
  `job_type` char(1) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '1' COMMENT '1、java类;2、spring bean名称;3、rest调用;4、jar调用;9其他',
  `execute_path` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'job_type=3时，rest调用地址，仅支持post协议;job_type=4时，jar路径;其它值为空',
  `class_name` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'job_type=1时，类完整路径;job_type=2时，spring bean名称;其它值为空',
  `method_name` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '任务方法',
  `method_params_value` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '参数值',
  `cron_expression` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'cron执行表达式',
  `job_message` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '日志信息',
  `job_log_status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `execute_time` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '执行时间',
  `exception_info` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '异常信息',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='定时任务执行日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_job_log`
--

LOCK TABLES `sys_job_log` WRITE;
/*!40000 ALTER TABLE `sys_job_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_job_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_log`
--

DROP TABLE IF EXISTS `sys_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_log` (
  `id` bigint NOT NULL COMMENT '编号',
  `log_type` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '日志类型',
  `title` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '日志标题',
  `service_id` varchar(32) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '服务ID',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建人',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '修改人',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remote_addr` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '远程地址',
  `user_agent` varchar(1000) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '用户代理',
  `request_uri` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '请求URI',
  `method` varchar(10) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '请求方法',
  `params` text COLLATE utf8mb4_general_ci COMMENT '请求参数',
  `time` bigint DEFAULT NULL COMMENT '执行时间',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标志',
  `exception` text COLLATE utf8mb4_general_ci COMMENT '异常信息',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `sys_log_request_uri` (`request_uri`) USING BTREE,
  KEY `sys_log_type` (`log_type`) USING BTREE,
  KEY `sys_log_create_date` (`create_time`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_log`
--

LOCK TABLES `sys_log` WRITE;
/*!40000 ALTER TABLE `sys_log` DISABLE KEYS */;
INSERT INTO `sys_log` VALUES (2052881832548945922,'0','登录成功','pig-boot','admin',NULL,'2026-05-09 06:42:24',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0','/admin/oauth2/token','POST','randomStr=%5B8dcc2771-3185-4440-8f1d-298cdb6f4890%5D&code=%5B3%5D&grant_type=%5Bpassword%5D&scope=%5Bserver%5D&username=%5Badmin%5D',NULL,'0',NULL),(2052883069151399937,'0','修改列属性','pig-boot','admin',NULL,'2026-05-09 06:47:19',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0','/admin/table','PUT','[{\"id\":2052882922191376386,\"dsName\":\"root_1\",\"dbType\":\"NONE\",\"tableName\":\"gen_group\",\"className\":\"GenGroup\",\"tableComment\":\"模板分组\",\"author\":\"pig\",\"email\":\"sw@pigx.vip\",\"packageName\":\"com.pig4cloud.pig\",\"version\":\"1.0.0\",\"generatorType\":\"0\",\"backendPath\":\"pig\",\"frontendPath\":\"pig-ui\",\"moduleName\":\"admin\",\"functionName\":\"genGroup\",\"formLayout\":2,\"baseclassId\":null,\"createTime\":\"2026-05-09 06:46:44\",\"style\":2052882158966460417,\"childTableName\":null,\"mainField\":null,\"childField\":null,\"fieldList\":[{\"id\":2052882922384314370,\"dsName\":\"root_1\",\"tableName\":\"gen_group\",\"fieldName\":\"id\",\"sort\":0,\"fieldType\":\"BIGINT\",\"fieldComment\":null,\"attrName\":\"id\",\"attrType\":\"Long\",\"packageName\":null,\"autoFill\":\"DEFAULT\",\"primaryPk\":\"1\",\"baseField\":\"0\",\"formItem\":\"1\",\"formRequired\":\"0\",\"formType\":\"text\",\"formValidator\":null,\"gridItem\":\"1\",\"gridSort\":\"0\",\"queryItem\":\"0\",\"queryType\":\"=\",\"queryFormType\":\"text\",\"fieldDict\":null},{\"id\":2052882922384314371,\"dsName\":\"root_1\",\"tableName\":\"gen_group\",\"fieldName\":\"group_name\",\"sort\":1,\"fieldType\":\"VARCHAR\",\"fieldComment\":\"分组名称\",\"attrName\":\"groupName\",\"attrType\":\"String\",\"packageName\":null,\"autoFill\":\"DEFAULT\",\"primaryPk\":\"0\",\"baseField\":\"0\",\"formItem\":\"1\",\"formRequired\":\"0\",\"formType\":\"text\",\"formValidator\":null,\"gridItem\":\"1\",\"gridSort\":\"0\",\"queryItem\":\"0\",\"queryType\":\"=\",\"queryFormType\":\"text\",\"fieldDict\":null},{\"id\":2052882922384314372,\"dsName\":\"root_1\",\"tableName\":\"gen_group\",\"fieldName\":\"group_desc\",\"sort\":2,\"fieldType\":\"VARCHAR\",\"fieldComment\":\"分组描述\",\"attrName\":\"groupDesc\",\"attrType\":\"String\",\"packageName\":null,\"autoFill\":\"DEFAULT\",\"primaryPk\":\"0\",\"baseField\":\"0\",\"formItem\":\"1\",\"formRequired\":\"0\",\"formType\":\"text\",\"formValidator\":null,\"gridItem\":\"1\",\"gridSort\":\"0\",\"queryItem\":\"0\",\"queryType\":\"=\",\"queryFormType\":\"text\",\"fieldDict\":null},{\"id\":2052882922384314373,\"dsName\":\"root_1\",\"tableName\":\"gen_group\",\"fieldName\":\"create_by\",\"sort\":100,\"fieldType\":\"VARCHAR\",\"fieldComment\":\"创建人\",\"attrName\":\"createBy\",\"attrType\":\"String\",\"packageName\":null,\"auto',19,'0',NULL),(2052884142675120130,'0','修改列属性','pig-boot','admin',NULL,'2026-05-09 06:51:35',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0','/admin/table','PUT','[{\"id\":2052884080779776001,\"dsName\":\"root_1\",\"dbType\":\"NONE\",\"tableName\":\"demo\",\"className\":\"Demo\",\"tableComment\":\"demo 表\",\"author\":\"pig\",\"email\":\"sw@pigx.vip\",\"packageName\":\"com.pig4cloud.pig\",\"version\":\"1.0.0\",\"generatorType\":\"0\",\"backendPath\":\"pig\",\"frontendPath\":\"pig-ui\",\"moduleName\":\"admin\",\"functionName\":\"demo\",\"formLayout\":2,\"baseclassId\":null,\"createTime\":\"2026-05-09 06:51:20\",\"style\":2052882158966460417,\"childTableName\":null,\"mainField\":null,\"childField\":null,\"fieldList\":[{\"id\":2052884080846884865,\"dsName\":\"root_1\",\"tableName\":\"demo\",\"fieldName\":\"id\",\"sort\":0,\"fieldType\":\"BIGINT\",\"fieldComment\":\"主键\",\"attrName\":\"id\",\"attrType\":\"Long\",\"packageName\":null,\"autoFill\":\"DEFAULT\",\"primaryPk\":\"1\",\"baseField\":\"0\",\"formItem\":\"1\",\"formRequired\":\"0\",\"formType\":\"text\",\"formValidator\":null,\"gridItem\":\"1\",\"gridSort\":\"0\",\"queryItem\":\"0\",\"queryType\":\"=\",\"queryFormType\":\"text\",\"fieldDict\":null},{\"id\":2052884080846884866,\"dsName\":\"root_1\",\"tableName\":\"demo\",\"fieldName\":\"username\",\"sort\":1,\"fieldType\":\"VARCHAR\",\"fieldComment\":\"用户名\",\"attrName\":\"username\",\"attrType\":\"String\",\"packageName\":null,\"autoFill\":\"DEFAULT\",\"primaryPk\":\"0\",\"baseField\":\"0\",\"formItem\":\"1\",\"formRequired\":\"0\",\"formType\":\"text\",\"formValidator\":null,\"gridItem\":\"1\",\"gridSort\":\"0\",\"queryItem\":\"0\",\"queryType\":\"=\",\"queryFormType\":\"text\",\"fieldDict\":null},{\"id\":2052884080846884867,\"dsName\":\"root_1\",\"tableName\":\"demo\",\"fieldName\":\"nicename\",\"sort\":2,\"fieldType\":\"VARCHAR\",\"fieldComment\":\"昵称\",\"attrName\":\"nicename\",\"attrType\":\"String\",\"packageName\":null,\"autoFill\":\"DEFAULT\",\"primaryPk\":\"0\",\"baseField\":\"0\",\"formItem\":\"1\",\"formRequired\":\"0\",\"formType\":\"text\",\"formValidator\":null,\"gridItem\":\"1\",\"gridSort\":\"0\",\"queryItem\":\"0\",\"queryType\":\"=\",\"queryFormType\":\"text\",\"fieldDict\":null},{\"id\":2052884080846884869,\"dsName\":\"root_1\",\"tableName\":\"demo\",\"fieldName\":\"create_by\",\"sort\":100,\"fieldType\":\"VARCHAR\",\"fieldComment\":\"创建人\",\"attrName\":\"createBy\",\"attrType\":\"String\",\"packageName\":null,\"autoFill\":\"INSERT\",\"primaryPk\":\"0\",\"baseFiel',10,'0',NULL),(2052885062418878466,'0','修改列属性','pig-boot','admin',NULL,'2026-05-09 06:55:14',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0','/admin/table','PUT','[{\"id\":2052884080779776001,\"dsName\":\"root_1\",\"dbType\":\"NONE\",\"tableName\":\"demo\",\"className\":\"Demo\",\"tableComment\":\"demo 表\",\"author\":\"pig\",\"email\":\"sw@pigx.vip\",\"packageName\":\"com.pig4cloud.pig\",\"version\":\"1.0.0\",\"generatorType\":\"1\",\"backendPath\":\"D:\\\\gitee\\\\pig\",\"frontendPath\":\"D:\\\\gitee\\\\pig-ui\",\"moduleName\":\"admin\",\"functionName\":\"demo\",\"formLayout\":2,\"baseclassId\":null,\"createTime\":\"2026-05-09 06:51:20\",\"style\":2052882158966460417,\"childTableName\":null,\"mainField\":null,\"childField\":null,\"fieldList\":[{\"id\":2052884080846884865,\"dsName\":\"root_1\",\"tableName\":\"demo\",\"fieldName\":\"id\",\"sort\":0,\"fieldType\":\"BIGINT\",\"fieldComment\":\"主键\",\"attrName\":\"id\",\"attrType\":\"Long\",\"packageName\":null,\"autoFill\":\"DEFAULT\",\"primaryPk\":\"1\",\"baseField\":\"0\",\"formItem\":\"1\",\"formRequired\":\"0\",\"formType\":\"text\",\"formValidator\":null,\"gridItem\":\"1\",\"gridSort\":\"0\",\"queryItem\":\"0\",\"queryType\":\"=\",\"queryFormType\":\"text\",\"fieldDict\":null},{\"id\":2052884080846884866,\"dsName\":\"root_1\",\"tableName\":\"demo\",\"fieldName\":\"username\",\"sort\":1,\"fieldType\":\"VARCHAR\",\"fieldComment\":\"用户名\",\"attrName\":\"username\",\"attrType\":\"String\",\"packageName\":null,\"autoFill\":\"DEFAULT\",\"primaryPk\":\"0\",\"baseField\":\"0\",\"formItem\":\"1\",\"formRequired\":\"1\",\"formType\":\"text\",\"formValidator\":\"chinese\",\"gridItem\":\"1\",\"gridSort\":\"0\",\"queryItem\":\"0\",\"queryType\":\"=\",\"queryFormType\":\"text\",\"fieldDict\":null},{\"id\":2052884080846884867,\"dsName\":\"root_1\",\"tableName\":\"demo\",\"fieldName\":\"nicename\",\"sort\":2,\"fieldType\":\"VARCHAR\",\"fieldComment\":\"昵称\",\"attrName\":\"nicename\",\"attrType\":\"String\",\"packageName\":null,\"autoFill\":\"DEFAULT\",\"primaryPk\":\"0\",\"baseField\":\"0\",\"formItem\":\"1\",\"formRequired\":\"0\",\"formType\":\"text\",\"formValidator\":null,\"gridItem\":\"1\",\"gridSort\":\"0\",\"queryItem\":\"0\",\"queryType\":\"=\",\"queryFormType\":\"text\",\"fieldDict\":null},{\"id\":2052884080846884869,\"dsName\":\"root_1\",\"tableName\":\"demo\",\"fieldName\":\"create_by\",\"sort\":3,\"fieldType\":\"VARCHAR\",\"fieldComment\":\"创建人\",\"attrName\":\"createBy\",\"attrType\":\"String\",\"packageName\":null,\"autoFill\":\"INSERT\",',9,'0',NULL),(2052886258265280514,'0','修改列属性','pig-boot','admin',NULL,'2026-05-09 06:59:59',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0','/admin/table','PUT','[{\"id\":2052884080779776001,\"dsName\":\"root_1\",\"dbType\":\"NONE\",\"tableName\":\"demo\",\"className\":\"Demo\",\"tableComment\":\"demo 表\",\"author\":\"pig\",\"email\":\"sw@pigx.vip\",\"packageName\":\"com.pig4cloud.pig\",\"version\":\"1.0.0\",\"generatorType\":\"1\",\"backendPath\":\"D:\\\\gitee\\\\pig\\\\pig-upms\\\\pig-upms-biz\",\"frontendPath\":\"D:\\\\gitee\\\\pig-ui\",\"moduleName\":\"admin\",\"functionName\":\"demo\",\"formLayout\":2,\"baseclassId\":null,\"createTime\":\"2026-05-09 06:51:20\",\"style\":2052882158966460417,\"childTableName\":null,\"mainField\":null,\"childField\":null,\"fieldList\":[{\"id\":2052884080846884865,\"dsName\":\"root_1\",\"tableName\":\"demo\",\"fieldName\":\"id\",\"sort\":0,\"fieldType\":\"BIGINT\",\"fieldComment\":\"主键\",\"attrName\":\"id\",\"attrType\":\"Long\",\"packageName\":null,\"autoFill\":\"DEFAULT\",\"primaryPk\":\"1\",\"baseField\":\"0\",\"formItem\":\"1\",\"formRequired\":\"0\",\"formType\":\"text\",\"formValidator\":null,\"gridItem\":\"1\",\"gridSort\":\"0\",\"queryItem\":\"0\",\"queryType\":\"=\",\"queryFormType\":\"text\",\"fieldDict\":null},{\"id\":2052884080846884866,\"dsName\":\"root_1\",\"tableName\":\"demo\",\"fieldName\":\"username\",\"sort\":1,\"fieldType\":\"VARCHAR\",\"fieldComment\":\"用户名\",\"attrName\":\"username\",\"attrType\":\"String\",\"packageName\":null,\"autoFill\":\"DEFAULT\",\"primaryPk\":\"0\",\"baseField\":\"0\",\"formItem\":\"1\",\"formRequired\":\"1\",\"formType\":\"text\",\"formValidator\":\"chinese\",\"gridItem\":\"1\",\"gridSort\":\"0\",\"queryItem\":\"0\",\"queryType\":\"=\",\"queryFormType\":\"text\",\"fieldDict\":null},{\"id\":2052884080846884867,\"dsName\":\"root_1\",\"tableName\":\"demo\",\"fieldName\":\"nicename\",\"sort\":2,\"fieldType\":\"VARCHAR\",\"fieldComment\":\"昵称\",\"attrName\":\"nicename\",\"attrType\":\"String\",\"packageName\":null,\"autoFill\":\"DEFAULT\",\"primaryPk\":\"0\",\"baseField\":\"0\",\"formItem\":\"1\",\"formRequired\":\"0\",\"formType\":\"text\",\"formValidator\":null,\"gridItem\":\"1\",\"gridSort\":\"0\",\"queryItem\":\"0\",\"queryType\":\"=\",\"queryFormType\":\"text\",\"fieldDict\":null},{\"id\":2052884080846884869,\"dsName\":\"root_1\",\"tableName\":\"demo\",\"fieldName\":\"create_by\",\"sort\":3,\"fieldType\":\"VARCHAR\",\"fieldComment\":\"创建人\",\"attrName\":\"createBy\",\"attrType\":\"String\",\"packageName\":n',12,'0',NULL),(2052887257713397762,'0','更新角色菜单','pig-boot','admin',NULL,'2026-05-09 07:03:58',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0','/admin/role/menu','PUT','[{\"roleId\":1,\"menuIds\":\"1000,1100,1104,1103,1102,1101,1200,1203,1202,1201,1300,1302,1301,1303,1304,1305,1400,1401,1402,1403,1600,1601,1602,1603,1604,1605,2000,2001,2100,2101,2102,2200,2203,2202,2201,2906,2907,2210,2213,2212,2211,2800,2810,2820,2830,2840,2850,2860,2870,2871,2400,2403,2402,2401,2600,2601,4000,4002,4001,1778281205279,1778281205280,1778281205281,1778281205282,1778281205283,1778281205284,9000,9005,9007,2300,9006,9050,9065,9051,9053,9052,9054,9055,9056,9057,9059,9064,9063,9062,9061,9060,\"}]',168,'0',NULL),(2052888253084659713,'0','新增demo 表','pig-boot','admin',NULL,'2026-05-09 07:07:55',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0','/admin/demo','POST','[{\"id\":2052888252249993217,\"username\":\"颤三\",\"nicename\":\"\",\"createBy\":\"admin\",\"createTime\":\"2026-05-09 07:07:54\",\"updateBy\":\"admin\",\"updateTime\":\"2026-05-09 07:07:54\"}]',18,'0',NULL);
/*!40000 ALTER TABLE `sys_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_menu`
--

DROP TABLE IF EXISTS `sys_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_menu` (
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  `name` varchar(32) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '菜单名称',
  `en_name` varchar(128) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '英文名称',
  `permission` varchar(32) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '权限标识',
  `path` varchar(128) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '路由路径',
  `parent_id` bigint DEFAULT NULL COMMENT '父菜单ID',
  `icon` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '菜单图标',
  `visible` char(1) COLLATE utf8mb4_general_ci DEFAULT '1' COMMENT '是否可见，0隐藏，1显示',
  `sort_order` int DEFAULT '1' COMMENT '排序值，越小越靠前',
  `keep_alive` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '是否缓存，0否，1是',
  `embedded` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否内嵌，0否，1是',
  `menu_type` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '菜单类型，0目录，1菜单，2按钮',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建人',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '修改人',
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标志，0未删除，1已删除',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='菜单权限表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_menu`
--

LOCK TABLES `sys_menu` WRITE;
/*!40000 ALTER TABLE `sys_menu` DISABLE KEYS */;
INSERT INTO `sys_menu` VALUES (1000,'权限管理','authorization',NULL,'/admin',-1,'iconfont icon-icon-','1',0,'0','0','0','','2018-09-28 08:29:53','admin','2023-03-12 22:32:52','0'),(1100,'用户管理','user',NULL,'/admin/user/index',1000,'ele-User','1',1,'0','0','0','','2017-11-02 22:24:37','admin','2023-07-05 10:28:22','0'),(1101,'用户新增',NULL,'sys_user_add',NULL,1100,NULL,'1',1,'0',NULL,'1',' ','2017-11-08 09:52:09',' ','2021-05-25 03:12:55','0'),(1102,'用户修改',NULL,'sys_user_edit',NULL,1100,NULL,'1',1,'0',NULL,'1',' ','2017-11-08 09:52:48',' ','2021-05-25 03:12:55','0'),(1103,'用户删除',NULL,'sys_user_del',NULL,1100,NULL,'1',1,'0',NULL,'1',' ','2017-11-08 09:54:01',' ','2021-05-25 03:12:55','0'),(1104,'导入导出',NULL,'sys_user_export',NULL,1100,NULL,'1',1,'0',NULL,'1',' ','2017-11-08 09:54:01',' ','2021-05-25 03:12:55','0'),(1200,'菜单管理','menu',NULL,'/admin/menu/index',1000,'iconfont icon-caidan','1',2,'0','0','0','','2017-11-08 09:57:27','admin','2023-07-05 10:28:17','0'),(1201,'菜单新增',NULL,'sys_menu_add',NULL,1200,NULL,'1',1,'0',NULL,'1',' ','2017-11-08 10:15:53',' ','2021-05-25 03:12:55','0'),(1202,'菜单修改',NULL,'sys_menu_edit',NULL,1200,NULL,'1',1,'0',NULL,'1',' ','2017-11-08 10:16:23',' ','2021-05-25 03:12:55','0'),(1203,'菜单删除',NULL,'sys_menu_del',NULL,1200,NULL,'1',1,'0',NULL,'1',' ','2017-11-08 10:16:43',' ','2021-05-25 03:12:55','0'),(1300,'角色管理','role',NULL,'/admin/role/index',1000,'iconfont icon-gerenzhongxin','1',3,'0',NULL,'0','','2017-11-08 10:13:37','admin','2023-07-05 10:28:13','0'),(1301,'角色新增',NULL,'sys_role_add',NULL,1300,NULL,'1',1,'0',NULL,'1',' ','2017-11-08 10:14:18',' ','2021-05-25 03:12:55','0'),(1302,'角色修改',NULL,'sys_role_edit',NULL,1300,NULL,'1',1,'0',NULL,'1',' ','2017-11-08 10:14:41',' ','2021-05-25 03:12:55','0'),(1303,'角色删除',NULL,'sys_role_del',NULL,1300,NULL,'1',1,'0',NULL,'1',' ','2017-11-08 10:14:59',' ','2021-05-25 03:12:55','0'),(1304,'分配权限',NULL,'sys_role_perm',NULL,1300,NULL,'1',1,'0',NULL,'1',' ','2018-04-20 07:22:55',' ','2021-05-25 03:12:55','0'),(1305,'角色导入导出',NULL,'sys_role_export',NULL,1300,NULL,'1',4,'0',NULL,'1',' ','2022-03-26 15:54:34',' ',NULL,'0'),(1400,'部门管理','dept',NULL,'/admin/dept/index',1000,'iconfont icon-zidingyibuju','1',4,'0',NULL,'0','','2018-01-20 13:17:19','admin','2023-07-05 10:28:07','0'),(1401,'部门新增',NULL,'sys_dept_add',NULL,1400,NULL,'1',1,'0',NULL,'1',' ','2018-01-20 14:56:16',' ','2021-05-25 03:12:55','0'),(1402,'部门修改',NULL,'sys_dept_edit',NULL,1400,NULL,'1',1,'0',NULL,'1',' ','2018-01-20 14:56:59',' ','2021-05-25 03:12:55','0'),(1403,'部门删除',NULL,'sys_dept_del',NULL,1400,NULL,'1',1,'0',NULL,'1',' ','2018-01-20 14:57:28',' ','2021-05-25 03:12:55','0'),(1600,'岗位管理','post',NULL,'/admin/post/index',1000,'iconfont icon--chaifenhang','1',5,'1','0','0','','2022-03-26 13:04:14','admin','2023-07-05 10:28:03','0'),(1601,'岗位信息查看',NULL,'sys_post_view',NULL,1600,NULL,'1',0,'0',NULL,'1',' ','2022-03-26 13:05:34',' ',NULL,'0'),(1602,'岗位信息新增',NULL,'sys_post_add',NULL,1600,NULL,'1',1,'0',NULL,'1',' ','2022-03-26 13:06:00',' ',NULL,'0'),(1603,'岗位信息修改',NULL,'sys_post_edit',NULL,1600,NULL,'1',2,'0',NULL,'1',' ','2022-03-26 13:06:31',' ','2022-03-26 13:06:38','0'),(1604,'岗位信息删除',NULL,'sys_post_del',NULL,1600,NULL,'1',3,'0',NULL,'1',' ','2022-03-26 13:06:31',' ',NULL,'0'),(1605,'岗位导入导出',NULL,'sys_post_export',NULL,1600,NULL,'1',4,'0',NULL,'1',' ','2022-03-26 13:06:31',' ','2022-03-26 06:32:02','0'),(2000,'系统管理','system',NULL,'/system',-1,'iconfont icon-quanjushezhi_o','1',1,'0',NULL,'0','','2017-11-07 20:56:00','admin','2023-07-05 10:27:58','0'),(2001,'日志管理','log',NULL,'/admin/logs',2000,'ele-Cloudy','1',0,'0','0','0','admin','2023-03-02 12:26:42','admin','2023-07-05 10:27:53','0'),(2100,'操作日志','operation',NULL,'/admin/log/index',2001,'iconfont icon-jinridaiban','1',2,'0','0','0','','2017-11-20 14:06:22','admin','2023-07-05 10:27:49','0'),(2101,'日志删除',NULL,'sys_log_del',NULL,2100,NULL,'1',1,'0',NULL,'1',' ','2017-11-20 20:37:37',' ','2021-05-25 03:12:55','0'),(2102,'导入导出',NULL,'sys_log_export',NULL,2100,NULL,'1',1,'0',NULL,'1',' ','2017-11-08 09:54:01',' ','2021-05-25 03:12:55','0'),(2200,'字典管理','dict',NULL,'/admin/dict/index',2000,'iconfont icon-zhongduancanshuchaxun','1',6,'0',NULL,'0','','2017-11-29 11:30:52','admin','2023-07-05 10:27:37','0'),(2201,'字典删除',NULL,'sys_dict_del',NULL,2200,NULL,'1',1,'0',NULL,'1',' ','2017-11-29 11:30:11',' ','2021-05-25 03:12:55','0'),(2202,'字典新增',NULL,'sys_dict_add',NULL,2200,NULL,'1',1,'0',NULL,'1',' ','2018-05-11 22:34:55',' ','2021-05-25 03:12:55','0'),(2203,'字典修改',NULL,'sys_dict_edit',NULL,2200,NULL,'1',1,'0',NULL,'1',' ','2018-05-11 22:36:03',' ','2021-05-25 03:12:55','0'),(2210,'参数管理','parameter',NULL,'/admin/param/index',2000,'iconfont icon-wenducanshu-05','1',7,'1',NULL,'0','','2019-04-29 22:16:50','admin','2023-02-16 15:24:51','0'),(2211,'参数新增',NULL,'sys_syspublicparam_add',NULL,2210,NULL,'1',1,'0',NULL,'1',' ','2019-04-29 22:17:36',' ','2020-03-24 08:57:11','0'),(2212,'参数删除',NULL,'sys_syspublicparam_del',NULL,2210,NULL,'1',1,'0',NULL,'1',' ','2019-04-29 22:17:55',' ','2020-03-24 08:57:12','0'),(2213,'参数编辑',NULL,'sys_syspublicparam_edit',NULL,2210,NULL,'1',1,'0',NULL,'1',' ','2019-04-29 22:18:14',' ','2020-03-24 08:57:13','0'),(2300,'代码生成','code',NULL,'/gen/table/index',9000,'iconfont icon-zhongduancanshu','1',1,'0','0','0','','2018-01-20 13:17:19','admin','2023-02-20 13:54:35','0'),(2400,'终端管理','client',NULL,'/admin/client/index',2000,'iconfont icon-gongju','1',9,'1',NULL,'0','','2018-01-20 13:17:19','admin','2023-02-16 15:25:28','0'),(2401,'客户端新增',NULL,'sys_client_add',NULL,2400,'1','1',1,'0',NULL,'1',' ','2018-05-15 21:35:18',' ','2021-05-25 03:12:55','0'),(2402,'客户端修改',NULL,'sys_client_edit',NULL,2400,NULL,'1',1,'0',NULL,'1',' ','2018-05-15 21:37:06',' ','2021-05-25 03:12:55','0'),(2403,'客户端删除',NULL,'sys_client_del',NULL,2400,NULL,'1',1,'0',NULL,'1',' ','2018-05-15 21:39:16',' ','2021-05-25 03:12:55','0'),(2600,'令牌管理','token',NULL,'/admin/token/index',2000,'ele-Key','1',11,'0',NULL,'0','','2018-09-04 05:58:41','admin','2023-02-16 15:28:28','0'),(2601,'令牌删除',NULL,'sys_token_del',NULL,2600,NULL,'1',1,'0',NULL,'1',' ','2018-09-04 05:59:50',' ','2020-03-24 08:57:24','0'),(2800,'Quartz管理','quartz',NULL,'/daemon/job-manage/index',2000,'ele-AlarmClock','1',8,'0',NULL,'0','','2018-01-20 13:17:19','admin','2023-02-16 15:25:06','0'),(2810,'任务新增',NULL,'job_sys_job_add',NULL,2800,'1','1',0,'0',NULL,'1',' ','2018-05-15 21:35:18',' ','2020-03-24 08:57:26','0'),(2820,'任务修改',NULL,'job_sys_job_edit',NULL,2800,'1','1',0,'0',NULL,'1',' ','2018-05-15 21:35:18',' ','2020-03-24 08:57:27','0'),(2830,'任务删除',NULL,'job_sys_job_del',NULL,2800,'1','1',0,'0',NULL,'1',' ','2018-05-15 21:35:18',' ','2020-03-24 08:57:28','0'),(2840,'任务暂停',NULL,'job_sys_job_shutdown_job',NULL,2800,'1','1',0,'0',NULL,'1',' ','2018-05-15 21:35:18',' ','2020-03-24 08:57:28','0'),(2850,'任务开始',NULL,'job_sys_job_start_job',NULL,2800,'1','1',0,'0',NULL,'1',' ','2018-05-15 21:35:18',' ','2020-03-24 08:57:29','0'),(2860,'任务刷新',NULL,'job_sys_job_refresh_job',NULL,2800,'1','1',0,'0',NULL,'1',' ','2018-05-15 21:35:18',' ','2020-03-24 08:57:30','0'),(2870,'执行任务',NULL,'job_sys_job_run_job',NULL,2800,'1','1',0,'0',NULL,'1',' ','2019-08-08 15:35:18',' ','2020-03-24 08:57:31','0'),(2871,'导出',NULL,'job_sys_job_export',NULL,2800,NULL,'1',0,'0','0','1','admin','2023-03-06 15:26:13',' ',NULL,'0'),(2906,'文件管理','file',NULL,'/admin/file/index',2000,'ele-Files','1',6,'0',NULL,'0','','2019-06-25 12:44:46','admin','2023-02-16 15:24:42','0'),(2907,'删除文件',NULL,'sys_file_del',NULL,2906,NULL,'1',1,'0',NULL,'1',' ','2019-06-25 13:41:41',' ','2020-03-24 08:58:42','0'),(4000,'系统监控','monitor',NULL,'/daemon',-1,'iconfont icon-shuju','1',3,'0','0','0','admin','2023-02-06 20:20:47','admin','2023-02-23 20:01:07','0'),(4001,'文档扩展','doc',NULL,'http://pig-gateway:9999/swagger-ui.html',4000,'iconfont icon-biaodan','1',2,'0','1','0','','2018-06-26 10:50:32','admin','2023-02-23 20:01:29','0'),(4002,'缓存监控','cache',NULL,'/ext/cache',4000,'iconfont icon-shuju','1',1,'0','0','0','admin','2023-05-29 15:12:59','admin','2023-06-06 11:58:41','0'),(9000,'开发平台','develop',NULL,'/gen',-1,'iconfont icon-shuxingtu','1',9,'0','0','0','','2019-08-12 09:35:16','admin','2023-07-05 10:25:27','0'),(9005,'数据源管理','datasource',NULL,'/gen/datasource/index',9000,'ele-Coin','1',0,'0',NULL,'0','','2019-08-12 09:42:11','admin','2023-07-05 10:26:56','0'),(9006,'表单设计','Form Design',NULL,'/gen/design/index',9000,'iconfont icon-AIshiyanshi','0',2,'0','0','0','','2019-08-16 10:08:56','admin','2023-02-23 14:06:50','0'),(9007,'生成页面','generation',NULL,'/gen/gener/index',9000,'iconfont icon-tongzhi4','0',0,'0','0','0','admin','2023-02-20 09:58:23','admin','2023-07-05 10:27:06','0'),(9050,'元数据管理','metadata',NULL,'/gen/metadata',9000,'iconfont icon--chaifenhang','1',9,'0','0','0','','2018-07-27 01:13:21','admin','2023-07-05 10:27:13','0'),(9051,'模板管理','template',NULL,'/gen/template/index',9050,'iconfont icon--chaifenhang','1',5,'0','0','0','admin','2023-02-21 11:22:54','admin','2023-07-05 10:27:18','0'),(9052,'查询',NULL,'codegen_template_view',NULL,9051,NULL,'0',0,'0','0','1','admin','2023-02-21 12:33:03','admin','2023-02-21 13:50:54','0'),(9053,'增加',NULL,'codegen_template_add',NULL,9051,NULL,'1',0,'0','0','1','admin','2023-02-21 13:34:10','admin','2023-02-21 13:39:49','0'),(9054,'新增',NULL,'codegen_template_add',NULL,9051,NULL,'0',1,'0','0','1','admin','2023-02-21 13:51:32',' ',NULL,'0'),(9055,'导出',NULL,'codegen_template_export',NULL,9051,NULL,'0',2,'0','0','1','admin','2023-02-21 13:51:58',' ',NULL,'0'),(9056,'删除',NULL,'codegen_template_del',NULL,9051,NULL,'0',3,'0','0','1','admin','2023-02-21 13:52:16',' ',NULL,'0'),(9057,'编辑',NULL,'codegen_template_edit',NULL,9051,NULL,'0',4,'0','0','1','admin','2023-02-21 13:52:58',' ',NULL,'0'),(9059,'模板分组','group',NULL,'/gen/group/index',9050,'iconfont icon-shuxingtu','1',6,'0','0','0','admin','2023-02-21 15:06:50','admin','2023-07-05 10:27:22','0'),(9060,'查询',NULL,'codegen_group_view',NULL,9059,NULL,'0',0,'0','0','1','admin','2023-02-21 15:08:07',' ',NULL,'0'),(9061,'新增',NULL,'codegen_group_add',NULL,9059,NULL,'0',0,'0','0','1','admin','2023-02-21 15:08:28',' ',NULL,'0'),(9062,'修改',NULL,'codegen_group_edit',NULL,9059,NULL,'0',0,'0','0','1','admin','2023-02-21 15:08:43',' ',NULL,'0'),(9063,'删除',NULL,'codegen_group_del',NULL,9059,NULL,'0',0,'0','0','1','admin','2023-02-21 15:09:02',' ',NULL,'0'),(9064,'导出',NULL,'codegen_group_export',NULL,9059,NULL,'0',0,'0','0','1','admin','2023-02-21 15:09:22',' ',NULL,'0'),(9065,'字段管理','field',NULL,'/gen/field-type/index',9050,'iconfont icon-fuwenben','1',0,'0','0','0','admin','2023-02-23 20:05:09','admin','2023-07-05 10:27:31','0'),(1778281205279,'demo 表管理',NULL,'','/admin/demo/index',-1,'icon-bangzhushouji','1',8,'0',NULL,'0',NULL,NULL,NULL,NULL,'0'),(1778281205280,'demo 表查看',NULL,'admin_demo_view',NULL,1778281205279,'1','1',0,'0',NULL,'1',NULL,NULL,NULL,NULL,'0'),(1778281205281,'demo 表新增',NULL,'admin_demo_add',NULL,1778281205279,'1','1',1,'0',NULL,'1',NULL,NULL,NULL,NULL,'0'),(1778281205282,'demo 表修改',NULL,'admin_demo_edit',NULL,1778281205279,'1','1',2,'0',NULL,'1',NULL,NULL,NULL,NULL,'0'),(1778281205283,'demo 表删除',NULL,'admin_demo_del',NULL,1778281205279,'1','1',3,'0',NULL,'1',NULL,NULL,NULL,NULL,'0'),(1778281205284,'导入导出',NULL,'admin_demo_export',NULL,1778281205279,'1','1',3,'0',NULL,'1',NULL,NULL,NULL,NULL,'0');
/*!40000 ALTER TABLE `sys_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_oauth_client_details`
--

DROP TABLE IF EXISTS `sys_oauth_client_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_oauth_client_details` (
  `id` bigint NOT NULL COMMENT 'ID',
  `client_id` varchar(32) COLLATE utf8mb4_general_ci NOT NULL COMMENT '客户端ID',
  `resource_ids` varchar(256) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '资源ID集合',
  `client_secret` varchar(256) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '客户端秘钥',
  `scope` varchar(256) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '授权范围',
  `authorized_grant_types` varchar(256) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '授权类型',
  `web_server_redirect_uri` varchar(256) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '回调地址',
  `authorities` varchar(256) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '权限集合',
  `access_token_validity` int DEFAULT NULL COMMENT '访问令牌有效期（秒）',
  `refresh_token_validity` int DEFAULT NULL COMMENT '刷新令牌有效期（秒）',
  `additional_information` varchar(4096) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '附加信息',
  `autoapprove` varchar(256) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '自动授权',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标记，0未删除，1已删除',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建人',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '修改人',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='终端信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_oauth_client_details`
--

LOCK TABLES `sys_oauth_client_details` WRITE;
/*!40000 ALTER TABLE `sys_oauth_client_details` DISABLE KEYS */;
INSERT INTO `sys_oauth_client_details` VALUES (1,'app',NULL,'app','server','password,refresh_token,authorization_code,client_credentials,mobile','http://localhost:4040/sso1/login,http://localhost:4041/sso1/login,http://localhost:8080/renren-admin/sys/oauth2-sso,http://localhost:8090/sys/oauth2-sso',NULL,43200,2592001,'{\"enc_flag\":\"1\",\"captcha_flag\":\"1\",\"online_quantity\":\"1\"}','true','0','','admin',NULL,'2023-02-09 13:54:54'),(2,'daemon',NULL,'daemon','server','password,refresh_token',NULL,NULL,43200,2592001,'{\"enc_flag\":\"1\",\"captcha_flag\":\"1\"}','true','0',' ',' ',NULL,NULL),(3,'gen',NULL,'gen','server','password,refresh_token',NULL,NULL,43200,2592001,'{\"enc_flag\":\"1\",\"captcha_flag\":\"1\"}','true','0',' ',' ',NULL,NULL),(4,'mp',NULL,'mp','server','password,refresh_token',NULL,NULL,43200,2592001,'{\"enc_flag\":\"1\",\"captcha_flag\":\"1\"}','true','0',' ',' ',NULL,NULL),(5,'pig',NULL,'pig','server','password,refresh_token,authorization_code,client_credentials,mobile','http://localhost:4040/sso1/login,http://localhost:4041/sso1/login,http://localhost:8080/renren-admin/sys/oauth2-sso,http://localhost:8090/sys/oauth2-sso',NULL,43200,2592001,'{\"enc_flag\":\"1\",\"captcha_flag\":\"1\",\"online_quantity\":\"1\"}','false','0','','admin',NULL,'2023-03-08 11:32:41'),(6,'test',NULL,'test','server','password,refresh_token',NULL,NULL,43200,2592001,'{ \"enc_flag\":\"1\",\"captcha_flag\":\"0\"}','true','0',' ',' ',NULL,NULL),(7,'social',NULL,'social','server','password,refresh_token,mobile',NULL,NULL,43200,2592001,'{ \"enc_flag\":\"0\",\"captcha_flag\":\"0\"}','true','0',' ',' ',NULL,NULL);
/*!40000 ALTER TABLE `sys_oauth_client_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_post`
--

DROP TABLE IF EXISTS `sys_post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_post` (
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  `post_code` varchar(64) COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int NOT NULL COMMENT '岗位排序',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '岗位描述',
  `del_flag` char(1) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '是否删除  -1：已删除  0：正常',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建人',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '更新人',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='岗位信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_post`
--

LOCK TABLES `sys_post` WRITE;
/*!40000 ALTER TABLE `sys_post` DISABLE KEYS */;
INSERT INTO `sys_post` VALUES (1,'CTO','CTO',0,'CTOOO','0','2022-03-26 13:48:17','','2023-03-08 16:03:35','admin');
/*!40000 ALTER TABLE `sys_post` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_public_param`
--

DROP TABLE IF EXISTS `sys_public_param`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_public_param` (
  `public_id` bigint NOT NULL COMMENT '编号',
  `public_name` varchar(128) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '名称',
  `public_key` varchar(128) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '键',
  `public_value` varchar(128) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '值',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '状态，0禁用，1启用',
  `validate_code` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '校验码',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建人',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '修改人',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `public_type` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '类型，0未知，1系统，2业务',
  `system_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '系统标识，0非系统，1系统',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标记，0未删除，1已删除',
  PRIMARY KEY (`public_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='公共参数配置表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_public_param`
--

LOCK TABLES `sys_public_param` WRITE;
/*!40000 ALTER TABLE `sys_public_param` DISABLE KEYS */;
INSERT INTO `sys_public_param` VALUES (1,'租户默认来源','TENANT_DEFAULT_ID','1','0','',' ',' ','2020-05-12 04:03:46','2020-06-20 08:56:30','2','0','1'),(2,'租户默认部门名称','TENANT_DEFAULT_DEPTNAME','租户默认部门','0','',' ',' ','2020-05-12 03:36:32',NULL,'2','1','0'),(3,'租户默认账户','TENANT_DEFAULT_USERNAME','admin','0','',' ',' ','2020-05-12 04:05:04',NULL,'2','1','0'),(4,'租户默认密码','TENANT_DEFAULT_PASSWORD','123456','0','',' ',' ','2020-05-12 04:05:24',NULL,'2','1','0'),(5,'租户默认角色编码','TENANT_DEFAULT_ROLECODE','ROLE_ADMIN','0','',' ',' ','2020-05-12 04:05:57',NULL,'2','1','0'),(6,'租户默认角色名称','TENANT_DEFAULT_ROLENAME','租户默认角色','0','',' ',' ','2020-05-12 04:06:19',NULL,'2','1','0'),(7,'表前缀','GEN_TABLE_PREFIX','tb_','0','',' ',' ','2020-05-12 04:23:04',NULL,'9','1','0'),(8,'接口文档不显示的字段','GEN_HIDDEN_COLUMNS','tenant_id','0','',' ',' ','2020-05-12 04:25:19',NULL,'9','1','0'),(9,'注册用户默认角色','USER_DEFAULT_ROLE','GENERAL_USER','0',NULL,' ',' ','2022-03-31 16:52:24',NULL,'2','1','0');
/*!40000 ALTER TABLE `sys_public_param` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_role`
--

DROP TABLE IF EXISTS `sys_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `role_name` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '角色名称',
  `role_code` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '角色编码',
  `role_desc` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '角色描述',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建人',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '修改人',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标记，0未删除，1已删除',
  PRIMARY KEY (`role_id`) USING BTREE,
  KEY `role_idx1_role_code` (`role_code`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='系统角色表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_role`
--

LOCK TABLES `sys_role` WRITE;
/*!40000 ALTER TABLE `sys_role` DISABLE KEYS */;
INSERT INTO `sys_role` VALUES (1,'管理员','ROLE_ADMIN','管理员','','admin','2017-10-29 15:45:51','2023-07-07 14:55:07','0'),(2,'普通用户','GENERAL_USER','普通用户','','admin','2022-03-31 17:03:15','2023-04-03 02:28:51','0');
/*!40000 ALTER TABLE `sys_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_role_menu`
--

DROP TABLE IF EXISTS `sys_role_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role_menu` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`,`menu_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='角色菜单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_role_menu`
--

LOCK TABLES `sys_role_menu` WRITE;
/*!40000 ALTER TABLE `sys_role_menu` DISABLE KEYS */;
INSERT INTO `sys_role_menu` VALUES (1,1000),(1,1100),(1,1101),(1,1102),(1,1103),(1,1104),(1,1200),(1,1201),(1,1202),(1,1203),(1,1300),(1,1301),(1,1302),(1,1303),(1,1304),(1,1305),(1,1400),(1,1401),(1,1402),(1,1403),(1,1600),(1,1601),(1,1602),(1,1603),(1,1604),(1,1605),(1,2000),(1,2001),(1,2100),(1,2101),(1,2102),(1,2200),(1,2201),(1,2202),(1,2203),(1,2210),(1,2211),(1,2212),(1,2213),(1,2300),(1,2400),(1,2401),(1,2402),(1,2403),(1,2600),(1,2601),(1,2800),(1,2810),(1,2820),(1,2830),(1,2840),(1,2850),(1,2860),(1,2870),(1,2871),(1,2906),(1,2907),(1,4000),(1,4001),(1,4002),(1,9000),(1,9005),(1,9006),(1,9007),(1,9050),(1,9051),(1,9052),(1,9053),(1,9054),(1,9055),(1,9056),(1,9057),(1,9059),(1,9060),(1,9061),(1,9062),(1,9063),(1,9064),(1,9065),(1,1778281205279),(1,1778281205280),(1,1778281205281),(1,1778281205282),(1,1778281205283),(1,1778281205284),(2,4000),(2,4001),(2,4002);
/*!40000 ALTER TABLE `sys_role_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_user`
--

DROP TABLE IF EXISTS `sys_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `username` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '用户名',
  `password` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '密码',
  `salt` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '盐值',
  `phone` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '电话号码',
  `avatar` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '头像',
  `nickname` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '昵称',
  `name` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '姓名',
  `email` varchar(128) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '邮箱地址',
  `dept_id` bigint DEFAULT NULL COMMENT '所属部门ID',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '创建人',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '修改人',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '修改时间',
  `lock_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '锁定标记，0未锁定，9已锁定',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标记，0未删除，1已删除',
  `wx_openid` varchar(32) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '微信登录openId',
  `mini_openid` varchar(32) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '小程序openId',
  `qq_openid` varchar(32) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'QQ openId',
  `gitee_login` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '码云标识',
  `osc_id` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '开源中国标识',
  PRIMARY KEY (`user_id`) USING BTREE,
  KEY `user_wx_openid` (`wx_openid`) USING BTREE,
  KEY `user_qq_openid` (`qq_openid`) USING BTREE,
  KEY `user_idx1_username` (`username`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user`
--

LOCK TABLES `sys_user` WRITE;
/*!40000 ALTER TABLE `sys_user` DISABLE KEYS */;
INSERT INTO `sys_user` VALUES (1,'admin','$2a$10$c/Ae0pRjJtMZg3BnvVpO.eIK6WYWVbKTzqgdy3afR7w.vd.xi3Mgy','','17034642999','/admin/sys-file/s3demo/7ff4ca6b7bf446f3a5a13ac016dc21af.png','管理员','管理员','pig4cloud@qq.com',4,' ','admin','2018-04-20 07:15:18','2023-07-07 14:55:40','0','0',NULL,'oBxPy5E-v82xWGsfzZVzkD3wEX64',NULL,'log4j',NULL);
/*!40000 ALTER TABLE `sys_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_user_post`
--

DROP TABLE IF EXISTS `sys_user_post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user_post` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`,`post_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='用户与岗位关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user_post`
--

LOCK TABLES `sys_user_post` WRITE;
/*!40000 ALTER TABLE `sys_user_post` DISABLE KEYS */;
INSERT INTO `sys_user_post` VALUES (1,1);
/*!40000 ALTER TABLE `sys_user_post` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_user_role`
--

DROP TABLE IF EXISTS `sys_user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user_role` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`,`role_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户角色表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user_role`
--

LOCK TABLES `sys_user_role` WRITE;
/*!40000 ALTER TABLE `sys_user_role` DISABLE KEYS */;
INSERT INTO `sys_user_role` VALUES (1,1),(1676492190299299842,2);
/*!40000 ALTER TABLE `sys_user_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'pig'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-09  7:09:54
