-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试删除不存在的操作符，预期失败：operator does not exist: integer === integer
DROP OPERATOR === (int4, int4);