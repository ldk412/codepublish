-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 27: 测试 BRIN 索引的分区表多列查询
-- Step 1: 执行多列查询
EXPLAIN (ANALYZE, VERBOSE) SELECT * FROM brintest_part WHERE a = 10 AND b = 20;



