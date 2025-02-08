-- @testpoint: Regress, Function, Executor_Union
-- @owner: zhongshikang 
-- 执行多个 UNION 查询，包含重复值（使用 UNION ALL），预期成功
SELECT 1 AS three UNION SELECT 2 UNION ALL SELECT 2 ORDER BY 1;