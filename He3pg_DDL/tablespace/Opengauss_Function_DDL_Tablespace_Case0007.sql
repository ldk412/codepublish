-- @owner: zhangshuai3
-- @testpoint: 普通用户无法创建表空间，合理报错, 创建一个已经存在的表空间，表空间名字相同，路径不同,合理报错

DROP TABLESPACE IF EXISTS ds_location1;
CREATE TABLESPACE ds_location1 LOCATION '/hdfs_tablespace/hdfs_tablespace_1';
CREATE TABLESPACE ds_location1 LOCATION '/hdfs_tablespace/hdfs_tablespace_3';
DROP TABLESPACE IF EXISTS ds_location1;

