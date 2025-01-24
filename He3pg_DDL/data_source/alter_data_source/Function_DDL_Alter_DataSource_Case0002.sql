--  @owner:lvweijie
--  @testpoint:模拟修改数据源对象类似type参数的功能

-- 假设使用 postgres_fdw 作为示例
-- 删除已有的外部数据包装器（如果存在）
DROP FOREIGN DATA WRAPPER IF EXISTS ds_test9;

-- 创建外部数据包装器，使用 postgres_fdw 并设置选项模拟 type
CREATE FOREIGN DATA WRAPPER ds_test9
  OPTIONS (type 'unknown');

-- 修改模拟的 type 为空串
ALTER FOREIGN DATA WRAPPER ds_test9
  OPTIONS (SET type '');

-- 查询外部数据包装器信息
SELECT fdwname, option_name, option_value
FROM pg_foreign_data_wrapper fdw
JOIN pg_options_to_table(fdw.fdwoptions) opt ON true
WHERE fdwname = 'ds_test9' AND opt.option_name = 'type';

-- 修改模拟的 type 为其他值
ALTER FOREIGN DATA WRAPPER ds_test9
  OPTIONS (SET type 'MPPDB');

-- 再次查询外部数据包装器信息
SELECT fdwname, option_name, option_value
FROM pg_foreign_data_wrapper fdw
JOIN pg_options_to_table(fdw.fdwoptions) opt ON true
WHERE fdwname = 'ds_test9' AND opt.option_name = 'type';

-- 删除外部数据包装器
DROP FOREIGN DATA WRAPPER ds_test9;