-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例12：测试 to_regclass 函数，成功
SELECT to_regclass('pg_class');
-- 预期结果：pg_class

