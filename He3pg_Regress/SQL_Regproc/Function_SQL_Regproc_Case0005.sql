-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例5：测试 regprocedure 函数，成功
SELECT regprocedure('abs(numeric)');
-- 预期结果：abs(numeric)

