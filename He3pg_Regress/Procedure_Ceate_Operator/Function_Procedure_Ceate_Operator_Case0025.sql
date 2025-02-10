-- @testpoint: Regress, Function, Procedure_Ceate_Operator
-- @owner: zhongshikang 
-- 测试必须指定函数
CREATE OPERATOR #@%# (
   leftarg = int8
);
-- 预期结果：失败，提示 operator function must be specified