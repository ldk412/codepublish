--  @owner:lvweijie
--  @testpoint:修改OPTIONS中的字段,修改（SET）字段

-- 创建外部数据包装器
DROP FOREIGN DATA WRAPPER IF EXISTS my_fdw CASCADE;
CREATE FOREIGN DATA WRAPPER my_fdw;

-- 创建外部服务器
DROP SERVER IF EXISTS ds_test9 CASCADE;
CREATE SERVER ds_test9
FOREIGN DATA WRAPPER my_fdw
OPTIONS (type 'unknown', version '11.2.3', dsn 'openGauss', encoding 'utf_8');

-- 修改OPTIONS中的字段，添加set，修改dsn，其他值不变
ALTER SERVER ds_test9 OPTIONS (SET dsn 'unknown');

-- 查询外部服务器信息
SELECT srvname,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'dsn') AS dsn,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'encoding') AS encoding
FROM pg_foreign_server
WHERE srvname = 'ds_test9';

-- 修改OPTIONS中的字段，省略set，这里会合理报错，应添加set
ALTER SERVER ds_test9 OPTIONS (encoding 'unknown'); 
ALTER SERVER ds_test9 OPTIONS (SET encoding 'unknown');

-- 查询外部服务器信息
SELECT srvname,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'dsn') AS dsn,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'encoding') AS encoding
FROM pg_foreign_server
WHERE srvname = 'ds_test9';

-- 修改OPTIONS中的字段，添加set，修改不存在的username，会合理报错
ALTER SERVER ds_test9 OPTIONS (SET username 'test_user');

-- 删除外部服务器和外部数据包装器
DROP SERVER ds_test9 CASCADE;
DROP FOREIGN DATA WRAPPER my_fdw;