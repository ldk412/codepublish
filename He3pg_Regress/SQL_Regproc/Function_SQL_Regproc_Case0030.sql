-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例30：测试带引号的 to_regrole 函数，成功
SELECT to_regrole('"regress_regrole_test"');
-- 预期结果：regress_regrole_test

