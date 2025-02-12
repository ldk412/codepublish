-- @testpoint: Regress, Function, Procedure_Ceate_Procedure
-- @owner: zhongshikang 
-- 错误地调用存储过程
SELECT ptest1('x');  -- error
-- 预期结果：失败，提示 ptest1(unknown) is a procedure