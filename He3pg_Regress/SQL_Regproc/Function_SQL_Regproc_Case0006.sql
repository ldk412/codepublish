-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例6：测试 regclass 函数，成功
SELECT regclass('pg_class');
-- 预期结果：pg_class

