-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 执行简单的 UNION 查询，预期成功
SELECT 1 AS two UNION SELECT 2 ORDER BY 1;