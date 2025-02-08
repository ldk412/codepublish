-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例14：测试带模式名的 regoper 函数，成功
SELECT regoper('pg_catalog.||/');
-- 预期结果：||/

