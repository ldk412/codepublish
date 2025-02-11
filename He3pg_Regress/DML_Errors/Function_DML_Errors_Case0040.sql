-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试除零错误，预期失败：division by zero
SELECT 1/0;