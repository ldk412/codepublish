--  @owner:lvweijie
--  @testpoint:修改数据源对象的属主为普通用户，合理报错

-- 创建外部数据包装器
DROP FOREIGN DATA WRAPPER IF EXISTS my_fdw CASCADE;
CREATE FOREIGN DATA WRAPPER my_fdw;

-- 创建外部服务器
DROP SERVER IF EXISTS ds_test9 CASCADE;
CREATE SERVER ds_test9
FOREIGN DATA WRAPPER my_fdw
OPTIONS (type 'unknown', version '11.2.3', dsn 'openGauss', encoding 'utf-8');

-- 创建普通用户
DROP USER IF EXISTS test_pt CASCADE;
CREATE USER test_pt PASSWORD 'Xiaxia@123';

-- 修改属主为test_pt，合理报错
ALTER SERVER ds_test9 OWNER TO test_pt;

-- 删除外部服务器和外部数据包装器
DROP SERVER ds_test9 CASCADE;
DROP FOREIGN DATA WRAPPER my_fdw;

-- 删除用户
DROP USER test_pt CASCADE;