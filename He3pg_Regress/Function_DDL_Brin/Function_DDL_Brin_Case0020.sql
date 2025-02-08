-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 20: 测试 BRIN 索引的聚合查询
-- Step 1: 执行聚合查询
EXPLAIN (ANALYZE, VERBOSE) SELECT COUNT(*) FROM brintest WHERE int4col > 100;



