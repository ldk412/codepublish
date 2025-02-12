-- @testpoint: Regress, Function, Procedure_Ceate_Procedure
-- @owner: zhongshikang 
-- 错误地修改存储过程
ALTER PROCEDURE ptest1(text) STRICT;
-- 预期结果：失败，提示 invalid attribute in procedure definition