-- @testpoint: Regress, Function, Procedure_Fast_Default
-- @owner: huangwei
-- 删除表 T 和函数 foo，预期成功
DROP TABLE T;
DROP FUNCTION foo(INT);