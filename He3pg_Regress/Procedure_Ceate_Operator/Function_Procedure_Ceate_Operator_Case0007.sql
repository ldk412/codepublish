-- @testpoint: Regress, Function, Procedure_Ceate_Operator
-- @owner: zhongshikang 
-- 测试无效的操作符
CREATE OPERATOR => (
   leftarg = int8,		-- right unary
   procedure = numeric_fac
);
-- 预期结果：失败，提示 syntax error at or near "=>"