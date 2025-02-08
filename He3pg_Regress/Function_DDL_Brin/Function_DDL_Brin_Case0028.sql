-- @testpoint: Regress, Function, DDL_Brin
-- @owner: lidiankun

-- 测试用例 28: 测试 BRIN 索引的分区表 NULL 值查询
-- Step 1: 执行包含 NULL 值的查询
EXPLAIN (ANALYZE, VERBOSE) SELECT * FROM brintest_part WHERE a IS NULL;



