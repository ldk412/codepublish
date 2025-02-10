-- @testpoint: Regress, Function, Procedure_Ceate_Operator
-- @owner: zhongshikang 
-- 测试无效属性
CREATE OPERATOR #@%# (
   leftarg = int8,		-- right unary
   procedure = numeric_fac,
   invalid_att = int8
);
-- 预期结果：失败，提示 operator attribute "invalid_att" not recognized
-- ERROR:  operator right argument type must be specified