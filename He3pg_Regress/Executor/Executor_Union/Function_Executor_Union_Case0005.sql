-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 执行多个 UNION 查询，预期成功
SELECT 1 AS three UNION SELECT 2 UNION SELECT 3 ORDER BY 1;