-- @testpoint: Regress, Function, SQL_Psql_Crosstab
-- @owner: zhangrongzhen 
-- 测试用例1：创建表，成功
DROP TABLE IF EXISTS ctv_data;
CREATE TABLE ctv_data (v text, h text, c text, i int, d date);

