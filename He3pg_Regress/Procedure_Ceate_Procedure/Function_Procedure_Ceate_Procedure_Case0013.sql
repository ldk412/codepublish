-- @testpoint: Regress, Function, Procedure_Ceate_Procedure
-- @owner: zhongshikang 
-- 调用存储过程，带有动态参数
CALL ptest1(substring(random()::numeric(20,15)::text, 1, 1));  -- ok, volatile arg
-- 预期结果：成功