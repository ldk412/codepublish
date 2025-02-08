-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例18：测试带模式名的 regclass 函数，成功
SELECT regclass('pg_catalog.pg_class');
-- 预期结果：pg_class

