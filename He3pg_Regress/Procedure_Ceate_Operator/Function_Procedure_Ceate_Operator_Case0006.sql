-- @testpoint: Regress, Function, Procedure_Ceate_Operator
-- @owner: zhongshikang 
-- 测试注释
COMMENT ON OPERATOR ###### (int4, NONE) IS 'bad right unary';
-- 预期结果：失败，提示 ERROR: postfix operators are not supported