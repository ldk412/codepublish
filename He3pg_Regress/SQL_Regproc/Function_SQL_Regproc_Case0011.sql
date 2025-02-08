-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例11：测试 to_regprocedure 函数，成功
SELECT to_regprocedure('abs(numeric)');
-- 预期结果：abs(numeric)

