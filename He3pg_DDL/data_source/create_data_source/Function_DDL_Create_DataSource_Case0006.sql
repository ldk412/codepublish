--  @owner:lvweijie
--  @testpoint:创建数据源对象,添加type选项

-- 创建外部数据包装器
DROP FOREIGN DATA WRAPPER IF EXISTS my_fdw CASCADE;
CREATE FOREIGN DATA WRAPPER my_fdw;

-- 创建外部服务器，模拟 type 非空
DROP SERVER IF EXISTS ds_test4 CASCADE;
CREATE SERVER ds_test4
FOREIGN DATA WRAPPER my_fdw
OPTIONS (type 'MPPDB');

-- 查询创建的外部服务器信息
SELECT srvname, 
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'type') AS srctype,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'version') AS srcversion,
       srvacl,
       srvoptions
FROM pg_foreign_server
WHERE srvname = 'ds_test4';

-- 删除外部服务器和外部数据包装器
DROP SERVER ds_test4 CASCADE;
DROP FOREIGN DATA WRAPPER my_fdw;