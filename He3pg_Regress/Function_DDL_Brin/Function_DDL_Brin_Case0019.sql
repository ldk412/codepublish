-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 19: 测试 BRIN 索引的嵌套查询
-- Step 1: 执行嵌套查询
EXPLAIN (ANALYZE, VERBOSE) SELECT * FROM brintest WHERE int4col IN (SELECT int4col FROM brintest WHERE int4col > 100 AND int4col < 200);




