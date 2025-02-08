-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 26: 测试 BRIN 索引的分区表等值查询
-- Step 1: 执行等值查询
EXPLAIN (ANALYZE, VERBOSE) SELECT * FROM brintest_part WHERE a = 10;



