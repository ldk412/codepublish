-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例24：测试带模式名的 to_regtype 函数，成功
SELECT to_regtype('pg_catalog.int4');
-- 预期结果：integer

