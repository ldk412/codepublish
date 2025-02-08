-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例23：测试带模式名的 to_regclass 函数，成功
SELECT to_regclass('pg_catalog.pg_class');
-- 预期结果：pg_class

