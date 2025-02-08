-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例22：测试带模式名的 to_regprocedure 函数，成功
SELECT to_regprocedure('pg_catalog.abs(numeric)');
-- 预期结果：abs(numeric)

