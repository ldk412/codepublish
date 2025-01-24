--  @owner:lvweijie
--  @testpoint:创建数据源对象，Data Source名称符合标识符的命名规范

-- 创建外部数据包装器
DROP FOREIGN DATA WRAPPER IF EXISTS my_fdw CASCADE;
CREATE FOREIGN DATA WRAPPER my_fdw;

-- 创建外部服务器，不含任何额外信息，名称以下划线开头
DROP SERVER IF EXISTS _ds_test1$ CASCADE;
CREATE SERVER _ds_test1$ FOREIGN DATA WRAPPER my_fdw;

-- 查询创建的外部服务器信息
SELECT srvname, 
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'type') AS srctype,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'version') AS srcversion,
       srvacl,
       srvoptions
FROM pg_foreign_server
WHERE srvname = '_ds_test1$';

-- 创建外部服务器，名称不符合标识符的命名规范，合理报错
CREATE SERVER *#ds_test1 FOREIGN DATA WRAPPER my_fdw;

-- 删除创建的外部服务器
DROP SERVER _ds_test1$ CASCADE;

-- 删除外部数据包装器
DROP FOREIGN DATA WRAPPER my_fdw;