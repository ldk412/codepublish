-- @owner: zhangshuai3
-- @testpoint: 普通用户无法创建表空间，合理报错, 重命名表空间

DROP TABLESPACE IF EXISTS ds_location1;
CREATE TABLESPACE ds_location1 LOCATION '/hdfs_tablespace/hdfs_tablespace_1';
ALTER TABLESPACE ds_location1 RENAME TO re_location1;
DROP TABLESPACE IF EXISTS ds_location1;
DROP TABLESPACE IF EXISTS re_location1;