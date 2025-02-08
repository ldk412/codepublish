-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例16：测试带模式名的 regproc 函数，成功
SELECT regproc('pg_catalog.now');
-- 预期结果：now

