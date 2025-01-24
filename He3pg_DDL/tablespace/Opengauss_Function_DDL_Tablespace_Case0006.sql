-- @owner: opentestcase002
-- @date: 2020-06-08
-- @testpoint: 普通用户无法创建表空间，合理报错, 创建一个以‘pg’开头的表空间,合理报错

DROP TABLESPACE IF EXISTS pg_location1;
CREATE TABLESPACE pg_location1 LOCATION '/hdfs_tablespace/hdfs_tablespace_2';

