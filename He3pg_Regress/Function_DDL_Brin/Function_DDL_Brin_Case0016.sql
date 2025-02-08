-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 16: 测试 BRIN 索引的分组查询
-- Step 1: 执行分组查询
EXPLAIN (ANALYZE, VERBOSE) SELECT int4col, COUNT(*) FROM brintest GROUP BY int4col;




