-- @testpoint: Regress, Function, Procedure_Ceate_Operator
-- @owner: zhongshikang 
-- 测试 SETOF 类型的参数
BEGIN TRANSACTION;
CREATE OPERATOR #*# (
   rightarg = SETOF int8,
   procedure = numeric_fac
);
-- 预期结果：失败，提示 SETOF type not allowed for operator argument
ROLLBACK;