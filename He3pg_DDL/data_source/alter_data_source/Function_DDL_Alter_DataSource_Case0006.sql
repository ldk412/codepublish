--  @owner:lvweijie
--  @testpoint:修改OPTIONS中的字段,增加（ADD）字段，待增加字段已经存在，合理报错

-- 创建外部数据包装器
DROP FOREIGN DATA WRAPPER IF EXISTS my_fdw CASCADE;
CREATE FOREIGN DATA WRAPPER my_fdw;

-- 创建外部服务器
DROP SERVER IF EXISTS ds_test9 CASCADE;
CREATE SERVER ds_test9
FOREIGN DATA WRAPPER my_fdw
OPTIONS (type 'unknown', version '11.2.3', dsn 'openGauss', encoding 'utf_8');

-- 添加字段，使用add，待增加字段存在，这里会合理报错
-- 正确使用 SET 修改已有字段
ALTER SERVER ds_test9 OPTIONS (ADD dsn 'gauss', ADD encoding 'GBK'); -- 此句会报错
ALTER SERVER ds_test9 OPTIONS (SET dsn 'gauss', SET encoding 'GBK');

-- 查询外部服务器信息
SELECT srvname,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'dsn') AS dsn,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'encoding') AS encoding
FROM pg_foreign_server
WHERE srvname = 'ds_test9';

-- 删除外部服务器和外部数据包装器
DROP SERVER ds_test9 CASCADE;
DROP FOREIGN DATA WRAPPER my_fdw;