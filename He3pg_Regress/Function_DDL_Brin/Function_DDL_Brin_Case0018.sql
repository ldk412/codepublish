-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 18: 测试 BRIN 索引的子查询
-- Step 1: 执行包含子查询的查询
EXPLAIN (ANALYZE, VERBOSE) SELECT * FROM brintest WHERE int4col IN (SELECT int4col FROM brintest WHERE int4col > 100);



