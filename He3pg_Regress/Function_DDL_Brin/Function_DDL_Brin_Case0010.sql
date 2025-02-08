-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 10: 测试 BRIN 索引的等值查询
-- Step 1: 执行等值查询
EXPLAIN (ANALYZE, VERBOSE) SELECT * FROM brintest WHERE int4col = 150;




