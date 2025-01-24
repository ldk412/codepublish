--  @owner:lvweijie
--  @testpoint:创建数据源对象,添加version选项

-- 创建外部数据包装器
DROP FOREIGN DATA WRAPPER IF EXISTS my_fdw CASCADE;
CREATE FOREIGN DATA WRAPPER my_fdw;

-- version为空串
DROP SERVER IF EXISTS ds_test5 CASCADE;
CREATE SERVER ds_test5
FOREIGN DATA WRAPPER my_fdw
OPTIONS (type 'MPPDB', version '');

-- 查询创建的外部服务器信息
SELECT srvname, 
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'type') AS srctype,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'version') AS srcversion,
       srvacl,
       srvoptions
FROM pg_foreign_server
WHERE srvname = 'ds_test5';

-- version为null，在 OPTIONS 里不添加该选项模拟 null
DROP SERVER IF EXISTS ds_test6 CASCADE;
CREATE SERVER ds_test6
FOREIGN DATA WRAPPER my_fdw
OPTIONS (type 'MPPDB');

-- 查询创建的外部服务器信息
SELECT srvname, 
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'type') AS srctype,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'version') AS srcversion,
       srvacl,
       srvoptions
FROM pg_foreign_server
WHERE srvname = 'ds_test6';

-- version为非空
DROP SERVER IF EXISTS ds_test7 CASCADE;
CREATE SERVER ds_test7
FOREIGN DATA WRAPPER my_fdw
OPTIONS (type 'MPPDB', version '1.0.0');

-- 查询创建的外部服务器信息
SELECT srvname, 
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'type') AS srctype,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'version') AS srcversion,
       srvacl,
       srvoptions
FROM pg_foreign_server
WHERE srvname = 'ds_test7';

-- 删除外部服务器
DROP SERVER ds_test5 CASCADE;
DROP SERVER ds_test6 CASCADE;
DROP SERVER ds_test7 CASCADE;

-- 删除外部数据包装器
DROP FOREIGN DATA WRAPPER my_fdw;