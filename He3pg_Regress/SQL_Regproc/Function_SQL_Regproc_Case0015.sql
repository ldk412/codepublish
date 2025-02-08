-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例15：测试带模式名的 regoperator 函数，成功
SELECT regoperator('pg_catalog.+(int4,int4)');
-- 预期结果：+(integer,integer)

