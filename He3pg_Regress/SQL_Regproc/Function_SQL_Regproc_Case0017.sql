-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例17：测试带模式名的 regprocedure 函数，成功
SELECT regprocedure('pg_catalog.abs(numeric)');
-- 预期结果：abs(numeric)

