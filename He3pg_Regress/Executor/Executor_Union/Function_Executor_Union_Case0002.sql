-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 执行 UNION 查询，包含重复值，预期成功
SELECT 1 AS one UNION SELECT 1 ORDER BY 1;