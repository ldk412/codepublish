-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例55：测试不存在的对象，返回 NULL，成功
SELECT to_regtype('int3');
-- 预期结果：NULL

