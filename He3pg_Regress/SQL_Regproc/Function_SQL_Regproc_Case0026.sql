-- @testpoint: Regress, Function, SQL_Regproc
-- @owner: zhangrongzhen 
-- 测试用例26：测试带引号的 regrole 函数，成功
SELECT regrole('"regress_regrole_test"');
-- 预期结果：regress_regrole_test

