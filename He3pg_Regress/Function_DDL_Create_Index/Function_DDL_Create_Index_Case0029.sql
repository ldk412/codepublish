-- @testpoint: Regress, Function, DDL_Create_Index
-- @owner: lidiankun

--测试用例29: 清理测试环境
--Step 1:
DROP TABLE IF EXISTS test_brin;
--Step 2:
DROP TABLE IF EXISTS test_gin;
--Step 3:
DROP TABLE IF EXISTS test_hash;
--Step 4:
DROP TABLE IF EXISTS test_table;
