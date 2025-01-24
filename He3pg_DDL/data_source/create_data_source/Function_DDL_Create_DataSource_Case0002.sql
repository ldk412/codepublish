--  @owner:lvweijie
--  @testpoint:创建数据源对象，Data Source名称在数据库中不唯一

-- 创建外部数据包装器
DROP FOREIGN DATA WRAPPER IF EXISTS my_fdw CASCADE;
CREATE FOREIGN DATA WRAPPER my_fdw;

-- 查询系统表 pg_foreign_server，检查是否存在外部服务器名称为 ds_test2（不存在）
DROP SERVER IF EXISTS ds_test2 CASCADE;
SELECT srvname FROM pg_foreign_server WHERE srvname = 'ds_test2';

-- 创建外部服务器，不含任何额外信息
CREATE SERVER ds_test2 FOREIGN DATA WRAPPER my_fdw;

-- 查询创建的外部服务器信息
SELECT srvname, 
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'type') AS srctype,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'version') AS srcversion,
       srvacl,
       srvoptions
FROM pg_foreign_server
WHERE srvname = 'ds_test2';

-- 再次创建外部服务器，名称为已存在的 ds_test2，合理报错
CREATE SERVER ds_test2 FOREIGN DATA WRAPPER my_fdw;

-- 删除创建的外部服务器
DROP SERVER ds_test2 CASCADE;

-- 删除外部数据包装器
DROP FOREIGN DATA WRAPPER my_fdw;