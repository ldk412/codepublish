-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 14: 测试 BRIN 索引的复合条件查询
-- Step 1: 执行复合条件查询
EXPLAIN (ANALYZE, VERBOSE) SELECT * FROM brintest WHERE int4col > 100 AND float8col < 1.5;



