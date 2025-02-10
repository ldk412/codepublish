-- @testpoint: Regress, Function, Procedure_Ceate_Procedure
-- @owner: zhongshikang 
-- 调用非存储过程的函数
CALL random();  -- error
-- 预期结果：失败，提示 random() is not a procedure