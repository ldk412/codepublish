-- @testpoint: Regress, Function, Procedure_Ceate_Operator
-- @owner: zhongshikang 
-- 测试必须指定参数
CREATE OPERATOR #@%# (
   procedure = numeric_fac
);
-- 预期结果：失败，ERROR: operator argument types must be specified