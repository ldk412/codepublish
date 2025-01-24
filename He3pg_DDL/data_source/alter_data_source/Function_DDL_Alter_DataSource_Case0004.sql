--  @owner:lvweijie
--  @testpoint:修改数据源对象的version参数值

-- 创建外部数据包装器
DROP FOREIGN DATA WRAPPER IF EXISTS my_fdw CASCADE;
CREATE FOREIGN DATA WRAPPER my_fdw;

-- 创建外部服务器，使用 OPTIONS 模拟 version 参数
DROP SERVER IF EXISTS ds_test11 CASCADE;
CREATE SERVER ds_test11
FOREIGN DATA WRAPPER my_fdw
OPTIONS (type 'unknown', version '11.2.3');

-- 查询外部服务器信息
SELECT srvname, 
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'type') AS srctype,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'version') AS srcversion,
       srvacl,
       srvoptions
FROM pg_foreign_server
WHERE srvname = 'ds_test11';

-- 修改 version 值，其他参数值保持不变
ALTER SERVER ds_test11
OPTIONS (SET version '1.0.0');

-- 再次查询外部服务器信息
SELECT srvname, 
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'type') AS srctype,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'version') AS srcversion,
       srvacl,
       srvoptions
FROM pg_foreign_server
WHERE srvname = 'ds_test11';

-- 修改 version 值为空串，其他参数值保持不变
ALTER SERVER ds_test11
OPTIONS (SET version '');

-- 再次查询外部服务器信息
SELECT srvname, 
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'type') AS srctype,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'version') AS srcversion,
       srvacl,
       srvoptions
FROM pg_foreign_server
WHERE srvname = 'ds_test11';

-- 修改 version 值为 null，其他参数值保持不变
ALTER SERVER ds_test11
OPTIONS (DROP version);

-- 删除外部服务器和外部数据包装器
DROP SERVER ds_test11 CASCADE;
DROP FOREIGN DATA WRAPPER my_fdw;