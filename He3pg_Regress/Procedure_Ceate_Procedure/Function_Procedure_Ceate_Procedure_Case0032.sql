-- @testpoint: Regress, Function, Procedure_Ceate_Procedure
-- @owner: zhongshikang 
-- 错误地修改存储过程
ALTER PROCEDURE cp_testfunc1(int) VOLATILE;  -- error: not a procedure
-- 预期结果：失败，提示 cp_testfunc1(integer) is not a procedure