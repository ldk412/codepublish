-- @testpoint: Regress, Function, Procedure_Ceate_Procedure
-- @owner: zhongshikang 
-- 获取存储过程定义
SELECT pg_get_functiondef('ptest1'::regproc);
-- 预期结果：成功，输出存储过程定义