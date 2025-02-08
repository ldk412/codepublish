-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例3：测试 regoperator 函数，成功
SELECT regoperator('+(int4,int4)');
-- 预期结果：+(integer,integer)

