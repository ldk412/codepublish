-- @testpoint: Regress, Function, Procedure_Ceate_Procedure
-- @owner: zhongshikang 
-- 错误地修改函数
ALTER FUNCTION ptest1(text) VOLATILE;  -- error: not a function
-- 预期结果：失败，提示 ptest1(text) is not a function