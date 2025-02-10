-- @testpoint: Regress, Function, Tablesample
-- @owner: zhangwenlin 
-- 使用 EXPLAIN 语句查看采样查询的执行计划，成功
EXPLAIN (COSTS OFF)
  SELECT id FROM test_tablesample TABLESAMPLE SYSTEM (50) REPEATABLE (2);

-- 使用 EXPLAIN 语句查看视图的执行计划，成功
EXPLAIN (COSTS OFF)
  SELECT * FROM test_tablesample_v1;