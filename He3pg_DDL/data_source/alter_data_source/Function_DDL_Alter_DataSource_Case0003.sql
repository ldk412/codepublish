--  @owner:lvweijie
--  @testpoint:修改数据源对象的type参数值，type参数不存在

-- 创建外部数据包装器
DROP FOREIGN DATA WRAPPER IF EXISTS my_fdw CASCADE;
CREATE FOREIGN DATA WRAPPER my_fdw;

-- 创建外部服务器
DROP SERVER IF EXISTS ds_test9 CASCADE;
CREATE SERVER ds_test9
FOREIGN DATA WRAPPER my_fdw;

-- 修改模拟的type值
ALTER SERVER ds_test9
OPTIONS (ADD type 'MPPDB');

-- 查询外部服务器信息
SELECT srvname, option_name, option_value
FROM pg_foreign_server fs
JOIN pg_options_to_table(fs.srvoptions) opt ON true
WHERE srvname = 'ds_test9' AND opt.option_name = 'type';

-- 删除外部服务器和外部数据包装器
DROP SERVER ds_test9 CASCADE;
DROP FOREIGN DATA WRAPPER my_fdw;