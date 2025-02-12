-- @testpoint: Regress, Function, Procedure_Drop_Operator
-- @owner: huangwei
-- 删除操作符 ===，预期成功
DROP OPERATOR ===(bigint, bigint);