-- @owner: zhangshuai3
-- @testpoint: 普通用户无法创建表空间，合理报错, 创建表空间且所有者指定为Joe

DROP TABLESPACE IF EXISTS ds_location4;
DROP role IF EXISTS qwe;
CREATE ROLE qwe login password 'Bigdata@123';
CREATE TABLESPACE ds_location4 OWNER qwe LOCATION '/hdfs_tablespace/hdfs_tablespace_2';
DROP TABLESPACE IF EXISTS ds_location4;
DROP role IF EXISTS qwe;