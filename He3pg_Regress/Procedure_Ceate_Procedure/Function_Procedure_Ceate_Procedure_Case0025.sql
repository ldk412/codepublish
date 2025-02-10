-- @testpoint: Regress, Function, Procedure_Ceate_Procedure
-- @owner: zhongshikang 
-- 错误地调用非存储过程
CALL version();  -- error: not a procedure
-- 预期结果：失败，提示 version() is not a procedure