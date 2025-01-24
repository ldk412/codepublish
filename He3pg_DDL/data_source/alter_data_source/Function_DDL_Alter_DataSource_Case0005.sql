--  @owner:lvweijie
--  @testpoint:修改OPTIONS中的字段,增加（ADD）字段

-- 创建外部数据包装器
DROP FOREIGN DATA WRAPPER IF EXISTS my_fdw CASCADE;
CREATE FOREIGN DATA WRAPPER my_fdw;

-- 创建外部服务器
DROP SERVER IF EXISTS ds_test13 CASCADE;
CREATE SERVER ds_test13
FOREIGN DATA WRAPPER my_fdw;

-- 添加字段，使用add，待增加字段不存在
ALTER SERVER ds_test13
OPTIONS (ADD dsn 'opengauss');

-- 查询外部服务器信息
SELECT srvname, 
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'dsn') AS dsn,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'encoding') AS encoding
FROM pg_foreign_server
WHERE srvname = 'ds_test13';

-- 添加字段，省略add不符合规范，这里明确使用add，待增加字段不存在
ALTER SERVER ds_test13
OPTIONS (ADD encoding 'UTF-8');

-- 再次查询外部服务器信息
SELECT srvname, 
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'dsn') AS dsn,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'encoding') AS encoding
FROM pg_foreign_server
WHERE srvname = 'ds_test13';

-- 删除外部服务器和外部数据包装器
DROP SERVER ds_test13 CASCADE;
DROP FOREIGN DATA WRAPPER my_fdw;