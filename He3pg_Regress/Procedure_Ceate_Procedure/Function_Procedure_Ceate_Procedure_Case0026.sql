-- @testpoint: Regress, Function, Procedure_Ceate_Procedure
-- @owner: zhongshikang 
-- 错误地调用非存储过程
CALL sum(1);  -- error: not a procedure
-- 预期结果：失败，提示 sum(integer) is not a procedure