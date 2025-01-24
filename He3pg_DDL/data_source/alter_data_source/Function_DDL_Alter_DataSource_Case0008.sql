--  @owner:lvweijie
--  @testpoint:修改OPTIONS中的字段,删除（drop）字段(一个字段)

-- 创建外部数据包装器
DROP FOREIGN DATA WRAPPER IF EXISTS my_fdw CASCADE;
CREATE FOREIGN DATA WRAPPER my_fdw;

-- 创建外部服务器
DROP SERVER IF EXISTS ds_test9 CASCADE;
CREATE SERVER ds_test9
FOREIGN DATA WRAPPER my_fdw
OPTIONS (type 'unknown', version '11.2.3', dsn 'openGauss', encoding 'utf-8');

-- 删除字段dsn，添加drop
ALTER SERVER ds_test9 OPTIONS (DROP dsn);

-- 查询外部服务器信息
SELECT srvname,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'dsn') AS dsn,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'encoding') AS encoding
FROM pg_foreign_server
WHERE srvname = 'ds_test9';

-- 删除字段encoding，省略drop会合理报错，这里添加drop
ALTER SERVER ds_test9 OPTIONS (DROP encoding);

-- 再次查询外部服务器信息
SELECT srvname,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'dsn') AS dsn,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'encoding') AS encoding
FROM pg_foreign_server
WHERE srvname = 'ds_test9';

-- 删除外部服务器和外部数据包装器
DROP SERVER ds_test9 CASCADE;
DROP FOREIGN DATA WRAPPER my_fdw;