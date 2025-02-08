-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例34：测试不存在的对象，失败
SELECT regoperator('++(int4,int4)');
-- 预期结果：ERROR: operator does not exist: ++(int4,int4)

