-- @testpoint: Regress, Function, DML_Errors
-- @owner: huangwei
-- 测试 ABORT 语句在没有事务时，预期警告：there is no transaction in progress
ABORT;