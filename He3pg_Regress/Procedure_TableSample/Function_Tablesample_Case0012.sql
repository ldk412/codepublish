-- @testpoint: Regress, Function, Tablesample
-- @owner: zhangwenlin 
-- 在子查询中使用采样方法，成功
WITH query_select AS (SELECT * FROM test_tablesample)
SELECT * FROM query_select TABLESAMPLE BERNOULLI (5.5) REPEATABLE (1);

-- 在子查询中使用采样方法，成功
SELECT q.* FROM (SELECT * FROM test_tablesample) as q TABLESAMPLE BERNOULLI (5);