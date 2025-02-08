-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 执行 UNION ALL 查询，包含重复值，预期成功
SELECT 1 AS two UNION ALL SELECT 1;