-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例32: 清理自定义类型测试环境。
--Step1: 删除表和分区表
DROP TABLE IF EXISTS custom_table_1 CASCADE;
DROP TABLE IF EXISTS custom_table_2 CASCADE;
DROP TABLE IF EXISTS custom_table CASCADE;
DROP TABLE IF EXISTS parent_table CASCADE;
DROP TABLE IF EXISTS child_table CASCADE;


