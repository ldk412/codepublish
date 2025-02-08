-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例21：测试带模式名的 to_regproc 函数，成功
SELECT to_regproc('pg_catalog.now');
-- 预期结果：now

