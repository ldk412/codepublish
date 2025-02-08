-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例9：测试 to_regoperator 函数，成功
SELECT to_regoperator('+(int4,int4)');
-- 预期结果：+(integer,integer)

