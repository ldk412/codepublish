--  @owner:lvweijie
--  @testpoint:创建数据源对象，不含任何信息，名称超过63字节

-- 创建外部数据包装器
DROP FOREIGN DATA WRAPPER IF EXISTS my_fdw CASCADE;
CREATE FOREIGN DATA WRAPPER my_fdw;

-- 名称截取为63位
DROP SERVER IF EXISTS ds_test1qyytttgfvvbjnmkxjsojcdvdjfeijfeoijfoedwvjedivojdiokvjdte CASCADE;
CREATE SERVER ds_test1qyytttgfvvbjnmkxjsojcdvdjfeijfeoijfoedwvjedivojdiokvjdte FOREIGN DATA WRAPPER my_fdw;

-- 查询创建的外部服务器信息(64位，实际会按63位匹配)
SELECT srvname, 
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'type') AS srctype,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'version') AS srcversion,
       srvacl,
       srvoptions
FROM pg_foreign_server
WHERE srvname = 'ds_test1qyytttgfvvbjnmkxjsojcdvdjfeijfeoijfoedwvjedivojdiokvjdte';

-- 查询创建的外部服务器信息(63位)
SELECT srvname, 
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'type') AS srctype,
       (SELECT option_value FROM pg_options_to_table(srvoptions) WHERE option_name = 'version') AS srcversion,
       srvacl,
       srvoptions
FROM pg_foreign_server
WHERE srvname = 'ds_test1qyytttgfvvbjnmkxjsojcdvdjfeijfeoijfoedwvjedivojdiokvjdt';

-- 删除创建的外部服务器
DROP SERVER ds_test1qyytttgfvvbjnmkxjsojcdvdjfeijfeoijfoedwvjedivojdiokvjdte CASCADE;

-- 删除外部数据包装器
DROP FOREIGN DATA WRAPPER my_fdw;