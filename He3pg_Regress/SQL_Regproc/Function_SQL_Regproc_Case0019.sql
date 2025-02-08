-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例19：测试带模式名的 regtype 函数，成功
SELECT regtype('pg_catalog.int4');
-- 预期结果：integer

