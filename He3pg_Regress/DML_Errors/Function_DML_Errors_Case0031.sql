-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试 DROP FUNCTION 语句缺少函数名，预期失败：syntax error at or near "("
DROP FUNCTION ();