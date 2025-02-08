-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例36：测试不存在的对象，失败
SELECT regprocedure('absinthe(numeric)');
-- 预期结果：ERROR: function "absinthe(numeric)" does not exist

