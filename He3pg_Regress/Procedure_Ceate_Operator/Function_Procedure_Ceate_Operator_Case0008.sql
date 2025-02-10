-- @testpoint: Regress, Function, Procedure_Ceate_Operator
-- @owner: zhongshikang 
-- 测试合法的操作符
CREATE OPERATOR !=- (
    rightarg = int8,		-- right unary
   procedure = numeric_fac
);
-- 预期结果：成功