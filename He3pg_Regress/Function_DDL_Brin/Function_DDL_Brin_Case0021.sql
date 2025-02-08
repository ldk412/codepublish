-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 21: 测试 BRIN 索引的窗口函数查询
-- Step 1: 执行包含窗口函数的查询
EXPLAIN (ANALYZE, VERBOSE) SELECT int4col, SUM(int4col) OVER (PARTITION BY int4col) FROM brintest;



