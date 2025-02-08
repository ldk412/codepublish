-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例27：测试 regnamespace 函数，成功
SELECT regnamespace('pg_catalog');
-- 预期结果：pg_catalog

