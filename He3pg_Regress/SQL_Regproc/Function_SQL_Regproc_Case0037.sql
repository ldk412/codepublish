-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例37：测试不存在的对象，失败
SELECT regclass('pg_classes');
-- 预期结果：ERROR: relation "pg_classes" does not exist

