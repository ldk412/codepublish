-- @owner: zhangshuai3
-- @testpoint: 创建表空间, 普通用户无法创建表空间，合理报错

DROP TABLESPACE IF EXISTS ds_location1;
CREATE TABLESPACE ds_location1 LOCATION '/hdfs_tablespace/hdfs_tablespace_1';
DROP TABLESPACE IF EXISTS ds_location1;


