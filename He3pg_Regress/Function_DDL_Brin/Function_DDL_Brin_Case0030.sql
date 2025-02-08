-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 30: 测试 BRIN 索引的分区表复合条件查询
-- Step 1: 执行复合条件查询
EXPLAIN (ANALYZE, VERBOSE) SELECT * FROM brintest_part WHERE a > 5 AND b < 20;


