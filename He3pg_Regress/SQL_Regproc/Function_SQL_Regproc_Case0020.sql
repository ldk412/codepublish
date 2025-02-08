-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例20：测试带模式名的 to_regoper 函数，成功
SELECT to_regoper('pg_catalog.||/');
-- 预期结果：||/

