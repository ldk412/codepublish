--  @owner:lvweijie
--  @testpoint:修改OPTIONS中的字段,删除（drop）字段，指定optvalue，合理报错

-- 创建外部数据包装器
DROP FOREIGN DATA WRAPPER IF EXISTS my_fdw CASCADE;
CREATE FOREIGN DATA WRAPPER my_fdw;

-- 创建外部服务器
DROP SERVER IF EXISTS ds_test9 CASCADE;
CREATE SERVER ds_test9
FOREIGN DATA WRAPPER my_fdw
OPTIONS (type 'unknown', version '11.2.3', dsn 'openGauss', encoding 'utf-8');

-- 删除字段encoding，添加drop，指定optvalue，合理报错
ALTER SERVER ds_test9 OPTIONS (DROP encoding 'utf-8');

-- 删除外部服务器和外部数据包装器
DROP SERVER ds_test9 CASCADE;
DROP FOREIGN DATA WRAPPER my_fdw;