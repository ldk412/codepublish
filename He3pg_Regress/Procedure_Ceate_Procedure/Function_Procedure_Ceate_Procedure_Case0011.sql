-- @testpoint: Regress, Function, Procedure_Ceate_Procedure
-- @owner: zhongshikang 
-- 正确调用存储过程
CALL ptest1('a');  -- ok
-- 预期结果：成功