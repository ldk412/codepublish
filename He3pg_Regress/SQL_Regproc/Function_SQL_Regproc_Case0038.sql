-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例38：测试不存在的对象，失败
SELECT regtype('int3');
-- 预期结果：ERROR: type "int3" does not exist

